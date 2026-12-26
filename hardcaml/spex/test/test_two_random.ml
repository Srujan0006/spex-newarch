(* Two contexts, random pairs (version 3; ENGINE.md, Two contexts, rules 2 to 9): each context does what it does alone.
   Part 1, the engine: every turn of a context is compared with a model of a chip with ONE context at half the clock, which sees only the pins of that
   context's turns. Part 2, with lanes, packet mode, FIFOs, byte CRC and the data table: the owner of each part is compared, clock by clock, with
   the same chip when the other context waits for ever. In both the pair runs on RTL and model in lockstep.
   Planted bugs: mutation/mutate.py, "two: ...". *)

open! Base
open! Stdio
open Spex
module H = Harness
module L = Layout

let words (s : Spec.t) = Spec.compile ~warn:ignore ~lane_check:false s |> Array.to_list |> List.concat_map ~f:(fun r -> Spec.beats_of r)

let map_edges (s : Spec.t) ~f = { s with locs = List.map s.locs ~f:(fun l -> { l with edges = List.map l.edges ~f }) }
let map_actions (s : Spec.t) ~f =
  { s with locs = List.map s.locs ~f:(fun l -> { l with entry = f l.entry; edges = List.map l.edges ~f:(fun e -> { e with action = f e.action }) }) }
;;

(* one more edge that only waits, so that no run stands still, and mostly policies that go on *)
let lively rs (s : Spec.t) =
  let int n = Random.State.int rs n in
  let n = List.length s.locs in
  { s with
    locs =
      List.map s.locs ~f:(fun l ->
        let onward = Spec.(edge ~goto:(List.nth_exn s.locs (int n)).name (always |> after ~clk:(int 2) (int 30)) (nop |> reset (int 2))) in
        { l with policy = (if int 6 = 0 then l.policy else 1 + int 2); edges = List.take l.edges 3 @ [ onward ] })
  }
;;

let join (a : Spec.t) (b : Spec.t) : Spec.t =
  { name = "random pair"; locs = (Pair.rename "a:" a).locs @ (Pair.rename "b:" b).locs }
;;

let seen = Hashtbl.create (module String)
let saw name b = if b then Hashtbl.incr seen name
let report what floors =
  H.reached what (List.map floors ~f:(fun (n, floor) -> n, Option.value (Hashtbl.find seen n) ~default:0, floor))
;;

let fail seed (t : H.t) what = raise_s [%message "a context differs from its own solo model" (seed : int) (t.cycle : int) (what : string)]

(* ---- part 1 ---- *)

(* log entries of one context, [ts] as it is *)
let log_of (o : Model.outputs) = if o.vlog_empty then None else Some o.vlog_data

