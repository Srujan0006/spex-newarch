(** nes_gamepad, pick 1 of the draw (plans.txt): a console reads a standard pad, the eight inputs of a CD4021. Sources: Texas Instruments CD4021B-Q1 at 5 V
    and nesdev.org, as in plans.txt. The pad model and the oracle below are written from those, not from the specs. All of it is simulation. *)

open! Base
open! Stdio
open Spex
open Spec
open Layout
open Dkit

let latch = 0
and clk = 1
and data = 2

(** The console. A byte from the host (any value) starts one read; the 8 levels go to the host, button A in bit 7, 0 = pressed. Times in cycles. *)
let console ~n_latch ~n_pre ~n_low ~n_high =
  let at n = always |> at (n - 1) in
  let sample = nop |> set clk true |> rx ~pin:data Rx_op.shift_msb |> cnt Cnt_op.dec |> reset 0 in
  { name = "nes_console"
  ; locs =
      [ loc "idle" ~accepting:true ~entry:(nop |> set latch false |> set clk true)
          [ edge ~goto:"latch" (always |> not_flag Flag.tx_empty) (nop |> set latch true |> tx Tx_op.load |> cnt Cnt_op.load8 |> reset 0) ]
      ; loc "latch" [ edge ~goto:"first" (at n_latch) (nop |> set latch false |> reset 0) ]
      ; loc "first" [ edge ~goto:"low" (at n_pre) (nop |> set clk false |> reset 0) ]
      ; loc "low" [ edge ~goto:"high" (at n_low) sample ]
      ; loc "high"
          [ edge ~goto:"idle" (at n_high |> flag Flag.cnt_zero) (nop |> rx Rx_op.push)
          ; edge ~goto:"low" (at n_high) (nop |> set clk false |> reset 0)
          ]
      ]
  }
;;

