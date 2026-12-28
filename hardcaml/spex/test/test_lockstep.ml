(* Constrained-random lockstep: random specs, random pin activity, random host
   traffic, all roles, coverage on and off. The harness compares every output of
   the RTL with the reference model on every cycle. The last three tests put data table operations on random edges (version 3) and have floors on what they reach.
   Planted bugs: mutation/mutate.py, "table: ...". *)

open! Base
open! Stdio
open Spex
module H = Harness

let random_spec rs =
  let int n = Random.State.int rs n in
  let nlocs = 1 + int 8 in
  let name k = Printf.sprintf "l%d" k in
  let window () =
    match int 4 with
    | 0 -> 0, Spec.max_clock
    | 1 ->
      let lo = int 40 in
      lo, lo
    | 2 ->
      let lo = int 40 in
      lo, lo + int 20
    | _ -> int 10, Spec.max_clock
  in
  let action () : Spec.action =
    let tx_pin = if int 3 = 0 then Some (int 8) else None in
    { drive_mask = int 256
    ; out_val = int 256
    ; out_oe = int 256
    ; tx_pin
    ; lane_cmd = (if Option.is_none tx_pin && int 3 = 0 then 1 + int 7 else 0)
    ; reset = List.filter [ 0; 1; 2 ] ~f:(fun _ -> int 2 = 0)
    ; tx_op = int 4
    ; rx_op = int 4
    ; rx_pin = int 8
    ; cnt_op = int 4
    ; tbl = 0 (* rx_pin above holds every code already *)
    }
  in
  let edge () : Spec.edge =
    let lo, hi = window () in
    let mask = if int 2 = 0 then 0 else int 256 in
    { guard =
        { mask
        ; value = int 256 land mask
        ; changed = (if int 3 = 0 then int 256 else 0)
        ; clk = int 4
        ; lo
        ; hi
        ; flag = (if int 2 = 0 then 0 else int 16)
        ; flag_inv = int 2 = 0
        }
    ; action = action ()
    ; stress = int 4
    ; goto = name (int nlocs)
    }
  in
  let loc k : Spec.loc =
    { name = name k
    ; entry = { (action ()) with tx_pin = None; rx_op = 0; lane_cmd = 0 }
    ; inv = (if int 3 = 0 then Some (int 4, int 60) else None)
    ; watch = (if int 3 = 0 then int 256 else 0)
    ; policy = (match int 4 with 3 -> Layout.Policy.halt | p -> p) (* until version 4 policy 3 halted *)
    ; accepting = int 2 = 0
    ; irq = int 4 = 0
    ; prescale = (if int 4 = 0 then 1 + int 3 else 0)
    ; edges = List.init (int 5) ~f:(fun _ -> edge ())
    ; compute = None
    }
  in
  { Spec.name = "random"; locs = List.init nlocs ~f:loc }
;;

(** The spec with table operations on two edges in three (raw encodings, the refused combinations with a commit or crc_init bit too), guards that
    are often true, and mostly policies that keep it running. *)
let with_table ~seed (spec : Spec.t) =
  let rs = Random.State.make [| seed; 37 |] in
  let int n = Random.State.int rs n in
  let edge (e : Spec.edge) =
    let guard = if int 3 = 0 then e.guard else { e.guard with mask = e.guard.mask land (1 lsl int 8); changed = 0; lo = int 12; hi = Spec.max_clock; flag = 0 } in
    let guard = { guard with value = guard.value land guard.mask } in
    let action =
      match int 6 with
      | 0 | 1 -> e.action
      | 2 -> { e.action with rx_op = Layout.Rx_op.push; rx_pin = 4 + int 4 }
      | k -> { e.action with rx_op = 0; tx_pin = None; rx_pin = (4 * int 2) + k - 2; tx_op = (if int 3 = 0 then e.action.tx_op else 1 + int 2) }
    in
    { e with guard; action }
  in
  let n = List.length spec.locs in
  (* and one more edge per location that only waits a few cycles, so that no run stands still; in one spec of four it stores as soon as it
     can, so that with busy packet lanes a store finds another waiting: locations 0 and 1 start the lanes, the rest loops without them *)
  let stores = int 4 = 0 in
  let onward k =
    let code = 1 + int 3 in
    let action = { Spec.nop with rx_pin = code; tx_op = (if code = 3 then 1 + int 2 else 0); reset = [ 0 ] } in
    let action = if stores || int 4 = 0 then { Spec.nop with rx_op = Layout.Rx_op.push; rx_pin = 4; reset = [ 0 ]; lane_cmd = (if stores && n > 2 && k < 2 then 1 + (4 * k) else 0) } else action in
    { (Spec.edge ~goto:(List.nth_exn spec.locs (if stores && n > 2 then (if k < 2 then k + 1 else 2 + int (n - 2)) else int n)).name Spec.(always |> after (if stores then 0 else int 14)) action) with stress = int 4 }
  in
  { spec with
    locs =
      List.mapi spec.locs ~f:(fun k l ->
        { l with policy = (if int 4 = 0 then l.policy else 1 + int 2); prescale = 0; edges = (if stores then [] else List.take (List.map l.edges ~f:edge) 3) @ [ onward k ] })
  }
;;

