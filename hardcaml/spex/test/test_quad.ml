(* Quadrature encoder (A / B / Z) and STEP / DIR (WO-4.2 batch 2, 2026-12-07).
   The oracles are written from the usual descriptions as remembered, not from the specs:
   an incremental encoder's A and B are square waves 90 degrees apart, A leading B in the
   forward direction (AB 00, 10, 11, 01), each level change a quarter step (x4 decoding);
   both changing at once is an error (a lost count); the index Z pulses once a turn, here
   gated to the quarter where A and B are high [Memory: common incremental-encoder data
   sheets; not re-read]. A STEP / DIR stepper driver takes a step at each STEP rise in the
   direction DIR shows; for the Allegro A4988 STEP must be high at least 1 us and low at least
   1 us, DIR set up 200 ns before the rise and held 200 ns after [Memory: A4988 datasheet,
   timing table; not re-read]. Time: cycles at 40 MHz.
   Measured (2026-12-07): the encoder emulator's steps (one per TX bit, LSB first, every 100
   cycles) decode at the oracle to positions 0 (range 0 to 8) after FF 00 0F and -2 after 07,
   never both lines at once. The decoder's states let the host count to -4 with the index at
   position 2, and it logs both lines changing (UNEXPECTED in "s01"), a change 20 cycles after
   the last with a 40-cycle minimum (UNEXPECTED in "s00"), Z rising with AB = 10 (UNEXPECTED in
   "s10"). The STEP / DIR generator makes 8 steps (position -2) meeting the A4988 timing; its
   monitor counts 5 steps and logs a 3-cycle DIR setup (UNEXPECTED in "lo_d"), a 20-cycle STEP
   high and DIR changing while STEP is high (UNEXPECTED in "hi").
   Planted bugs (scratch plant.py over src/protocols.ml, one at a time, 2026-12-07), each
   killed: encoder: forward order reversed; MSB first (survived at first: the test printed only
   final positions, the same both ways; it prints the range now); 7 steps per byte; the step
   period not timed. Decoder: A changing with B accepted; no minimum time; Z not watched; B not
   pushed; a 2-bit Z marker. Generator: DIR from bit 7 (the first try, a shift beside the
   send, changed nothing: not a mutant); no setup time; STEP high too short; low too short.
   Monitor: setup not checked; high not checked; DIR not watched while STEP is high; DIR read
   from STEP. Four first tries did not build (an unused parameter): rewritten as [0 * x]. *)

open! Base
open! Stdio
open Spex
module H = Harness

let qa, qb, qz = 0, 1, 2
let step, dir = 0, 1
let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))

(* forward order of the AB state (A in bit 0, B in bit 1): 00, 10, 11, 01 as (a, b) *)
let order = [| 0; 1; 3; 2 |]
let idx s = Option.value_exn (Array.findi order ~f:(fun _ x -> x = s)) |> fst

(* decode A / B levels per cycle: position, errors, the shortest time between changes *)
let quad_decode levels =
  let pos = ref 0 and errs = ref [] and last = ref (-1) and gap = ref Int.max_value and prev = ref (-1) and lo = ref 0 and hi = ref 0 in
  List.iteri levels ~f:(fun i lv ->
    let s = lv land 3 in
    if !prev >= 0 && s <> !prev then (
      (match (idx s - idx !prev + 4) % 4 with 1 -> Int.incr pos | 3 -> Int.decr pos | _ -> errs := Printf.sprintf "both changed at %d" i :: !errs);
      lo := min !lo !pos;
      hi := max !hi !pos;
      if !last >= 0 then gap := min !gap (i - !last);
      last := i);
    prev := s);
  !pos, List.rev !errs, !gap, (!lo, !hi)
;;

(* ---- quadrature: Drive ---- *)