(** The monitor. It starts and restarts at a latch pulse; each location's name says what it waits for. The byte as above. *)
let monitor =
  let watch = bit latch lor bit clk and policy = Policy.recover in
  let start = edge ~goto:"latch_high" (always |> rises latch) (nop |> reset 0) in
  let sample = nop |> rx ~pin:data Rx_op.shift_msb |> cnt Cnt_op.dec |> reset 0 in
  { name = "nes_monitor"
  ; locs =
      [ loc "find_latch" ~accepting:true [ start ]
      ; loc "latch_high" ~watch ~policy [ edge ~goto:"before_clock" (always |> falls latch |> at_least 160) (nop |> cnt Cnt_op.load7 |> reset 0) ]
      ; loc "before_clock" ~watch ~policy [ edge ~goto:"clock_low" (always |> falls clk |> at_least 280) (nop |> reset 0) ]
      ; loc "clock_low" ~watch ~policy
          [ edge ~goto:"report" (always |> rises clk |> at_least 180 |> flag Flag.cnt_zero) sample; edge ~goto:"clock_high" (always |> rises clk |> at_least 180) sample ]
      ; loc "clock_high" ~watch ~policy [ edge ~goto:"clock_low" (always |> falls clk |> at_least 180) (nop |> reset 0) ]
      ; loc "report" ~watch ~policy [ edge ~goto:"done" always (nop |> rx Rx_op.push) ]
      ; loc "done" ~accepting:true ~watch ~policy [ start ]
      ]
  }
;;

(* ---- the pad: a CD4021 and the limits of its data sheet ---- *)

type pad =
  { mutable now : int
  ; mutable sr : int
  ; mutable q : (int * int) list (** outputs on their way: time, level *)
  ; mutable out : int
  ; mutable prev : int
  ; mutable t_latch : int
  ; mutable t_clk : int
  ; mutable clocks : int
  ; mutable reads : int list (** clock pulses of each read *)
  ; mutable broken : string list
  }

(** [buttons]: levels at the parallel inputs for each read, A in bit 7. [delay]: clock to output, at most 320 ns at 5 V. The board has a pull-down on the latch
    line: the chip's pins float until the spec starts. *)
let pad ~buttons ~delay =
  let s = { now = 0; sr = 0xFF; q = []; out = 1; prev = bit clk; t_latch = -10_000; t_clk = -10_000; clocks = 0; reads = []; broken = [] } in
  let rule name got least = if got < least then s.broken <- Printf.sprintf "%s %d ns" name got :: s.broken in
  let buttons = ref buttons in
  let device ~out ~oe =
    let p = H.pullups ~out ~oe land lnot (bit latch land lnot oe) in
    s.now <- s.now + cycle;
    let rise x = p land bit x <> 0 && s.prev land bit x = 0 and fall x = p land bit x = 0 && s.prev land bit x <> 0 in
    let old = s.sr in
    if rise latch
    then (
      if s.clocks > 0 then (s.reads <- s.clocks :: s.reads; buttons := List.tl_exn !buttons);
      s.clocks <- 0;
      s.t_latch <- s.now);
    if fall latch then (rule "latch pulse" (s.now - s.t_latch) 160; s.t_latch <- s.now);
    if p land bit latch <> 0 then s.sr <- List.hd_exn !buttons;
    if fall clk then (rule "clock high" (s.now - s.t_clk) 180; s.t_clk <- s.now);
    if rise clk
    then (
      if s.clocks = 0 then rule "latch to clock" (s.now - s.t_latch) 280;
      rule "clock low" (s.now - s.t_clk) 180;
      s.t_clk <- s.now;
      s.clocks <- s.clocks + 1;
      if p land bit latch = 0 then s.sr <- (s.sr lsl 1) land 0xFF);
    if s.sr <> old || p land bit latch <> 0 then s.q <- s.q @ [ s.now + delay, s.sr lsr 7 ];
    (match s.q with (t, v) :: rest when t <= s.now -> s.out <- v; s.q <- rest | _ -> ());
    s.prev <- p;
    p land lnot (bit data) lor (s.out lsl data)
  in
  s, device
;;

let settings () = [ "fast", Fast.load (console ~n_latch:8 ~n_pre:12 ~n_low:8 ~n_high:8); "base", Fast.load (console ~n_latch:40 ~n_pre:40 ~n_low:20 ~n_high:20); "slow", Fast.load (console ~n_latch:480 ~n_pre:240 ~n_low:240 ~n_high:240) ]

let run ?(delay = 320) ?(cycles = 5000) spec buttons =
  let s, device = pad ~buttons ~delay in
  let r = drive spec ~device ~tx:(List.map buttons ~f:(fun _ -> 1, false)) ~cycles in
  if s.clocks > 0 then s.reads <- s.clocks :: s.reads;
  r, s
;;

let%expect_test "Drive: three settings, every button alone, none, all and a mix, at both ends of the output delay" =
  let all = 0xFF :: 0x00 :: 0x5A :: List.init 8 ~f:(fun k -> 0xFF lxor (1 lsl k)) in
  List.iter (settings ()) ~f:(fun (name, spec) ->
    let cycles = if String.equal name "slow" then 55_000 else 6000 in
    List.iter [ 25; 320 ] ~f:(fun delay ->
      let { rx; log; _ }, s = run ~delay ~cycles spec all in
      if not (List.equal Int.equal rx all && List.equal Int.equal s.reads (List.map all ~f:(fun _ -> 8)) && List.is_empty s.broken && List.is_empty log)
      then raise_s [%message "FAILED" name (delay : int) (rx : int list) (s.reads : int list) (s.broken : string list)]);
    printf "drive %s: right\n" name);
  [%expect {|
    drive fast: right
    drive base: right
    drive slow: right
    |}]
;;

let%expect_test "the oracle notices wrong consoles" =
  let try_ name spec =
    let _, s = run (Fast.load spec) [ 0x5A; 0x5A ] in
    printf "%s: %s\n" name (Option.value (List.last s.broken) ~default:(String.concat ~sep:" " (List.map s.reads ~f:Int.to_string)))
  in
  try_ "clock low 100 ns" (console ~n_latch:40 ~n_pre:40 ~n_low:4 ~n_high:20);
  try_ "latch 125 ns" (console ~n_latch:5 ~n_pre:40 ~n_low:20 ~n_high:20);
  try_ "first clock too early" (console ~n_latch:40 ~n_pre:4 ~n_low:5 ~n_high:20);
  try_ "7 clocks" (Hr3.action (console ~n_latch:40 ~n_pre:40 ~n_low:20 ~n_high:20) "idle" 0 (cnt Cnt_op.load7));
  [%expect {|
    clock low 100 ns: clock low 100 ns
    latch 125 ns: latch pulse 125 ns
    first clock too early: latch to clock 225 ns
    7 clocks: 7 7
    |}]
;;

let%expect_test "Drive, read by sigrok" =
  in_temp (fun dir ->
    List.iter (settings ()) ~f:(fun (name, spec) ->
      let r, _ = run ~cycles:12_000 spec [ 0x6E; 0xFF ] in
      let lines = sigrok ~dir r.levels ~names:[ "latch"; "clk"; "data" ] ~decoder:"spi:clk=clk:miso=data:cs=latch:cpol=1:cpha=1,nes_gamepad" ~filter:"nes_gamepad" name in
      printf "%s: %s\n" name (String.concat ~sep:" | " lines)));
  [%expect {|
    fast: A + Start + East | No button is pressed
    base: A + Start + East | No button is pressed
    slow: A + Start + East | No button is pressed
    |}]
;;

(* ---- Check ---- *)

(** One read as a wave. The data line follows the pad: a new level [delay] after the latch rises and after each rising clock. *)
let read ?(n = 8) ?(latch_ns = 1000) ?(pre = 1000) ?(low = fun _ -> 500) ?(high = 500) ?(delay = 100) buttons =
  let d k = ((if k > 7 then 0 else buttons lsr (7 - k)) land 1) lsl data in
  let c = bit clk in
  let part pins k ns = if k = 0 then [ pins lor d k, ns ] else [ pins lor d (k - 1), delay; pins lor d k, ns - delay ] in
  [ c lor bit latch lor d 8, min 50 (latch_ns / 2); c lor bit latch lor d 0, latch_ns - min 50 (latch_ns / 2); c lor d 0, pre ]
  @ List.concat (List.init n ~f:(fun k -> (d k, low k) :: part c (k + 1) (if k = n - 1 then high + 1000 else high)))
;;

let start : wave = [ bit clk, 2000 ]
let fast b = read ~latch_ns:200 ~pre:300 ~low:(fun _ -> 200) ~high:200 b
let slow b = read ~latch_ns:12_000 ~pre:6000 ~low:(fun _ -> 6000) ~high:6000 b

let%expect_test "Check: correct traffic" =
  let monitor = Fast.load monitor in
  let all = [ 0xFF; 0x00; 0x5A; 0x7F; 0xFE ] in
  List.iter [ "fast", fast; "base", (fun b -> read b); "slow", slow ] ~f:(fun (name, f) -> silent name monitor (start @ List.concat_map all ~f) ~rx:all);
  [%expect {|
    silent: fast (5 phases)
    silent: base (5 phases)
    silent: slow (5 phases)
    |}]
;;

let%expect_test "Check: the three faults of plans.txt" =
  let first = start @ read 0x5A in
  let base = first @ read 0xA5 @ read 0x3C in
  let t0 = length first in
  let fault = faults (Fast.load monitor) ~base in
  (* the third clock pulse of the second read: 2 x 1000 ns, two pulses of 1000 ns, 100 ns low *)
  fault "1. one clock low pulse of 100 ns" ~faulty:(first @ read ~low:(fun k -> if k = 2 then 100 else 500) 0xA5 @ read 0x3C) ~at:(t0 + 2000 + 2000 + 100) ~want:("UNEXPECTED", "clock_low") ();
  let seven = first @ read ~n:7 0xA5 in
  fault "2. 7 clock pulses before the next latch pulse" ~faulty:(seven @ read 0x3C) ~at:(length seven) ~want:("UNEXPECTED", "clock_high") ~pins:(fun p -> p land bit latch <> 0) ();
  fault "3. a latch pulse of 75 ns" ~faulty:(first @ read ~latch_ns:75 0xA5 @ read 0x3C) ~at:(t0 + 75) ~want:("UNEXPECTED", "latch_high") ();
  [%expect {|
    traffic without a fault: nothing logged
    fault: 1. one clock low pulse of 100 ns                           caught at 5 of 5 phases: UNEXPECTED in clock_low
    fault: 2. 7 clock pulses before the next latch pulse              caught at 5 of 5 phases: UNEXPECTED in clock_high
    fault: 3. a latch pulse of 75 ns                                  caught at 5 of 5 phases: UNEXPECTED in latch_high
    |}]
;;
