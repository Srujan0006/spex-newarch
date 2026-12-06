(* Wiegand (Phase 4, WO-4.1).
   The oracle is a Wiegand panel written from the interface description, not from the
   specs: two lines, D0 and D1, idle high (open collector with pull-ups); a 0 is a low
   pulse on D0, a 1 a low pulse on D1, never both; pulse width 20 to 100 us, pulse
   interval 200 us to 20 ms; a frame ends when the pulses stop. The 26-bit format
   (H10301) is an even parity bit over bits 2-13, an 8-bit facility code, a 16-bit card
   number, and an odd parity bit over bits 14-25, MSB first [Memory: SIA AC-01 Wiegand
   reader interface and the HID 26-bit format; not re-read]. Time: 1 cycle per us, the
   engine at /8 (8 us ticks); the frame gap is cut to 5 ms (3 ms at the receiver) to keep
   the runs short.
   Measured (2026-12-06): the reader's 26-bit frames decode at the oracle panel as H10301
   with good parity, and 32-bit frames bit for bit; pulses exactly 48 us, intervals 400
   us, never both lines low, 5.4 ms between frames pushed together (the 5 ms gap, then
   the first interval). The receiver pushes the bench's 26-bit frame as 09 1a 2b and,
   at the frame end, 00 (the last 2 bits left-aligned, by a partial push since R2,
   2026-12-06; before, ac: rx_sr with the bits in its low bits), without driving a pin; a
   10 us pulse, a 150 us interval and D1 falling during a D0 pulse each give one
   UNEXPECTED at the predicted cycle.
   Planted bugs (by hand in src/protocols.ml, one at a time, 2026-12-06), each killed:
   reader: D0 and D1 swapped; the pulse one tick short; LSB first; the last full byte
   loading the next frame's byte; the last remainder bit dropped; no frame gap; the
   interval timed from the pulse's end. Panel: no minimum pulse width; no minimum
   interval; only D0 watched; D1's level shifted in; no push at the frame end; LSB
   first; the byte boundary one bit early. *)

open! Base
open! Stdio
open Spex
module H = Harness

let d0, d1 = 0, 1
let pre = Layout.Prescale.div8
let tick = 8

(* ---- the panel oracle ---- *)
type panel =
  { mutable now : int
  ; mutable prev : int
  ; mutable bits : int list (* newest first *)
  ; mutable frames : string list
  ; mutable widths : int list
  ; mutable intervals : int list
  ; mutable last_fall : int
  ; mutable fell : int
  ; mutable both_low : int
  ; mutable gaps : int list
  }

let create_panel () =
  { now = 0; prev = 3; bits = []; frames = []; widths = []; intervals = []; last_fall = -1; fell = -1; both_low = 0; gaps = [] }
;;

let h10301 bits =
  match bits with
  | [ _ ] | [] -> ""
  | _ when List.length bits <> 26 -> ""
  | _ ->
    let a = Array.of_list bits in
    let ones lo hi = List.count (List.range lo (hi + 1)) ~f:(fun i -> a.(i - 1) = 1) in
    let field lo hi = List.fold (List.range lo (hi + 1)) ~init:0 ~f:(fun acc i -> (acc lsl 1) lor a.(i - 1)) in
    Printf.sprintf
      " = H10301 facility %d card %d, parity %s"
      (field 2 9)
      (field 10 25)
      (if (ones 1 13) % 2 = 0 && (ones 14 26) % 2 = 1 then "good" else "BAD")
;;

let close (p : panel) =
  if not (List.is_empty p.bits)
  then (
    let bits = List.rev p.bits in
    p.frames <- Printf.sprintf "%d bits %s%s" (List.length bits) (String.concat (List.map bits ~f:Int.to_string)) (h10301 bits) :: p.frames;
    p.bits <- [])
;;

let panel_step (p : panel) lines =
  let t = p.now in
  p.now <- t + 1;
  let l = lines land 3 in
  if l = 0 then p.both_low <- p.both_low + 1;
  let fall k = (p.prev lsr k) land 1 = 1 && (l lsr k) land 1 = 0 in
  let rise k = (p.prev lsr k) land 1 = 0 && (l lsr k) land 1 = 1 in
  if fall d0 || fall d1
  then (
    if p.last_fall >= 0
    then (
      let iv = t - p.last_fall in
      if iv > 2000
      then (
        close p;
        p.gaps <- iv :: p.gaps)
      else p.intervals <- iv :: p.intervals);
    p.bits <- (if fall d1 then 1 else 0) :: p.bits;
    p.last_fall <- t;
    p.fell <- t);
  if (rise d0 || rise d1) && p.fell >= 0 then p.widths <- (t - p.fell) :: p.widths;
  p.prev <- l