let%expect_test "quadrature encoder emulator (Drive): 8 forward, 8 back, 4 forward and 4 back, then 3 forward and 5 back" =
  let t = H.create () in
  H.load t (Protocols.quad_tx ~qa ~qb ~p:100);
  let levels = ref [] in
  t.device <- (fun ~out ~oe -> let lv = H.pullups ~out ~oe in levels := lv :: !levels; lv);
  H.start t ();
  H.cycles t 20;
  let trace = ref [] in
  let show () = let p, e, g, (lo, hi) = quad_decode (List.rev !levels |> List.drop_while ~f:(fun v -> v land 3 <> 0)) in trace := !trace @ [ Printf.sprintf "%d%s (range %d to %d, shortest %d)" p (String.concat (List.map e ~f:(( ^ ) ", "))) lo hi g ] in
  List.iter [ 0xFF; 0x00; 0x0F ] ~f:(fun x -> H.set t.i.host.tx_data x; H.pulse t t.i.host.tx_push 1);
  H.cycles t (30 * 100);
  show ();
  H.set t.i.host.tx_data 0x07;
  H.pulse t t.i.host.tx_push 1;
  H.cycles t (10 * 100);
  show ();
  List.iter !trace ~f:(printf "position %s\n");
  [%expect {|
    position 0 (range 0 to 8, shortest 100)
    position -2 (range -2 to 8, shortest 100)
    |}]
;;

(* ---- quadrature: Check ---- *)

(* levels from a list of (state AB as a + 2b, z, cycles) *)
let segs l = List.concat_map l ~f:(fun (s, z, n) -> List.init n ~f:(fun _ -> s lor (z lsl qz)))

let steps ?(gap = 60) start dirs =
  let i = ref (idx start) in
  List.map dirs ~f:(fun d -> i := (!i + if d > 0 then 1 else 3) % 4; order.(!i), 0, gap)
;;

let%expect_test "quadrature decoder (Check): forward and back with an index, then both changing, too fast, Z outside AB=11" =
  let run wv =
    let t = H.create () in
    let spec = Protocols.quad_monitor ~qa ~qb ~qz ~tmin:40 in
    H.load t spec;
    H.set t.i.host.recover_loc 0;
    H.set t.i.host.rx_wm 31;
    let w = ref wv in
    t.device <- (fun ~out:_ ~oe:_ -> match !w with x :: rest -> w := rest; x | [] -> 0);
    H.start t ~role:Layout.Role.check ();
    let log = ref [] in
    let t0 = t.cycle and got = ref [] in
    while t.cycle - t0 < List.length wv + 50 do
      if Queue.length t.model.rx_fifo >= 12 then got := !got @ H.drain_rx t; (* the host empties the FIFO of 16 as it fills *)
      if H.getb t.o.status.irq && not (H.getb t.o.status.vlog_empty) then log := !log @ H.drain_vlog t;
      H.cycle t
    done;
    (* the host counts from the states *)
    let pos = ref 0 and prev = ref 0 and ev = ref [] in
    List.iter (!got @ H.drain_rx t) ~f:(fun x ->
      if x = 7 then ev := !ev @ [ Printf.sprintf "Z at %d" !pos ]
      else (
        (match (idx x - idx !prev + 4) % 4 with 1 -> Int.incr pos | 3 -> Int.decr pos | 0 -> ev := !ev @ [ "repeat" ] | _ -> ev := !ev @ [ "jump" ]);
        prev := x));
    printf "position %d%s\n" !pos (String.concat (List.map !ev ~f:(( ^ ) ", ")));
    List.iter (!log @ H.drain_vlog t) ~f:(fun v -> printf "  %s in %s\n" (H.kind_name v.kind) (List.nth_exn spec.locs v.loc).name);
    printf "  monitor drove the pins: %b\n" (H.get t.o.pins_oe <> 0)
  in
  let fwd n = List.init n ~f:(fun _ -> 1) and back n = List.init n ~f:(fun _ -> -1) in
  (* 6 forward ends in AB = 11 (state 3) at position 6... the index while there *)
  run (segs ([ 0, 0, 100 ] @ steps 0 (fwd 2) @ [ 3, 1, 30; 3, 0, 30 ] @ steps 3 (fwd 4) @ steps 3 (back 9) @ [ 0, 0, 100 ]));
  run (segs ([ 0, 0, 100 ] @ steps 0 (fwd 3) @ [ 1, 0, 60 ] @ steps 1 (fwd 4) @ [ 0, 0, 100 ]));
  run (segs ([ 0, 0, 100 ] @ steps 0 (fwd 3) @ steps ~gap:20 2 (fwd 2) @ steps 1 (fwd 2) @ [ 0, 0, 100 ]));
  run (segs ([ 0, 0, 100 ] @ steps 0 (fwd 1) @ [ 1, 1, 30; 1, 0, 30 ] @ steps 1 (fwd 3) @ [ 0, 0, 100 ]));
  [%expect {|
    position -4, Z at 2
      monitor drove the pins: false
    position 2, jump
      UNEXPECTED in s01
      monitor drove the pins: false
    position 4
      UNEXPECTED in s00
      monitor drove the pins: false
    position 1
      UNEXPECTED in s10
      monitor drove the pins: false
    |}]
