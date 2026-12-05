(* PS/2, device to host (Phase 4, WO-4.1).
   The oracles are written from the PS/2 interface rules, not from the specs: both lines
   open-drain and pulled up; the device generates the clock at 10 to 16.7 kHz (half
   periods 30 to 50 us); a frame is a start bit (0), 8 data bits LSB first, an odd
   parity bit and a stop bit (1); the data line changes while the clock is high and the
   host samples it on the clock's fall; the host inhibits the device by holding the
   clock low [Memory: IBM PS/2 Hardware Interface Technical Reference, keyboard and
   auxiliary device interface; not re-read]. Time unit: [u] cycles per microsecond.
   Measured (2026-12-05): the device's frames decode at the oracle host with half periods
   of exactly 40 us and data stable 40 us before and after each fall; with the clock
   inhibited for 300 us the first fall comes 80 us after release (40 us of idle bus,
   then the start bit's half period). The monitor decodes the bench device's frames
   without driving a pin, and logs a parity error, a low stop bit and a fall 10 us
   early as one UNEXPECTED each at the predicted cycle; it resumes at the next frame.
   Planted bugs (by hand in src/protocols.ml, one at a time, 2026-12-05), each killed:
   device: parity values swapped; a one not flipping the parity location; the clock's
   high phase one cycle short; the idle time not restarting while the host inhibits;
   no stop bit. Monitor: even parity accepted; stop bit not checked; no lower bound on
   the clock period; MSB-first sampling; a start accepted without the idle gap. *)

open! Base
open! Stdio
open Spex
module H = Harness

let clk, data = 0, 1
let u = 4
let us n = n * u
let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))
let odd_parity b = 1 - (Int.popcount b land 1)