let engine_pair ~seed ~cycles =
  let rs = Random.State.make [| seed; 43 |] in
  let int n = Random.State.int rs n in
  let plain (s : Spec.t) =
    (* no lane, no byte CRC, no table: part 2 has them *)
    map_actions s ~f:(fun a -> { a with lane_cmd = 0; rx_pin = (if a.rx_op = L.Rx_op.push then a.rx_pin land 3 else a.rx_pin) })
    |> map_edges ~f:(fun e -> { e with guard = { e.guard with flag = e.guard.flag land 7 } })
  in
  let make () = lively rs (plain (Test_lockstep.random_spec rs)) in
  let a = make () in
  let b = make () in
  let t = H.create () in
  H.load ~lane_check:false t (join a b);
  let h = t.i.host in
  let na = List.length a.locs and nb = List.length b.locs in
  let own = int 256 in
  H.set h.dual 1;
  H.set h.own own;
  H.set h.owners (int 64);
  H.set h.match_addr (int 128);
  H.set h.cnt_updown (int 2);
  H.set h.cnt_a (int 256);
  H.set h.cnt_b (int 256);
  H.set h.keep_chg (int 2);
  H.set h.rx_inv (int 2);
  H.set h.par_run (int 2);
  H.set h.pre_entry (int 2);
  (* a pin's group is one setting for both *)
  h.rx_map := H.map_bits (List.init 8 ~f:(fun r -> if int 2 = 0 then r else int 32));
  let roles = [| int 3; int 3 |] in
  let recover = [| int na; int nb |] and first = [| int na; int nb |] in
  H.set h.role_b roles.(1);
  H.set h.recover_loc recover.(0);
  H.set h.recover_loc_b (na + recover.(1));
  H.set h.start_loc_b (na + first.(1));
  let pins = ref (int 256) and rate = 1 + int 12 in
  (* the pins come from outside alone, so what one context does cannot reach the other *)
  t.device <- (fun ~out:_ ~oe:_ -> if int rate = 0 then pins := !pins lxor (1 lsl int 8); !pins);
  let solo =
    Array.map [| a; b |] ~f:(fun s ->
      let m = Model.create () in
      List.iteri (words s) ~f:(fun k w -> m.rec_mem.(k) <- w);
      m.image_valid <- true;
      m)
  in
  H.cycles t (6 + int 2);
  (* a start in A's turn takes effect at once *)
  while t.model.turn <> 1 do H.cycle t done;
  let base = H.model_inputs t in
  let start_at = t.cycle in
  let logs = Array.init 2 ~f:(fun _ -> Queue.create ()) and solo_logs = Array.init 2 ~f:(fun _ -> Queue.create ()) in
  let origin = [| 0; 0 |] in
  H.set h.start_loc first.(0);
  H.set h.role roles.(0);
  H.set h.vlog_pop 1;
  (* the RX FIFO never fills: its owner alone sees [rx_full] (part 2) *)
  H.set h.rx_pop 1;
  for c = 0 to cycles - 1 do
    let k = c land 1 in
    H.set h.start (Bool.to_int (c = 0));
    let m = t.model and s = solo.(k) in
    let i = { base with dual = false; start = c = k; start_loc = first.(k); recover_loc = recover.(k); role = roles.(k); own = 0; owners = 0; vlog_pop = true; rx_pop = true } in
    s.pins_s <- m.pins_s;
    if c = k then (s.pins_q <- m.pins_s; s.pins_prev <- m.pins_s; s.changed <- 0);
    (* rule 2c: B's draw is made of other bits of the same LFSR *)
    s.lfsr <- (if k = 0 then m.lfsr else (m.lfsr / 4096 % 16) lxor (m.lfsr / 16 % 16) lxor 0x8000);
    if c = k then (s.timestamp <- 0; origin.(k) <- m.timestamp);
    Option.iter (log_of (Model.outputs m (H.model_inputs t))) ~f:(fun w ->
      let ctx = if (w lsr 10) land 63 >= na then 1 else 0 in
      Queue.enqueue logs.(ctx) (((w lsr 16) - origin.(ctx)) / 2, ((w lsr 10) land 63) - (ctx * na), w land 0x3FF));
    Option.iter (log_of (Model.outputs s i)) ~f:(fun w -> Queue.enqueue solo_logs.(k) (w lsr 16, (w lsr 10) land 63, w land 0x3FF));
    H.cycle t;
    Model.step s i;
    let shift (st : Model.held) = { st with h_cur_loc = st.h_cur_loc - (k * na); h_recover_lat = st.h_recover_lat - (k * na) } in
    let bare (st : Model.held) = { st with h_edges = Array.map st.h_edges ~f:(fun e -> { e with target = 0 }); h_beats = [||] } in
    let mine, out, oe, halted = Two_env.own_state t.model k in
    let its = Model.hold s in
    let mask = if k = 1 then own else 255 - own in
    if not (Poly.equal (bare (shift mine)) (bare its)) then fail seed t (Printf.sprintf "context %d: %s in its turn %d" k (Two_env.differ (bare (shift mine)) (bare its)) ((t.cycle - start_at) / 2));
    if out <> s.bank_out.(0) land mask || oe <> s.bank_oe.(0) land mask then fail seed t (Printf.sprintf "context %d: pins" k);
    if not (Bool.equal halted s.halted.(0)) then fail seed t (Printf.sprintf "context %d: halt" k);
    saw "turns compared while running" (match its.h_phase with Idle -> false | _ -> true);
    saw "changed location" (match its.h_phase with Fetch 0 -> true | _ -> false);
    saw "a pin moved by a context" (oe <> 0);
    saw "turns in Stress" (its.h_role = 2 && match its.h_phase with Eval -> true | _ -> false)
  done;
  Array.iteri logs ~f:(fun k q ->
    (* the last entries may still be on their way in one of them *)
    let l = Queue.to_list q and s = Queue.to_list solo_logs.(k) in
    let n = min (List.length l) (List.length s) in
    if abs (List.length l - List.length s) > 2 || not (Poly.equal (List.take l n) (List.take s n)) then fail seed t (Printf.sprintf "context %d: the log" k);
    Hashtbl.update seen "log entries compared" ~f:(fun x -> n + Option.value x ~default:0))
;;

let engine_part from =
  Hashtbl.clear seen;
  for seed = from + 1 to from + 60 do engine_pair ~seed ~cycles:3000 done;
  report "random pairs, engine"
    [ "turns compared while running", 100_000; "changed location", 3000; "a pin moved by a context", 50_000; "turns in Stress", 20_000; "log entries compared", 200 ];
  printf "60 pairs x 3000 clocks: each context equal to a chip with one context at half the clock\n"
;;

let%expect_test "random pairs, engine alone, against one context at half the clock (1)" =
  engine_part 100;
  [%expect {| 60 pairs x 3000 clocks: each context equal to a chip with one context at half the clock |}]
;;

let%expect_test "random pairs, engine alone, against one context at half the clock (2)" =
  engine_part 200;
  [%expect {| 60 pairs x 3000 clocks: each context equal to a chip with one context at half the clock |}]
;;

(* ---- part 2 ---- *)

(* table operations far enough apart for two busy packet lanes (22 turns): all on clock 2, which nothing else resets *)
let with_parts rs (s : Spec.t) =
  let int n = Random.State.int rs n in
  let drop2 (a : Spec.action) = { a with reset = List.filter a.reset ~f:(fun c -> c <> 2) } in
  let no_table (a : Spec.action) =
    let raw = a.rx_op = 0 && Option.is_none a.tx_pin in
    { a with rx_pin = (if raw then a.rx_pin land 4 else if a.rx_op = L.Rx_op.push then a.rx_pin land 3 else a.rx_pin) }
  in
  let s = map_actions s ~f:(fun a -> no_table (drop2 a)) in
  { s with
    locs =
      List.map s.locs ~f:(fun l ->
        let n = List.length l.edges in
        { l with
          prescale = 0
        ; edges =
            List.mapi l.edges ~f:(fun k e ->
              if k <> n - 1 && int 3 <> 0
              then e
              else (
                let op = int 5 in
                let base = Spec.(nop |> reset 2 |> reset (int 2)) in
                let action = Spec.(match op with 0 -> tbl_home base | 1 -> tbl_addr base | 2 -> tbl_load base | 3 -> tbl_load_rev base | _ -> tbl_store base) in
                { e with action; guard = Spec.(always |> after ~clk:2 (24 + int 20)) }))
        })
  }
;;

let copy (m : Model.t) : Model.t = Stdlib.Marshal.from_string (Stdlib.Marshal.to_string m [ Closures ]) 0

let parts_pair ~seed ~cycles =
  let rs = Random.State.make [| seed; 47 |] in
  let int n = Random.State.int rs n in
  let make () = with_parts rs (lively rs (Test_lockstep.random_spec rs)) in
  let a = make () in
  let b = make () in
  let spec = join a b in
  let t = H.create () in
  let h = t.i.host in
  let na = List.length a.locs and n = List.length spec.locs in
  Table_env.load ~check:false t spec Spec.Host.default;
  let owner = Array.init 6 ~f:(fun _ -> int 2) in
  (* a lane goes with its FIFO: lane 0 sends, lane 1 receives *)
  owner.(2) <- owner.(0);
  owner.(3) <- owner.(1);
  let own = int 256 in
  let cfg l dir = Layout.Lane_cfg.iter2 l { (Test_lane.random_cfg rs) with dir; samp_lane = 0; stuff = 0; code = int 2; len_en = 0; frame_bits = 0xFFFF } ~f:H.set in
  cfg h.lane0 0;
  cfg h.lane1 1;
  Table_env.set_table t ~base:0xC00 ~size:256;
  Table_env.fill t ~base:0xC00 (List.init 64 ~f:(fun _ -> int 256));
  List.iter [ 0; 1 ] ~f:(fun l -> if int 2 = 0 then Test_packet.set_pkt t l ~start:(0x800 + (0x200 * l)) ~len:(16 + int 200));
  (* a pin shows the engine or a lane of its own owner *)
  H.set h.pin_src
    (List.fold (List.range 0 8) ~init:0 ~f:(fun acc p ->
       let o = (own lsr p) land 1 in
       let code = match int 4 with 0 when owner.(2) = o -> 1 + int 4 | 1 when owner.(3) = o -> 5 | _ -> 0 in
       acc lor (code lsl (3 * p))));
  H.set h.crc_cfg (int 8);
  H.set h.rx_commit (int 2);
  H.set h.open_drain (int 256);
  H.set h.match_addr (int 128);
  H.set h.cov_wait (int 2);
  H.set h.cover_en (int 2);
  H.set h.dual 1;
  H.set h.own own;
  H.set h.owners (Array.foldi owner ~init:0 ~f:(fun k acc o -> acc lor (o lsl k)));
  (* Check without the TX FIFO follows the other context (rule 8): not alone, so not here *)
  let role k = if owner.(0) = k then int 3 else 2 * int 2 in
  let role_a = role 0 in
  H.set h.role_b (role 1);
  H.set h.start_loc_b (na + int (n - na));
  H.set h.recover_loc (int na);
  H.set h.recover_loc_b (na + int (n - na));
  let pins = ref (int 256) and rate = 4 + int 12 in
  t.device <- (fun ~out:_ ~oe:_ -> if int rate = 0 then pins := !pins lxor (1 lsl int 8); !pins);
  H.cycles t (6 + int 2);
  while t.model.turn <> 1 do H.cycle t done;
  let solo =
    Array.init 2 ~f:(fun k ->
      let m = copy t.model in
      (* the other context's locations have no edges: it waits for ever *)
      for w = 0 to (4 * n) - 1 do if Bool.equal (w >= 4 * na) (k = 0) then m.rec_mem.(w) <- Hardcaml.Bits.zero L.beat_bits done;
      m)
  in
  let start_loc = int na in
  (* rule 26a: a sending packet lane starts when its first byte is there, and that read may wait for the other context's FETCH. From then on the lane and
     the spec that watches it are later than alone, so the comparison of that context ends; it counts how often *)
  let shifted = [| false; false |] in
  let logs = Array.init 2 ~f:(fun _ -> [| []; [] |]) in
  for c = 0 to cycles - 1 do
    H.set h.start (Bool.to_int (c = 0));
    if c = 0 then (H.set h.start_loc start_loc; H.set h.role role_a);
    let full = Queue.length t.model.tx_fifo > 28 in
    H.set h.tx_push (Bool.to_int (int 12 = 0 && not full));
    H.set h.tx_data (int 256);
    H.set h.tx_mark (int 2);
    H.set h.rx_pop (Bool.to_int (int 6 = 0));
    H.set h.vlog_pop 1;
    H.set h.stop (Bool.to_int (c > cycles - 200 && int 100 = 0));
    let i = H.model_inputs t in
    let entry which m = Option.iter (log_of (Model.outputs m i)) ~f:(fun w -> let k = if (w lsr 10) land 63 >= na then 1 else 0 in logs.(k).(which) <- w :: logs.(k).(which)) in
    entry 0 t.model;
    Array.iteri solo ~f:(fun k m -> Option.iter (log_of (Model.outputs m i)) ~f:(fun w -> logs.(k).(1) <- w :: logs.(k).(1)));
    H.cycle t;
    (* the pins of this clock are in the inputs only now *)
    let i = H.model_inputs t in
    Array.iteri solo ~f:(fun k s ->
      Model.step s i;
      let m = t.model in
      let first_byte (x : Model.t) = Lane_model.equal_mode x.lanes.(0).mode Armed in
      if owner.(2) = k && H.get h.pkt0.en = 1 && (not shifted.(k)) && not (Bool.equal (first_byte m) (first_byte s))
      then (
        shifted.(k) <- true;
        saw "a packet started later than alone" true);
      if not shifted.(k) then (
      let same what x y = if not (Poly.equal x y) then fail seed t (Printf.sprintf "context %d: %s" k what) in
      (let st, out, oe, halted = Two_env.own_state m k and st', out', oe', halted' = Two_env.own_state s k in
       same ("its state: " ^ Two_env.differ st st') st st';
       same "its pin registers or halt" (out, oe, halted) (out', oe', halted'));
      if owner.(0) = k then same "the TX FIFO" (Queue.to_list m.tx_fifo) (Queue.to_list s.tx_fifo);
      if owner.(1) = k then same "the RX FIFO" (Queue.to_list m.rx_fifo, m.rx_rc) (Queue.to_list s.rx_fifo, s.rx_rc);
      List.iter [ 0; 1 ] ~f:(fun l ->
        if owner.(2 + l) = k
        then (
          same "a lane" m.lanes.(l) s.lanes.(l);
          (* the lane asks the memory ahead of time, and the other context's reads may delay that: only the lane itself must not notice *)
          same "a lane's packet" m.pkt_on.(l) s.pkt_on.(l);
          if abs (m.pkt_p.(l) - s.pkt_p.(l)) > 1 then fail seed t "a lane's packet is more than a byte behind";
          saw "clocks with a lane running" (Lane_model.active m.lanes.(l));
          saw "packet bytes" (m.pkt_on.(l) && m.pkt_p.(l) > 0)));
      if owner.(4) = k
      then (
        same "the table's pointer" m.table.ptr s.table.ptr;
        same "late or lost" (m.table.late, m.table.lost) (false, 0);
        saw "table loads" (Model.equal_table_event m.table.event Load);
        saw "table stores" (Model.equal_table_event m.table.event Store));
      if owner.(5) = k
      then (
        same "the byte CRC" (m.crc, m.crc_good, m.crc_fresh) (s.crc, s.crc_good, s.crc_fresh);
        saw "a good CRC" m.crc_good);
      let mine = if k = 1 then own else 255 - own in
      let p x = (Model.outputs x i).pins_out land mine, (Model.outputs x i).pins_oe land mine in
      same "its pins" (p m) (p s)));
    saw "TX bytes taken" (Queue.length solo.(owner.(0)).tx_fifo < 20 && Option.is_some t.model.crc_tx_stage);
    saw "RX bytes" (not (Queue.is_empty t.model.rx_fifo));
    saw "used without owning" (Option.is_some t.model.own_err)
  done;
  Array.iteri logs ~f:(fun k l ->
    let n = min (List.length l.(0)) (List.length l.(1)) in
    let first x = List.take (List.rev x) n in
    if (not shifted.(k)) && not (Poly.equal (first l.(0)) (first l.(1))) then fail seed t (Printf.sprintf "context %d: the log" k));
  if (not shifted.(owner.(4))) && not (Poly.equal (Array.sub t.model.rec_mem ~pos:0xC0 ~len:16) (Array.sub solo.(owner.(4)).rec_mem ~pos:0xC0 ~len:16)) then fail seed t "the table's bytes"
;;

let parts_part from =
  Hashtbl.clear seen;
  for seed = from + 1 to from + 50 do parts_pair ~seed ~cycles:2500 done;
  report "random pairs, all parts"
    [ "clocks with a lane running", 3000; "packet bytes", 1000; "table loads", 100; "table stores", 100; "TX bytes taken", 50; "RX bytes", 1000; "a good CRC", 1; "used without owning", 1000 ];
  let late = Option.value (Hashtbl.find seen "a packet started later than alone") ~default:0 in
  if late > 5 then failwith (Printf.sprintf "%d pairs left the comparison" late);
  printf "50 pairs x 2500 clocks: each part's owner equal to a chip whose other context waits for ever\n"
;;

let%expect_test "random pairs with lanes, packets, FIFOs, byte CRC and table, against the owner alone (1)" =
  parts_part 100;
  [%expect {| 50 pairs x 2500 clocks: each part's owner equal to a chip whose other context waits for ever |}]
;;

let%expect_test "random pairs with lanes, packets, FIFOs, byte CRC and table, against the owner alone (2)" =
  parts_part 200;
  [%expect {| 50 pairs x 2500 clocks: each part's owner equal to a chip whose other context waits for ever |}]
;;