;;

(* Phase 5 (2026-12-09): the decoder v2 counts on chip (R6, cnt_updown); the host reads
   the position at CSR 0x29 as cnt - 128. The oracle is [quad_decode]'s Gray-code rule
   (above), with the position reset at an index (Z rising while A and B are high). Then the
   speed: steps 8 cycles apart with tmin 6, v1 (host counts from pushed states) against v2.
   Planted bugs: mutation/mutate.py "phase5: quad v2 ..." *)
let quad_oracle levels =
  let pos = ref 0 and prev = ref (-1) and pz = ref 0 in
  List.iter levels ~f:(fun lv ->
    let s = lv land 3 and z = (lv lsr qz) land 1 in
    if !prev >= 0 && s <> !prev
    then (match (idx s - idx !prev + 4) % 4 with 1 -> Int.incr pos | 3 -> Int.decr pos | _ -> ());
    if z = 1 && !pz = 0 && s = 3 then pos := 0;
    prev := s;
    pz := z);
  !pos
;;

let quad_v2_run ?(tmin = 40) wv =
  let t = H.create () in
  let spec = Protocols.quad_monitor_v2 ~qa ~qb ~qz ~tmin in
  ignore (Spec.compile ~warn:(printf "warning: %s\n") ~host:Protocols.quad_v2_host spec : _ array);
  H.load t spec;
  H.set t.i.host.recover_loc 0;
  H.set t.i.host.cnt_updown 1;
  H.set t.i.host.cnt_b 128;
  let w = ref wv in
  t.device <- (fun ~out:_ ~oe:_ -> match !w with x :: rest -> w := rest; x | [] -> 0);
  H.start t ~role:Layout.Role.check ();
  H.cycles t (List.length wv + 50);
  let pos = H.get t.o.status.cnt - 128 in
  let log = List.map (H.drain_vlog t) ~f:(fun v -> Printf.sprintf "%s in %s" (H.kind_name v.kind) (List.nth_exn spec.locs v.loc).name) in
  pos, log, List.length spec.locs
;;