;;

(* bits MSB first, packed left-aligned into bytes *)
let pack bits =
  let n = (List.length bits + 7) / 8 in
  List.init n ~f:(fun j ->
    List.foldi (List.init 8 ~f:(fun k -> Option.value (List.nth bits ((8 * j) + k)) ~default:0)) ~init:0 ~f:(fun _ acc b -> (acc lsl 1) lor b))
;;

let h10301_bits ~facility ~card =
  let data = List.init 8 ~f:(fun k -> (facility lsr (7 - k)) land 1) @ List.init 16 ~f:(fun k -> (card lsr (15 - k)) land 1) in
  let first = List.take data 12
  and second = List.drop data 12 in
  let pe = List.count first ~f:(fun b -> b = 1) % 2
  and po = 1 - (List.count second ~f:(fun b -> b = 1) % 2) in
  (pe :: data) @ [ po ]
;;

let tx_run ~bits frames =
  let t = H.create () in
  H.load t (Protocols.wiegand_tx ~prescale:pre ~d0 ~d1 ~bits ~pw:(48 / tick) ~pi:(400 / tick) ~frame_gap:(5000 / tick) ());
  H.set t.i.host.open_drain 3;
  let p = create_panel () in
  t.device
  <- (fun ~out ~oe ->
       let lines = H.pullups ~out ~oe in
       panel_step p lines;
       lines);
  H.start t ();
  H.push_tx t (List.concat_map frames ~f:pack);
  H.cycles t (List.length frames * ((bits * 400) + 5000 + 1000));
  close p;
  let mn l = List.fold l ~init:Int.max_value ~f:Int.min
  and mx l = List.fold l ~init:0 ~f:Int.max in
  List.iter (List.rev p.frames) ~f:(printf "frame: %s\n");
  printf
    "pulses %d..%d us, intervals %d..%d us, gaps between frames [%s] us, both lines low %d cycles\n"
    (mn p.widths)
    (mx p.widths)
    (mn p.intervals)
    (mx p.intervals)
    (String.concat ~sep:" " (List.rev_map p.gaps ~f:Int.to_string))
    p.both_low
;;

let%expect_test "Wiegand reader (Drive): two 26-bit H10301 frames pushed together" =
  tx_run ~bits:26 [ h10301_bits ~facility:18 ~card:13398; h10301_bits ~facility:255 ~card:1 ];
  [%expect {|
    frame: 26 bits 00001001000110100010101100 = H10301 facility 18 card 13398, parity good
    frame: 26 bits 01111111100000000000000010 = H10301 facility 255 card 1, parity good
    pulses 48..48 us, intervals 400..400 us, gaps between frames [5400] us, both lines low 0 cycles
    |}]
;;

let%expect_test "Wiegand reader (Drive): a 32-bit frame (a whole number of bytes)" =
  tx_run ~bits:32 [ List.init 32 ~f:(fun k -> (0xC0FFEE11 lsr (31 - k)) land 1); List.init 32 ~f:(fun k -> k % 2) ];
  [%expect {|
    frame: 32 bits 11000000111111111110111000010001
    frame: 32 bits 01010101010101010101010101010101
    pulses 48..48 us, intervals 400..400 us, gaps between frames [5400] us, both lines low 0 cycles
    |}]
;;

