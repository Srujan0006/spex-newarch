(* DALI (WO-4.2 held-out exercise, 2026-12-07).
   The oracle is written from the DALI physical layer as remembered, not from the specs:
   1200 bit/s bi-phase coding, half bit Te = 416.67 us; idle bus high; each bit is two
   halves, a 1 low then high (a rise in its middle), a 0 high then low; a forward frame
   is a start bit (1), 16 bits MSB first (address byte, data byte), then the stop
   condition, the line high for at least 4 Te (2 bit times); a backward frame is a start
   bit and 8 bits; a receiver accepts half bits of 333-500 us (0.8-1.2 Te) and double
   half bits of 667-1000 us [Memory: IEC 62386-101 bit timing and frame format; not
   re-read]. Time: [te] cycles per Te in the runs (the engine at /8, [u] ticks per Te).
   Measured (2026-12-07): the control device's frames decode at the oracle, every half
   bit exactly 1 Te except the start bit's first half, 6 cycles short (the move out of
   "idle" after the fall; 0.04 % of Te at 40 MHz), and 22 Te of stop condition between
   frames pushed together. The monitor pushes forward frames (2 bytes) and backward frames
   (1 byte, told apart by the stop condition after 8 bits) and raises the IRQ per frame,
   without driving the pin; a half bit of 1.4 Te is UNEXPECTED, a bit without its middle
   a TIMEOUT, a stop condition of 2 Te UNEXPECTED (the frame before it stays in the RX
   FIFO and comes out with the next good one), and the next good frame still arrives.
   Planted bugs (scratch plant.py over src/protocols.ml, one at a time, 2026-12-07), each
   killed: control device: bits inverted; LSB first; no start bit second half; a 2 Te
   stop condition; the second byte not loaded. Monitor: LSB first; no tolerance on
   single halves; double halves accepted from 1.4 Te; the stop condition not checked; no
   backward frames; no IRQ at the end of a frame; the last byte not pushed. *)

open! Base
open! Stdio
open Spex
module H = Harness

let pin = 0
let u = 10 (* ticks per Te at /8 *)
let te = 8 * u
let tol = 2 (* ticks: 0.2 Te *)
let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))
let prescale = Layout.Prescale.div8

(* ---- the oracle ---- *)

