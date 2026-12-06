(* Change ages (R1, R1b; ENGINE.md, Pending RTL changes, 2026-12-06).
   A pin change seen during a FETCH is judged against the clock as it was when the change
   was seen: the age subtracted is counted in prescaler ticks (R1), and a clock that the
   edge resets reads that tick age, so it counts from the change (R1b). Coverage records
   the clock value each taken edge was judged with, so the tests read it directly.
   The spec raises pin 1 when it moves to the location that waits; the bench answers on
   pin 0 [k] cycles after it sees pin 1, sweeping [k] so the change lands before, inside
   and after that location's 5-cycle FETCH.
   Measured (2026-12-06): at /8 the fall is judged at the clock it was seen at (10 for
   k <= 4, 11 once the clock has ticked), in a bounded window and an [after] window
   alike; at /1 the rise reads 29 for every k; after an entry reset a window from 0 takes
   a change seen before the reset (judged at 0). Before R1 / R1b (the same test on the
   previous model and RTL): falls at k = 0..2 were judged below 10 and not taken, and the
   rise read 26, 27, 28 for k = 0, 1, 2. *)

open! Base
open! Stdio
open Spex
open Spec
module H = Harness

let data, mark = 0, 1

(* run [spec]; the bench drops pin 0 [k] cycles after pin 1 rises, and raises it again
   [back] cycles later; returns coverage (count, min, max) of each location's edge 0 *)
let run ?(back = 30) spec ~k =
  let t = H.create () in
  H.load t spec;
  H.clear_coverage t;
  H.set t.i.host.cover_en 1;
  let seen = ref (-1) and now = ref 0 and low = ref false in
  t.device
  <- (fun ~out ~oe ->
       let m = H.pin_level ~out ~oe mark in
       (* a restart releases the pins (pin 1 reads high through its pull-up): the
          marker is pin 1 rising after the spec has driven it low *)
       if m = 0 then low := true;
       if m = 1 && !low && !seen < 0 then seen := !now;
       let d = if !seen >= 0 && !now >= !seen + k && !now < !seen + k + back then 0 else 1 in
       Int.incr now;
       0xFC lor d lor (m lsl mark));
  H.start t ();
  H.cycles t 400;
  H.pulse t t.i.host.stop 1;
  H.cycles t 4;
  List.mapi spec.locs ~f:(fun loc _ -> H.coverage t ~loc ~e:0)
;;

let sweep label spec ~report =
  printf "%s\n" label;
  List.iter [ 0; 1; 2; 3; 4; 5; 6; 8; 10 ] ~f:(fun k -> printf "  k=%2d: %s\n" k (report (run spec ~k)))
;;

let judged ~loc covs =
  match List.nth_exn covs loc with
  | 0, _, _ -> "not taken"
  | n, mn, mx -> if mn = mx then Printf.sprintf "judged at %d (%d)" mn n else Printf.sprintf "judged at %d..%d" mn mx
;;

(* R1: at /8 the move to "b" fires when clock 0 reaches 10 (on a tick); a fall seen in
   b's FETCH, before the next tick, happened at clock 10 and must be judged at 10 *)
let r1 ~lo =
  { name = "r1"
  ; locs =
      [ loc "a" ~prescale:Layout.Prescale.div8 ~entry:(nop |> reset 0 |> set mark false)
          [ edge ~goto:"b" (always |> at 10) (nop |> set mark true) ]
      ; loc "b" ~prescale:Layout.Prescale.div8 [ edge ~goto:"c" (always |> falls data |> window lo 12) nop ]
      ; loc "c" ~accepting:true []
      ]
  }
;;

let r1_after =
  { (r1 ~lo:10) with
    locs =
      List.mapi (r1 ~lo:10).locs ~f:(fun i l ->
        if i = 1 then { l with edges = [ edge ~goto:"c" (always |> falls data |> after 10) nop ] } else l)
  }
;;

let%expect_test "R1: a change seen during FETCH at /8 is judged at the clock it was seen at" =
  sweep "window [10, 12]" (r1 ~lo:10) ~report:(judged ~loc:1);
  sweep "after 10 (hi = 0xFFFF)" r1_after ~report:(judged ~loc:1);
  [%expect {|
    window [10, 12]
      k= 0: judged at 10 (1)
      k= 1: judged at 10 (1)
      k= 2: judged at 10 (1)
      k= 3: judged at 10 (1)
      k= 4: judged at 10 (1)
      k= 5: judged at 11 (1)
      k= 6: judged at 11 (1)
      k= 8: judged at 11 (1)
      k=10: judged at 11 (1)
    after 10 (hi = 0xFFFF)
      k= 0: judged at 10 (1)
      k= 1: judged at 10 (1)
      k= 2: judged at 10 (1)
      k= 3: judged at 10 (1)
      k= 4: judged at 10 (1)
      k= 5: judged at 11 (1)
      k= 6: judged at 11 (1)
      k= 8: judged at 11 (1)
      k=10: judged at 11 (1)
    |}]
;;

(* R1b: at /1 the fall resets clock 0 on its way into "c"; the rise comes [back] = 30
   cycles after the fall, so "c" must judge it at 29 whether the fall was seen in b's
   FETCH (and fired late) or in its EVAL *)
let r1b =
  { name = "r1b"
  ; locs =
      [ loc "a" ~entry:(nop |> reset 0 |> set mark false) [ edge ~goto:"b" (always |> at 20) (nop |> set mark true) ]
      ; loc "b" [ edge ~goto:"c" (always |> falls data) (nop |> reset 0) ]
      ; loc "c" [ edge ~goto:"d" (always |> rises data) nop ]
      ; loc "d" ~accepting:true []
      ]
  }
;;

let%expect_test "R1b: a clock reset by an edge that waited on a change counts from the change" =
  sweep "the rise 30 cycles after the fall" r1b ~report:(judged ~loc:2);
  [%expect {|
    the rise 30 cycles after the fall
      k= 0: judged at 29 (1)
      k= 1: judged at 29 (1)
      k= 2: judged at 29 (1)
      k= 3: judged at 29 (1)
      k= 4: judged at 29 (1)
      k= 5: judged at 29 (1)
      k= 6: judged at 29 (1)
      k= 8: judged at 29 (1)
      k=10: judged at 29 (1)
    |}]
;;

(* the floor: "b"'s entry action resets clock 0 after a change seen early in its FETCH;
   the change counts as seen at the reset, so a window starting at 0 takes it *)
let floor_spec =
  { name = "floor"
  ; locs =
      [ loc "a" ~entry:(nop |> reset 0 |> set mark false) [ edge ~goto:"b" (always |> at 20) (nop |> set mark true) ]
      ; loc "b" ~entry:(nop |> reset 0) [ edge ~goto:"c" (always |> falls data |> window 0 3) nop ]
      ; loc "c" ~accepting:true []
      ]
  }
;;

let%expect_test "an entry reset after the change: a window from 0 takes it (the floor at 0)" =
  sweep "window [0, 3] after an entry reset" floor_spec ~report:(judged ~loc:1);
  [%expect {|
    window [0, 3] after an entry reset
      k= 0: judged at 0 (1)
      k= 1: judged at 0 (1)
      k= 2: judged at 0 (1)
      k= 3: judged at 0 (1)
      k= 4: judged at 1 (1)
      k= 5: judged at 2 (1)
      k= 6: judged at 3 (1)
      k= 8: not taken
      k=10: not taken
    |}]
;;
