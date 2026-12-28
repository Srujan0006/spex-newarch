(* Compute records (ENGINE.md, F2), rule by rule. The harness compares the RTL with the model in every cycle; here the expected values are worked
   out by hand from the rules, or computed another way. Random runs: test_lockstep.ml. Whole protocols: test_compute_demos.ml.
   Planted bugs: mutation/mutate.py, "F2.x: ...". *)

open! Base
open! Hardcaml
open! Stdio
open Spex
module H = Harness
module M = Model

(* ---- F2.2: every operation on every pair of bytes, with the carry 0 and 1 ---- *)

module Alu_sim = Cyclesim.With_interface (Alu.I) (Alu.O)

(* The table of F2.2 written out a third time, on whole numbers, so that a mistake shared by RTL and model shows. *)
let by_the_table ~code ~with_carry ~a ~b ~c =
  let borrow = if with_carry then c else 0 in
  match code with
  | 0 -> (a + b) % 256, (a + b) / 256
  | 1 -> (a - b - borrow + 512) % 256, if b + borrow > a then 1 else 0
  | 2 -> (a - b + 256) % 256, if b > a then 1 else 0
  | 3 -> (a + b + c) % 256, (a + b + c) / 256
  | 4 -> List.fold (List.init 8 ~f:Fn.id) ~init:0 ~f:(fun s k -> if (a lsr k) % 2 = 1 && (b lsr k) % 2 = 1 then s + (1 lsl k) else s), c
  | 5 -> List.fold (List.init 8 ~f:Fn.id) ~init:0 ~f:(fun s k -> if (a lsr k) % 2 <> (b lsr k) % 2 then s + (1 lsl k) else s), c
  | 6 -> b, c
  | _ -> (a / 2) + (if with_carry then 128 * c else 0), a % 2
;;

let all_pairs ~code ~with_carry =
  let sim = Alu_sim.create Alu.create in
  let i = Cyclesim.inputs sim and o = Cyclesim.outputs ~clock_edge:Before sim in
  let set r v = r := Bits.of_int ~width:(Bits.width !r) v in
  let op : M.Compute.op = { code; with_carry; dest = 0; a = 0; b = 1; constant = None; clock_high = false; set_flags = true; last = true } in
  let n = ref 0 in
  set i.code code;
  set i.with_carry (Bool.to_int with_carry);
  for x = 0 to (1 lsl 17) - 1 do
    let a = x land 255 and b = (x lsr 8) land 255 and c = x lsr 16 in
    set i.a a;
    set i.b b;
    set i.c c;
    (* both ways of "set flags": without it the old flags stay, here the three with other values than the new ones *)
    let m = M.Compute.run op ~a ~b ~c:(c = 1) in
    let v, carry = by_the_table ~code ~with_carry ~a ~b ~c in
    if m.value <> v || Bool.to_int m.c <> carry || Bool.( <> ) m.z (v = 0) || Bool.( <> ) m.n (v >= 128)
    then raise_s [%message "the model against the table" (code : int) (a : int) (b : int) (c : int) (m.value : int) (v : int)];
    set i.z (Bool.to_int (not m.z));
    set i.n (Bool.to_int (not m.n));
    set i.set_flags 1;
    Cyclesim.cycle sim;
    let out r = Bits.to_int !r in
    if out o.result <> v || out o.z_next <> Bool.to_int m.z || out o.n_next <> Bool.to_int m.n || out o.c_next <> carry
    then raise_s [%message "the RTL against the model" (code : int) (a : int) (b : int) (c : int) ~rtl:(out o.result : int) (v : int)];
    set i.set_flags 0;
    Cyclesim.cycle sim;
    if out o.result <> v || out o.z_next <> Bool.to_int (not m.z) || out o.n_next <> Bool.to_int (not m.n) || out o.c_next <> c
    then raise_s [%message "a flag changed without set flags" (code : int) (a : int) (b : int) (c : int)];
    Int.incr n
  done;
  !n
;;

let%expect_test "F2.2: every operation, all 65,536 pairs, carry 0 and 1, with and without flags: RTL = model = the table" =
  List.iter
    [ "add", 0, false; "subtract", 1, false; "subtract with borrow", 1, true; "compare", 2, false; "add with carry", 3, false; "and", 4, false
    ; "xor", 5, false; "move", 6, false; "shift right", 7, false; "shift right through carry", 7, true ]
    ~f:(fun (name, code, with_carry) -> printf "%s: %d\n" name (all_pairs ~code ~with_carry));
  [%expect {|
    add: 131072
    subtract: 131072
    subtract with borrow: 131072
    compare: 131072
    add with carry: 131072
    and: 131072
    xor: 131072
    move: 131072
    shift right: 131072
    shift right through carry: 131072
    |}]
;;

(* ---- specs for the rules below ---- *)

open Layout
open Spec

let hex l = String.concat ~sep:" " (List.map l ~f:(Printf.sprintf "%02x"))

(* pin 0 starts the record, pin 1 shifts pin 3 into rx_sr (MSB first), pin 2 goes to "begin" *)
let bit_in = nop |> rx ~pin:3 Rx_op.shift_msb

let ready ?(watch = 0) ?(goto = "rec") ?(action = nop) name =
  loc name ~watch
    [ edge ~goto (always |> pin_hi 0 |> pin_lo 1 |> pin_lo 2) action
    ; edge ~goto:name (always |> pin_hi 1 |> pin_lo 2) bit_in
    ; edge ~goto:"begin" (always |> pin_hi 2) nop
    ]
;;

let stay name = loc name [ edge ~goto:"begin" (always |> pin_hi 2) nop ]

(** A new chip with [t.device] showing [pads]. *)
let chip ?(two = false) ?(role = Role.drive) ?loc ?(prep = ignore) ?(run = true) spec =
  let t = H.create ~internal:true () in
  let n = List.length spec.locs in
  if two
  then (
    H.load ~lane_check:false ~start_b:n t { spec with locs = (Pair.rename "a:" spec).locs @ (Pair.rename "b:" spec).locs };
    H.set t.i.host.dual 1;
    H.set t.i.host.role_b role)
  else H.load ~lane_check:false ~main:n t spec;
  prep t;
  t.device <- (fun ~out:_ ~oe:_ -> 0);
  H.cycles t 4;
  if run then (H.start t ~role ?loc (); H.cycles t 30);
  t