(* ---- Check: a reader in the testbench; the engine only watches ---- *)
let wave ?(width = fun _ -> 48) ?(interval = fun _ -> 400) ?(cross = -1) bits =
  (* (d0, d1) per cycle; [cross]: D1 also falls in the middle of that bit's D0 pulse *)
  let idle n = List.init n ~f:(fun _ -> 3) in
  List.concat_mapi bits ~f:(fun k b ->
    let low = if b = 1 then 1 else 2 in
    let w = width k in
    let pulse =
      if k = cross then List.init (w / 2) ~f:(fun _ -> low) @ List.init (w - (w / 2)) ~f:(fun _ -> 0) else List.init w ~f:(fun _ -> low)
    in
    pulse @ idle (interval k - w))
  @ idle 5000
;;

let monitor ?(role = Layout.Role.check) waves =
  let t = H.create () in
  let spec =
    Protocols.wiegand_rx ~prescale:pre ~d0 ~d1 ~pw_min:(24 / tick) ~pw_max:(96 / tick) ~pi_min:(200 / tick) ~end_gap:(3000 / tick) ()
  in
  H.load t spec;
  H.set t.i.host.recover_loc 0;
  H.start t ~role ();
  let w = ref (List.init 1000 ~f:(fun _ -> 3) @ List.concat waves) in
  let t0 = t.cycle in
  t.device
  <- (fun ~out:_ ~oe:_ ->
       match !w with
       | x :: rest ->
         w := rest;
         0xFC lor x
       | [] -> 0xFF);
  H.cycles t (List.length !w + 100);
  printf "RX [%s]\n" (String.concat ~sep:" " (List.map (H.drain_rx t) ~f:(Printf.sprintf "%02x")));
  List.iter (H.drain_vlog t) ~f:(fun v ->
    printf "  %s at line cycle %d in %s\n" (H.kind_name v.kind) (v.ts - t0) (List.nth_exn spec.locs v.loc).name);
  printf "  engine drove the pins: %b\n" (H.get t.o.pins_oe <> 0)
;;

let card = h10301_bits ~facility:18 ~card:13398

let%expect_test "Wiegand panel (Check): a good frame, a 10 us pulse, a 150 us interval, both lines low" =
  printf "frame bytes left-aligned: %s\n" (String.concat ~sep:" " (List.map (pack card) ~f:(Printf.sprintf "%02x")));
  monitor [ wave card ];
  monitor [ wave card; wave ~width:(fun k -> if k = 5 then 10 else 48) card ];
  monitor [ wave card; wave ~interval:(fun k -> if k = 7 then 150 else 400) card ];
  monitor [ wave card; wave ~cross:3 card ];
  (* frame 2 starts at 1000 + 26 * 400 + 5000; bit k's pulse falls at 400 k; + 2 for the
     synchroniser *)
  let f2 = 1000 + (26 * 400) + 5000 in
  printf
    "predicted: the 10 us pulse's rise %d; bit 8's fall 150 us after bit 7's %d; D1's fall in bit 3 %d\n"
    (f2 + (5 * 400) + 10 + 2)
    (f2 + (7 * 400) + 150 + 2)
    (f2 + (3 * 400) + 24 + 2);
  [%expect {|
    frame bytes left-aligned: 09 1a 2b 00
    RX [09 1a 2b 00]
      engine drove the pins: false
    RX [09 1a 2b 00 46 8a c0]
      UNEXPECTED at line cycle 18412 in pl
      engine drove the pins: false
    RX [09 1a 2b 00 09 34 56 00]
      UNEXPECTED at line cycle 19352 in gap
      engine drove the pins: false
    RX [09 1a 2b 00 91 a2 b0]
      UNEXPECTED at line cycle 17626 in pl
      engine drove the pins: false
    predicted: the 10 us pulse's rise 18412; bit 8's fall 150 us after bit 7's 19352; D1's fall in bit 3 17626
    |}]
;;

let%expect_test "Wiegand panel (Drive): the same spec as a panel's receiver" =
  monitor ~role:Layout.Role.drive [ wave card ];
  [%expect {|
    RX [09 1a 2b 00]
      engine drove the pins: false
    |}]
;;

let%expect_test "Wiegand spec sizes and compiler warnings (40 MHz at /64: 1.6 us ticks)" =
  let t us = us * 10 / 16 in
  List.iter
    [ Protocols.wiegand_tx ~prescale:Layout.Prescale.div64 ~d0 ~d1 ~bits:26 ~pw:(t 50) ~pi:(t 2000) ~frame_gap:(t 25000) ()
    ; Protocols.wiegand_tx ~prescale:Layout.Prescale.div64 ~d0 ~d1 ~bits:37 ~pw:(t 50) ~pi:(t 2000) ~frame_gap:(t 25000) ()
    ; Protocols.wiegand_rx ~prescale:Layout.Prescale.div64 ~d0 ~d1 ~pw_min:(t 20) ~pw_max:(t 100) ~pi_min:(t 200) ~end_gap:(t 25000) ()
    ]
    ~f:(fun (s : Spec.t) ->
      ignore (Spec.compile ~warn:ignore s : _ array);
      printf "%s: %d locations, warnings [%s]\n" s.name (List.length s.locs) (String.concat ~sep:"; " (Spec.warnings s)));
  [%expect {|
    wiegand_tx: 12 locations, warnings []
    wiegand_tx: 20 locations, warnings []
    wiegand_rx: 3 locations, warnings []
    |}]
;;