(* the line, one level per cycle, for a frame of [bytes]; [halves] overrides the length
   of half bit i (counting from the start bit's first half) in cycles *)
let encode ?(halves = []) bytes =
  let bits = 1 :: List.concat_map bytes ~f:(fun b -> List.init 8 ~f:(fun i -> (b lsr (7 - i)) land 1)) in
  let hs = List.concat_map bits ~f:(fun b -> [ 1 - b; b ]) in
  List.concat_mapi hs ~f:(fun i v ->
    let n = Option.value (List.Assoc.find halves ~equal:Int.equal i) ~default:te in
    List.init n ~f:(fun _ -> v))
;;

let idle n = List.init n ~f:(fun _ -> 1)

(* run-length: (level, cycles) *)
let runs levels =
  List.fold levels ~init:[] ~f:(fun acc v ->
    match acc with
    | (l, n) :: rest when l = v -> (l, n + 1) :: rest
    | _ -> (v, 1) :: acc)
  |> List.rev
;;

(* decode frames: sample each half at its middle from the start bit's fall; a frame ends
   at the first bit whose two halves are both high. Reports the bytes, the shortest and
   longest run inside the frame in Te, and the idle before the next frame. *)
let decode levels =
  let a = Array.of_list levels in
  let n = Array.length a in
  let out = ref [] in
  let rec find i = if i >= n - 1 then None else if a.(i) = 1 && a.(i + 1) = 0 then Some (i + 1) else find (i + 1) in
  let rec go from =
    match find from with
    | None -> ()
    | Some s ->
      let sample k =
        let j = s + (k * te) + (te / 2) in
        if j < n then a.(j) else 1
      in
      let rec bits k acc =
        let h1 = sample (2 * k)
        and h2 = sample ((2 * k) + 1) in
        if h1 = 1 && h2 = 1
        then List.rev acc, k
        else if h1 = h2
        then List.rev (-1 :: acc), k
        else bits (k + 1) (h2 :: acc)
      in
      let bs, k = bits 0 [] in
      let fin = s + (2 * k * te) in
      let body = runs (Array.to_list (Array.sub a ~pos:s ~len:(Int.min (fin - s) (n - s)))) in
      let nb = List.length body in
      let body = List.filter_mapi body ~f:(fun i (l, c) -> if l = 1 && i = nb - 1 then None else Some c) in
      let mn = List.fold body ~init:Int.max_value ~f:Int.min
      and mx = List.fold body ~init:0 ~f:Int.max in
      let next =
        match find fin with
        | Some j -> Printf.sprintf "%.2f Te" (Float.of_int (j - fin) /. Float.of_int te)
        | None -> "-"
      in
      let desc =
        match bs with
        | 1 :: data when List.length data % 8 = 0 && not (List.mem data (-1) ~equal:Int.equal) ->
          let bytes =
            List.chunks_of data ~length:8 |> List.map ~f:(List.fold ~init:0 ~f:(fun a b -> (a lsl 1) lor b))
          in
          Printf.sprintf
            "%s frame [%s]"
            (match List.length bytes with
             | 2 -> "forward"
             | 1 -> "backward"
             | _ -> "odd")
            (hex bytes)
        | _ -> Printf.sprintf "broken frame (%d bits)" (List.length bs)
      in
      out
      := Printf.sprintf
           "%s; runs %.2f..%.2f Te; the next frame starts %s after it"
           desc
           (Float.of_int mn /. Float.of_int te)
           (Float.of_int mx /. Float.of_int te)
           next
         :: !out;
      go (fin + 1)
  in
  go 0;
  List.rev !out
;;

(* ---- Drive ---- *)

let%expect_test "DALI control device (Drive): forward frames" =
  let t = H.create () in
  H.load t (Protocols.dali_tx ~prescale ~pin ~u ());
  let levels = ref [] in
  t.device
  <- (fun ~out ~oe ->
       levels := H.pin_level ~out ~oe pin :: !levels;
       H.pullups ~out ~oe);
  H.start t ();
  H.push_tx t [ 0xFE; 0x80; 0x01; 0x7F ];
  H.cycles t (100 * te);
  H.push_tx t [ 0xA5; 0x00 ];
  H.cycles t (60 * te);
  List.iter (decode (List.rev !levels)) ~f:print_endline;
  (* the low runs that start each frame (the start bit's first half), in cycles *)
  let r = runs (List.rev !levels) in
  printf
    "start bits' first halves: [%s] cycles (Te = %d)\n"
    (String.concat ~sep:" " (List.filter_mapi r ~f:(fun i (l, n) -> if l = 0 && i > 0 && snd (List.nth_exn r (i - 1)) > 4 * te then Some (Int.to_string n) else None)))
    te;
  [%expect {|
    forward frame [fe 80]; runs 0.94..2.00 Te; the next frame starts 22.01 Te after it
    forward frame [01 7f]; runs 0.93..2.00 Te; the next frame starts 22.00 Te after it
    forward frame [a5 00]; runs 0.93..2.00 Te; the next frame starts - after it
    start bits' first halves: [74 74] cycles (Te = 80)
    |}]
;;

(* ---- Check ---- *)

let monitor ?(role = Layout.Role.check) wave =
  let t = H.create () in
  let spec = Protocols.dali_monitor ~prescale ~pin ~u ~tol () in
  t.device <- (fun ~out:_ ~oe:_ -> 0xFF);
  H.load t spec;
  H.set t.i.host.recover_loc 0;
  H.set t.i.host.rx_wm 31;
  let w = ref wave in
  let t0 = t.cycle in
  t.device
  <- (fun ~out:_ ~oe:_ ->
       match !w with
       | d :: rest ->
         w := rest;
         0xFE lor d
       | [] -> 0xFF);
  H.start t ~role ();
  let frames = ref []
  and log = ref [] in
  let total = List.length wave + (10 * te) in
  while t.cycle - t0 < total do
    if not (H.getb t.o.status.irq)
    then H.cycle t
    else if not (H.getb t.o.status.vlog_empty)
    then log := !log @ H.drain_vlog t
    else (
      frames := H.drain_rx t :: !frames;
      H.pulse t t.i.host.irq_ack 1)
  done;
  List.iter (List.rev !frames) ~f:(fun f -> printf "frame [%s]\n" (hex f));
  List.iter (!log @ H.drain_vlog t) ~f:(fun v ->
    printf "  %s at cycle %d in %s\n" (H.kind_name v.kind) (v.ts - t0) (List.nth_exn spec.locs v.loc).name);
  printf "  monitor drove the pin: %b\n" (H.get t.o.pins_oe <> 0)
;;

let%expect_test "DALI monitor (Check): forward and backward frames, then planted faults" =
  let lead = idle (6 * te) in
  monitor
    (lead @ encode [ 0xFE; 0x80 ] @ idle (9 * te) @ encode [ 0xA5 ] @ idle (24 * te) @ encode [ 0x01; 0x00 ] @ idle (8 * te));
  (* timing faults, one per run, each followed by a good frame: a half bit 1.4 Te (bit
     3's second half: half 7); a bit without its middle (bit 5 sent as two high halves);
     a stop condition of 2 Te *)
  monitor (lead @ encode ~halves:[ 7, 14 * te / 10 ] [ 0xFE; 0x80 ] @ idle (24 * te) @ encode [ 0x12; 0x34 ] @ idle (8 * te));
  let missing_middle = List.mapi (encode [ 0xFF; 0xFF ]) ~f:(fun i v -> if i >= 10 * te && i < 12 * te then 1 else v) in
  monitor (lead @ missing_middle @ idle (24 * te) @ encode [ 0x12; 0x34 ] @ idle (8 * te));
  monitor
    (lead @ encode [ 0x55; 0xAA ] @ idle (2 * te) @ encode [ 0x99 ] @ idle (24 * te) @ encode [ 0x12; 0x34 ] @ idle (8 * te));
  [%expect {|
    frame [fe 80]
    frame [a5]
    frame [01 00]
      monitor drove the pin: false
    frame [12 34]
      UNEXPECTED at cycle 1154 in m1
      monitor drove the pin: false
    frame [12 34]
      TIMEOUT at cycle 1385 in m1
      monitor drove the pin: false
    frame [55 aa 12 34]
      UNEXPECTED at cycle 3362 in stop
      monitor drove the pin: false
    |}]
;;

let%expect_test "DALI spec sizes and compiler warnings (40 MHz at /8: Te = 2083 ticks)" =
  List.iter
    [ Protocols.dali_tx ~prescale ~pin ~u:2083 (); Protocols.dali_monitor ~prescale ~pin ~u:2083 ~tol:416 () ]
    ~f:(fun (s : Spec.t) ->
      ignore (Spec.compile ~warn:ignore s : _ array);
      printf "%s: %d locations, warnings [%s]\n" s.name (List.length s.locs) (String.concat ~sep:"; " (Spec.warnings s)));
  [%expect {|
    dali_tx: 11 locations, warnings []
    dali_monitor: 11 locations, warnings []
    |}]
;;
