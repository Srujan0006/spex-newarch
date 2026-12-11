(* EM4100 125 kHz read-only RFID (WO-4.2 batch 2, 2026-12-07).
   The oracle is written from the EM Microelectronic EM4100 datasheet as remembered, not from
   the specs: the tag sends a 64-bit frame over and over while in the field: 9 header ones, 10
   rows of 4 data bits (the 8-bit version / customer number then the 32-bit ID, MSB first)
   each followed by an even parity bit, 4 even column parity bits, a stop bit 0; Manchester
   coded at RF/64 (64 carrier periods per bit at 125 kHz: 512 us) [Memory: EM4100 datasheet;
   not re-read; the polarity is the least sure part: here a 1 is high then low in the
   demodulated data, a fall at the bit's middle]. Time: at 40 MHz RF/64's half bit is 10240
   cycles, which fits the 16-bit clock windows (compiled in the sizes test); the runs use 256
   cycles (the specs take [h]) so that a simulation of several frames stays short.
   Measured (2026-12-07): the tag's two frames (pushed in time: the second while the first
   runs) parse at the oracle with good header, row and column parities and stop bit, every
   change on the half-bit grid, the line low afterwards. The decoder syncs on the header after
   a frame's stop bit (the first frame from an idle line is not taken: its header has no 0
   before it), reads three frames (one IRQ each; the host inverts and checks the parities)
   and logs a stop bit 1 (TIMEOUT in "stop_bad"), a half bit of 1.5 (TIMEOUT in "b1"), a
   5-cycle spike (UNEXPECTED in "m2"), each time taking the next frame; a bad row parity is
   the host's to find (it does).
   Found on the way: the partial push is left-aligned for MSB-first bits (the host read the
   7-bit byte as right-aligned: a test bug); a frame cut off by a violation leaves its bytes
   in the FIFO with no IRQ, ahead of the next frame's: the host takes the last 7 bytes per IRQ.
   The real-time run (10240-cycle halves) took over 10 minutes: scaled to 256.
   Planted bugs (scratch plant.py over src/protocols.ml, one at a time, 2026-12-07), killed:
   tag: polarity inverted; the next byte late; 9 bits per byte; a 0 not inverted at its
   middle. Decoder: sync on a short interval; an 8-one header; a 0 not restarting the hunt;
   the stop bit not checked; early transitions allowed; no boundary in data; a full push at
   the end; an 8-bit last byte; no IRQ. Survived: the tag's first byte after idle LSB first:
   equivalent for every EM4100 frame (it starts with 0xFF); not chased. *)

open! Base
open! Stdio
open Spex
module H = Harness

let m = 0
let h = 256
let tol = 16
let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))
let bt v k = (v lsr k) land 1

(* ---- the frame from its 40 data bits ---- *)
let frame ?(bad_row = -1) ?(stop = 0) ~ver ~id () =
  let data = List.init 8 ~f:(fun i -> bt ver (7 - i)) @ List.init 32 ~f:(fun i -> bt id (31 - i)) in
  let rows =
    List.init 10 ~f:(fun r ->
      let d = List.sub data ~pos:(4 * r) ~len:4 in
      d @ [ (List.count d ~f:(fun x -> x = 1) % 2) lxor if r = bad_row then 1 else 0 ])
  in
  let cols = List.init 4 ~f:(fun c -> List.count (List.init 10 ~f:(fun r -> List.nth_exn data ((4 * r) + c))) ~f:(fun x -> x = 1) % 2) in
  List.init 9 ~f:(fun _ -> 1) @ List.concat rows @ cols @ [ stop ]
;;

(* parse 64 bits: header, rows, columns, stop *)
let parse bs =
  let a = Array.of_list bs in
  let errs = ref [] in
  if not (List.for_all (List.take bs 9) ~f:(fun x -> x = 1)) then errs := "header" :: !errs;
  let data = ref [] in
  for r = 0 to 9 do
    let d = Array.sub a ~pos:(9 + (5 * r)) ~len:4 |> Array.to_list in
    data := !data @ d;
    if List.count d ~f:(fun x -> x = 1) % 2 <> a.(9 + (5 * r) + 4) then errs := Printf.sprintf "row %d parity" r :: !errs
  done;
  for c = 0 to 3 do
    if List.count (List.init 10 ~f:(fun r -> List.nth_exn !data ((4 * r) + c))) ~f:(fun x -> x = 1) % 2 <> a.(59 + c) then errs := Printf.sprintf "column %d parity" c :: !errs
  done;
  if a.(63) <> 0 then errs := "stop" :: !errs;
  let v = List.fold !data ~init:0 ~f:(fun acc x -> (acc lsl 1) lor x) in
  Printf.sprintf "version %02x id %08x%s" (v lsr 32) (v land 0xFFFFFFFF) (String.concat (List.rev_map !errs ~f:(fun e -> ", bad " ^ e)))
;;