(* ---- the host oracle: decodes frames on the clock's falls and measures timing ---- *)
type host =
  { mutable now : int
  ; mutable prev_clk : int
  ; mutable prev_data : int
  ; mutable bits : int list (* sampled bits of the frame in progress, newest first *)
  ; mutable frames : string list
  ; mutable halves : int list (* clock half periods inside frames *)
  ; mutable last_clk_edge : int
  ; mutable last_data_change : int
  ; mutable setup_min : int (* data stable before a fall *)
  ; mutable hold_min : int (* data stable after a fall *)
  ; mutable last_fall : int
  ; mutable inhibit_until : int (* the host holds the clock low until this cycle *)
  ; mutable first_fall : int
  }

let create_host () =
  { now = 0
  ; prev_clk = 1
  ; prev_data = 1
  ; bits = []
  ; frames = []
  ; halves = []
  ; last_clk_edge = -1
  ; last_data_change = 0
  ; setup_min = Int.max_value
  ; hold_min = Int.max_value
  ; last_fall = -1
  ; inhibit_until = 0
  ; first_fall = -1
  }
;;

let decode bits =
  match bits with
  | [ s; d0; d1; d2; d3; d4; d5; d6; d7; p; st ] ->
    let b = List.foldi [ d0; d1; d2; d3; d4; d5; d6; d7 ] ~init:0 ~f:(fun k acc x -> acc lor (x lsl k)) in
    Printf.sprintf
      "%02x%s%s%s"
      b
      (if s = 0 then "" else " START BAD")
      (if p = odd_parity b then "" else " PARITY BAD")
      (if st = 1 then "" else " STOP BAD")
  | _ -> "?"
;;

(* the host side of the bus: holds the clock low while inhibiting, otherwise only
   listens. [lines] are the levels with the device's drive applied *)
let host_step (h : host) lines =
  let t = h.now in
  h.now <- t + 1;
  let c = (lines lsr clk) land 1
  and d = (lines lsr data) land 1 in
  if t < h.inhibit_until
  then (
    (* the host's own inhibit: nothing to decode *)
    h.bits <- [];
    h.last_clk_edge <- -1;
    h.last_data_change <- t)
  else if d <> h.prev_data
  then (
    if h.last_fall >= 0 then h.hold_min <- Int.min h.hold_min (t - h.last_fall);
    h.last_data_change <- t);
  if c <> h.prev_clk && t >= h.inhibit_until
  then (
    if h.last_clk_edge >= 0 && not (List.is_empty h.bits) then h.halves <- (t - h.last_clk_edge) :: h.halves;
    h.last_clk_edge <- t);
  if h.prev_clk = 1 && c = 0 && t >= h.inhibit_until
  then (
    if h.first_fall < 0 then h.first_fall <- t;
    h.setup_min <- Int.min h.setup_min (t - h.last_data_change);
    h.last_fall <- t;
    h.bits <- d :: h.bits;
    if List.length h.bits = 11
    then (
      h.frames <- decode (List.rev h.bits) :: h.frames;
      h.bits <- []));
  h.prev_clk <- c;
  h.prev_data <- d
;;

let host_lines (h : host) ~out ~oe =
  let lines = H.pullups ~out ~oe in
  let lines = if h.now < h.inhibit_until then lines land lnot (1 lsl clk) else lines in
  host_step h lines;
  lines
;;

let device_run ?(inhibit = 0) bytes =
  let t = H.create () in
  H.load t (Protocols.ps2_device ~clk ~data ~h:(us 40));
  H.set t.i.host.open_drain ((1 lsl clk) lor (1 lsl data));
  let h = create_host () in
  h.inhibit_until <- inhibit;
  t.device <- host_lines h;
  H.start t ();
  H.push_tx t bytes;
  H.cycles t ((List.length bytes * 11 * 2 * us 40) + inhibit + us 2000);
  let mn l = List.fold l ~init:Int.max_value ~f:Int.min
  and mx l = List.fold l ~init:0 ~f:Int.max in
  printf "host got: %s\n" (String.concat ~sep:", " (List.rev h.frames));
  printf
    "clock half periods %d..%d us; data stable >= %d us before and %d us after each fall\n"
    (mn h.halves / u)
    (mx h.halves / u)
    (h.setup_min / u)
    (h.hold_min / u);
  if inhibit > 0 then printf "first clock fall %d us after the host released the clock\n" ((h.first_fall - inhibit) / u)
;;

let%expect_test "PS/2 device (Drive): three bytes to an oracle host" =
  device_run [ 0x1C; 0xF0; 0x00 ];
  [%expect {|
    host got: 1c, f0, 00
    clock half periods 40..40 us; data stable >= 40 us before and 40 us after each fall
    |}]
;;

let%expect_test "PS/2 device (Drive): waits while the host inhibits (clock held low 300 us)" =
  device_run ~inhibit:(us 300) [ 0x5A ];
  [%expect {|
    host got: 5a
    clock half periods 40..40 us; data stable >= 40 us before and 40 us after each fall
    first clock fall 80 us after the host released the clock
    |}]
;;

(* ---- Check: a device in the testbench sends frames (data changes in the middle of
   the clock-high phase); the engine only watches ---- *)

(* one frame as (clock, data) per cycle: each bit is h/2 high with the old data, h/2
   high with the new, then h low *)
let frame ?(h = us 40) ?(parity_flip = false) ?(stop = 1) ?(short = -1) b =
  let p = odd_parity b lxor if parity_flip then 1 else 0 in
  let bits = (0 :: List.init 8 ~f:(fun k -> (b lsr k) land 1)) @ [ p; stop ] in
  let prev = ref 1 in
  List.concat_mapi bits ~f:(fun k bit ->
    let low = if k = short then h / 4 else h in
    let w =
      List.init (h / 2) ~f:(fun _ -> 1, !prev)
      @ List.init (h / 2) ~f:(fun _ -> 1, bit)
      @ List.init low ~f:(fun _ -> 0, bit)
    in
    prev := bit;
    w)
  @ List.init h ~f:(fun _ -> 1, 1)
;;

let monitor ?(role = Layout.Role.check) frames =
  let t = H.create () in
  let spec = Protocols.ps2_monitor ~clk ~data ~pmin:(us 60) ~pmax:(us 100) in
  H.load t spec;
  H.set t.i.host.recover_loc 0;
  H.start t ~role ();
  let idle = List.init (us 200) ~f:(fun _ -> 1, 1) in
  let wave = ref (idle @ List.concat_map frames ~f:(fun f -> f @ idle)) in
  let t0 = t.cycle in
  t.device
  <- (fun ~out:_ ~oe:_ ->
       match !wave with
       | (c, d) :: rest ->
         wave := rest;
         (c lsl clk) lor (d lsl data) lor 0xFC
       | [] -> 0xFF);
  H.cycles t (List.length !wave + 100);
  printf "RX [%s]\n" (hex (H.drain_rx t));
  List.iter (H.drain_vlog t) ~f:(fun v ->
    printf "  %s at bus cycle %d in %s\n" (H.kind_name v.kind) (v.ts - t0) (List.nth_exn spec.locs v.loc).name);
  printf "  engine drove the pins: %b\n" (H.get t.o.pins_oe <> 0)
;;

let%expect_test "PS/2 monitor (Check): good frames, a parity error, a low stop bit, a fast clock" =
  monitor [ frame 0x1C; frame 0xF0; frame 0x1C ];
  monitor [ frame 0x1C; frame ~parity_flip:true 0x32; frame 0x21 ];
  monitor [ frame 0x1C; frame ~stop:0 0x32; frame 0x21 ];
  monitor [ frame 0x1C; frame ~short:4 0x32; frame 0x21 ];
  (* the second frame starts after 200 us idle, the first frame (11 bits of 2 h) and
     200 us idle; bit k's fall is h after its start; + 2 for the synchroniser *)
  let h = us 40 in
  let f2 = us 200 + (11 * 2 * h) + h + us 200 in
  let fall k = f2 + (k * 2 * h) + h + 2 in
  printf
    "predicted: parity fall %d, stop fall %d, bit 5's fall after a %d-cycle low %d\n"
    (fall 9)
    (fall 10)
    (h / 4)
    (fall 5 - h + (h / 4));
  [%expect {|
    RX [1c f0 1c]
      engine drove the pins: false
    RX [1c 21]
      UNEXPECTED at bus cycle 8322 in bits_o
      engine drove the pins: false
    RX [1c 21]
      UNEXPECTED at bus cycle 8642 in stop
      engine drove the pins: false
    RX [1c 21]
      UNEXPECTED at bus cycle 6922 in bits_o
      engine drove the pins: false
    predicted: parity fall 8322, stop fall 8642, bit 5's fall after a 40-cycle low 6922
    |}]
;;

let%expect_test "PS/2 host receiver (Drive): the monitor spec as a listening host" =
  monitor ~role:Layout.Role.drive [ frame 0x1C; frame ~parity_flip:true 0x32; frame 0x21 ];
  [%expect {|
    RX [1c 21]
      UNEXPECTED at bus cycle 8322 in bits_o
      engine drove the pins: false
    |}]
;;

let%expect_test "PS/2 spec sizes and compiler warnings" =
  List.iter
    [ Protocols.ps2_device ~clk ~data ~h:(us 40); Protocols.ps2_monitor ~clk ~data ~pmin:(us 60) ~pmax:(us 100) ]
    ~f:(fun (s : Spec.t) ->
      printf "%s: %d locations, warnings [%s]\n" s.name (List.length s.locs) (String.concat ~sep:"; " (Spec.warnings s)));
  [%expect {|
    ps2_device: 6 locations, warnings []
    ps2_monitor: 4 locations, warnings []
    |}]
;;