let%expect_test "quadrature decoder v2 (Check, counter on chip): same lines as v1, then 8-cycle steps" =
  let fwd n = List.init n ~f:(fun _ -> 1) and back n = List.init n ~f:(fun _ -> -1) in
  List.iter
    [ segs ([ 0, 0, 100 ] @ steps 0 (fwd 2) @ [ 3, 1, 30; 3, 0, 30 ] @ steps 3 (fwd 4) @ steps 3 (back 9) @ [ 0, 0, 100 ])
    ; segs ([ 0, 0, 100 ] @ steps 0 (fwd 3) @ [ 1, 0, 60 ] @ steps 1 (fwd 4) @ [ 0, 0, 100 ])
    ; segs ([ 0, 0, 100 ] @ steps 0 (fwd 3) @ steps ~gap:20 2 (fwd 2) @ steps 1 (fwd 2) @ [ 0, 0, 100 ])
    ; segs ([ 0, 0, 100 ] @ steps 0 (fwd 1) @ [ 1, 1, 30; 1, 0, 30 ] @ steps 1 (fwd 3) @ [ 0, 0, 100 ])
    ]
    ~f:(fun wv ->
      let pos, log, _ = quad_v2_run wv in
      if List.is_empty log
      then printf "chip position %d, oracle %d; no violation\n" pos (quad_oracle wv)
      else
        (* recover goes to idle, which reloads the origin at the next all-low state *)
        printf "%s; position re-homed after recovery: %d\n" (String.concat ~sep:", " log) pos);
  (* speed: 20 forward and 7 back, 8 cycles apart, tmin 6 *)
  let fast = segs ([ 0, 0, 100 ] @ steps ~gap:8 0 (fwd 20) @ steps ~gap:8 0 (back 7) @ [ 0, 0, 100 ]) in
  let pos, log, nlocs = quad_v2_run ~tmin:6 fast in
  printf "8-cycle steps: v2 position %d (oracle %d), %s; %d locations\n" pos (quad_oracle fast)
    (if List.is_empty log then "no violation" else String.concat ~sep:", " log) nlocs;
  let t = H.create () in
  let spec = Protocols.quad_monitor ~qa ~qb ~qz ~tmin:6 in
  H.load t spec;
  H.set t.i.host.recover_loc 0;
  let w = ref fast in
  t.device <- (fun ~out:_ ~oe:_ -> match !w with x :: rest -> w := rest; x | [] -> 0);
  H.start t ~role:Layout.Role.check ();
  (* read the log as it fills: it holds four *)
  let violations = ref 0 in
  for _ = 1 to List.length fast + 50 do
    H.cycle t;
    if not (H.getb t.o.status.vlog_empty) then violations := !violations + List.length (H.drain_vlog t)
  done;
  let p = ref 0 and prev = ref 0 in
  List.iter (H.drain_rx t) ~f:(fun x ->
    if x <> 7 then (
      (match (idx x - idx !prev + 4) % 4 with 1 -> Int.incr p | 3 -> Int.decr p | _ -> ());
      prev := x));
  printf "8-cycle steps: v1 position %d (host count), %d violations; %d locations\n" !p !violations (List.length spec.locs);
  [%expect {|
    chip position -6, oracle -6; no violation
    UNEXPECTED in s01; position re-homed after recovery: 0
    UNEXPECTED in s00; position re-homed after recovery: 0
    UNEXPECTED in s10; position re-homed after recovery: 0
    8-cycle steps: v2 position 12 (oracle 12), no violation; 5 locations
    8-cycle steps: v1 position 1 (host count), 7 violations; 16 locations
    |}]
;;

(* ---- STEP / DIR ---- *)

let tsu, th, tl = 8, 40, 40

