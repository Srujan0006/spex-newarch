(* More pins, and wires between the specs (version 4; ENGINE.md, F3), rule by rule. The harness compares the RTL with the model in every cycle; here the
   expected values are worked out by hand from the rules, or come from the same run on uio. Then random runs, and three demos judged from outside.
   Planted bugs: mutation/mutate.py, "F3.x: ...". *)

open! Base
open! Stdio
open Spex
open Spec
module H = Harness
module L = Layout
module C = Compute_specs

let spec name locs = { name; locs }
let wait name = loc name []

(* one spec, or A and B; [alt], outputs and wires as the rules' registers *)
let chip ?internal ?b ?(own = 0) ?(owners = 0) ?(alt_a = 0) ?(alt_b = 0) ?(out = []) ?(wire_own = 0) ?(uio = 0) ?(ui = 0) a =
  let t = H.create ?internal () in
  (match b with
   | None -> H.load ~lane_check:false ~main:(List.length a.locs) t a
   | Some b -> H.load ~lane_check:false ~start_b:(List.length a.locs) t { name = "pair"; locs = (Pair.rename "a:" a).locs @ (Pair.rename "b:" b).locs });
  let h = t.i.host in
  let uio = ref uio and ui = ref ui in
  t.device <- (fun ~out:_ ~oe:_ -> !uio);
  t.ui <- (fun ~uo:_ -> !ui);
  H.set h.dual (Bool.to_int (Option.is_some b));
  H.set h.own own;
  H.set h.owners owners;
  H.set h.alt_a alt_a;
  H.set h.alt_b alt_b;
  H.set h.out_sel (List.fold out ~init:0 ~f:(fun m (uo, b, p) -> m lor Loader.output ~b ~uo p));
  H.set h.wire_own wire_own;
  H.cycles t 6;
  t, uio, ui
;;

let uo (t : H.t) k = if (H.get t.o.uo_on lsr (k - 4)) land 1 = 0 then "debug" else Int.to_string ((H.get t.o.uo_val lsr (k - 4)) land 1)
let pad (t : H.t) p = if (H.get t.o.pins_oe lsr p) land 1 = 0 then "z" else Int.to_string ((H.get t.o.pins_out lsr p) land 1)

(* the wires in the RTL and in the model: no output shows them, so a test that asks the model alone sees no fault of the RTL (BUGS 80) *)
let wires (t : H.t) =
  match Hardcaml.Cyclesim.lookup_reg_by_name t.sim "f_wires" with
  | None -> failwith "no register f_wires"
  | Some r ->
    let r = Hardcaml.Cyclesim.Reg.to_int r in
    if r <> t.model.wires then printf "the RTL's wires are %d, the model's %d\n" r t.model.wires;
    r
;;

(* clocks until [f] holds, at most 60 *)
let until (t : H.t) f = let rec go k = if f () then Int.to_string k else if k = 60 then "never" else (H.cycle t; go (k + 1)) in go 0

(* ---- F3.2, F3.3: inputs ---- *)

let%expect_test "F3.2: each logical pin reads its other input, 2 clocks old as uio is, in guards, changes, watch, RX and the log" =
  (* a rising edge on logical pin p; then an RX shift of that pin by an edge that needs its level *)
  let s p = spec "in" [ loc "l" ~watch:(1 lsl p) ~policy:L.Policy.continue [ edge ~goto:"m" (always |> rises p) (nop |> rx ~pin:p L.Rx_op.shift_msb |> set 7 true) ]; wait "m" ] in
  List.iter (List.range 0 5) ~f:(fun p ->
    let one alt =
      let t, uio, ui = chip ~alt_a:(alt lsl p) (s p) in
      H.start t ();
      H.cycles t 12;
      let from = t.cycle in
      (if alt = 1 then ui else uio) := 1 lsl p;
      let n = until t (fun () -> t.model.cur_loc = 1) in
      ignore from;
      Printf.sprintf "%s clocks, rx_sr %02x" n t.model.rx_sr
    in
    let ignored =
      let t, uio, _ = chip ~alt_a:(1 lsl p) (s p) in
      H.start t ();
      H.cycles t 12;
      uio := 1 lsl p;
      H.cycles t 20;
      t.model.cur_loc = 0 && List.is_empty (H.drain_vlog t)
    in
    printf "pin %d: uio %s; ui[%d] %s; with alt a change of uio[%d] is not seen: %b\n" p (one 0) (3 + p) (one 1) p ignored);
  [%expect {|
    pin 0: uio 3 clocks, rx_sr 01; ui[3] 3 clocks, rx_sr 01; with alt a change of uio[0] is not seen: true
    pin 1: uio 3 clocks, rx_sr 01; ui[4] 3 clocks, rx_sr 01; with alt a change of uio[1] is not seen: true
    pin 2: uio 3 clocks, rx_sr 01; ui[5] 3 clocks, rx_sr 01; with alt a change of uio[2] is not seen: true
    pin 3: uio 3 clocks, rx_sr 01; ui[6] 3 clocks, rx_sr 01; with alt a change of uio[3] is not seen: true
    pin 4: uio 3 clocks, rx_sr 01; ui[7] 3 clocks, rx_sr 01; with alt a change of uio[4] is not seen: true
    |}]
;;

let%expect_test "F3.3: a write of alt is no change, whatever the levels are; one context and two" =
  (* the rules' example: uio[2] = 1, ui[5] = 0; and the other way round *)
  let s = spec "in" [ loc "l" [ edge ~goto:"changed" (always |> changes 2) nop; edge ~goto:"high" (always |> pin_hi 2 |> after 5) nop; edge ~goto:"low" (always |> after 6) nop ]; wait "changed"; wait "high"; wait "low" ] in
  List.iter [ false; true ] ~f:(fun two ->
    List.iter [ 4, 0; 0, 4 ] ~f:(fun (uio, ui) ->
      List.iter [ 0, 4; 4, 0 ] ~f:(fun (before, after) ->
        let t, _, _ = chip ?b:(if two then Some s else None) ~alt_a:before ~alt_b:before ~uio ~ui s in
        H.cycles t 10;
        H.set t.i.host.alt_a after;
        H.set t.i.host.alt_b after;
        H.start t ();
        H.cycles t 40;
        let name k = (List.nth_exn s.locs k).name in
        let where k = let _, l, _ = Model.view t.model k in name l in
        printf "%s, uio %d, ui %d, alt %d to %d: %s%s\n" (if two then "two contexts" else "one context") (uio / 4) (ui / 4) (before / 4) (after / 4) (where 0) (if two then " and " ^ where 1 else ""))));
  [%expect {|
    one context, uio 1, ui 0, alt 0 to 1: low
    one context, uio 1, ui 0, alt 1 to 0: high
    one context, uio 0, ui 1, alt 0 to 1: high
    one context, uio 0, ui 1, alt 1 to 0: low
    two contexts, uio 1, ui 0, alt 0 to 1: low and low
    two contexts, uio 1, ui 0, alt 1 to 0: high and high
    two contexts, uio 0, ui 1, alt 0 to 1: high and high
    two contexts, uio 0, ui 1, alt 1 to 0: low and low
    |}]
;;

let%expect_test "F3.3: two contexts: a change on ui or uio is seen by both, whichever turn it comes in" =
  let s = spec "in" [ loc "l" [ edge ~goto:"m" (always |> rises 2) nop ]; wait "m" ] in
  List.iter [ 0; 4 ] ~f:(fun alt ->
    List.iter [ 0; 1 ] ~f:(fun turn ->
      let t, uio, ui = chip ~b:s ~alt_a:alt ~alt_b:alt s in
      H.start t ();
      H.cycles t (20 + turn);
      (if alt = 0 then uio else ui) := 4;
      let seen who = until t (fun () -> let _, l, _ = Model.view t.model who in l = 1) in
      let a = seen 0 in
      H.cycles t 6;
      let b = let _, l, _ = Model.view t.model 1 in l = 1 in
      printf "%s, turn %d: A after %s clocks, B too: %b; the RTL: A in %d, B in %d\n" (if alt = 0 then "uio" else "ui") turn a b (H.get t.o.status.cur_loc) (H.get t.o.status.cur_loc_b)));
  [%expect {|
    uio, turn 0: A after 4 clocks, B too: true; the RTL: A in 1, B in 1
    uio, turn 1: A after 3 clocks, B too: true; the RTL: A in 1, B in 1
    ui, turn 0: A after 4 clocks, B too: true; the RTL: A in 1, B in 1
    ui, turn 1: A after 3 clocks, B too: true; the RTL: A in 1, B in 1
    |}]
;;

let%expect_test "F3.2: the log holds the logical pins, with uio at the opposite level: a ui pin and a wire" =
  let s p = spec "log" [ L.(loc "l" ~watch:(1 lsl p) ~policy:Policy.continue) [ edge ~goto:"l" (always |> after 60000) nop ] ] in
  let t, _, ui = chip ~alt_a:0x04 ~uio:0x00 (s 2) in
  H.start t ();
  H.cycles t 12;
  ui := 0x04;
  H.cycles t 12;
  List.iter (H.drain_vlog t) ~f:(fun v -> printf "ui[5] rises, uio 00: pins %02x\n" v.pins);
  let b = spec "b" [ loc "l" [ edge ~goto:"w" (always |> after 20) nop ]; compute "w" [ Op.mov Wires (Const 2) ] ~goto:"m"; wait "m" ] in
  let t, _, _ = chip ~b ~alt_a:0x40 ~wire_own:2 ~uio:0x00 (s 6) in
  H.start t ();
  H.cycles t 80;
  List.iter (H.drain_vlog t) ~f:(fun v -> printf "wire 1 rises, uio 00: pins %02x\n" v.pins);
  let t, _, ui = chip ~alt_a:0x04 ~uio:0xFF ~ui:0x04 (s 2) in
  H.start t ();
  H.cycles t 12;
  ui := 0;
  H.cycles t 12;
  List.iter (H.drain_vlog t) ~f:(fun v -> printf "ui[5] falls, uio ff: pins %02x\n" v.pins);
  [%expect {|
    ui[5] rises, uio 00: pins 04
    wire 1 rises, uio 00: pins 40
    ui[5] falls, uio ff: pins fb
    |}]
;;

(* ---- F3.4 to F3.6: outputs and ownership ---- *)

let%expect_test "F3.4, F3.5: an output shows the pin behind its source, 1 if released; uio goes on; reading ui does not move the output" =
  let s = spec "out" [ loc "l" ~entry:(nop |> set 1 false) [ edge ~goto:"m" (always |> after 20) (nop |> set 1 true |> reset 0) ]; loc "m" [ edge ~goto:"n" (always |> after 20) (nop |> set 1 false |> reset 0) ]
                     ; loc "n" [ edge ~goto:"o" (always |> after 20) (nop |> release 1) ]; wait "o" ] in
  let show what ?(src = 0) ?(alt_a = 0) ?(drain = 0) () =
    let t, _, _ = chip ~alt_a ~out:[ 5, false, 1 ] s in
    H.set t.i.host.pin_src (src lsl 3);
    H.set t.i.host.open_drain drain;
    printf "%s: Idle uo[5] %s, uo[4] %s" what (uo t 5) (uo t 4);
    H.start t ();
    List.iter [ "0"; "1"; "0"; "released" ] ~f:(fun v -> H.cycles t 15; printf "; set %s: uo[5] %s, uio[1] %s" v (uo t 5) (pad t 1); H.cycles t 6);
    H.pulse t t.i.host.stop 1;
    H.cycles t 4;
    printf "; stopped %s\n" (uo t 5)
  in
  show "engine" ();
  show "not lane 0 (idle 1) and engine" ~src:L.Pin_src.not_lane0_and_engine ();
  show "not lane 0" ~src:L.Pin_src.not_lane0 ();
  show "alt" ~alt_a:2 ();
  show "open drain" ~drain:2 ();
  (* a code that names B with one context *)
  let t, _, _ = chip ~out:[ 6, true, 1 ] s in
  H.start t ();
  H.cycles t 15;
  printf "one context, uo[6] shows B's pin 1: %s\n" (uo t 6);
  [%expect {|
    engine: Idle uo[5] 1, uo[4] debug; set 0: uo[5] 0, uio[1] 0; set 1: uo[5] 1, uio[1] 1; set 0: uo[5] 0, uio[1] 0; set released: uo[5] 1, uio[1] z; stopped 1
    not lane 0 (idle 1) and engine: Idle uo[5] 1, uo[4] debug; set 0: uo[5] 0, uio[1] 0; set 1: uo[5] 0, uio[1] 0; set 0: uo[5] 0, uio[1] 0; set released: uo[5] 1, uio[1] z; stopped 1
    not lane 0: Idle uo[5] 1, uo[4] debug; set 0: uo[5] 0, uio[1] 0; set 1: uo[5] 0, uio[1] 0; set 0: uo[5] 0, uio[1] 0; set released: uo[5] 1, uio[1] z; stopped 1
    alt: Idle uo[5] 1, uo[4] debug; set 0: uo[5] 0, uio[1] 0; set 1: uo[5] 1, uio[1] 1; set 0: uo[5] 0, uio[1] 0; set released: uo[5] 1, uio[1] z; stopped 1
    open drain: Idle uo[5] 1, uo[4] debug; set 0: uo[5] 0, uio[1] 0; set 1: uo[5] 1, uio[1] z; set 0: uo[5] 0, uio[1] 0; set released: uo[5] 1, uio[1] z; stopped 1
    one context, uo[6] shows B's pin 1: 1
    |}]
;;

let%expect_test "F3.6: a pin that an output shows keeps its value without uio; own_err only for a pin that is neither" =
  let s v = spec "own" [ loc "l" ~entry:(nop |> set 0 v |> set 2 v) [ edge ~goto:"m" (always |> after 20) (nop |> set 0 (not v)) ]; wait "m" ] in
  let quiet = spec "quiet" [ wait "l" ] in
  let show what ~out ~own ?(b = quiet) a =
    let t, _, _ = chip ~b ~own ~out a in
    H.start t ();
    H.cycles t 25;
    let one = Printf.sprintf "uo[4] %s, uio[0] %s, uio[2] %s" (uo t 4) (pad t 0) (pad t 2) in
    H.cycles t 60;
    let err = if H.getb t.o.status.own_err then Printf.sprintf "own_err %d" (H.get t.o.status.own_err_what) else "no own_err" in
    printf "%s: %s; after the edge uo[4] %s, uio[0] %s; %s\n" what one (uo t 4) (pad t 0) err
  in
  show "A shows pin 0, B owns uio[0], A owns uio[2]" ~out:[ 4, false, 0 ] ~own:1 (s false);
  show "A shows pin 0, B owns both" ~out:[ 4, false, 0 ] ~own:5 (s false);
  show "nobody shows, B owns uio[0]" ~out:[] ~own:1 (s false);
  show "B's code, A's pin" ~out:[ 4, true, 0 ] ~own:1 (s false);
  show "both drive logical pin 0: A on uo[4], B on uio[0]" ~out:[ 4, false, 0 ] ~own:5 ~b:(s true) (s false);
  show "B shows pin 0, A owns uio" ~out:[ 4, true, 0 ] ~own:0 ~b:(s false) quiet;
  [%expect {|
    A shows pin 0, B owns uio[0], A owns uio[2]: uo[4] 0, uio[0] z, uio[2] 0; after the edge uo[4] 1, uio[0] z; no own_err
    A shows pin 0, B owns both: uo[4] 0, uio[0] z, uio[2] z; after the edge uo[4] 1, uio[0] z; own_err 0
    nobody shows, B owns uio[0]: uo[4] debug, uio[0] z, uio[2] 0; after the edge uo[4] debug, uio[0] z; own_err 0
    B's code, A's pin: uo[4] 1, uio[0] z, uio[2] 0; after the edge uo[4] 1, uio[0] z; own_err 0
    both drive logical pin 0: A on uo[4], B on uio[0]: uo[4] 0, uio[0] 1, uio[2] 1; after the edge uo[4] 1, uio[0] 0; own_err 0
    B shows pin 0, A owns uio: uo[4] 0, uio[0] z, uio[2] z; after the edge uo[4] 1, uio[0] z; own_err 8
    |}]
;;

(* ---- F3.7: wires ---- *)

let set_wires ?(at = 20) ?(more = []) v = spec "set" ([ loc "l" [ edge ~goto:"w" (always |> after at) nop ]; compute "w" (Op.mov Wires (Const v) :: more) ~goto:"m"; wait "m" ])

let%expect_test "F3.7: when a wire's change is seen: 1 clock after the operation by the other context, 2 by a pin's rule later; the age is 0" =
  (* the clock in which each thing happens, from the model's state after every clock *)
  let see = spec "see" [ loc "l" [ edge ~goto:"m" (always |> rises 5) (nop |> reset 0) ]; wait "m" ] in
  let run ?b ?(alt_a = 0x20) ?(alt_b = 0) ?wire_own a ~who =
    let t, _, _ = chip ?b ~alt_a ~alt_b ?wire_own a in
    H.start t ();
    let op = ref 0 and seen = ref 0 in
    for _ = 1 to 100 do
      let w = t.model.wires in
      H.cycle t;
      if w = 0 && t.model.wires = 1 && !op = 0 then op := t.cycle;
      let _, l, _ = Model.view t.model who in
      if !op > 0 && l = (if Option.is_none b then 3 else 1) && !seen = 0 then seen := t.cycle
    done;
    !seen - !op
  in
  printf "two contexts: B's operation, A's edge: %d clock later\n" (run see ~b:(set_wires 1) ~wire_own:1 ~who:0);
  printf "two contexts: A's operation, B's edge: %d clock later\n" (run (set_wires 1) ~b:see ~alt_a:0 ~alt_b:0x20 ~who:1);
  (* one context: the change comes in the record's last cycles and waits for the first EVAL *)
  let own = spec "own" [ loc "l" [ edge ~goto:"w" (always |> after 20) nop ]; compute "w" [ Op.mov Wires (Const 1); Op.mov (Reg 0) (Const 7); Op.mov (Reg 0) (Const 8) ] ~goto:"m"
                       ; loc "m" [ edge ~goto:"n" (always |> rises 5) (nop |> reset 0) ]; wait "n" ] in
  let t, _, _ = chip ~alt_a:0x20 own in
  H.start t ();
  let op = ref 0 and left = ref 0 in
  for _ = 1 to 60 do
    let w = t.model.wires in
    H.cycle t;
    if w = 0 && t.model.wires = 1 then op := t.cycle;
    if t.model.cur_loc = 3 && !left = 0 then (left := t.cycle; printf "one context: edge taken %d clocks after the operation, clock 0 starts at the change's age %d\n" (!left - !op) t.model.clocks.(0))
  done;
  [%expect {|
    two contexts: B's operation, A's edge: 1 clock later
    two contexts: A's operation, B's edge: 1 clock later
    one context: edge taken 6 clocks after the operation, clock 0 starts at the change's age 5
    |}]
;;

let%expect_test "F3.7: only the owner's bits are written; with one context all three" =
  let v7 = set_wires 7 in
  let quiet = spec "quiet" [ wait "l" ] in
  let show what ?b ?(wire_own = 0) a =
    let t, _, _ = chip ~internal:true ?b ~wire_own a in
    H.start t ();
    H.cycles t 100;
    printf "%s, wire_own %d: wires %d, own_err %b\n" what wire_own (wires t) (H.getb t.o.status.own_err)
  in
  List.iter [ 0; 5; 7 ] ~f:(fun w ->
    show "A writes 7" ~b:quiet ~wire_own:w v7;
    show "B writes 7" ~b:v7 ~wire_own:w quiet);
  show "one context writes 7" ~wire_own:7 v7;
  (* A sets its two, B its own to 1, then A clears: B's stays *)
  let a = spec "a" [ loc "l" [ edge ~goto:"w" (always |> after 20) nop ]; compute "w" [ Op.mov Wires (Const 7) ] ~goto:"m"; loc "m" [ edge ~goto:"x" (always |> after 40) nop ]; compute "x" [ Op.mov Wires (Const 0) ] ~goto:"n"; wait "n" ] in
  show "A writes 7 then 0, B writes 7" ~b:v7 ~wire_own:2 a;
  [%expect {|
    A writes 7, wire_own 0: wires 7, own_err false
    B writes 7, wire_own 0: wires 0, own_err false
    A writes 7, wire_own 5: wires 2, own_err false
    B writes 7, wire_own 5: wires 5, own_err false
    A writes 7, wire_own 7: wires 0, own_err false
    B writes 7, wire_own 7: wires 7, own_err false
    one context writes 7, wire_own 7: wires 7, own_err false
    A writes 7 then 0, B writes 7, wire_own 2: wires 2, own_err false
    |}]
;;

let%expect_test "F3.7: 0 when both are Idle and never a change at the next start; a halted owner's wires stay; a start in a run keeps them" =
  let halts = spec "halts" [ loc "l" [ edge ~goto:"w" (always |> after 20) nop ]; compute "w" [ Op.mov Wires (Const 1) ] ~goto:"m"; loc "m" ~inv:(0, 10) ~policy:L.Policy.halt [] ] in
  let see = spec "see" [ loc "l" [ edge ~goto:"m" (always |> falls 5) nop; edge ~goto:"r" (always |> rises 5) nop ]; loc "m" []; loc "r" [ edge ~goto:"m" (always |> falls 5) nop ] ] in
  let t, _, _ = chip ~internal:true see ~b:halts ~alt_a:0x20 ~wire_own:1 in
  H.start t ();
  H.cycles t 200;
  let st = t.o.status in
  let at () = (List.nth_exn see.locs (H.get st.cur_loc)).name in
  printf "B halted %b, A runs %b: wires %d, A in %s\n" (H.getb st.halted_viol_b) (H.getb st.running) (wires t) (at ());
  H.start t ();
  H.cycles t 12;
  printf "a start in the run: wires %d, A in %s\n" (wires t) (at ());
  H.pulse t t.i.host.stop 1;
  H.cycles t 1;
  let first = (wires t) in
  H.cycles t 2;
  printf "stopped: wires %d, then %d\n" first (wires t);
  (* the shortest way from a wire at 1 to the next run: stop, then start in every clock after it *)
  let seen = List.map [ 0; 1; 2; 3 ] ~f:(fun gap ->
    let t, _, _ = chip ~internal:true see ~b:halts ~alt_a:0x20 ~wire_own:1 in
    H.start t ();
    H.cycles t 100;
    H.pulse t t.i.host.stop 1;
    H.cycles t gap;
    H.start t ();
    H.cycles t 16;
    Printf.sprintf "%d: wires %d, A in %s" gap (wires t) (List.nth_exn see.locs (H.get t.o.status.cur_loc)).name) in
  printf "start so many clocks after a stop: %s\n" (String.concat ~sep:"; " seen);
  (* one context is Idle sooner: a start in the clock after the stop meets the wires' last clock at 1 *)
  let one = { name = "one"; locs = (Pair.rename "a:" (spec "falls" [ loc "l" [ edge ~goto:"m" (always |> falls 5) nop ]; wait "m" ])).locs @ (Pair.rename "b:" (set_wires 1)).locs } in
  let seen = List.map [ 0; 1; 2; 3 ] ~f:(fun gap ->
    let t, _, _ = chip ~internal:true one ~alt_a:0x20 in
    H.start t ~loc:2 ();
    H.cycles t 100;
    let before = wires t in
    H.pulse t t.i.host.stop 1;
    H.cycles t gap;
    H.start t ();
    H.cycles t 16;
    Printf.sprintf "%d: wires %d, then %d, in %s" gap before (wires t) (List.nth_exn one.locs (H.get t.o.status.cur_loc)).name) in
  printf "the same with one context: %s\n" (String.concat ~sep:"; " seen);
  [%expect {|
    B halted true, A runs true: wires 1, A in r
    a start in the run: wires 1, A in l
    stopped: wires 1, then 0
    start so many clocks after a stop: 0: wires 1, A in l; 1: wires 0, A in l; 2: wires 0, A in l; 3: wires 0, A in l
    the same with one context: 0: wires 1, then 0, in a:l; 1: wires 1, then 0, in a:l; 2: wires 1, then 0, in a:l; 3: wires 1, then 0, in a:l
    |}]
;;

(* ---- the same stream on ui as on uio: everything the chip does is the same ---- *)

let same_on_ui from =
  let active = ref 0 and moved = ref 0 in
  for seed = from + 1 to from + 25 do
    let run through =
      let rs = Random.State.make [| seed; 59 |] in
      let int n = Random.State.int rs n in
      let s = Test_lockstep.random_spec rs in
      let s = { s with locs = List.map s.locs ~f:(fun l -> { l with policy = 1 + (l.policy land 1) }) } |> Test_two_random.lively rs in
      (* both lanes start first *)
      let first = (List.hd_exn s.locs).name in
      let s = { s with locs = [ loc "go0" [ edge ~goto:"go1" always (nop |> lane (L.Lane_cmd.go 0)) ]; loc "go1" [ edge ~goto:first always (nop |> lane (L.Lane_cmd.go 1)) ] ] @ s.locs } in
      let t = H.create () in
      H.load ~lane_check:false ~main:(List.length s.locs) t s;
      let h = t.i.host in
      let cfg l = Layout.Lane_cfg.iter2 l { (Test_lane.random_cfg rs) with code = int 2; data_pin = int 5; clk_pin = int 5; div_int = 4 + int 8 } ~f:H.set in
      cfg h.lane0;
      cfg h.lane1;
      H.set h.keep_chg (int 2);
      let garbage = Random.State.make [| seed; if through then 61 else 67 |] in
      let g n = Random.State.int garbage n in
      let mask = if through then 0x1F else 0 in
      H.set h.alt_a mask;
      let pins = ref (int 256) in
      let now = ref 0 in
      let streams = (fun ~out:_ ~oe:_ -> if int 6 = 0 then pins := !pins lxor (1 lsl int 8); now := !pins; if through then (!pins land 0xE0) lor g 32 else !pins), (fun ~uo:_ -> if through then !now land 0x1F else g 32) in
      (* the levels from before are gone: the pins still, then the start *)
      let still = !pins in
      t.device <- (fun ~out:_ ~oe:_ -> still);
      t.ui <- (fun ~uo:_ -> still land 0x1F);
      H.cycles t 6;
      let device, ui = streams in
      t.device <- device;
      t.ui <- ui;
      H.start t ~loc:0 ();
      let seen = ref [] in
      for _ = 1 to 1500 do
        H.set h.tx_push (Bool.to_int (int 10 = 0));
        H.set h.tx_data (int 256);
        H.set h.rx_pop (Bool.to_int (int 8 = 0));
        H.set h.vlog_pop (int 2);
        H.cycle t;
        if through && Array.exists t.model.lanes ~f:(fun l -> Lane_model.active l) then Int.incr active;
        if through && H.getb t.o.status.taken then Int.incr moved;
        seen := H.rtl_outputs t :: !seen
      done;
      !seen
    in
    (* the head of an empty FIFO is not defined *)
    let bare (o : Model.outputs) = { o with rx_data = (if o.rx_empty then 0 else o.rx_data); vlog_data = (if o.vlog_empty then 0 else o.vlog_data) } in
    List.iteri (List.zip_exn (List.rev (run true)) (List.rev (run false))) ~f:(fun k (x, y) ->
      if not (Model.equal_outputs (bare x) (bare y)) then raise_s [%message "another behaviour on ui" (seed : int) (k : int) (x : Model.outputs) (y : Model.outputs)])
  done;
  H.reached "on ui" [ "clocks with a lane running", !active, 5000; "edges taken", !moved, 2000 ];
  printf "25 runs of 1500 clocks: every output the same\n"
;;

let%expect_test "F3.2, F3.8: random specs and lanes on ui[3..7] do what they do on uio (1)" =
  same_on_ui 0;
  [%expect {| 25 runs of 1500 clocks: every output the same |}]
;;

let%expect_test "F3.2, F3.8: random specs and lanes on ui[3..7] do what they do on uio (2)" =
  same_on_ui 100;
  [%expect {| 25 runs of 1500 clocks: every output the same |}]
;;

(* ---- random runs in lockstep ---- *)

let random_part ?(specs = 50) ~two ~table from =
  Hashtbl.clear Test_lockstep.ops_seen;
  for seed = from + 1 to from + specs do
    ignore (Test_lockstep.run_one ~more:true ~ops:true ~two ~table ~packet:(seed % 3 = 0) ~clock:(seed % 4 = 0) ~trace:(seed % 5 = 0) ~seed ~cycles:3000 () : H.t)
  done;
  H.reached "more pins"
    (List.map [ "settings refused while running", 100; "a wire changes", 100; "wires back to 0 in Idle", 1; "an output shows 0", 5000; "an output changes", 200; "a lane runs on another input", 100 ]
       ~f:(fun (n, floor) -> n, Option.value (Hashtbl.find Test_lockstep.ops_seen ("more pins: " ^ n)) ~default:0, floor));
  printf "%d specs x 3000 cycles in lockstep, no mismatch\n" specs
;;

let%expect_test "F3 in random runs: RTL and model agree, one context (1)" =
  random_part ~two:false ~table:false 12000;
  [%expect {| 50 specs x 3000 cycles in lockstep, no mismatch |}]
;;

let%expect_test "F3 in random runs: RTL and model agree, one context (2)" =
  random_part ~two:false ~table:false 12100;
  [%expect {| 50 specs x 3000 cycles in lockstep, no mismatch |}]
;;

let%expect_test "F3 in random runs: RTL and model agree, one context, table (3)" =
  random_part ~two:false ~table:true 12200;
  [%expect {| 50 specs x 3000 cycles in lockstep, no mismatch |}]
;;

let%expect_test "F3 in random runs: RTL and model agree, one context, table (4)" =
  random_part ~two:false ~table:true 12300;
  [%expect {| 50 specs x 3000 cycles in lockstep, no mismatch |}]
;;

let%expect_test "F3 in random runs: RTL and model agree, two contexts (5)" =
  random_part ~two:true ~table:false 12400;
  [%expect {| 50 specs x 3000 cycles in lockstep, no mismatch |}]
;;

let%expect_test "F3 in random runs: RTL and model agree, two contexts (6)" =
  random_part ~two:true ~table:false 12500;
  [%expect {| 50 specs x 3000 cycles in lockstep, no mismatch |}]
;;

let%expect_test "F3 in random runs: RTL and model agree, two contexts, table (7)" =
  random_part ~specs:60 ~two:true ~table:true 12600;
  [%expect {| 60 specs x 3000 cycles in lockstep, no mismatch |}]
;;

let%expect_test "F3 in random runs: RTL and model agree, two contexts, table (8)" =
  random_part ~two:true ~table:true 12700;
  [%expect {| 50 specs x 3000 cycles in lockstep, no mismatch |}]
;;