(* Manchester: one level per cycle; [halves] overrides half-bit lengths (index into the halves) *)
let wave ?(halves = []) bs =
  List.concat_mapi (List.concat_map bs ~f:(fun x -> [ x; 1 - x ])) ~f:(fun i v ->
    List.init (Option.value (List.Assoc.find halves ~equal:Int.equal i) ~default:h) ~f:(fun _ -> v))
;;

let low k = List.init k ~f:(fun _ -> 0)

(* decode a stream starting at a bit boundary: each bit from its halves' centres; every
   level change must fall on a half-bit boundary *)
let decode lv =
  let a = Array.of_list lv in
  let n = Array.length a / (2 * h) in
  let off_grid = ref 0 in
  Array.iteri a ~f:(fun i x -> if i > 0 && x <> a.(i - 1) && i % h <> 0 then Int.incr off_grid);
  let bs = List.init n ~f:(fun k -> let c = 2 * k * h in match a.(c + (h / 2)), a.(c + (3 * h / 2)) with 1, 0 -> 1 | 0, 1 -> 0 | _ -> -1) in
  bs, !off_grid
;;

let bytes_of bs = List.init 8 ~f:(fun k -> List.fold (List.sub bs ~pos:(8 * k) ~len:8) ~init:0 ~f:(fun acc x -> (acc lsl 1) lor x))

(* ---- Drive ---- *)

