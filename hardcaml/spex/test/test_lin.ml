(* LIN (Phase 4, WO-4.1).
   The oracle is a LIN node written from the LIN 2.x rules, not from the specs: one
   open-drain wire, dominant low; a frame is a break (a dominant field that receivers
   detect when it lasts at least 11 bit times; commanders send at least 13), a break
   delimiter (recessive, at least 1 bit), the sync byte 0x55, the protected identifier
   (ID bits 0-5, P0 = ID0 ^ ID1 ^ ID2 ^ ID4, P1 = not (ID1 ^ ID3 ^ ID4 ^ ID5)), 1 to 8
   data bytes and a checksum (enhanced: the inverted sum with end-around carry of the
   PID and the data); bytes are 8N1, LSB first; the node resynchronises on each start
   bit and samples at bit centres [Memory: LIN Specification 2.2A, protocol and physical
   layer; ISO 17987; not re-read].
   Measured (2026-12-05): the commander's breaks are 13.00 bits and delimiters 1.00; the
   node decodes a published frame (PID parity and checksum ok) and answers a header,
   and the answer (with its checksum) reaches the RX FIFO. The monitor pushes sync, PID,
   data and checksum without driving a pin, and logs a sync of 0x54 (bit 0 wrong), a
   sync of 0x56 (bits 7..1 wrong), a 10-bit break and a low stop bit as one violation
   each, then picks up the next frame.
   Planted bugs (by hand in src/protocols.ml, one at a time, 2026-12-05), each killed:
   commander: a 12-bit break; no delimiter; not listening for the response. Byte
   receiver: stop bit not checked. Monitor: a 9-bit break accepted; sync bits 7..1 not
   checked; sync bit 0 not checked; data lows not ignored while waiting for a break. *)

open! Base
open! Stdio
open Spex
module H = Harness

let pin = 0
let n = 64 (* cycles per bit in these tests (19.2 kbit/s at 40 MHz would be 2083) *)
let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))

let pid id =
  let b k = (id lsr k) land 1 in
  let p0 = b 0 lxor b 1 lxor b 2 lxor b 4
  and p1 = 1 lxor (b 1 lxor b 3 lxor b 4 lxor b 5) in
  id lor (p0 lsl 6) lor (p1 lsl 7)
;;

let checksum bytes =
  let s = List.fold bytes ~init:0 ~f:(fun s b -> if s + b > 255 then s + b - 255 else s + b) in
  lnot s land 0xFF
;;