(** The spec with up to six compute records of random legal operations among its locations, and half its edges into them (version 4, F2). *)
let with_ops ?(wires = false) ~seed (spec : Spec.t) =
  let rs = Random.State.make [| seed; 43 |] in
  let int n = Random.State.int rs n in
  let extra = 1 + int 6 in
  let names = List.map spec.locs ~f:(fun l -> l.name) @ List.init extra ~f:(Printf.sprintf "c%d") in
  let any () = List.nth_exn names (int (List.length names)) in
  let op () : Spec.Op.t =
    let code = int 8 in
    let high = int 2 = 0 in
    let source () : Spec.Op.source =
      match int 9 with 4 -> Rx | 5 | 8 -> Table | 6 -> Count | 7 -> if high then Clock_high else Clock_low | r -> R r
    in
    let b () : Spec.Op.source = if int 3 = 0 then Const (int 256) else source () in
    let a = if code = Layout.Compute.Op.move then None else Some (source ()) in
    let b = if code = Layout.Compute.Op.shr then None else Some (b ()) in
    let a = match a, b with Some Clock_high, Some (Const _) -> Some Spec.Op.Clock_low | _ -> a in
    { code
    ; with_carry = (code = Layout.Compute.Op.shr || code = Layout.Compute.Op.sub) && int 2 = 0
    ; dest = (if code = Layout.Compute.Op.cmp then Nowhere else match int 8 with 4 -> Tx | 5 -> To_count | 6 -> Pointer | 7 -> if wires then Wires else Reg 0 | r -> Reg r)
    ; a
    ; b
    ; set_flags = code = Layout.Compute.Op.cmp || int 3 <> 0
    }
  in
  let conds = Array.of_list Spec.Op.all_of_cond in
  let record k =
    let ops = List.init (1 + int 7) ~f:(fun _ -> op ()) in
    (* the compiler's refusals that random draws would run into: a byte read after a pointer write *)
    let _, ops =
      List.fold_map ops ~init:false ~f:(fun moved (o : Spec.Op.t) ->
        let o = if moved && Spec.Op.reads_table o then { o with a = Option.map o.a ~f:(fun _ -> Spec.Op.R 1); b = Option.map o.b ~f:(fun _ -> Spec.Op.R 2) } else o in
        moved || Spec.Op.moves_pointer o, o)
    in
    let entry = if int 2 = 0 then Spec.nop else { Spec.nop with drive_mask = int 256; out_val = int 256; out_oe = int 256; reset = List.filter [ 0; 1; 2 ] ~f:(fun _ -> int 3 = 0); tx_op = int 4; cnt_op = int 4 } in
    Spec.compute (Printf.sprintf "c%d" k) ~entry ~accepting:(int 2 = 0) ~irq:(int 4 = 0) ops ~cond:conds.(int (Array.length conds)) ~goto:(any ()) ~otherwise:(any ())
  in
  let edge (e : Spec.edge) = if int 2 = 0 then { e with goto = Printf.sprintf "c%d" (int extra) } else e in
  { spec with
    locs =
      List.map spec.locs ~f:(fun l -> { l with policy = (if int 3 = 0 then l.policy else 1 + int 2); edges = List.map l.edges ~f:edge })
      @ List.init extra ~f:record
  }
;;

let lane_active = ref 0
let wait_used = ref 0
let sweeps_matched = ref 0
let runs_start_refused = ref 0
let runs_with_drops = ref 0
let runs_with_collision = ref 0

(* the order's section 4 (2026-12-15): runs with the store port kept busy by packet mode *)
let pkt_reads = ref 0

(** V4 runs: cycles with a lane hunting, with a found pattern, with a data bit after it. *)
let align_seen = [| 0; 0; 0 |]

(* version 3: runs with the data table. What happened in them, by [Model.table_event], and stores that waited when a run ended *)
let table_seen : (Model.table_event * int ref) list =
  Model.[ Home, ref 0; Addr, ref 0; Load, ref 0; Load_early, ref 0; Store, ref 0; Store_protected, ref 0; Store_busy, ref 0; Store_refused, ref 0 ]
let table_wait_at_end = ref 0
let table_read_cancelled = ref 0
let table_wraps = ref 0
let table_settings_refused = ref 0

(* version 3: runs with two contexts. Clocks or runs in which each case came up *)
let two_seen = Hashtbl.create (module String)
let saw name b = if b then Hashtbl.incr two_seen name

(* compute records: what an operation's turn met, counted from the model's state before the clock *)
let ops_seen = Hashtbl.create (module String)
let met name b = if b then Hashtbl.incr ops_seen name

let count_op (t : H.t) =
  let m = t.model in
  (* whose turn comes: with two contexts the parked one's *)
  let dual = H.get t.i.host.dual = 1 in
  let phase, loc_state =
    match m.parked with
    | Some h when dual && m.two -> h.h_phase, Some h
    | _ -> m.phase, None
  in
  match phase with
  | Model.Compute k ->
    let beats, changed, z, c, n = match loc_state with Some h -> h.h_beats, h.h_changed, h.h_z, h.h_c, h.h_n | None -> m.beats, m.changed, m.z, m.c, m.n in
    let record = Hardcaml.Bits.concat_lsb (Array.to_list beats) in
    let o = Model.Compute.op_of record k in
    let cond, _, _ = Model.Compute.branch_of record in
    met (Printf.sprintf "operation %d" o.code) true;
    met (Printf.sprintf "place %d" k) true;
    met "with carry, C set" (o.with_carry && c);
    met (Printf.sprintf "to %d" o.dest) (Model.Compute.writes o);
    met (Printf.sprintf "from %d" o.a) (Model.Compute.reads_a o);
    met (Printf.sprintf "from %d" o.b) (Model.Compute.reads_b o);
    met "clock high" o.clock_high;
    met "flags kept" (not o.set_flags);
    met "a change waits" (changed <> 0);
    met "stop in an operation" (H.getb t.i.host.stop);
    met "start in an operation" (H.getb t.i.host.start && m.image_valid);
    met (Printf.sprintf "condition %d" cond) (o.last);
    met "first operation of B" (k = 0 && dual && m.turn = 0);
    ignore (z, n)
  | _ -> ()
;;

(* any bits at all in the compute records, but for the header: no content may hurt (F2.13) *)
let scramble (t : H.t) ~seed =
  let rs = Random.State.make [| seed; 47 |] in
  let int n = Random.State.int rs n in
  let random w = Hardcaml.Bits.concat_lsb (List.init w ~f:(fun _ -> Hardcaml.Bits.of_int ~width:1 (int 2))) in
  let m = t.model in
  for r = 0 to m.spec_locs - 1 do
    let w = m.rec_mem.(2 * r) in
    if Hardcaml.Bits.to_int (Hardcaml.Bits.select w 50 49) = Layout.Policy.compute
    then (
      H.write_word t (2 * r) (Hardcaml.Bits.concat_lsb [ Hardcaml.Bits.select w 54 0; random 73 ]);
      (* the targets, bits 228 and 234, stored inverted: mostly a location of the spec, or a run would soon end in a halt *)
      let target () = if int 8 = 0 then int 64 else 63 - int (min m.main_locs m.main_b) in
      let b = random 128 in
      let targets = Hardcaml.Bits.of_int ~width:12 (target () lor (target () lsl 6)) in
      H.write_word t ((2 * r) + 1) (Hardcaml.Bits.concat_lsb [ Hardcaml.Bits.select b 99 0; targets; Hardcaml.Bits.select b 127 112 ]))
  done;
  H.set t.i.host.crc_expect (Model.store_crc32 ~words:(2 * m.spec_locs) m.rec_mem);
  H.pulse t t.i.host.crc_expect_we 1;
  H.verify t
;;

let run_one ?(more = false) ?(ops = false) ?(any_bits = false) ?(two = false) ?(packet = false) ?(table = false) ?(trace = false) ?(clock = false) ?(compare = false) ?(align = false) ~seed ~cycles () =
  let rs = Random.State.make [| seed |] in
  let int n = Random.State.int rs n in
  let t = H.create ~internal:trace () in
  let spec = random_spec rs in
  let spec = if table then with_table ~seed spec else spec in
  let spec = if ops then with_ops ~wires:more ~seed spec else spec in
  (* F3 runs must go on, or no pin or wire moves: hardly a halt, and one more edge per location that only waits *)
  let spec =
    if not more
    then spec
    else (
      let lrs = Random.State.make [| seed; 59 |] in
      let lint n = Random.State.int lrs n in
      let n = List.length spec.locs in
      let onward () = Spec.(edge ~goto:(List.nth_exn spec.locs (lint n)).name (always |> after ~clk:(lint 2) (lint 30)) (nop |> reset (lint 2) |> set (lint 4) (lint 2 = 0) |> if lint 3 = 0 then lane (Layout.Lane_cmd.go (lint 2)) else Fn.id)) in
      { spec with
        locs =
          List.map spec.locs ~f:(fun l ->
            if Option.is_some l.compute
            then l
            else { l with policy = (if lint 12 = 0 then l.policy else 1 + lint 2); edges = List.take l.edges 3 @ [ onward () ] })
      })
  in
  (* with two contexts nearly every random action takes a pin that is not owned, and only the first case is kept: half the specs drive no pin *)
  let quiet (a : Spec.action) = { a with drive_mask = 0; tx_pin = None } in
  let spec =
    if two && seed % 2 = 0
    then { spec with locs = List.map spec.locs ~f:(fun l -> { l with entry = quiet l.entry; edges = List.map l.edges ~f:(fun e -> { e with action = quiet e.action }) }) }
    else spec
  in
  (* random specs may load TX while a lane runs: the RTL flags it (tx_collision) *)
  let nlocs = List.length spec.locs in
  let nlocs_main = if packet || table then nlocs else 64 in
  (* two contexts: the spec twice, each context with its own copy of the records *)
  if two
  then (
    let copy = { spec with locs = (Pair.rename "a:" spec).locs @ (Pair.rename "b:" spec).locs } in
    H.load ~lane_check:false ~start_b:nlocs t copy)
  else H.load ~lane_check:false ~main:nlocs_main t spec;
  if any_bits then scramble t ~seed;
  let h = t.i.host in
  let pins = ref (int 256) in
  t.device <- (fun ~out ~oe ->
    if int 4 = 0 then pins := !pins lxor (1 lsl int 8);
    (* pins the engine drives read back its value, like a real pad *)
    out land oe lor (!pins land lnot oe));
  H.set h.open_drain (if int 2 = 0 then int 256 else 0);
  H.set h.cover_en (int 2);
  H.set h.recover_loc (int nlocs);
  H.set h.match_addr (int 256);  (* bit 7 counts with match8 only *)
  (* bit lanes: random configurations; lane outputs on random pins *)
  Layout.Lane_cfg.iter2 h.lane0 (Test_lane.random_cfg rs) ~f:H.set;
  Layout.Lane_cfg.iter2 h.lane1 (Test_lane.random_cfg rs) ~f:H.set;
  H.set h.pin_src (if int 2 = 0 then int 0x1000000 else 0);
  (* packet traffic has its own random stream: the runs without it keep their draws *)
  let prs = Random.State.make [| seed; 7 |] in
  let pint n = Random.State.int prs n in
  (* batch 4 (2026-12-18): the RX map and CONFIG2 bits 2-4, on their own stream too *)
  let brs = Random.State.make [| seed; 11 |] in
  let bint n = Random.State.int brs n in
  (* V1 (2026-12-22): trace mode, on its own stream *)
  let trs = Random.State.make [| seed; 13 |] in
  let tint n = Random.State.int trs n in
  let trace_settings () =
    H.set h.trace_en (Bool.to_int (tint 4 <> 0));
    H.set h.trace_wrap (tint 2);
    H.set h.trace_mask (if tint 3 = 0 then 0xFF else tint 256)
  in
  (* V2 (2026-12-22): clock outputs, sampling by strobes and the fourth pin source bit *)
  if clock
  then (
    let crs = Random.State.make [| seed; 19 |] in
    let int n = Random.State.int crs n in
    H.set h.pin_src_hi (int 256);
    List.iter [ h.lane0; h.lane1 ] ~f:(fun l ->
      H.set l.ck_en (int 2);
      H.set l.cpol (int 2);
      H.set l.cpha (int 2);
      H.set l.samp_lane (int 2);
      H.set l.samp_dly (int 8)));
  (* V4 (2026-12-22): align mode with a short start pattern, on its own stream *)
  (* table runs with packet lanes: the lanes as fast as they go, so that the port is busy *)
  if table && packet
  then
    List.iter [ h.lane0; h.lane1 ] ~f:(fun l ->
      H.set l.clk_pin_en 0;
      H.set l.div_int 4;
      H.set l.div_frac 0;
      H.set l.sync_mask 0;
      H.set l.frame_bits 0xFFFF;
      (* no frame end, no stuffing, length or line code error: random bits would stop the lane *)
      H.set l.code 0;
      H.set l.stuff 0;
      H.set l.len_en 0);
  if align
  then (
    let ars = Random.State.make [| seed; 29 |] in
    let int n = Random.State.int ars n in
    List.iter [ h.lane0; h.lane1 ] ~f:(fun l ->
      H.set l.align (Bool.to_int (int 4 <> 0));
      H.set l.sync_mask ((1 lsl int 5) - 1);
      H.set l.div_int (4 + int 3);
      if int 4 <> 0 then H.set l.clk_pin_en 0;
      if int 4 <> 0 then H.set l.dir 1;
      if int 2 = 0 then H.set l.code Layout.Code.manchester));
  (* V3 (2026-12-22): the byte compares, on their own stream; few mask bits, so that they are often true *)
  let vrs = Random.State.make [| seed; 23 |] in
  let vint n = Random.State.int vrs n in
  let compares () =
    H.set h.match8 (Bool.to_int (vint 8 <> 0));
    H.set h.match_b (vint 256);
    H.set h.match_addr (vint 256);
    H.set h.match_mask (match vint 4 with 0 -> 0xFF | 1 -> 0 | 2 -> 1 lsl vint 8 | _ -> vint 256 land vint 256)
  in
  if compare then compares ();
  if trace
  then (
    H.set h.cover_en 0;
    trace_settings ());
  (* the table's settings (ENGINE.md, Data table), on their own stream; mostly aligned, small tables often, so that they wrap *)
  let drs = Random.State.make [| seed; 31 |] in
  let dint n = Random.State.int drs n in
  let table_settings () =
    let size = if dint 2 = 0 then 4 + dint 2 else dint 16 in
    H.set h.tbl_en (Bool.to_int (dint 8 <> 0));
    H.set h.tbl_ro (Bool.to_int (dint 6 = 0));
    H.set h.tbl_size size;
    let real = max 4 (min 11 size) in
    H.set h.tbl_base (if dint 4 = 0 then dint 256 else (256 lsr (real - 4) |> dint) lsl (real - 4))
  in
  if table then table_settings ();
  if packet || table
  then (
    (* only the spec's records are protected (H.load), so host writes above them land *)
    if packet then List.iter [ 0; 1 ] ~f:(fun l ->
      Test_packet.set_pkt t l ~start:((nlocs * if two then 128 else 64) + pint 1024) ~len:(1 + pint 64)));
  (* two contexts, A and B from any location of the one spec, on their own stream *)
  let wrs = Random.State.make [| seed; 41 |] in
  let wint n = Random.State.int wrs n in
  let two_settings () =
    H.set h.dual (Bool.to_int (wint 8 <> 0));
    H.set h.halt_both (Bool.to_int (wint 4 = 0));
    H.set h.cov_wait (wint 2);
    H.set h.role_b (wint 3);
    H.set h.own (wint 256);
    (* half the time everything belongs to one of them *)
    H.set h.owners (match wint 4 with 0 -> 0 | 1 -> 63 | _ -> wint 64)
  in
  let two_locs () =
    H.set h.start_loc_b (wint nlocs);
    H.set h.recover_loc_b (if wint 40 = 0 then wint 64 else wint nlocs)
  in
  if two
  then (
    two_settings ();
    two_locs ());
  (* version 4, F3: other inputs, outputs and wires, on their own stream *)
  let mrs = Random.State.make [| seed; 53 |] in
  let mint n = Random.State.int mrs n in
  let more_settings () =
    H.set h.alt_a (mint 256);
    H.set h.alt_b (mint 256);
    (* mostly on, and with one context mostly A's *)
    H.set h.out_sel (mint 65536 lor (if mint 4 = 0 then 0 else 0x8888) land if two || mint 4 = 0 then 0xFFFF else 0xBBBB);
    H.set h.wire_own (mint 8)
  in
  let ui = ref (mint 32) in
  if more
  then (
    more_settings ();
    t.ui <- (fun ~uo:_ -> if mint 4 = 0 then ui := !ui lxor (1 lsl mint 5); !ui));
  H.start t ~loc:(int nlocs) ~role:(int 3) ();
  let active = ref false and was_idle = ref false in
  for c = 1 to cycles do
    if align
    then
      Array.iter t.model.lanes ~f:(fun l ->
        let add k b = if b then align_seen.(k) <- align_seen.(k) + 1 in
        let on = Lane_model.active l in
        add 0 (on && l.hunt);
        add 1 (on && l.sync_hit);
        add 2 (on && l.sync_hit && l.cnt > 0));
    if packet || table
    then (
      (* a host byte access whenever the port takes one, with pauses in some stretches *)
      let pause = (c / 64) % 4 = 0 && pint 4 <> 0 in
      H.set h.pkt_req (Bool.to_int ((not (Model.pkt_busy t.model)) && not pause));
      H.set h.pkt_we (pint 2);
      H.set h.pkt_addr (pint 4096);
      H.set h.pkt_wdata (pint 256));
    if table
    then (
      if dint 4 <> 0 then H.set h.pkt_addr ((H.get h.tbl_base * 16) lor dint (1 lsl max 4 (min 11 (H.get h.tbl_size))));
      let idle = Model.in_idle t.model in
      let write = dint 400 = 0 || (idle && dint 20 = 0) in
      H.set h.tbl_we (Bool.to_int write);
      if write && idle then table_settings ();
      if write && not idle then Int.incr table_settings_refused);
    if two
    then (
      (* the port sees Idle in one clock and changes the setting for the next *)
      let idle = Model.in_idle t.model && !was_idle in
      was_idle := Model.in_idle t.model;
      let write = wint 400 = 0 || (idle && wint 30 = 0) in
      H.set h.two_we (Bool.to_int write);
      if write && idle then two_settings ();
      saw "settings refused while running" (write && not idle));
    if more
    then (
      let idle = Model.in_idle t.model && ((not two) || !was_idle) in
      let write = mint 400 = 0 || (idle && mint 20 = 0) in
      if not two then H.set h.two_we (Bool.to_int write) else if write then H.set h.two_we 1;
      if write && idle then more_settings ();
      met "more pins: settings refused while running" (write && not idle));
    H.set h.tx_push (Bool.to_int (int 8 = 0));
    (let d = int 256 in
     H.set h.tx_data d;
     (* R3: some bytes marked as a frame's last (from a data bit: no extra draw) *)
     H.set h.tx_mark ((d lsr 4) land 1));
    H.set h.rx_pop (Bool.to_int (int 6 = 0));
    H.set h.vlog_pop (Bool.to_int (int 6 = 0));
    H.set h.irq_ack (Bool.to_int (int 50 = 0));
    H.set h.cov_addr (int 256);
    H.set h.cov_we (Bool.to_int (int 40 = 0));
    H.set h.cov_wdata (int 0x3FFFFFFF);
    H.set h.cov_re (Bool.to_int (int 30 = 0));
    H.set h.lane_we (if int 40 = 0 then 1 + int 3 else 0);
    H.set h.err_clear (Bool.to_int (int 200 = 0));
    (* watermarks and the drop counters *)
    if int 500 = 0
    then (
      H.set h.rx_wm (int 8);
      H.set h.tx_wm (int 8);
      H.set h.tx_wm_en (int 2));
    H.set h.drop_clear (Bool.to_int (int 2000 = 0));
    (* bridge: lane RX bytes into the TX FIFO, host TX pushes refused *)
    if int 400 = 0 then H.set h.rx_to_tx (int 2);
    (* R5: RX frame commit on and off (random pushes have rx_pin bit 1 half the time) *)
    if int 300 = 0 then H.set h.rx_commit (int 2);
    (* R6, R7, R8: counter mode and load values, the byte CRC unit, the RX pin group *)
    if int 300 = 0 then H.set h.cnt_updown (int 2);
    if int 300 = 0 then H.set h.cnt_a (int 256);
    if int 300 = 0 then H.set h.cnt_b (int 256);
    if int 200 = 0 then H.set h.crc_cfg (int 8);
    if int 200 = 0 then H.set h.rx_group (int 32);
    (* M1: kept changes on or off *)
    if int 200 = 0 then H.set h.keep_chg (int 2);
    if int 300 = 0 then H.set h.recover_loc (int nlocs);
    if compare && vint 60 = 0 then compares ();
    if bint 300 = 0
    then (
      H.set h.rx_inv (bint 2);
      H.set h.par_run (bint 2);
      H.set h.pre_entry (bint 2);
      h.rx_map := H.map_bits (List.init 8 ~f:(fun r -> if bint 2 = 0 then r else bint 32)));
    (* image check: re-verify now and then (mostly with the right CRC) so restarts after
       a store write are possible again; a crc_expect write now and then *)
    (* verify mostly when the image is invalid (a sweep clears image_valid while it runs) *)
    let verify = if t.model.image_valid then int 5000 = 0 else int 20 = 0 in
    H.set h.verify (Bool.to_int verify);
    if verify
    then
      H.set h.crc_expect (if int 8 = 0 then int 0x3FFFFFFF else Model.store_crc32 t.model.rec_mem);
    H.set h.crc_expect_we (Bool.to_int (int 3000 = 0));
    (* store writes: mostly while running (refused, host_err); rarely while idle, where
       they land and invalidate the image (restarts are then refused until a verify) *)
    let running = not (Model.in_idle t.model) in
    H.set h.rec_we (Bool.to_int (if running then int 100 = 0 else int 2000 = 0));
    H.set h.rec_waddr (int 4096);
    H.set h.rec_wdata (int 256);
    (* the main counts and B's base: A's mostly at least the spec's, B's anywhere inside it *)
    (let which = if vint 1000 = 0 then vint 3 else 3 in
     H.set h.main_locs_we (Bool.to_int (which = 0));
     H.set h.base_b_we (Bool.to_int (which = 1));
     H.set h.main_b_we (Bool.to_int (which = 2));
     H.set h.main_locs (if vint 4 = 0 then vint 128 else if which = 1 then 2 * nlocs else nlocs));
    H.set h.stop (Bool.to_int (int 1500 = 0));
    if int (if two then 300 else 700) = 0
    then (
      H.set h.start 1;
      if two then two_locs ();
      H.set h.start_loc (int nlocs);
      H.set h.role (int 3);
      H.set h.cover_en (int 2);
      if trace
      then (
        trace_settings ();
        if tint 4 <> 0 then H.set h.cover_en 0))
    else H.set h.start 0;
    if trace && t.model.tr_on && tint 400 = 0 then H.preload_trace_gap t (Model.trace_gap_max - tint 6);
    if ops then count_op t;
    let was_valid = t.model.image_valid in
    let m = t.model in
    let host_before = Option.is_some m.host_req in
    let ptr = m.table.ptr and was_running = not (Model.in_idle m) and wanted = m.table.want || Option.is_some m.table.coming in
    let before = Model.outputs m (H.model_inputs t) in
    let wires_before = m.wires in
    H.cycle t;
    if more
    then (
      let o = Model.outputs m (H.model_inputs t) in
      met "more pins: a wire changes" (m.wires <> wires_before && was_running);
      met "more pins: wires back to 0 in Idle" (m.wires = 0 && wires_before <> 0 && not was_running);
      met "more pins: an output shows 0" (o.uo_on land lnot o.uo_val <> 0);
      met "more pins: an output changes" (o.uo_val <> before.uo_val && was_running);
      met "more pins: a lane runs on another input"
        (Array.existsi m.lanes ~f:(fun l lane ->
           Lane_model.active lane
           && (let c = if l = 0 then h.lane0 else h.lane1 in
               let alt = if H.get h.dual = 1 && (H.get h.owners lsr (2 + l)) land 1 = 1 then H.get h.alt_b else H.get h.alt_a in
               H.get c.dir = 1 && (alt lsr H.get c.data_pin) land 1 = 1))));
    if two && H.get h.dual = 1
    then (
      let o = Model.outputs m (H.model_inputs t) in
      let halted_a = o.halted_viol && not before.halted_viol and halted_b = o.halted_viol_b && not before.halted_viol_b in
      saw "both run" (o.running && o.running_b);
      saw "one runs on" (o.running && o.halted_viol_b || (o.running_b && o.halted_viol));
      saw "A halts" halted_a;
      saw "B halts" halted_b;
      saw "a halt stops both" (m.stop_q || (not (o.running || o.running_b)) && (before.running && halted_b || (before.running_b && halted_a)));
      saw "a halt resets a lane" ((m.halt_q || halted_a || halted_b) && Array.exists m.lanes ~f:Lane_model.active);
      saw "a coverage update waits" (Option.is_some m.cov_waiting);
      saw "a start waits for A's turn" m.start_waits;
      saw "a start refused for B" (H.getb h.start && m.image_valid && H.get h.start_loc < nlocs && H.get h.recover_loc < nlocs && H.get h.recover_loc_b >= m.main_b);
      match o.own_err, before.own_err with
      | Some w, None -> saw (Printf.sprintf "not owned: part %d" (w land 7)) true
      | _ -> ());
    if table
    then (
      List.iter table_seen ~f:(fun (e, n) -> if Model.equal_table_event e m.table.event then Int.incr n);
      if was_running && Model.in_idle m && Option.is_some m.table.waiting then Int.incr table_wait_at_end;
      if was_running && Model.in_idle m && wanted then Int.incr table_read_cancelled;
      let size = 1 lsl max 4 (min 11 (H.get h.tbl_size)) in
      match m.table.event with
      | (Load | Store) when ptr % size = size - 1 -> Int.incr table_wraps
      | _ -> ());
    if packet && host_before && Option.is_none m.host_req then Int.incr pkt_reads;
    if t.model.image_valid && not was_valid then Int.incr sweeps_matched;
    if Array.exists t.model.lanes ~f:(fun l -> not (Lane_model.equal_mode l.mode Idle)) then active := true;
    if Array.exists t.model.rx_wait ~f:Option.is_some then Int.incr wait_used
  done;
  if !active then Int.incr lane_active;
  if t.model.host_err_cause = 4 then Int.incr runs_start_refused;
  if Array.exists t.model.drops ~f:(fun c -> c > 0) then Int.incr runs_with_drops;
  if t.model.tx_collision then Int.incr runs_with_collision;
  t
;;

let%expect_test "random specs: RTL and model agree on every output, every cycle" =
  let specs = 300
  and cycles = 3000 in
  let stats = Array.create ~len:6 0 in
  for seed = 1 to specs do
    let t = run_one ~seed ~cycles () in
    let s = t.model in
    stats.(0) <- stats.(0) + 1;
    if s.cov_ovr then stats.(1) <- stats.(1) + 1;
    if s.halted_viol then stats.(2) <- stats.(2) + 1;
    if s.rx_ovf then stats.(3) <- stats.(3) + 1;
    if s.vlog_ovf then stats.(4) <- stats.(4) + 1;
    if Array.exists s.lanes ~f:(fun l -> l.error) then stats.(5) <- stats.(5) + 1
  done;
  H.reached "random specs"
    [ "a lane left Idle", !lane_active, 5; "halted on violation", stats.(2), 50; "log overflow", stats.(4), 5; "a drop counter", !runs_with_drops, 5 ];
  printf "runs where a lane left Idle %d, cycles with a push waiting %d, runs ending with a lane error %d\n"
    !lane_active !wait_used stats.(5);
  printf "image checks passed during the runs %d, runs whose first host error is a refused start %d\n"
    !sweeps_matched !runs_start_refused;
  printf "runs ending with a non-zero drop counter %d, with tx_collision set %d\n"
    !runs_with_drops !runs_with_collision;
  printf "%d specs x %d cycles = %d cycles in lockstep, no mismatch\n" specs cycles (specs * cycles);
  printf "runs ending with: coverage overrun %d, halted on violation %d, rx overflow %d, log overflow %d\n"
    stats.(1) stats.(2) stats.(3) stats.(4);
  [%expect {|
    runs where a lane left Idle 14, cycles with a push waiting 0, runs ending with a lane error 2
    image checks passed during the runs 0, runs whose first host error is a refused start 3
    runs ending with a non-zero drop counter 22, with tx_collision set 0
    300 specs x 3000 cycles = 900000 cycles in lockstep, no mismatch
    runs ending with: coverage overrun 2, halted on violation 139, rx overflow 1, log overflow 16
    |}]
;;

let%expect_test "trace mode in random runs: RTL and model agree" =
  let specs = 120
  and cycles = 3000 in
  let full = ref 0 and wrapped = ref 0 and lost = ref 0 and traced = ref 0 in
  for seed = 2001 to 2000 + specs do
    let m = (run_one ~trace:true ~seed ~cycles ()).model in
    let count r b = if b then Int.incr r in
    count traced (m.tr_n > 1);
    count full (m.tr_n >= 256);
    count wrapped (m.tr_n > 256);
    count lost (m.tr_n = 256 && m.drops.(4) > 0)
  done;
  H.reached "trace" [ "traced", !traced, 40; "full", !full, 2; "wrapped", !wrapped, 2; "changes lost", !lost, 1 ];
  printf "%d specs x %d cycles in lockstep, no mismatch; last run traced %d, full %d, wrapped %d, changes lost %d\n"
    specs cycles !traced !full !wrapped !lost;
  [%expect {| 120 specs x 3000 cycles in lockstep, no mismatch; last run traced 95, full 8, wrapped 4, changes lost 4 |}]
;;

let%expect_test "V2: random lane clocks and pin sources: RTL and model agree" =
  for seed = 3001 to 3100 do
    ignore (run_one ~clock:true ~seed ~cycles:3000 () : H.t)
  done;
  printf "100 specs x 3000 cycles in lockstep, no mismatch\n";
  [%expect {| 100 specs x 3000 cycles in lockstep, no mismatch |}]
;;

let%expect_test "packet mode keeps the store port busy: RTL and model agree" =
  let specs = 200
  and cycles = 3000 in
  for seed = 1001 to 1000 + specs do
    ignore (run_one ~packet:true ~seed ~cycles () : H.t)
  done;
  H.reached "packet mode" [ "host accesses", !pkt_reads, 10_000 ];
  printf "host accesses served %d\n" !pkt_reads;
  printf "%d specs x %d cycles in lockstep, no mismatch\n" specs cycles;
  [%expect {|
    host accesses served 93213
    200 specs x 3000 cycles in lockstep, no mismatch
    |}]
;;

let%expect_test "V3: random byte compares: RTL and model agree" =
  for seed = 4001 to 4150 do
    ignore (run_one ~compare:true ~packet:(seed % 3 = 0) ~seed ~cycles:3000 () : H.t)
  done;
  printf "150 specs x 3000 cycles in lockstep, no mismatch\n";
  [%expect {| 150 specs x 3000 cycles in lockstep, no mismatch |}]
;;

let%expect_test "lanes and the engine push into the RX FIFO together: RTL and model agree" =
  (* lane 0 sends on pin 0 (pin source lane 0), lane 1 receives pin 0, and the engine
     pushes rx_sr every cycle: lane pushes and engine pushes collide, exercising the
     RX FIFO priority and the wait buffers (ENGINE.md, Bit lanes). *)
  let open Spec in
  let open Layout in
  (* lane [rx] receives what lane [tx] sends; odd seeds swap them, so each lane pushes *)
  let spec ~rxl ~txl =
    { name = "lane_push"
    ; locs =
        [ loc "s0" ~entry:(nop |> set 0 true) [ edge ~goto:"s1" always (nop |> lane (Lane_cmd.go rxl)) ]
        ; loc "s1" [ edge ~goto:"b" always (nop |> lane (Lane_cmd.go txl)) ]
        ; loc
            "b"
            [ edge ~goto:"s0" (always |> flag (Flag.lane_done txl)) (nop |> lane (Lane_cmd.end_ rxl))
            ; edge ~goto:"b" (always |> after 3) (nop |> rx Rx_op.push |> reset 0)
            ]
        ]
    }
  in
  let waits = ref 0
  and pushed = ref 0
  and runs_with_wait = ref 0 in
  for seed = 1 to 40 do
    let rs = Random.State.make [| seed |] in
    let t = H.create () in
    let rxl, txl = if seed % 2 = 0 then 1, 0 else 0, 1 in
    H.load t (spec ~rxl ~txl);
    let h = t.i.host in
    let base = Test_lane.random_cfg rs in
    let c =
      { base with
        div_int = 8 + Random.State.int rs 16
      ; frame_bits = 16 + Random.State.int rs 40
      ; clk_pin_en = 0
      ; data_pin = 0
      ; readback = 0
      ; skip = 0
      ; len_en = 0
      }
    in
    Layout.Lane_cfg.iter2 h.lane0 { c with dir = (if rxl = 0 then 1 else 0) } ~f:H.set;
    Layout.Lane_cfg.iter2 h.lane1 { c with dir = (if rxl = 1 then 1 else 0) } ~f:H.set;
    H.set h.pin_src (if txl = 0 then Layout.Pin_src.lane0 else Layout.Pin_src.lane1);
    t.device <- (fun ~out ~oe -> out land oe lor lnot oe land 0xFF);
    H.start t ();
    H.push_tx t (List.init 8 ~f:(fun _ -> Random.State.int rs 256));
    let w = ref 0 in
    for _ = 1 to 4000 do
      H.set h.rx_pop 1;
      H.cycle t;
      if not (H.getb t.o.status.rx_empty) then Int.incr pushed;
      if Array.exists t.model.rx_wait ~f:Option.is_some then Int.incr w
    done;
    waits := !waits + !w;
    if !w > 0 then Int.incr runs_with_wait
  done;
  H.reached "bridge" [ "runs where a push waited", !runs_with_wait, 10; "cycles with a push waiting", !waits, 50 ];
  printf "40 runs x 4000 cycles in lockstep; runs where a push waited %d, cycles with a push waiting %d\n"
    !runs_with_wait !waits;
  ignore !pushed;
  [%expect {| 40 runs x 4000 cycles in lockstep; runs where a push waited 26, cycles with a push waiting 149 |}]
;;

let%expect_test "V4: random lanes in align mode: RTL and model agree" =
  for seed = 61 to 120 do  (* seeds that reach all three states *)
    ignore (run_one ~align:true ~packet:(seed % 2 = 0) ~seed ~cycles:3000 () : H.t)
  done;
  H.reached "align mode" [ "hunting", align_seen.(0), 50; "pattern found", align_seen.(1), 50; "data after it", align_seen.(2), 50 ];
  printf "lane cycles: hunting %d, pattern found %d, data after it %d\n" align_seen.(0) align_seen.(1) align_seen.(2);
  [%expect {| lane cycles: hunting 342, pattern found 152, data after it 133 |}]
;;

(* parts, each on its own, so that they can run at the same time *)
let two_part ?(specs = 100) ?(table = false) ?(compare = false) from =
  let cycles = 3000 in
  Hashtbl.clear two_seen;
  for seed = from + 1 to from + specs do
    ignore (run_one ~two:true ~table ~compare ~packet:(seed % 3 = 0) ~trace:(seed % 7 = 0) ~seed ~cycles () : H.t)
  done;
  H.reached "two contexts"
    (List.map
       ([ "both run", 1000; "one runs on", 1000; "A halts", 5; "B halts", 5; "a halt stops both", 1; "a halt resets a lane", 1; "a coverage update waits", 20
        ; "a start waits for A's turn", 20; "a start refused for B", 1; "settings refused while running", 100 ]
        @ List.map (if table then [ 0; 1; 2; 3; 5 ] else [ 0; 1; 2; 3; 4 ]) ~f:(fun k -> Printf.sprintf "not owned: part %d" k, 1))
       ~f:(fun (n, floor) -> n, Option.value (Hashtbl.find two_seen n) ~default:0, floor));
  printf "%d specs x %d cycles in lockstep, no mismatch\n" specs cycles
;;

let%expect_test "version 3: two contexts in random runs: RTL and model agree (1)" =
  two_part ~specs:200 6600; (* version 4: with the shorter entry a halt meets a busy lane in 1 run of 40, so other seeds and 200 of them *)
  [%expect {| 200 specs x 3000 cycles in lockstep, no mismatch |}]
;;

let%expect_test "version 3: two contexts in random runs: RTL and model agree (2)" =
  two_part ~specs:200 ~compare:true 9000; (* 200: only the first misuse is recorded, and in 100 runs it was never lane 1's; version 4: seeds in which it is *)
  [%expect {| 200 specs x 3000 cycles in lockstep, no mismatch |}]
;;

let%expect_test "version 3: two contexts and the data table in random runs: RTL and model agree (3)" =
  two_part ~table:true 7080; (* version 4: seeds in which a halt meets a busy lane and a lane is used by the wrong context *)
  [%expect {| 100 specs x 3000 cycles in lockstep, no mismatch |}]
;;

let%expect_test "version 3: two contexts and the data table in random runs: RTL and model agree (4)" =
  two_part ~table:true ~compare:true 9000; (* version 4: seeds in which a halt meets a busy lane *)
  [%expect {| 100 specs x 3000 cycles in lockstep, no mismatch |}]
;;

(* three parts, each on its own, so that they can run at the same time. *)
let table_part from =
  let specs = 100 and cycles = 3000 in
  List.iter table_seen ~f:(fun (_, n) -> n := 0);
  List.iter [ table_wait_at_end; table_read_cancelled; table_wraps; table_settings_refused ] ~f:(fun n -> n := 0);
  for seed = from + 1 to from + specs do
    (* with and without packet lanes, trace, lane clocks, byte compares; host traffic mostly inside the table; the table is off in 1 of 8 settings *)
    ignore (run_one ~table:true ~packet:(seed % 2 = 0) ~trace:(seed % 5 = 0) ~compare:(seed % 3 = 0) ~seed ~cycles () : H.t)
  done;
  let n e = !(List.Assoc.find_exn table_seen e ~equal:Model.equal_table_event) in
  H.reached "data table"
    [ "home", n Home, 1000; "addr", n Addr, 1000; "load", n Load, 500; "early load", n Load_early, 1000; "store", n Store, 1000
    ; "store into a protected table", n Store_protected, 100; "store while one waits", n Store_busy, 10; "store refused", n Store_refused, 100
    ; "a store waiting when the run ends", !table_wait_at_end, 1; "a read cancelled when the run ends", !table_read_cancelled, 5
    ; "the pointer wraps", !table_wraps, 50; "settings refused while running", !table_settings_refused, 100 ];
  printf "%d specs x %d cycles in lockstep, no mismatch\n" specs cycles
;;

let%expect_test "version 3: the data table in random runs: RTL and model agree (1)" =
  table_part 5000;
  [%expect {| 100 specs x 3000 cycles in lockstep, no mismatch |}]
;;

let%expect_test "version 3: the data table in random runs: RTL and model agree (2)" =
  table_part 5100;
  [%expect {| 100 specs x 3000 cycles in lockstep, no mismatch |}]
;;

let%expect_test "version 3: the data table in random runs: RTL and model agree (3)" =
  table_part 5200;
  [%expect {| 100 specs x 3000 cycles in lockstep, no mismatch |}]
;;

(* ---- version 4: compute records (ENGINE.md, F2). [ops]: legal random operations; [any_bits]: then every bit after the header is random. Split, so that no
   part takes long ---- *)
let ops_part ?(any_bits = false) ?(two = false) ?(packet = false) ~from () =
  Hashtbl.clear ops_seen;
  for seed = from to from + 39 do
    ignore (run_one ~ops:true ~any_bits ~two ~packet:(packet && seed % 2 = 0) ~table:(seed % 4 <> 0) ~seed ~cycles:3000 () : H.t)
  done;
  let least = if any_bits then 10 else if two then 20 else 40 in
  H.reached "compute records"
    (List.map
       (List.init 8 ~f:(Printf.sprintf "operation %d")
        @ List.init 7 ~f:(Printf.sprintf "place %d")
        @ List.init (if any_bits then 8 else 7) ~f:(Printf.sprintf "to %d")
        @ List.init 8 ~f:(Printf.sprintf "from %d")
        @ List.init (if any_bits then 8 else 7) ~f:(Printf.sprintf "condition %d")
        @ [ "with carry, C set"; "clock high"; "flags kept"; "a change waits" ])
       ~f:(fun n -> n, Option.value (Hashtbl.find ops_seen n) ~default:0, least)
     @ List.map [ "stop in an operation"; "start in an operation" ] ~f:(fun n -> n, Option.value (Hashtbl.find ops_seen n) ~default:0, 1));
  print_endline "40 specs x 3000 cycles in lockstep, no mismatch"
;;

let%expect_test "version 4: compute records in random runs, legal operations, one context (1)" =
  ops_part ~from:0 ();
  [%expect {| 40 specs x 3000 cycles in lockstep, no mismatch |}]
;;

let%expect_test "version 4: compute records in random runs, legal operations, one context, packet lanes (2)" =
  ops_part ~packet:true ~from:100 ();
  [%expect {| 40 specs x 3000 cycles in lockstep, no mismatch |}]
;;

let%expect_test "version 4: compute records in random runs, legal operations, two contexts (3)" =
  ops_part ~two:true ~from:200 ();
  [%expect {| 40 specs x 3000 cycles in lockstep, no mismatch |}]
;;

let%expect_test "version 4: compute records in random runs, legal operations, two contexts, packet lanes (4)" =
  ops_part ~two:true ~packet:true ~from:300 ();
  [%expect {| 40 specs x 3000 cycles in lockstep, no mismatch |}]
;;

let%expect_test "version 4: compute records in random runs, any bits in the record, one context (5)" =
  ops_part ~any_bits:true ~from:400 ();
  [%expect {| 40 specs x 3000 cycles in lockstep, no mismatch |}]
;;

let%expect_test "version 4: compute records in random runs, any bits in the record, two contexts (6)" =
  ops_part ~any_bits:true ~two:true ~from:500 ();
  [%expect {| 40 specs x 3000 cycles in lockstep, no mismatch |}]
;;