(* the A4988's view: steps taken and timing errors *)
let sd_decode levels =
  let a = Array.of_list levels in
  let pos = ref 0 and errs = ref [] and last_dir = ref 0 and last_rise = ref (-1000) and last_fall = ref (-1000) in
  for i = 1 to Array.length a - 1 do
    let s0 = a.(i - 1) land 1 and s1 = a.(i) land 1 and d0 = (a.(i - 1) lsr 1) land 1 and d1 = (a.(i) lsr 1) land 1 in
    if d0 <> d1 then (last_dir := i; if s1 = 1 && i - !last_rise < 8 then errs := Printf.sprintf "DIR hold at %d" i :: !errs);
    if s0 = 0 && s1 = 1 then (
      if i - !last_dir < tsu then errs := Printf.sprintf "DIR setup at %d" i :: !errs;
      if i - !last_fall < tl then errs := Printf.sprintf "STEP low %d at %d" (i - !last_fall) i :: !errs;
      if d1 = 1 then Int.incr pos else Int.decr pos;
      last_rise := i);
    if s0 = 1 && s1 = 0 then (if i - !last_rise < th then errs := Printf.sprintf "STEP high %d at %d" (i - !last_rise) i :: !errs; last_fall := i)
  done;
  !pos, List.rev !errs
;;

let%expect_test "STEP / DIR generator (Drive): 3 steps one way, 5 the other" =
  let t = H.create () in
  H.load t (Protocols.step_dir ~step ~dir ~tsu ~th ~tl);
  let levels = ref [] and rises = ref 0 in
  t.device <- (fun ~out ~oe -> let lv = H.pullups ~out ~oe in levels := lv :: !levels; lv);
  H.start t ();
  H.cycles t 20;
  List.iter [ 1; 1; 1; 0; 0; 0; 0; 0 ] ~f:(fun x -> H.set t.i.host.tx_data x; H.pulse t t.i.host.tx_push 1);
  H.cycles t 2000;
  let lv = List.rev !levels |> List.drop_while ~f:(fun v -> v land 1 = 1) in
  List.iteri lv ~f:(fun i v -> if i > 0 && v land 1 = 1 && List.nth_exn lv (i - 1) land 1 = 0 then Int.incr rises);
  let p, e = sd_decode lv in
  printf "steps %d, position %d%s\n" !rises p (String.concat (List.map e ~f:(( ^ ) ", ")));
  [%expect {| steps 8, position -2 |}]
;;

let%expect_test "STEP / DIR monitor (Check): steps, then a short DIR setup, a short STEP high, DIR changing while STEP is high" =
  let run wv =
    let t = H.create () in
    let spec = Protocols.step_dir_monitor ~step ~dir ~tsu ~th ~tl in
    H.load t spec;
    H.set t.i.host.recover_loc 0;
    H.set t.i.host.rx_wm 31;
    let w = ref wv in
    t.device <- (fun ~out:_ ~oe:_ -> match !w with x :: rest -> w := rest; x | [] -> 0);
    H.start t ~role:Layout.Role.check ();
    let log = ref [] in
    let t0 = t.cycle and got = ref [] in
    while t.cycle - t0 < List.length wv + 50 do
      if Queue.length t.model.rx_fifo >= 12 then got := !got @ H.drain_rx t; (* the host empties the FIFO of 16 as it fills *)
      if H.getb t.o.status.irq && not (H.getb t.o.status.vlog_empty) then log := !log @ H.drain_vlog t;
      H.cycle t
    done;
    let got = H.drain_rx t in
    printf "steps %d, position %d\n" (List.length got) (List.fold got ~init:0 ~f:(fun acc x -> if x = 1 then acc + 1 else acc - 1));
    List.iter (!log @ H.drain_vlog t) ~f:(fun v -> printf "  %s in %s\n" (H.kind_name v.kind) (List.nth_exn spec.locs v.loc).name);
    printf "  monitor drove the pins: %b\n" (H.get t.o.pins_oe <> 0)
  in
  (* a step: DIR d for [su] cycles, STEP high [hi], low [lo] *)
  let st ?(su = 20) ?(hi = 50) ?(lo = 50) ?(flip = false) d =
    let dv = d lsl dir in
    List.init su ~f:(fun _ -> dv) @ List.init hi ~f:(fun i -> 1 lor if flip && i = hi / 2 then (1 - d) lsl dir else dv) @ List.init lo ~f:(fun _ -> dv)
  in
  let good = List.init 100 ~f:(fun _ -> 0) @ List.concat_map [ 1; 1; 0 ] ~f:st in
  run (List.init 100 ~f:(fun _ -> 0) @ List.concat_map [ 1; 1; 1; 0; 0 ] ~f:st @ List.init 100 ~f:(fun _ -> 0));
  run (List.init 100 ~f:(fun _ -> 0) @ st 1 @ st ~su:3 0 @ good);
  run (List.init 100 ~f:(fun _ -> 0) @ st 1 @ st ~hi:20 1 @ good);
  run (List.init 100 ~f:(fun _ -> 0) @ st 1 @ st ~flip:true 1 @ good);
  [%expect {|
    steps 5, position 1
      monitor drove the pins: false
    steps 4, position 2
      UNEXPECTED in lo_d
      monitor drove the pins: false
    steps 4, position 0
      UNEXPECTED in hi
      monitor drove the pins: false
    steps 4, position 0
      UNEXPECTED in hi
      monitor drove the pins: false
    |}]
;;

let%expect_test "quadrature and STEP / DIR spec sizes" =
  List.iter [ Protocols.quad_tx ~qa ~qb ~p:100; Protocols.quad_monitor ~qa ~qb ~qz ~tmin:40; Protocols.step_dir ~step ~dir ~tsu ~th ~tl; Protocols.step_dir_monitor ~step ~dir ~tsu ~th ~tl ] ~f:(fun (s : Spec.t) ->
    ignore (Spec.compile ~warn:ignore s : _ array);
    printf "%s: %d locations, warnings [%s]\n" s.name (List.length s.locs) (String.concat ~sep:"; " (Spec.warnings s)));
  [%expect {|
    quad_tx: 13 locations, warnings []
    quad_monitor: 16 locations, warnings []
    step_dir: 5 locations, warnings []
    step_dir_monitor: 5 locations, warnings []
    |}]
;;