(* ---- the node oracle ---- *)
type node =
  { mutable now : int
  ; mutable prev : int
  ; mutable fell : int
  ; mutable samples : int list (* pending sample times of the byte in progress *)
  ; mutable got : int list (* sampled levels of the byte in progress, newest first *)
  ; mutable frame : int list option (* bytes since the break, newest first *)
  ; mutable last_byte_end : int
  ; mutable frames : string list
  ; mutable drive : int list (* the node's own line levels, one per cycle *)
  ; publish : (int * int list) list (* ID -> data the node sends *)
  ; mutable breaks : int list (* break lengths, cycles *)
  ; mutable delims : int list
  ; mutable rose : int
  }

let describe bytes =
  match bytes with
  | sync :: p :: rest ->
    let id = p land 0x3F in
    let data, cks =
      match List.rev rest with
      | c :: d -> List.rev d, Some c
      | [] -> [], None
    in
    Printf.sprintf
      "sync %02x%s, PID %02x (ID %02x, parity %s), data [%s], checksum %s"
      sync
      (if sync = 0x55 then "" else " BAD")
      p
      id
      (if pid id = p then "ok" else "BAD")
      (hex data)
      (match cks with
       | None -> "none"
       | Some c -> Printf.sprintf "%02x %s" c (if c = checksum (p :: data) then "ok" else "BAD"))
  | _ -> Printf.sprintf "short frame [%s]" (hex bytes)
;;

let response_wave data =
  let byte b = (0 :: List.init 8 ~f:(fun k -> (b lsr k) land 1)) @ [ 1; 1 ] in
  List.init (2 * n) ~f:(fun _ -> 1)
  @ List.concat_map data ~f:(fun b -> List.concat_map (byte b) ~f:(fun v -> List.init n ~f:(fun _ -> v)))
;;

let node_step (d : node) lv =
  let t = d.now in
  d.now <- t + 1;
  if d.prev = 1 && lv = 0
  then (
    d.fell <- t;
    if List.is_empty d.samples && Option.is_some d.frame
    then (
      d.samples <- List.init 10 ~f:(fun k -> t + (n / 2) + (k * n));
      d.got <- []));
  if d.prev = 0 && lv = 1
  then (
    let low = t - d.fell in
    if low >= 11 * n
    then (
      Option.iter d.frame ~f:(fun f -> if not (List.is_empty f) then d.frames <- describe (List.rev f) :: d.frames);
      d.breaks <- low :: d.breaks;
      d.rose <- t;
      d.frame <- Some [];
      d.samples <- []));
  if d.prev = 1 && lv = 0 && d.rose >= 0
  then (
    d.delims <- (t - d.rose) :: d.delims;
    d.rose <- -1);
  (match d.samples with
   | s :: rest when s = t ->
     d.got <- lv :: d.got;
     d.samples <- rest;
     if List.is_empty rest
     then (
       match List.rev d.got with
       | [ 0; b0; b1; b2; b3; b4; b5; b6; b7; 1 ] ->
         let b = List.foldi [ b0; b1; b2; b3; b4; b5; b6; b7 ] ~init:0 ~f:(fun k acc x -> acc lor (x lsl k)) in
         d.last_byte_end <- t;
         let f = b :: Option.value_exn d.frame in
         d.frame <- Some f;
         (* the header is complete: answer if the ID is ours *)
         if List.length f = 2
         then (
           match List.Assoc.find d.publish ~equal:Int.equal (b land 0x3F) with
           | Some data when pid (b land 0x3F) = b -> d.drive <- response_wave (data @ [ checksum (b :: data) ])
           | _ -> ())
       | _ -> () (* a framing error: the byte is dropped (a break also lands here) *))
   | _ -> ());
  if Option.is_some d.frame && List.is_empty d.samples && d.last_byte_end > 0 && t - d.last_byte_end = 20 * n
  then (
    Option.iter d.frame ~f:(fun f -> if not (List.is_empty f) then d.frames <- describe (List.rev f) :: d.frames);
    d.frame <- None);
  d.prev <- lv
;;

let create_node publish =
  { now = 0
  ; prev = 1
  ; fell = 0
  ; samples = []
  ; got = []
  ; frame = None
  ; last_byte_end = 0
  ; frames = []
  ; drive = []
  ; publish
  ; breaks = []
  ; delims = []
  ; rose = -1
  }
;;

(* the bus: wired-AND of the engine's open-drain pin and the node *)
let node_device (d : node) ~out ~oe =
  let mine =
    match d.drive with
    | v :: rest ->
      d.drive <- rest;
      v
    | [] -> 1
  in
  let lines = H.pullups ~out ~oe in
  let lv = (lines lsr pin) land 1 land mine in
  node_step d lv;
  lines land lnot 1 lor lv
;;

let commander_run frames ~publish =
  let t = H.create () in
  H.load t (Protocols.lin_commander ~pin ~n ~idle_end:(30 * n));
  H.set t.i.host.open_drain 1;
  H.set t.i.host.recover_loc 0;
  let d = create_node publish in
  t.device <- node_device d;
  H.start t ();
  List.iter frames ~f:(fun bytes ->
    H.push_tx t bytes;
    H.cycles t ((13 + 1 + (10 * (List.length bytes + 10)) + 40) * n);
    printf "commander sent [%s]; RX FIFO [%s]\n" (hex bytes) (hex (H.drain_rx t)));
  H.cycles t (30 * n);
  List.iter (List.rev d.frames) ~f:(printf "  node saw: %s\n");
  printf
    "  breaks %s bits, delimiters %s bits\n"
    (String.concat ~sep:" " (List.rev_map d.breaks ~f:(fun c -> Printf.sprintf "%.2f" (Float.of_int c /. Float.of_int n))))
    (String.concat ~sep:" " (List.rev_map d.delims ~f:(fun c -> Printf.sprintf "%.2f" (Float.of_int c /. Float.of_int n))));
  List.iter (H.drain_vlog t) ~f:(fun v -> printf "  violation %s\n" (H.kind_name v.kind))
;;

let%expect_test "LIN commander (Drive): publish to ID 0x10, then a header the node answers (ID 0x21)" =
  let data = [ 0x01; 0x02; 0x03; 0x04 ] in
  commander_run
    ~publish:[ 0x21, [ 0xAB; 0xCD ] ]
    [ [ 0x55; pid 0x10 ] @ data @ [ checksum (pid 0x10 :: data) ]; [ 0x55; pid 0x21 ] ];
  printf "expected checksum of the answer: %02x\n" (checksum [ pid 0x21; 0xAB; 0xCD ]);
  [%expect {|
    commander sent [55 50 01 02 03 04 a5]; RX FIFO []
    commander sent [55 61]; RX FIFO [ab cd 25]
      node saw: sync 55, PID 50 (ID 10, parity ok), data [01 02 03 04], checksum a5 ok
      node saw: sync 55, PID 61 (ID 21, parity ok), data [ab cd], checksum 25 ok
      breaks 13.00 13.00 bits, delimiters 1.00 1.00 bits
    expected checksum of the answer: 25
    |}]
;;

(* ---- Check: the testbench sends frames (13-bit break, 1-bit delimiter, 1 bit
   between bytes); the engine only watches ---- *)
let frame_wave ?(brk = 13) ?(stop_low = -1) bytes =
  let byte k b = (0 :: List.init 8 ~f:(fun j -> (b lsr j) land 1)) @ [ (if k = stop_low then 0 else 1); 1 ] in
  let bits = List.init brk ~f:(fun _ -> 0) @ [ 1 ] @ List.concat_mapi bytes ~f:byte in
  List.concat_map bits ~f:(fun v -> List.init n ~f:(fun _ -> v)) @ List.init (40 * n) ~f:(fun _ -> 1)
;;

let monitor waves =
  let t = H.create () in
  let spec = Protocols.lin_monitor ~pin ~n ~idle_end:(20 * n) in
  H.load t spec;
  H.set t.i.host.recover_loc 0;
  H.set t.i.host.match_addr (0x55 lsr 1);
  H.start t ~role:Layout.Role.check ();
  let w = ref (List.init (10 * n) ~f:(fun _ -> 1) @ List.concat waves) in
  let t0 = t.cycle in
  t.device
  <- (fun ~out:_ ~oe:_ ->
       match !w with
       | x :: rest ->
         w := rest;
         0xFE lor x
       | [] -> 0xFF);
  H.cycles t (List.length !w + 100);
  printf "RX [%s]\n" (hex (H.drain_rx t));
  List.iter (H.drain_vlog t) ~f:(fun v ->
    printf "  %s at bus cycle %d in %s\n" (H.kind_name v.kind) (v.ts - t0) (List.nth_exn spec.locs v.loc).name);
  printf "  engine drove the pins: %b\n" (H.get t.o.pins_oe <> 0)
;;

let%expect_test "LIN monitor (Check): good frames, two bad sync bytes, a 10-bit break, a framing error" =
  (* sync 0x54 has the right bits 7..1 (match_addr) and a wrong bit 0: TIMEOUT in s_ok;
     0x56 has wrong bits 7..1: TIMEOUT in s_stop. Both checks run after the stop bit's
     centre: s_stop's first EVAL is 6 cycles later (its fetch), s_ok's bound (5 cycles
     after its own fetch) passes 13 cycles later *)
  let f1 = [ 0x55; pid 0x10; 0x01; 0x02; checksum [ pid 0x10; 0x01; 0x02 ] ]
  and f2 = [ 0x55; pid 0x21; 0xAB; checksum [ pid 0x21; 0xAB ] ] in
  monitor [ frame_wave f1; frame_wave f2 ];
  monitor [ frame_wave f1; frame_wave (0x54 :: List.tl_exn f2) ];
  monitor [ frame_wave f1; frame_wave (0x56 :: List.tl_exn f2) ];
  monitor [ frame_wave f1; frame_wave ~brk:10 f2; frame_wave f2 ];
  monitor [ frame_wave ~stop_low:2 f1; frame_wave f2 ];
  let f1_len = List.length (frame_wave f1) in
  let s2 = (10 * n) + f1_len in
  printf
    "predicted (+2 synchroniser): sync stop centre %d, 10-bit break's rise %d, byte 2's stop centre %d\n"
    (s2 + (14 * n) + (9 * n) + (n / 2) + 2)
    (s2 + (10 * n) + 2)
    ((10 * n) + (14 * n) + (2 * 11 * n) + (9 * n) + (n / 2) + 2);
  [%expect {|
    RX [55 50 01 02 ac 55 61 ab f2]
      engine drove the pins: false
    RX [55 50 01 02 ac]
      TIMEOUT at bus cycle 9135 in s_ok
      engine drove the pins: false
    RX [55 50 01 02 ac]
      TIMEOUT at bus cycle 9128 in s_stop
      engine drove the pins: false
    RX [55 50 01 02 ac 55 61 ab f2]
      UNEXPECTED at bus cycle 8258 in brk
      engine drove the pins: false
    RX [55 50 55 61 ab f2]
      TIMEOUT at bus cycle 3555 in b_data
      engine drove the pins: false
    predicted (+2 synchroniser): sync stop centre 9122, 10-bit break's rise 8258, byte 2's stop centre 3554
    |}]
;;

let%expect_test "LIN spec sizes and compiler warnings" =
  List.iter
    [ Protocols.lin_commander ~pin ~n ~idle_end:(30 * n); Protocols.lin_monitor ~pin ~n ~idle_end:(20 * n) ]
    ~f:(fun (s : Spec.t) ->
      printf "%s: %d locations, warnings [%s]\n" s.name (List.length s.locs) (String.concat ~sep:"; " (Spec.warnings s)));
  [%expect {|
    lin_commander: 8 locations, warnings []
    lin_monitor: 10 locations, warnings []
    |}]
;;