let%expect_test "EM4100 tag (Drive): the frame twice, pushed in time" =
  let t = H.create () in
  H.load t (Protocols.em4100_tag ~m ~h);
  let levels = ref [] in
  t.device <- (fun ~out ~oe -> let lv = H.pullups ~out ~oe in levels := lv :: !levels; lv);
  H.start t ();
  H.cycles t 50;
  let f = frame ~ver:0x3C ~id:0x00A1B2C3 () in
  let push () = List.iter (bytes_of f) ~f:(fun x -> H.set t.i.host.tx_data x; H.pulse t t.i.host.tx_push 1) in
  push ();
  (* the second frame's bytes while the first is still going (the FIFO is 16 deep) *)
  H.cycles t (32 * 2 * h);
  push ();
  H.cycles t (100 * 2 * h);
  let lv = List.rev !levels |> List.map ~f:(fun v -> v land 1) |> List.drop_while ~f:(fun v -> v <> 0) |> List.drop_while ~f:(fun v -> v = 0) in
  let bs, off = decode (List.take lv (128 * 2 * h)) in
  printf "%s\n%s\nchanges off the half-bit grid: %d; after the second frame the line is %s\n" (parse (List.take bs 64)) (parse (List.drop bs 64)) off
    (if List.for_all (List.drop lv (128 * 2 * h)) ~f:(fun v -> v = 0) then "low" else "not low");
  [%expect {|
    version 3c id 00a1b2c3
    version 3c id 00a1b2c3
    changes off the half-bit grid: 0; after the second frame the line is low
    |}]
;;

(* ---- Check ---- *)

let check_run ?(v2 = false) wv =
  let t = H.create () in
  let spec = (if v2 then Protocols.em4100_monitor_v2 else Protocols.em4100_monitor) ~d:m ~h ~tol in
  if v2 then H.load_v2 t spec (Protocols.commit_host) else H.load t spec;
  H.set t.i.host.recover_loc 0;
  H.set t.i.host.rx_wm 31;
  let w = ref wv in
  t.device <- (fun ~out:_ ~oe:_ -> match !w with d :: rest -> w := rest; d | [] -> 0);
  H.start t ~role:Layout.Role.check ();
  let frames = ref [] and log = ref [] in
  let t0 = t.cycle in
  while t.cycle - t0 < List.length wv + 50 do
    if not (H.getb t.o.status.irq) then H.cycle t
    else if not (H.getb t.o.status.vlog_empty) then log := !log @ H.drain_vlog t
    else (frames := !frames @ [ H.drain_rx t ]; H.pulse t t.i.host.irq_ack 1)
  done;
  (* the host's half: invert, 55 bits after the header (the partial byte is left-aligned),
     then the parities *)
  (* a frame cut off by a violation leaves its bytes in the FIFO with no IRQ: per IRQ the
     frame is the last 7 bytes *)
  List.iter !frames ~f:(fun bytes ->
    let n = List.length bytes in
    if n > 7 then printf "  (%d bytes of a cut-off frame dropped)\n" (n - 7);
    match List.drop bytes (n - 7) with
    | [ _; _; _; _; _; _; _ ] as bytes ->
      let bits = List.concat_mapi bytes ~f:(fun i x -> let x = lnot x land 0xFF in if i < 6 then List.init 8 ~f:(fun j -> bt x (7 - j)) else List.init 7 ~f:(fun j -> bt x (7 - j))) in
      printf "frame: %s\n" (parse (List.init 9 ~f:(fun _ -> 1) @ bits))
    | l -> printf "frame: [%s]\n" (hex l));
  let rest = H.drain_rx t in
  if not (List.is_empty rest) then printf "  left in the FIFO: %s\n" (hex rest);
  List.iter (!log @ H.drain_vlog t) ~f:(fun v -> printf "  %s in %s\n" (H.kind_name v.kind) (List.nth_exn spec.locs v.loc).name);
  printf "  monitor drove the pins: %b\n" (H.get t.o.pins_oe <> 0)
;;

let%expect_test "EM4100 decoder (Check): repeated frames, then a bad stop bit, a long half bit, a glitch, a bad row parity" =
  let run = check_run ~v2:false in
  let f = frame ~ver:0x3C ~id:0x00A1B2C3 () in
  let g = frame ~ver:0x01 ~id:0xFFFFFFFF () in
  run (low 1000 @ wave (f @ f @ g @ f) @ low 1000);
  run (low 1000 @ wave (f @ frame ~stop:1 ~ver:0x3C ~id:0x00A1B2C3 () @ f @ f) @ low 1000);
  run (low 1000 @ wave ~halves:[ 128 + 40, 3 * h / 2 ] (f @ f @ f) @ low 1000);
  (* a 5-cycle spike in the middle of the second frame's bit 30's first half *)
  let glitch at l = List.mapi l ~f:(fun i v -> if i >= at && i < at + 5 then 1 - v else v) in
  run (glitch (1000 + ((64 + 30) * 2 * h) + (h / 2)) (low 1000 @ wave (f @ f @ f) @ low 1000));
  run (low 1000 @ wave (f @ frame ~bad_row:3 ~ver:0x3C ~id:0x00A1B2C3 () @ f) @ low 1000);
  [%expect {|
    frame: version 3c id 00a1b2c3
    frame: version 01 id ffffffff
    frame: version 3c id 00a1b2c3
      monitor drove the pins: false
      (7 bytes of a cut-off frame dropped)
    frame: version 3c id 00a1b2c3
      TIMEOUT in stop_bad
      monitor drove the pins: false
      (1 bytes of a cut-off frame dropped)
    frame: version 3c id 00a1b2c3
      TIMEOUT in b1
      monitor drove the pins: false
      (2 bytes of a cut-off frame dropped)
    frame: version 3c id 00a1b2c3
      UNEXPECTED in m2
      monitor drove the pins: false
    frame: version 3c id 00a1b2c3, bad row 3 parity
    frame: version 3c id 00a1b2c3
      monitor drove the pins: false
    |}]
;;

(* v2 (R5; 2026-12-11): no bytes of a cut-off frame. Planted bugs: mutation/mutate.py
   "rework: em4100 ..." *)
let%expect_test "EM4100 decoder v2 (frame commit): the same lines" =
  let run = check_run ~v2:true in
  let f = frame ~ver:0x3C ~id:0x00A1B2C3 () in
  let g = frame ~ver:0x01 ~id:0xFFFFFFFF () in
  run (low 1000 @ wave (f @ f @ g @ f) @ low 1000);
  run (low 1000 @ wave (f @ frame ~stop:1 ~ver:0x3C ~id:0x00A1B2C3 () @ f @ f) @ low 1000);
  run (low 1000 @ wave ~halves:[ 128 + 40, 3 * h / 2 ] (f @ f @ f) @ low 1000);
  let glitch at l = List.mapi l ~f:(fun i v -> if i >= at && i < at + 5 then 1 - v else v) in
  run (glitch (1000 + ((64 + 30) * 2 * h) + (h / 2)) (low 1000 @ wave (f @ f @ f) @ low 1000));
  [%expect {|
    frame: version 3c id 00a1b2c3
    frame: version 01 id ffffffff
    frame: version 3c id 00a1b2c3
      monitor drove the pins: false
    frame: version 3c id 00a1b2c3
      TIMEOUT in stop_bad
      monitor drove the pins: false
    frame: version 3c id 00a1b2c3
      TIMEOUT in b1
      monitor drove the pins: false
    frame: version 3c id 00a1b2c3
      UNEXPECTED in m2
      monitor drove the pins: false
    |}]
;;

let%expect_test "EM4100 spec sizes" =
  List.iter [ Protocols.em4100_tag ~m ~h:10240; Protocols.em4100_monitor ~d:m ~h:10240 ~tol:400; Protocols.em4100_monitor_v2 ~d:m ~h:10240 ~tol:400 ] ~f:(fun (s : Spec.t) ->
    ignore (Spec.compile ~warn:ignore s : _ array);
    printf "%s: %d locations, warnings [%s]\n" s.name (List.length s.locs) (String.concat ~sep:"; " (Spec.warnings s)));
  [%expect {|
    em4100_tag: 7 locations, warnings []
    em4100_monitor: 21 locations, warnings []
    em4100_monitor_v2: 21 locations, warnings []
    |}]
;;