;;

let pads (t : H.t) v = t.device <- (fun ~out:_ ~oe:_ -> v)

(** One context: r0 to r3 and {N, C, Z} in the RTL's own registers. *)
let regs (t : H.t) =
  let r name = match Cyclesim.lookup_reg_by_name t.sim name with Some r -> Cyclesim.Reg.to_int r | None -> failwith ("no register " ^ name) in
  let rtl = List.init 4 ~f:(fun k -> r (Printf.sprintf "f_cmp_o%d" k)) in
  if not (List.equal Int.equal rtl (Array.to_list t.model.regs)) then failwith "r0 to r3: RTL and model differ";
  rtl
;;

let shift_in (t : H.t) v =
  (* a bit per turn *)
  List.iter (List.range 7 (-1) ~stride:(-1)) ~f:(fun k -> pads t (2 lor (((v lsr k) land 1) lsl 3)); H.cycles t (1 + H.get t.i.host.dual));
  pads t 0;
  H.cycles t 6
;;

let flags (t : H.t) = Printf.sprintf "Z%d C%d N%d" (Bool.to_int t.model.z) (Bool.to_int t.model.c) (Bool.to_int t.model.n)

(** Show [v] on the pads and run to the cycle in which the edge fires: the chip's [taken] comes one cycle later. Returns that later cycle's number. *)
let fire t v =
  pads t v;
  H.run_until ~limit:200 t (fun () -> H.getb t.o.status.taken);
  pads t 0;
  t.cycle - 1
;;

let%expect_test "F2.3: the worked example, cycle by cycle, with one context and with two" =
  let spec =
    { name = "sum"
    ; locs =
        [ compute "begin" [ Op.mov (Reg 1) (Const 0xF0); Op.mov (Reg 2) (Const 1) ] ~goto:"ready"
        ; ready "ready" ~action:(nop |> reset 0)
        ; compute "rec" ~cond:Zero ~goto:"zero" ~otherwise:"more"
            [ Op.add ~flags:true (Reg 1) (R 1) Rx; Op.adc (Reg 1) (R 1) (Const 0); Op.sub ~flags:true (Reg 2) (R 2) (Const 1) ]
        ; stay "zero"
        ; stay "more"
        ]
    }
  in
  List.iter [ false; true ] ~f:(fun two ->
    let t = chip ~two spec in
    let step = if two then 2 else 1 in
    shift_in t 0x20;
    let m = t.model in
    (* A's own state: the parked one in B's turn *)
    let state () =
      if two && m.turn <> 0
      then (let h = Option.value_exn m.parked in h.h_regs.(1), h.h_regs.(2), h.h_z, h.h_c, h.h_clocks.(0), h.h_phase)
      else m.regs.(1), m.regs.(2), m.z, m.c, m.clocks.(0), m.phase
    in
    pads t 1;
    H.run_until ~limit:200 t (fun () -> (not two || m.turn = 0) && match state () with _, _, _, _, _, Fetch 0 -> true | _ -> false);
    pads t 0;
    printf "%s: rx_sr 20; the edge fires in 1000\n" (if two then "two contexts, A" else "one context");
    for k = 1 to 10 do
      let r1, r2, z, c, clk, phase = state () in
      let what = match phase with Model.Fetch b -> Printf.sprintf "fetch, beat %d" b | Compute k -> Printf.sprintf "operation %d" k | Eval -> "EVAL" | _ -> "?" in
      printf "%d: %-14s r1 %02x r2 %d Z%d C%d clock %d, location %s\n" (1000 + (k * step)) what r1 r2 (Bool.to_int z) (Bool.to_int c) clk
        (List.nth_exn spec.locs (H.get t.o.status.cur_loc)).name;
      H.cycles t step
    done);
  [%expect {|
    one context: rx_sr 20; the edge fires in 1000
    1001: fetch, beat 0  r1 f0 r2 1 Z0 C0 clock 0, location rec
    1002: fetch, beat 1  r1 f0 r2 1 Z0 C0 clock 1, location rec
    1003: fetch, beat 2  r1 f0 r2 1 Z0 C0 clock 2, location rec
    1004: operation 0    r1 f0 r2 1 Z0 C0 clock 3, location rec
    1005: operation 1    r1 10 r2 1 Z0 C1 clock 4, location rec
    1006: operation 2    r1 11 r2 1 Z0 C1 clock 5, location rec
    1007: fetch, beat 0  r1 11 r2 0 Z1 C0 clock 6, location zero
    1008: fetch, beat 1  r1 11 r2 0 Z1 C0 clock 7, location zero
    1009: fetch, beat 2  r1 11 r2 0 Z1 C0 clock 8, location zero
    1010: EVAL           r1 11 r2 0 Z1 C0 clock 9, location zero
    two contexts, A: rx_sr 20; the edge fires in 1000
    1002: fetch, beat 0  r1 f0 r2 1 Z0 C0 clock 0, location rec
    1004: fetch, beat 1  r1 f0 r2 1 Z0 C0 clock 1, location rec
    1006: fetch, beat 2  r1 f0 r2 1 Z0 C0 clock 2, location rec
    1008: operation 0    r1 f0 r2 1 Z0 C0 clock 3, location rec
    1010: operation 1    r1 10 r2 1 Z0 C1 clock 4, location rec
    1012: operation 2    r1 11 r2 1 Z0 C1 clock 5, location rec
    1014: fetch, beat 0  r1 11 r2 0 Z1 C0 clock 6, location zero
    1016: fetch, beat 1  r1 11 r2 0 Z1 C0 clock 7, location zero
    1018: fetch, beat 2  r1 11 r2 0 Z1 C0 clock 8, location zero
    1020: EVAL           r1 11 r2 0 Z1 C0 clock 9, location zero
    |}]
;;

(* ---- F2.3: n + 3 cycles, and the branch by the flags of the last operation ---- *)

let branches ~two ns =
  let runs = ref 0 in
    List.iter ns ~f:(fun n ->
      (* the last operation compares r0 = 1 with the constant: before it the flags say something else *)
      List.iter [ 0; 1; 2; 0x82 ] ~f:(fun against ->
        let z = against = 1 and c = 1 < against and neg = (1 - against) land 0x80 <> 0 in
        List.iter Op.all_of_cond ~f:(fun cond ->
          let ops = List.init (n - 1) ~f:(fun _ -> Op.add ~flags:true (Reg 3) (R 3) (Const (if z then 1 else 0))) @ [ Op.cmp (R 0) (Const against) ] in
          let spec =
            { name = "branch"
            ; locs = [ compute "begin" [ Op.mov (Reg 0) (Const 1); Op.mov (Reg 3) (Const 0) ] ~goto:"ready"; ready "ready"; compute "rec" ~cond ~goto:"yes" ~otherwise:"no" ops; stay "yes"; stay "no" ] }
          in
          let t = chip ~two spec in
          let step = if two then 2 else 1 in
          pads t 1;
          H.run_until ~limit:100 t (fun () -> H.get t.o.status.cur_loc = 2);
          pads t 0;
          let entered = t.cycle in
          H.run_until ~limit:100 t (fun () -> H.get t.o.status.cur_loc <> 2);
          let took = (t.cycle - entered) / step in
          let holds = match cond with Always -> true | Zero -> z | Not_zero -> not z | Carry -> c | No_carry -> not c | Negative -> neg | Not_negative -> not neg in
          if took <> n + 3 || H.get t.o.status.cur_loc <> if holds then 3 else 4
          then raise_s [%message "wrong" (two : bool) (n : int) (against : int) (cond : Op.cond) (took : int) ~at:(H.get t.o.status.cur_loc : int)];
          Int.incr runs)));
  printf "%d runs\n" !runs
;;

let%expect_test "F2.3: n + 3 cycles for every n and both ways; every condition by the flags the last operation sets: one context" =
  branches ~two:false (List.range 1 8);
  [%expect {| 196 runs |}]
;;

let%expect_test "F2.3: the same with two contexts, n = 1 to 4" =
  branches ~two:true (List.range 1 5);
  [%expect {| 112 runs |}]
;;

let%expect_test "F2.3: the same with two contexts, n = 5 to 7" =
  branches ~two:true (List.range 5 8);
  [%expect {| 84 runs |}]
;;

(* ---- F2.10: the clock macro, every value of clock 0 ---- *)

let clock_part from =
  let spec =
    { name = "clock"
    ; locs =
        [ loc "wait" [ edge ~goto:"read" (always |> pin_hi 0) nop ]
        ; compute "read" (Op.clock ~high:1 ~low:0) ~goto:"wait"
        ]
    }
  in
  let t = chip spec in
  let ck0 = Option.value_exn (Cyclesim.lookup_reg_by_name t.sim "ck0_reg") in
  let m = t.model in
  pads t 1;
  for v = from to from + 8191 do
    H.run_until ~limit:20 t (fun () -> match m.phase with Compute 0 -> true | _ -> false);
    (* clock 0 reads [v] in operation 0, in RTL and model *)
    Cyclesim.Reg.of_int ck0 v;
    m.clocks.(0) <- v;
    H.cycles t 3;
    let r = regs t in
    let got = (List.nth_exn r 1 * 256) + List.nth_exn r 0 in
    if got <> min v 0xFFFE then raise_s [%message "clock 0 read wrong" (v : int) (got : int)]
  done;
  printf "%04x to %04x: every value read right%s\n" from (from + 8191) (if from + 8191 = 0xFFFF then ", 0xffff as 0xfffe" else "")
;;

let%expect_test "F2.10: clock 0 in two bytes, every value (part 1 of 8)" =
  clock_part 0;
  [%expect {| 0000 to 1fff: every value read right |}]
;;

let%expect_test "F2.10: clock 0 in two bytes, every value (part 2 of 8)" =
  clock_part 8192;
  [%expect {| 2000 to 3fff: every value read right |}]
;;

let%expect_test "F2.10: clock 0 in two bytes, every value (part 3 of 8)" =
  clock_part 16384;
  [%expect {| 4000 to 5fff: every value read right |}]
;;

let%expect_test "F2.10: clock 0 in two bytes, every value (part 4 of 8)" =
  clock_part 24576;
  [%expect {| 6000 to 7fff: every value read right |}]
;;

let%expect_test "F2.10: clock 0 in two bytes, every value (part 5 of 8)" =
  clock_part 32768;
  [%expect {| 8000 to 9fff: every value read right |}]
;;

let%expect_test "F2.10: clock 0 in two bytes, every value (part 6 of 8)" =
  clock_part 40960;
  [%expect {| a000 to bfff: every value read right |}]
;;

let%expect_test "F2.10: clock 0 in two bytes, every value (part 7 of 8)" =
  clock_part 49152;
  [%expect {| c000 to dfff: every value read right |}]
;;

let%expect_test "F2.10: clock 0 in two bytes, every value (part 8 of 8)" =
  clock_part 57344;
  [%expect {| e000 to ffff: every value read right, 0xffff as 0xfffe |}]
;;

(* ---- F2.4, F2.14, F2.14a: registers and flags at start, stop, recovery; a run that begins in a compute record ---- *)

let counter_spec =
  { name = "count"
  ; locs =
      [ compute "begin" [ Op.add ~flags:true (Reg 0) (R 0) (Const 0x90); Op.adc ~flags:true (Reg 1) (R 1) (Const 0) ] ~goto:"ready"
      ; loc "ready" ~policy:Policy.recover ~watch:1 [ edge ~goto:"begin" (always |> pin_hi 1) nop ]
      ]
  }
;;

let%expect_test "F2.4, F2.14a: a run and a recovery that begin in a compute record; start clears the registers, a recovery and a stop keep them" =
  let t = chip counter_spec in
  let show what = printf "%-9s %s %s\n" what (hex (regs t)) (flags t) in
  show "started";
  pads t 1; (* a watched change nobody waits for: UNEXPECTED, recover to location 0 *)
  H.cycles t 20;
  show "recovered";
  H.pulse t t.i.host.stop 1;
  H.cycles t 4;
  show "stopped";
  H.start t ();
  H.cycles t 20;
  show "started";
  [%expect {|
    started   90 00 00 00 Z1 C0 N0
    recovered 20 01 00 00 Z0 C0 N0
    stopped   20 01 00 00 Z0 C0 N0
    started   90 00 00 00 Z1 C0 N0
    |}]
;;

let%expect_test "F2.14a: from start, and from a violation, to the first operation and the first EVAL" =
  let t = chip ~run:false counter_spec in
  let until what f = let from = t.cycle in H.run_until ~limit:50 t f; printf "%s: %d cycles\n" what (t.cycle - from) in
  let op0 () = match t.model.phase with Compute 0 -> true | _ -> false and eval () = match t.model.phase with Eval -> true | _ -> false in
  H.set t.i.host.start 1;
  let from = t.cycle in
  H.cycle t;
  H.set t.i.host.start 0;
  H.run_until ~limit:50 t op0;
  printf "start to operation 0: %d\n" (t.cycle - from);
  H.run_until ~limit:50 t eval;
  printf "start to the first EVAL (n = 2, n + 7): %d\n" (t.cycle - from);
  H.cycles t 5;
  pads t 1;
  H.run_until ~limit:50 t (fun () -> H.getb t.o.status.viol);
  (* [viol] is seen one cycle after the violation *)
  until "violation + 1 to operation 0" op0;
  until "operation 0 to the first EVAL" eval;
  [%expect {|
    start to operation 0: 4
    start to the first EVAL (n = 2, n + 7): 9
    violation + 1 to operation 0: 3 cycles
    operation 0 to the first EVAL: 5 cycles
    |}]
;;

let%expect_test "F2.14: start in an operation's cycle wins: no register, flag, tx_sr, cnt or pointer is written; stop lets the operation write" =
  let spec dest =
    { name = "race"
    ; locs = [ loc "ready" [ edge ~goto:"rec" (always |> pin_hi 0) nop ]; compute "rec" [ Op.add ~flags:true dest (R 0) (Const 0x80) ] ~goto:"end"; loc "end" [ edge ~goto:"end" (always |> pin_hi 7) nop ] ]
    }
  in
  List.iter [ "register", Op.Reg 2; "tx_sr", Tx; "cnt", To_count; "pointer", Pointer ] ~f:(fun (name, dest) ->
    List.iter [ "nothing"; "stop"; "start" ] ~f:(fun what ->
      let t = chip ~prep:(fun t -> Table_env.set_table t ~base:0x800 ~size:256) (spec dest) in
      H.set t.i.host.cover_en 0;
      pads t 1;
      H.run_until ~limit:50 t (fun () -> match t.model.phase with Compute 0 -> true | _ -> false);
      pads t 0;
      (match what with
       | "stop" -> H.pulse t t.i.host.stop 1
       | "start" -> H.pulse t t.i.host.start 1
       | _ -> H.cycle t);
      let m = t.model in
      printf "%-8s with %-8s r2 %02x tx_sr %02x cnt %02x pointer %03x %s, %s\n" name what (List.nth_exn (regs t) 2) m.tx_sr (H.get t.o.status.cnt) m.table.ptr (flags t)
        (if H.getb t.o.status.running || (H.cycle t; H.getb t.o.status.running) then "runs, location " ^ Int.to_string (H.get t.o.status.cur_loc) else "stopped");
      H.cycles t 20));
  [%expect {|
    register with nothing  r2 80 tx_sr 00 cnt 00 pointer 000 Z0 C0 N1, runs, location 2
    register with stop     r2 80 tx_sr 00 cnt 00 pointer 000 Z0 C0 N1, stopped
    register with start    r2 00 tx_sr 00 cnt 00 pointer 000 Z0 C0 N0, runs, location 0
    tx_sr    with nothing  r2 00 tx_sr 80 cnt 00 pointer 000 Z0 C0 N1, runs, location 2
    tx_sr    with stop     r2 00 tx_sr 80 cnt 00 pointer 000 Z0 C0 N1, stopped
    tx_sr    with start    r2 00 tx_sr 00 cnt 00 pointer 000 Z0 C0 N0, runs, location 0
    cnt      with nothing  r2 00 tx_sr 00 cnt 80 pointer 000 Z0 C0 N1, runs, location 2
    cnt      with stop     r2 00 tx_sr 00 cnt 80 pointer 000 Z0 C0 N1, stopped
    cnt      with start    r2 00 tx_sr 00 cnt 00 pointer 000 Z0 C0 N0, runs, location 0
    pointer  with nothing  r2 00 tx_sr 00 cnt 00 pointer 080 Z0 C0 N1, runs, location 2
    pointer  with stop     r2 00 tx_sr 00 cnt 00 pointer 080 Z0 C0 N1, stopped
    pointer  with start    r2 00 tx_sr 00 cnt 00 pointer 000 Z0 C0 N0, runs, location 0
    |}]
;;

(* ---- F2.6, F2.7: pin changes ---- *)

let change_spec ?(edges = 1) ?(policy = Policy.halt) n =
  { name = "change"
  ; locs =
      [ loc "ready" [ edge ~goto:"rec" (always |> pin_hi 0) (nop |> reset 0) ]
      ; compute "rec" (List.init n ~f:(fun _ -> Op.mov (Reg 0) (Const 1))) ~goto:"next"
      ; loc "next" ~watch:0x10 ~policy
          (List.init (edges - 1) ~f:(fun k -> edge ~goto:"ready" (always |> pin_hi (5 + k)) nop) @ [ edge ~goto:"end" (always |> rises 4) (nop |> reset 0) ])
      ; loc "end" [ edge ~goto:"end" (always |> pin_hi 7) nop ]
      ]
  }
;;

let%expect_test "F2.7: a watched change in any cycle of the load: an edge that takes it sets clock 0 to its age" =
  List.iter [ 3, 1; 7, 1; 7, 3 ] ~f:(fun (n, edges) ->
    (* the pin changes so that the engine sees it in cycle t + d, the edge into the record firing in t; first EVAL t + n + 7 *)
    let first = n + 7 + if edges > 2 then 2 else 0 in
    let one d =
      let t = chip (change_spec ~edges n) in
      pads t 1;
      let seen = ref 0 in
      (* pads to pins_s: the edge fires 2 cycles after the pad shows it *)
      for k = 0 to 60 do
        if k = d then pads t 0x11;
        H.cycle t;
        if !seen = 0 && H.get t.o.status.cur_loc = 3 then (seen := k; if t.model.clocks.(0) <> max 0 (first - d) then raise_s [%message "age" (n : int) (d : int) (t.model.clocks.(0) : int)])
      done;
      if !seen = 0 then raise_s [%message "the change was lost" (n : int) (d : int)];
      first - d
    in
    let ages = List.map (List.range 1 (first + 3)) ~f:one in
    printf "n = %d, %d edges: ages %s\n" n edges (String.concat ~sep:" " (List.map ages ~f:(fun a -> Int.to_string (max 0 a)))));
  [%expect {|
    n = 3, 1 edges: ages 9 8 7 6 5 4 3 2 1 0 0 0
    n = 7, 1 edges: ages 13 12 11 10 9 8 7 6 5 4 3 2 1 0 0 0
    n = 7, 3 edges: ages 15 14 13 12 11 10 9 8 7 6 5 4 3 2 1 0 0 0
    |}]
;;

let%expect_test "F2.7: a change seen in 1001 that nobody waits for is logged with time 1001; two changes in the record are AMBIGUOUS" =
  let spec = change_spec 3 in
  let spec = { spec with locs = List.map spec.locs ~f:(fun l -> if String.equal l.name "next" then { l with edges = [ edge ~goto:"end" (always |> pin_hi 5) nop ] } else l) } in
  let run toggles =
    let t = chip spec in
    pads t 1;
    let fired = ref 0 in
    for k = 0 to 40 do
      pads t (1 lor if List.count toggles ~f:(fun d -> d <= k) % 2 = 1 then 0x10 else 0);
      H.cycle t;
      if H.getb t.o.status.taken && !fired = 0 then fired := H.get t.o.status.timestamp - 1
    done;
    List.iter (H.drain_vlog t) ~f:(fun v -> printf "%s in location %s at %d\n" (H.kind_name v.kind) (List.nth_exn spec.locs v.loc).name (1000 + v.ts - !fired))
  in
  run [ 1 ];
  run [ 6 ];
  run [ 2; 5 ];
  [%expect {|
    UNEXPECTED in location next at 1001
    UNEXPECTED in location next at 1006
    AMBIGUOUS in location next at 1005
    |}]
;;

(* ---- F2.9: the table ---- *)

let content k = ((k * 7) + 3) land 0xFF
let with_table ?(size = 256) t = Table_env.fill t ~base:0x800 (List.init 256 ~f:content); Table_env.set_table t ~base:0x800 ~size

let%expect_test "F2.9: a table byte as a source stays; two pointer writes are one read; a byte read too early is 0xFF with tbl_late" =
  let spec ~wait =
    { name = "table"
    ; locs =
        [ loc "begin" [ edge ~goto:"rec" (always |> pin_hi 0 |> after 20) nop ]
        ; compute "rec" [ Op.mov (Reg 0) Table; Op.add (Reg 1) (R 0) Table; Op.mov Pointer (Const 0); Op.mov Pointer (Const 0x25) ] ~goto:(if wait > 0 then "wait" else "get")
        ; loc "wait" [ edge ~goto:"get" (always |> after wait) nop ]
        ; compute "get" [ Op.mov (Reg 2) Table; Op.mov (Reg 3) Table ] ~goto:"end"
        ; loc "end" [ edge ~goto:"end" (always |> pin_hi 7) nop ]
        ]
    }
  in
  (* the reads of the store port: one per pointer pair *)
  List.iter [ 60, "in time"; 0, "too early" ] ~f:(fun (wait, name) ->
    let t = chip ~prep:with_table (spec ~wait) in
    pads t 1;
    let reads = ref 0 and was = ref false in
    for _ = 1 to 120 do
      H.cycle t;
      let now = Option.is_some t.model.table.coming in
      if now && not !was then Int.incr reads;
      was := now
    done;
    printf "%s: %s, want %02x %02x and %02x; pointer %02x, %d reads of the byte, late %b\n" name (hex (regs t)) (content 0) (2 * content 0 land 0xFF) (content 0x25) t.model.table.ptr !reads
      (H.getb t.o.status.tbl_late));
  [%expect {|
    in time: 03 06 06 06, want 03 06 and 06; pointer 25, 1 reads of the byte, late false
    too early: 03 06 ff 06, want 03 06 and 06; pointer 25, 1 reads of the byte, late true
    |}]
;;

let%expect_test "F2.9: without the table's ownership: 0xFF, no write, own_err 5" =
  let spec =
    { name = "foreign"; locs = [ compute "rec" [ Op.mov (Reg 0) Table; Op.mov Pointer (Const 9) ] ~goto:"end"; loc "end" [ edge ~goto:"end" (always |> pin_hi 7) nop ] ] }
  in
  List.iter [ 0, "A"; 16, "B" ] ~f:(fun (owners, who) ->
    let t = chip ~two:true ~prep:(fun t -> with_table t; H.set t.i.host.owners owners) spec in
    let a, b = if t.model.turn = 0 then t.model.regs, (Option.value_exn t.model.parked).h_regs else (Option.value_exn t.model.parked).h_regs, t.model.regs in
    let what = H.get t.o.status.own_err_what in
    printf "the table is %s's: A read %02x, B read %02x, pointer %d; own_err %b, part %d by %s\n" who a.(0) b.(0) t.model.table.ptr (H.getb t.o.status.own_err) (what land 7)
      (if what lsr 3 = 1 then "B" else "A"));
  [%expect {|
    the table is A's: A read 03, B read ff, pointer 9; own_err true, part 5 by B
    the table is B's: A read ff, B read 03, pointer 9; own_err true, part 5 by A
    |}]
;;

(* ---- F2.5, F2.11, F2.12: the header's actions, coverage, the Check role ---- *)

let%expect_test "F2.5, F2.12: the entry action comes before operation 0; in Check its pins do nothing and the operations run" =
  let spec =
    { name = "entry"
    ; locs =
        [ ready "begin" ~action:nop
        ; compute "rec" ~entry:(nop |> set 5 true |> reset 1 |> cnt Cnt_op.load_a) [ Op.add To_count Count (Const 0x10); Op.mov (Reg 0) Count; Op.mov (Reg 1) Clock_low; Op.mov Tx (R 0) ] ~goto:"end"
        ; loc "end" [ edge ~goto:"end" (always |> pin_hi 7) nop ]
        ]
    }
  in
  List.iter [ "Drive", Role.drive; "Check", Role.check ] ~f:(fun (name, role) ->
    let t = chip ~role spec in
    pads t 1;
    H.cycles t 40;
    printf "%s: pin 5 out %d oe %d, cnt %02x, r0 %02x, clock 0 read in operation 2 %b, tx_sr %02x\n" name ((H.get t.o.pins_out lsr 5) land 1) ((H.get t.o.pins_oe lsr 5) land 1)
      (H.get t.o.status.cnt) (List.hd_exn (regs t)) (List.nth_exn (regs t) 1 > 2) t.model.tx_sr);
  [%expect {|
    Drive: pin 5 out 1 oe 1, cnt 17, r0 17, clock 0 read in operation 2 true, tx_sr 17
    Check: pin 5 out 0 oe 0, cnt 17, r0 17, clock 0 read in operation 2 true, tx_sr 17
    |}]
;;

let%expect_test "F2.11: coverage: entry 0 the true way, entry 1 the other, clock 0 of the last operation" =
  let spec =
    { name = "loop"
    ; locs =
        [ compute "begin" [ Op.mov (Reg 0) (Const 5) ] ~goto:"tick"
        ; loc "tick" [ edge ~goto:"rec" always (nop |> reset 0) ]
        ; compute "rec" ~cond:Zero ~goto:"end" ~otherwise:"tick" [ Op.mov (Reg 1) (R 0); Op.sub ~flags:true (Reg 0) (R 0) (Const 1) ]
        ; loc "end" [ edge ~goto:"end" (always |> pin_hi 7) nop ]
        ]
    }
  in
  let t = chip ~run:false spec in
  H.clear_coverage t;
  H.set t.i.host.cover_en 1;
  H.start t ();
  H.cycles t 100;
  H.pulse t t.i.host.stop 1;
  H.cycles t 6;
  List.iter [ 0, 0; 0, 1; 2, 0; 2, 1 ] ~f:(fun (loc, e) ->
    let n, lo, hi = H.coverage t ~loc ~e in
    printf "%s entry %d: %d times%s\n" (List.nth_exn spec.locs loc).name e n (if n = 0 then "" else Printf.sprintf ", clock 0 %d to %d" lo hi));
  [%expect {|
    begin entry 0: 1 times, clock 0 3 to 3
    begin entry 1: 0 times
    rec entry 0: 1 times, clock 0 4 to 4
    rec entry 1: 4 times, clock 0 4 to 4
    |}]
;;

(* ---- F2.13: what the compiler and the loader refuse, and what the chip does with it ---- *)

let refusals spec =
  match Spec.compile ~warn:(printf "warning: %s\n") spec with
  | (_ : Bits.t array) -> printf "taken\n"
  | exception e -> printf "%s\n" (Sexp.to_string_hum (Exn.sexp_of_t e))
;;

let%expect_test "F2.6 to F2.9, F2.13: the compiler's refusals and warnings" =
  let one name ?cond ?prescale ops =
    printf "%s: " name;
    refusals { name = "s"; locs = [ loc "a" [ edge ~goto:"c" (always |> after 100) (nop |> reset 0) ]; compute "c" ?cond ?prescale ops ~goto:"z"; loc "z" [ edge ~goto:"a" (always |> after 100) (nop |> reset 0) ] ] }
  in
  let nop1 = Op.mov (Reg 0) (Const 0) in
  one "eight operations" (List.init 8 ~f:(fun _ -> nop1));
  one "none" [];
  one "a compare without flags" [ { (Op.cmp (R 0) (R 1)) with set_flags = false } ];
  one "carry on an and" [ { (Op.and_ (Reg 0) (R 0) (R 1)) with with_carry = true } ];
  one "a constant first" [ Op.sub (Reg 0) (Const 1) (R 0) ];
  one "the wires" [ Op.mov Wires (R 0) ];
  one "the clock macro with a prescaler" ~prescale:Prescale.div8 (Op.clock ~high:1 ~low:0);
  one "the table after a pointer write" [ Op.mov Pointer (Const 1); Op.mov (Reg 0) Table ];
  (match Spec.records { name = "s"; locs = [ compute "c" [ Op.mov Pointer (Const 1); Op.mov (Reg 0) Table ] ~goto:"c" ] } with
   | (_ : Bits.t array) -> printf "taken\n"
   | exception e -> printf "the same without the distances: %s\n" (Sexp.to_string_hum (Exn.sexp_of_t e)));
  one "good" [ nop1 ];
  let ways name locs = printf "%s: " name; refusals { name = "s"; locs } in
  let c ?otherwise ?cond name n goto = compute name ?otherwise ?cond (List.init n ~f:(fun _ -> nop1)) ~goto in
  let a ?(goto = "c") ?(watch = 0) () = loc "a" ~watch [ edge ~goto (always |> after 100) (nop |> reset 0) ] in
  let z ?(watch = 1) ?(more = 0) () =
    loc "z" ~watch (List.init more ~f:(fun k -> edge ~goto:"z" (always |> pin_hi (k + 2)) nop) @ [ edge ~goto:"a" (always |> rises 0) nop; edge ~goto:"a" (always |> after 200) (nop |> reset 0) ])
  in
  ways "3 + 3 operations, age 15" [ a (); c "c" 3 "d"; c "d" 3 "z"; z () ];
  ways "3 + 4 operations, age 16" [ a (); c "c" 3 "d"; c "d" 4 "z"; z () ];
  ways "7 operations before an overflow location, age 15" [ a (); c "c" 7 "z"; z ~more:1 () ];
  ways "2 + 3 operations before an overflow location, age 16" [ a (); c "c" 2 "d"; c "d" 3 "z"; z ~more:1 () ];
  ways "a loop of records" [ a (); c "c" 1 "d"; c "d" 1 "c" ~cond:Zero ~otherwise:"z"; z () ];
  ways "a watched pin out of sight" [ a ~watch:4 (); c "c" 3 "z"; z () ];
  ways "a window that is over" [ a (); c "c" 3 "y"; loc "y" [ edge ~goto:"a" (always |> window 0 8) nop; edge ~goto:"a" (always |> after 20) nop ] ];
  ways "a window that is just open" [ a (); c "c" 3 "y"; loc "y" [ edge ~goto:"a" (always |> window 0 9) nop; edge ~goto:"a" (always |> after 20) nop ] ];
  ways "an invariant that is over" [ a (); c "c" 3 "y"; loc "y" ~inv:(0, 8) [ edge ~goto:"a" (always |> pin_hi 1) nop ] ];
  [%expect {|
    eight operations: ("compute record" (t.name s) (l.name c) (errs ("8 operations: 1 to 7")))
    none: ("compute record" (t.name s) (l.name c) (errs ("0 operations: 1 to 7")))
    a compare without flags: ("compute record" (t.name s) (l.name c)
     (errs ("operation 0: a compare without flags does nothing")))
    carry on an and: ("compute record" (t.name s) (l.name c)
     (errs ("operation 0: only a subtract and a shift take the carry this way")))
    a constant first: ("compute record" (t.name s) (l.name c)
     (errs ("operation 0: a constant can be the second source only")))
    the wires: ("compute record" (t.name s) (l.name c)
     (errs ("operation 0: the wires come with stage 3")))
    the clock macro with a prescaler: ("compute record" (t.name s) (l.name c)
     (errs
      ("operation 0: clock 0 in two bytes with a prescaler: it may not count between the two reads")))
    the table after a pointer write: ("compute record" (t.name s) (l.name c)
     (errs
      ("operation 1: reads the table after a pointer write in the same record: the byte cannot be there yet")))
    the same without the distances: ("compute record" (t.name s) (l.name c)
     (errs
      ("operation 1: reads the table after a pointer write in the same record: the byte cannot be there yet")))
    good: taken
    3 + 3 operations, age 15: taken
    3 + 4 operations, age 16: ("spec check"
     (errs
      ("s: location z: a pin change can be 16 cycles old after the compute records c, d, at most 15")))
    7 operations before an overflow location, age 15: taken
    2 + 3 operations before an overflow location, age 16: ("spec check"
     (errs
      ("s: location z: a pin change can be 16 cycles old after the compute records c, d, at most 15")))
    a loop of records: ("spec check"
     (errs
      ("s: location c: a loop of compute records alone (c)"
       "s: location d: a loop of compute records alone (d)")))
    a watched pin out of sight: warning: s: pin 2 is not watched for 9 cycles between a and z
    taken
    a window that is over: warning: s: location y edge 0: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)
    ("spec check"
     (errs
      ("s: location y edge 0: its window (up to 8) is over before it counts, clock 0 reads 9 after c")))
    a window that is just open: taken
    an invariant that is over: ("spec check"
     (errs
      ("s: location y: its invariant (at most 8) is over before its first check, clock 0 reads 9 after c")))
    |}]
;;

(* ---- F2.13: the loader ---- *)

(* The distances are the rules' own (Data table: 7 cycles after a load or a pointer write with no packet lane, 12 with stores; two contexts 6 and 10 turns);
   operation o of the first record after a start comes in cycle 4 + o. *)
let%expect_test "F2.9: the first operation that may use the table after a start, exactly; none with the table off" =
  let takes ?(tbl = true) ?(contexts = 1) ?(stores = false) ~first op =
    let nop1 = Op.mov (Reg 0) (Const 0) in
    let spec =
      { name = "s"
      ; locs =
          [ compute "c" (List.init first ~f:(fun _ -> nop1) @ [ op ]) ~goto:"z"
          ; loc "z" ~entry:(nop |> reset 0) [ edge ~goto:"z" (always |> after 1000) (if stores then nop |> tbl_store |> reset 0 else nop |> reset 0) ]
          ]
      }
    in
    match Spec.compile ~warn:ignore ~host:{ Spec.Host.default with tbl; pkt_lanes = 0 } ~contexts spec with
    | (_ : Bits.t array) -> true
    | exception _ -> false
  in
  List.iter [ "a source", Op.mov (Reg 0) Table; "a pointer write", Op.mov Pointer (R 0) ] ~f:(fun (what, op) ->
    List.iter [ 1, false, 7 - 4; 1, true, 12 - 4; 2, false, 6 - 4; 2, true, 10 - 4 ] ~f:(fun (contexts, stores, least) ->
      let ok = List.filter (List.init 7 ~f:Fn.id) ~f:(fun first -> takes ~contexts ~stores ~first op) in
      let rule = List.filter (List.init 7 ~f:Fn.id) ~f:(fun first -> first >= least) in
      printf "%s, %d context(s)%s: operations %s%s\n" what contexts (if stores then ", the spec stores" else "") (if List.is_empty ok then "none" else String.concat ~sep:" " (List.map ok ~f:Int.to_string))
        (if List.equal Int.equal ok rule then "" else " BUT THE RULE SAYS OTHERWISE"));
    printf "%s with the table off: %s\n" what (if takes ~tbl:false ~first:6 op then "TAKEN" else "refused"));
  [%expect {|
    a source, 1 context(s): operations 3 4 5 6
    a source, 1 context(s), the spec stores: operations none
    a source, 2 context(s): operations 2 3 4 5 6
    a source, 2 context(s), the spec stores: operations 6
    a source with the table off: refused
    a pointer write, 1 context(s): operations 3 4 5 6
    a pointer write, 1 context(s), the spec stores: operations none
    a pointer write, 2 context(s): operations 2 3 4 5 6
    a pointer write, 2 context(s), the spec stores: operations 6
    a pointer write with the table off: refused
    |}]
;;

let%expect_test "rule 24c: a table byte as a source after a wait, in a spec that stores: every path at its own length" =
  let spec ?(short = false) wait =
    { name = "w"
    ; locs =
        [ loc "a" (edge ~goto:"b" (always |> pin_lo 1) nop :: (if short then [ edge ~goto:"c" (always |> pin_hi 1) nop ] else []))
        ; loc "b" ~entry:(nop |> reset 0) ~inv:(0, 200) ~policy:Policy.recover [ edge ~goto:"c" (always |> after wait) nop ]
        ; compute "c" [ Op.mov (Reg 0) Table; Op.add ~flags:true (Reg 1) (R 0) (Const 1) ] ~goto:"d"
        ; loc "d" ~entry:(nop |> reset 0) [ edge ~goto:"e" (always |> after 30) (nop |> tbl_store) ]
        ; loc "e" [ edge ~goto:"e" (always |> pin_hi 7) nop ]
        ]
    }
  in
  let host = { Spec.Host.default with tbl = true; pkt_lanes = 0 } in
  let verdict s = match Spec.table_spacing ~lanes:0 s with [] -> "accepted" | e -> String.concat ~sep:"; " e in
  List.iter [ 0; 1; 2; 3; 20 ] ~f:(fun w -> printf "wait %d: %s\n" w (verdict (spec w)));
  printf "wait 20, and a second way that does not wait: %s\n" (verdict (spec ~short:true 20));
  (* the byte in the RTL and the model, and what goes wrong when the host starts in the record all the same *)
  let run ?loc s =
    let t = chip ?loc ~prep:(fun t -> H.apply_host t host; with_table t) s in
    H.cycles t 80;
    printf "  r0 %02x, want %02x; late %b\n" (List.hd_exn (regs t)) (content 0) (H.getb t.o.status.tbl_late)
  in
  let s = spec 20 in
  ignore (Spec.compile ~warn:ignore ~host s : Bits.t array);
  printf "started in a:\n";
  run s;
  printf "started in c, past the loader:\n";
  run ~loc:2 s;
  let i = Loader.of_spec ~host s in
  List.iteri s.locs ~f:(fun k l ->
    let r ?(start = 0) ?(recover = 0) () = match Loader.check_entry i ~packet_lanes:0 ~start ~recover () with Ok () -> "yes" | Error e -> e in
    printf "%s: start %s; recover %s\n" l.name (r ~start:k ()) (r ~recover:k ()));
  [%expect {|
    wait 0: accepted
    wait 1: accepted
    wait 2: accepted
    wait 3: accepted
    wait 20: accepted
    wait 20, and a second way that does not wait: w: location c operation 0 can fire 8 cycles after a start at location a: a table operation needs 12 (0 packet lanes)
    started in a:
      r0 03, want 03; late false
    started in c, past the loader:
      r0 ff, want 03; late true
    a: start yes; recover yes
    b: start yes; recover yes
    c: start location 2 as start location: a table operation can follow too soon with 0 packet lanes; recover location 2 as recover location: a table operation can follow too soon with 0 packet lanes
    d: start yes; recover yes
    e: start yes; recover yes
    |}]
;;

let%expect_test "F2.13: the loader's refusals, one field at a time" =
  let spec =
    { name = "l"
    ; locs = [ loc "a" [ edge ~goto:"c" (always |> pin_hi 0) nop ]; compute "c" [ Op.add (Reg 0) (R 0) Rx; Op.cmp (R 0) (Const 7) ] ~cond:Zero ~goto:"a" ~otherwise:"z"; loc "z" [ edge ~goto:"a" (always |> pin_hi 1) nop ] ]
    }
  in
  let i = Loader.of_spec spec in
  let try_ name sets =
    let store = Array.of_list i.store in
    (* record 1, bits [at .. at + n - 1] *)
    List.iter sets ~f:(fun (at, n, v) ->
      for k = 0 to n - 1 do
        let b = 32 + ((at + k) / 8) and m = 1 lsl ((at + k) % 8) in
        store.(b) <- (if (v lsr k) land 1 = 1 then store.(b) lor m else store.(b) land lnot m)
      done);
    let store = Array.to_list store in
    let j = { i with store } in
    printf "%s: %s\n" name (match Loader.compute_faults j with None -> "taken" | Some e -> e)
  in
  printf "record 1: %s\n" (hex (List.sub i.store ~pos:32 ~len:32)); (* host/test_host.py has the same record and the same list *)
  try_ "as compiled" [];
  try_ "reserved bit" [ 247, 1, 1 ];
  try_ "condition 7" [ 224, 4, 7 ];
  try_ "condition 9" [ 224, 4, 9 ];
  try_ "a watch mask" [ 41, 8, 4 ];
  try_ "an invariant" [ 23, 2, 0 ];
  try_ "ovf" [ 55, 1, 1 ];
  try_ "the true target" [ 228, 6, 63 - 3 ];
  try_ "the false target" [ 234, 6, 63 - 40 ];
  try_ "an operation after the last" [ 104, 24, 6 ];
  try_ "no last" [ 103, 1, 0 ];
  try_ "carry on an add" [ 59, 1, 1 ];
  try_ "constant bits without a use" [ 56 + 15, 1, 1 ];
  try_ "the clock's byte without the clock" [ 56 + 14, 1, 1 ];
  try_ "the clock's high byte" [ 56 + 14, 1, 1; 56 + 10, 3, 7 ];
  try_ "a shift with a constant" [ 80, 3, 7 ];
  try_ "the wires" [ 60, 3, 7 ];
  [%expect {|
    record 1: 00 00 80 01 00 00 06 00 10 00 02 e0 c1 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 f1 f7 00 00
    as compiled: taken
    reserved bit: compute record 1: reserved bits are set
    condition 7: compute record 1: an unknown condition
    condition 9: compute record 1: an unknown condition
    a watch mask: compute record 1: a watch mask, an invariant or an overflow record
    an invariant: compute record 1: a watch mask, an invariant or an overflow record
    ovf: compute record 1: a watch mask, an invariant or an overflow record
    the true target: compute record 1: a target outside the spec
    the false target: compute record 1: a target outside the spec
    an operation after the last: compute record 1: operations after the last one
    no last: taken
    carry on an add: compute record 1: operation 0: carry on an operation that has none
    constant bits without a use: compute record 1: operation 0: a constant without a use
    the clock's byte without the clock: compute record 1: operation 0: a constant without a use
    the clock's high byte: taken
    a shift with a constant: compute record 1: operation 1: a constant without a use
    the wires: compute record 1: operation 0: a destination this chip does not have
    |}]
;;
