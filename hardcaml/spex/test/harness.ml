(** Test harness: the Hardcaml simulation of [Engine.Top], with the reference model
    stepped in lockstep on every cycle. Any difference on any output raises, so every
    protocol test is also an RTL-versus-model equivalence test. *)

open! Base
open! Hardcaml
open Spex
module Sim = Cyclesim.With_interface (Engine.Top.I) (Engine.Top.O)

type t =
  { sim : Sim.t
  ; i : Bits.t ref Engine.Top.I.t
  ; o : Bits.t ref Engine.Top.O.t
  ; model : Model.t
  ; mutable cycle : int
  ; mutable device : out:int -> oe:int -> int
      (** what the outside world puts on the 8 protocol pins this cycle *)
  ; mutable ui : uo:int -> int
      (** F3: what it puts on ui[3..7] (bits 0 to 4), from the levels on uo[4..7] (0 where an output is off) *)
  ; mutable trace : (int -> unit) option (** called with the pin levels each cycle *)
  ; mutable half : int option
      (** the pads at this cycle's falling clock edge ([pins_hn]), if a test sets them; else
          the previous cycle's pins, as for a device that changes its pins half a cycle
          before the rising edge (the Verilog test benches drive inputs that way) *)
  ; waves : Hardcaml_waveterm.Waveform.t option
  ; mutable on_cycle : (inputs:Bits.t list -> outputs:Bits.t list -> unit) option
      (** called after each cycle with the inputs applied and the outputs seen *)
  ; mutable cov : (string * int array) option
      (** the loaded spec's name and edges per location, for the suite coverage report *)
  ; mutable cov_loc : int (** cur_loc as last observed *)
  ; mutable start_b : int (** two contexts: how many locations are A's, 0 with one *)
  ; mutable cov_last : int (** the cycle and edge of the last taken edge, for merges *)
  ; refill : (int * int) Queue.t (** bytes that [feed] still has to push, with their marks *)
  }

(* Suite coverage (F-13): with SPEX_COVER=<dir> set, every taken edge of every loaded spec is
   counted per {spec, location, edge}, with every bin of the spec listed (unhit ones at 0), and
   two taken edges on consecutive cycles are counted as a merge (same location and edge) or a
   collision (a different edge: the chip drops one coverage update and sets cov_overrun when
   cover_en is on). Written at exit to a new <dir>/cov*.tsv; scripts/cov_report.py merges them. *)
module Suite_cov = struct
  let dir = Sys.getenv "SPEX_COVER"
  let bins : (string * int * int, int) Hashtbl.t = Hashtbl.Poly.create ()
  let shapes : (string, int array) Hashtbl.t = Hashtbl.create (module String)
  let extra : (string * string, int) Hashtbl.t = Hashtbl.Poly.create ()
  let add tbl k n = Hashtbl.update tbl k ~f:(fun v -> Option.value v ~default:0 + n)
  let loaded name shape =
    Hashtbl.update shapes name ~f:(function
      | None -> shape
      | Some s ->
        (* variants of a spec share its name: keep the most edges seen per location *)
        let at a l = if l < Array.length a then a.(l) else 0 in
        Array.init (max (Array.length s) (Array.length shape)) ~f:(fun l -> max (at s l) (at shape l)));
    add extra (name, "loads") 1;
    Array.iteri shape ~f:(fun l n -> for e = 0 to n - 1 do add bins (name, l, e) 0 done)
  let () =
    Option.iter dir ~f:(fun d ->
      Stdlib.at_exit (fun () ->
        if Hashtbl.length shapes > 0 then (
          ignore (Stdlib.Sys.command ("mkdir -p " ^ Stdlib.Filename.quote d) : int);
          Stdio.Out_channel.with_file
            (Stdlib.Filename.temp_file ~temp_dir:d "cov" ".tsv")
            ~f:(fun oc ->
              Hashtbl.iteri bins ~f:(fun ~key:(s, l, e) ~data ->
                let n = (Hashtbl.find_exn shapes s) in
                Stdio.Out_channel.fprintf oc "bin\t%s\t%d\t%d\t%d\t%d\n" s l e data
                  (if l < Array.length n then n.(l) else -1));
              Hashtbl.iteri extra ~f:(fun ~key:(s, k) ~data ->
                Stdio.Out_channel.fprintf oc "%s\t%s\t%d\n" k s data)))))
end

(** Called on every new harness; used to record test vectors for the Verilog run. *)
let on_create : (t -> unit) ref = ref ignore

(** Called with every spec [load] is given. *)
let on_load : (Spec.t -> unit) ref = ref ignore

let set r v = r := Bits.of_int ~width:(Bits.width !r) v
let get r = Bits.to_int !r

(** G2: the reset RX map, entry r = {width code 0, base r} *)
let identity_map = Bits.concat_lsb (List.init 8 ~f:(Bits.of_int ~width:5))
let getb r = Bits.to_bool !r

(** Pins pulled up, nothing else driving. *)
let pullups ~out ~oe = out land oe lor (lnot oe land 0xFF)

let rec create ?(waves = false) ?(internal = false) () =
  let t = create_raw ~waves ~internal in
  !on_create t;
  t

and create_raw ~waves ~internal =
  let config = if internal then Cyclesim.Config.trace_all else Cyclesim.Config.default in
  let sim = Sim.create ~config (Engine.Top.create (Scope.create ~flatten_design:true ())) in
  let raw = sim in
  let waves, sim =
    if waves
    then (
      let w, sim = Hardcaml_waveterm.Waveform.create sim in
      Some w, sim)
    else None, sim
  in
  let i = Cyclesim.inputs sim in
  let o = Cyclesim.outputs sim in
  i.clear := Bits.vdd;
  Cyclesim.cycle sim;
  (* pd/b1: registers reset asynchronously; Cyclesim ignores a reset port in [cycle] and loads
     reset values only in [Cyclesim.reset], so apply them here, where the clear edge did. [raw] shares
     the registers; resetting it, not the waveform wrapper, keeps the reset out of the recorded waves *)
  Cyclesim.reset raw;
  i.clear := Bits.gnd;
  (* R6: the host SPI's reset values of cnt_a and cnt_b *)
  i.host.cnt_a := Bits.of_int ~width:8 7;
  i.host.cnt_b := Bits.of_int ~width:8 8;
  i.host.rx_map := identity_map;
  i.host.trace_mask := Bits.ones 8;
  i.host.match_mask := Bits.ones 8;
  { sim; i; o; model = Model.create (); cycle = 0; device = pullups; ui = (fun ~uo:_ -> 0); trace = None; half = None; waves; on_cycle = None
  ; cov = None; cov_loc = 0; start_b = 0; cov_last = -1; refill = Queue.create () }
;;

(** G2: the RX map as the engine port holds it (entry r in bits 5r+4:5r) *)
let map_bits entries = Bits.concat_lsb (List.map entries ~f:(Bits.of_int ~width:5))

let model_inputs (t : t) : Model.inputs =
  let h = t.i.host in
  { pins_in = get t.i.pins_in
  ; pins_hn = get t.i.pins_hn
  ; ui_in = get t.i.ui_in
  ; start = getb h.start
  ; stop = getb h.stop
  ; role = get h.role
  ; start_loc = get h.start_loc
  ; recover_loc = get h.recover_loc
  ; cover_en = getb h.cover_en
  ; open_drain = get h.open_drain
  ; match_addr = get h.match_addr
  ; irq_ack = getb h.irq_ack
  ; rec_we = getb h.rec_we
  ; rec_waddr = get h.rec_waddr
  ; rec_wdata = get h.rec_wdata
  ; tx_push = getb h.tx_push
  ; tx_data = get h.tx_data
  ; tx_mark = getb h.tx_mark
  ; rx_pop = getb h.rx_pop
  ; vlog_pop = getb h.vlog_pop
  ; cov_addr = get h.cov_addr
  ; cov_we = getb h.cov_we
  ; cov_wdata = get h.cov_wdata
  ; lane0 = Layout.Lane_cfg.map h.lane0 ~f:get
  ; lane1 = Layout.Lane_cfg.map h.lane1 ~f:get
  ; pin_src = get h.pin_src
  ; pin_src_hi = get h.pin_src_hi
  ; cov_re = getb h.cov_re
  ; lane_we = get h.lane_we
  ; err_clear = getb h.err_clear
  ; verify = getb h.verify
  ; crc_expect = get h.crc_expect
  ; crc_expect_we = getb h.crc_expect_we
  ; rx_wm = get h.rx_wm
  ; tx_wm = get h.tx_wm
  ; tx_wm_en = getb h.tx_wm_en
  ; drop_clear = getb h.drop_clear
  ; rx_to_tx = getb h.rx_to_tx
  ; rx_commit = getb h.rx_commit
  ; cnt_updown = getb h.cnt_updown
  ; cnt_a = get h.cnt_a
  ; cnt_b = get h.cnt_b
  ; crc_cfg = get h.crc_cfg
  ; rx_group = get h.rx_group
  ; rx_map = List.init 8 ~f:(fun r -> (get h.rx_map lsr (5 * r)) land 31)
  ; keep_chg = getb h.keep_chg
  ; stress_mode = get h.stress_mode
  ; stress_mode_b = get h.stress_mode_b
  ; rx_inv = getb h.rx_inv
  ; par_run = getb h.par_run
  ; pre_entry = getb h.pre_entry
  ; trace_en = getb h.trace_en
  ; trace_wrap = getb h.trace_wrap
  ; trace_mask = get h.trace_mask
  ; match8 = getb h.match8
  ; match_b = get h.match_b
  ; match_mask = get h.match_mask
  ; spec_locs_we = getb h.spec_locs_we
  ; spec_locs = get h.spec_locs
  ; main_locs_we = getb h.main_locs_we
  ; main_locs = get h.main_locs
  ; base_b_we = getb h.base_b_we
  ; main_b_we = getb h.main_b_we
  ; pkt0 = { en = getb h.pkt0.en; start = get h.pkt0.start; len = get h.pkt0.len }
  ; pkt1 = { en = getb h.pkt1.en; start = get h.pkt1.start; len = get h.pkt1.len }
  ; pkt_req = getb h.pkt_req
  ; pkt_we = getb h.pkt_we
  ; pkt_addr = get h.pkt_addr
  ; pkt_wdata = get h.pkt_wdata
  ; tbl_en = getb h.tbl_en
  ; tbl_ro = getb h.tbl_ro
  ; tbl_size = get h.tbl_size
  ; tbl_base = get h.tbl_base
  ; tbl_we = getb h.tbl_we
  ; dual = getb h.dual
  ; halt_both = getb h.halt_both
  ; cov_wait = getb h.cov_wait
  ; role_b = get h.role_b
  ; start_loc_b = get h.start_loc_b
  ; recover_loc_b = get h.recover_loc_b
  ; own = get h.own
  ; owners = get h.owners
  ; two_we = getb h.two_we
  ; alt_a = get h.alt_a
  ; alt_b = get h.alt_b
  ; out_sel = get h.out_sel
  ; wire_own = get h.wire_own
  }
;;

let rtl_outputs (t : t) : Model.outputs =
  let s = t.o.status in
  { pins_out = get t.o.pins_out
  ; pins_oe = get t.o.pins_oe
  ; uo_on = get t.o.uo_on
  ; uo_val = get t.o.uo_val
  ; running = getb s.running
  ; in_entry = getb s.in_entry
  ; cur_loc = get s.cur_loc
  ; accepting = getb s.accepting
  ; taken = getb s.taken
  ; taken_edge = get s.taken_edge
  ; viol = getb s.viol
  ; viol_kind = get s.viol_kind
  ; timestamp = get s.timestamp
  ; tx_full = getb s.tx_full
  ; tx_empty = getb s.tx_empty
  ; rx_data = get s.rx_data
  ; rx_empty = getb s.rx_empty
  ; vlog_data = get s.vlog_data
  ; vlog_empty = getb s.vlog_empty
  ; cov_rdata = get s.cov_rdata
  ; irq = getb s.irq
  ; halted_viol = getb s.halted_viol
  ; rx_overflow = getb s.rx_overflow
  ; vlog_overflow = getb s.vlog_overflow
  ; cov_overrun = getb s.cov_overrun
  ; image_valid = getb s.image_valid
  ; verify_busy = getb s.verify_busy
  ; host_err = getb s.host_err
  ; host_err_cause = get s.host_err_cause
  ; tx_collision = getb s.tx_collision
  ; tx_underrun = getb s.tx_underrun
  ; digest = get s.digest
  ; trip = get s.trip
  ; drops = get s.drops
  ; lane_active = get s.lane_active
  ; lane_status = get s.lane_status
  ; pkt_busy = getb s.pkt_busy
  ; pkt_rdata = get s.pkt_rdata
  ; pkt_cnt = get s.pkt_cnt
  ; cnt = get s.cnt
  ; crc = get s.crc
  ; spec_locs = get s.spec_locs
  ; trace_ptr = get s.trace_ptr
  ; trace_full = getb s.trace_full
  ; trace_wrapped = getb s.trace_wrapped
  ; tbl_late = getb s.tbl_late
  ; tbl_drops = get s.tbl_drops
  ; running_b = getb s.running_b
  ; halted_viol_b = getb s.halted_viol_b
  ; accepting_b = getb s.accepting_b
  ; in_entry_b = getb s.in_entry_b
  ; cur_loc_b = get s.cur_loc_b
  ; own_err = (if getb s.own_err then Some (get s.own_err_what) else None)
  }
;;

(** One clock cycle. The pins seen this cycle come from [t.device]. *)
let rec cycle t =
  (* [feed]: a byte goes in as soon as the TX FIFO has room and the test itself pushes nothing in this cycle *)
  if (not (Queue.is_empty t.refill)) && Queue.length t.model.tx_fifo < Model.fifo_depth && get t.i.host.tx_push = 0
  then (
    let data = get t.i.host.tx_data and mark = get t.i.host.tx_mark in
    let b, m = Queue.dequeue_exn t.refill in
    set t.i.host.tx_data b;
    set t.i.host.tx_mark m;
    set t.i.host.tx_push 1;
    one_cycle t;
    set t.i.host.tx_push 0;
    set t.i.host.tx_data data;
    set t.i.host.tx_mark mark)
  else one_cycle t

and one_cycle t =
  let pins = t.device ~out:(get t.o.pins_out) ~oe:(get t.o.pins_oe) land 0xFF in
  set t.i.pins_hn (match t.half with Some v -> v land 0xFF | None -> get t.i.pins_in);
  t.half <- None;
  let ui = t.ui ~uo:(get t.o.uo_val) land 0x1F in
  set t.i.pins_in pins;
  set t.i.ui_in ui;
  Option.iter t.trace ~f:(fun f -> f pins);
  let mi = model_inputs t in
  let applied = Engine.Top.I.to_list t.i |> List.map ~f:( ! ) in
  Model.step t.model mi;
  Cyclesim.cycle t.sim;
  Option.iter t.on_cycle ~f:(fun f ->
    f ~inputs:applied ~outputs:(Engine.Top.O.to_list t.o |> List.map ~f:( ! )));
  t.cycle <- t.cycle + 1;
  (match t.cov with
   | Some (name, _) when Option.is_some Suite_cov.dir ->
     let s = t.o.status in
     (* taken pulses one cycle after the edge fired: the edge's location is the one last seen *)
     if getb s.taken then (
       let e = get s.taken_edge in
       Suite_cov.add Suite_cov.bins (name, t.cov_loc, e) 1;
       if t.cov_last >= 0 && t.cov_last lsr 2 = t.cycle - 1
       then Suite_cov.add Suite_cov.extra (name, if t.cov_last land 3 = e then "merges" else "collisions") 1;
       t.cov_last <- (t.cycle lsl 2) lor e);
     if getb s.cov_overrun then Suite_cov.add Suite_cov.extra (name, "cycles_cov_overrun") 1;
     if getb s.tx_collision then Suite_cov.add Suite_cov.extra (name, "cycles_tx_collision") 1;
     t.cov_loc <- get s.cur_loc
   | _ -> ());
  (* FIFO heads are only defined when the FIFO is not empty *)
  let norm (o : Model.outputs) =
    { o with
      rx_data = (if o.rx_empty then 0 else o.rx_data)
    ; vlog_data = (if o.vlog_empty then 0 else o.vlog_data)
    }
  in
  let rtl = norm (rtl_outputs t) in
  let mdl = norm (Model.outputs t.model mi) in
  if not (Model.equal_outputs rtl mdl)
  then
    raise_s
      [%message
        "RTL and model disagree" ~cycle:(t.cycle : int) (rtl : Model.outputs) (mdl : Model.outputs)]
;;

let cycles t n =
  for _ = 1 to n do
    cycle t
  done
;;

(** Hold [r] at [v] for one cycle, then put it back to 0. *)
let pulse t r v =
  set r v;
  cycle t;
  set r 0
;;

(** Write one 128-bit word of the location store, byte by byte. *)
let write_word t a word =
  let h = t.i.host in
  for k = 0 to 15 do
    set h.rec_waddr ((a lsl 4) lor k);
    set h.rec_wdata (Bits.to_int (Bits.select word ((8 * k) + 7) (8 * k)));
    pulse t h.rec_we 1
  done
;;

let verify t =
  pulse t t.i.host.verify 1;
  let n = ref 0 in
  while getb t.o.status.verify_busy && !n < 5000 do
    cycle t;
    Int.incr n
  done;
  if not (getb t.o.status.image_valid) then failwith "load: image check failed"
;;

(** The whole store as it is: 256 words, 64 main records and 64 overflow records. No compiler, so any record the chip can hold. *)
let load_words t words =
  if Array.length words <> 256 then failwith "load_words: not the whole store";
  Array.iteri words ~f:(write_word t);
  set t.i.host.rec_wdata 0;
  set t.i.host.crc_expect (Model.store_crc32 ~words:256 words);
  pulse t t.i.host.crc_expect_we 1;
  verify t
;;

let load ?lane_check ?rx_lanes ?(main = 64) ?(start_b = 0) t (spec : Spec.t) =
  let r = if start_b > 0 then Spec.region ~start_b spec else Spec.region ~main spec in
  t.start_b <- start_b;
  !on_load spec;
  let shape = Array.of_list (List.map spec.locs ~f:(fun l -> List.length l.edges)) in
  t.cov <- Some (spec.name, shape);
  t.cov_last <- -1;
  if Option.is_some Suite_cov.dir then Suite_cov.loaded spec.name shape;
  let h = t.i.host in
  set h.stress_mode (List.fold spec.locs ~init:0 ~f:(fun a l -> List.fold l.edges ~init:a ~f:(fun a (e : Spec.edge) -> max a e.stress)));
  if start_b > 0
  then Array.iteri (Spec.store_image ?lane_check ?rx_lanes ~start_b spec) ~f:(write_word t)
  else
    Array.iteri (Spec.compile ~warn:ignore ?lane_check ?rx_lanes spec) ~f:(fun loc record ->
      List.iteri (Spec.beats_of record) ~f:(fun b word -> write_word t (Spec.word_addr ~main loc b) word));
  set h.rec_wdata 0;
  (* image check: the simulated store starts at zero, so the spec's records plus zeros
     are the whole store; a loader on silicon writes every word *)
  let whole = start_b = 0 && main = 64 in
  if not whole
  then (
    set h.main_locs r.main_a;
    pulse t h.main_locs_we 1;
    if start_b > 0
    then (
      set h.main_locs r.base_b;
      pulse t h.base_b_we 1;
      set h.main_locs r.main_b;
      pulse t h.main_b_we 1);
    set h.spec_locs r.records;
    pulse t h.spec_locs_we 1);
  set h.crc_expect (Model.store_crc32 ~words:(if whole then 256 else 2 * r.records) (Spec.store_image ?lane_check ?rx_lanes ~start_b ~whole ~main spec));
  pulse t h.crc_expect_we 1;
  verify t
;;

let start t ?(loc = 0) ?(role = Layout.Role.drive) () =
  set t.i.host.start_loc loc;
  set t.i.host.role role;
  pulse t t.i.host.start 1
;;

let push_tx t bytes =
  List.iter bytes ~f:(fun b ->
    set t.i.host.tx_data b;
    pulse t t.i.host.tx_push 1)
;;

(** As [push_tx], one cycle a byte, but what the FIFO has no room for waits outside and goes in while the engine empties it: a host that keeps a long
    message fed. (Version 4 has FIFOs of 16 bytes, version 3 had 32.) *)
let feed ?(frame = false) t bytes =
  List.iteri bytes ~f:(fun k b ->
    let mark = Bool.to_int (frame && k = List.length bytes - 1) in
    if Queue.is_empty t.refill && Queue.length t.model.tx_fifo < Model.fifo_depth
    then (
      set t.i.host.tx_mark mark;
      push_tx t [ b ];
      set t.i.host.tx_mark 0)
    else (
      cycle t;
      Queue.enqueue t.refill (b, mark)))
;;

(** Push a frame: its last byte marked as the frame's last (R3). *)
let push_frame t bytes =
  List.iteri bytes ~f:(fun k b ->
    set t.i.host.tx_data b;
    set t.i.host.tx_mark (if k = List.length bytes - 1 then 1 else 0);
    pulse t t.i.host.tx_push 1);
  set t.i.host.tx_mark 0
;;

(** Run until [f ()] holds, or fail after [limit] cycles. *)
let run_until ?(limit = 1_000_000) t f =
  let n = ref 0 in
  while not (f ()) do
    cycle t;
    Int.incr n;
    if !n > limit then failwith "run_until: limit reached"
  done
;;

let drain_rx t =
  let out = ref [] in
  while not (getb t.o.status.rx_empty) do
    out := get t.o.status.rx_data :: !out;
    pulse t t.i.host.rx_pop 1
  done;
  List.rev !out
;;

type violation =
  { ts : int
  ; loc : int
  ; kind : int
  ; pins : int
  }

(** A log word's location, counted in the pair's spec (two contexts: the top time bit says whose it is). *)
let log_loc t w = ((w lsr 10) land 63) + if get t.i.host.dual = 1 && (w lsr 47) land 1 = 1 then t.start_b else 0
let log_time t w = (w lsr 16) land if get t.i.host.dual = 1 then 0x7FFF_FFFF else 0xFFFF_FFFF

(** Reads the violation log empty. Raises if the log overflowed in this run: a test that checks "every violation" would otherwise check only
    the first four and still pass (BUGS.md 37). [~lossy:true] for a test that overflows it on purpose. *)
let drain_vlog ?(lossy = false) t =
  if getb t.o.status.vlog_overflow && not lossy
  then failwith "drain_vlog: the log overflowed, so violations are missing from what this test checks";
  let out = ref [] in
  while not (getb t.o.status.vlog_empty) do
    let w = get t.o.status.vlog_data in
    out
    := { ts = log_time t w; loc = log_loc t w; kind = (w lsr 8) land 3; pins = w land 0xFF }
       :: !out;
    pulse t t.i.host.vlog_pop 1
  done;
  List.rev !out
;;

(** What a random test must reach, with a floor for each count. Raises below it, so new draws that miss a case fail the test instead of
    changing a printed number (BUGS.md 37). *)
let reached what counts =
  (* the least counts are set for version 4's entry time; the padded run (scripts/padded.py) compares what the tests print with version 3 *)
  if not Layout.padded
  then
  List.iter counts ~f:(fun (name, n, at_least) ->
    if n < at_least then failwith (Printf.sprintf "%s: %s reached %d times, at least %d needed" what name n at_least))
;;

let kind_name k =
  match k with
  | 0 -> "AMBIGUOUS"
  | 1 -> "UNEXPECTED"
  | 2 -> "TIMEOUT"
  | 3 -> "UNEXPECTED+TIMEOUT"
  | _ -> "?"
;;

(** Coverage word {count, min, max} for edge [e] of location [loc]. Engine must be idle. *)
let coverage t ~loc ~e =
  let base, main, loc =
    if t.start_b = 0
    then 0, t.model.main_locs, loc
    else if loc < t.start_b
    then 0, t.start_b, loc
    else t.model.base_b, t.model.main_b, loc - t.start_b
  in
  set t.i.host.cov_addr (((base + loc + if e >= 2 then main else 0) lsl 1) lor (e land 1));
  cycle t;
  cycle t;
  let w = get t.o.status.cov_rdata in
  (w lsr 24) land 0xFF, (w lsr 12) land 0xFFF, w land 0xFFF
;;

let clear_coverage t =
  for a = 0 to 255 do
    set t.i.host.cov_addr a;
    set t.i.host.cov_wdata 0;
    pulse t t.i.host.cov_we 1
  done
;;

let pin_level ~out ~oe p = (pullups ~out ~oe lsr p) land 1

(** Set the free-running timestamp (RTL and model together), so tests can reach
    timestamps that would take hours of simulation. Needs [create ~internal:true]. *)
let preload_timestamp t ts =
  let reg name =
    match Cyclesim.lookup_reg_by_name t.sim name with
    | Some r -> r
    | None -> failwith ("no register " ^ name)
  in
  Cyclesim.Reg.of_int (reg "ts_reg") ts;
  Cyclesim.Reg.of_int (reg "ts_hi_m1_n") (lnot ((ts lsr 5) - 1) land 0x7FF_FFFF)  (* held complemented *);
  t.model.timestamp <- ts
;;

(** V1: set the trace's gap counter (RTL and model together), so tests reach a marker without 2^24
    cycles. Needs [create ~internal:true]. *)
let preload_trace_gap t gap =
  (match Cyclesim.lookup_reg_by_name t.sim "tr_gap" with
   | Some r -> Cyclesim.Reg.of_int r gap
   | None -> failwith "no register tr_gap");
  t.model.tr_gap <- gap
;;

(** Set the host registers a spec's [Spec.Host] record names (the v2 specs of R5-R8). *)
let apply_host t (h : Spec.Host.t) =
  set t.i.host.rx_commit (Bool.to_int h.rx_commit);
  set t.i.host.cnt_updown (Bool.to_int h.cnt_updown);
  set t.i.host.cnt_a h.cnt_a;
  set t.i.host.cnt_b h.cnt_b;
  set t.i.host.crc_cfg h.crc_mode;
  set t.i.host.keep_chg (Bool.to_int h.keep_chg);
  set t.i.host.rx_inv (Bool.to_int h.rx_inv);
  set t.i.host.par_run (Bool.to_int h.par_run);
  set t.i.host.pre_entry (Bool.to_int h.pre_entry);
  set t.i.host.match8 (Bool.to_int h.match8);
  if h.match8 then set t.i.host.match_addr h.match_a; (* else as the test set it *)
  set t.i.host.match_b h.match_b;
  set t.i.host.match_mask h.match_mask;
  t.i.host.rx_map
  := map_bits
       (List.init 8 ~f:(fun r ->
          match List.find h.rx_map ~f:(fun (p, _, _) -> p = r) with
          | Some (_, w, b) -> (Int.ceil_log2 w lsl 3) lor b
          | None -> r));
  match h.rx_group with
  | None -> set t.i.host.rx_group 0
  | Some (w, base) -> set t.i.host.rx_group ((Int.ceil_log2 w lsl 3) lor base)
;;

(** Load a v2 spec and set its host registers. The compiler's checks of the host record
    run first (an error raises); their warnings are printed. *)
let load_v2 ?rx_lanes t spec host =
  ignore (Spec.compile ~warn:ignore ?rx_lanes ~host spec : _ array);
  List.iter (snd (Spec.check_rules ~host spec)) ~f:(Stdio.printf "host warning: %s\n");
  load ?rx_lanes t spec;
  apply_host t host
;;
