(** Runs a spec on the reference model alone, about 30 times faster than the lockstep harness, for protocols with milliseconds in them. With SPEX_REPLAY_BIN
    set (replay.sh sets it), every cycle of every run is replayed at the same time on the engine's RTL, compiled by Verilator from the Verilog that
    Hardcaml writes for [Engine.Top]: a difference in one of [watched] stops the test. Without it, a run says only what the model does. *)

open! Base
open! Stdio
open Spex
module H = Spex_test.Harness

let inputs (h : H.t) = Array.of_list (Engine.Top.I.to_list h.i)
let input_ports = Array.of_list (Engine.Top.I.to_list Engine.Top.I.port_names_and_widths)
let b = Bool.to_int

(** The RTL's outputs that are compared in every cycle, and the model's value of each. A FIFO's head counts only if the FIFO is not empty. *)
let watched : (string * (Model.outputs -> int)) list =
  [ "pins_out", (fun o -> o.pins_out); "pins_oe", (fun o -> o.pins_oe); "uo_on", (fun o -> o.uo_on); "uo_val", (fun o -> o.uo_val)
  ; "st_running", (fun o -> b o.running); "st_cur_loc", (fun o -> o.cur_loc); "st_accepting", (fun o -> b o.accepting); "st_taken", (fun o -> b o.taken)
  ; "st_taken_edge", (fun o -> o.taken_edge); "st_viol", (fun o -> b o.viol); "st_viol_kind", (fun o -> o.viol_kind); "st_tx_empty", (fun o -> b o.tx_empty)
  ; "st_rx_empty", (fun o -> b o.rx_empty); "st_vlog_empty", (fun o -> b o.vlog_empty); "st_irq", (fun o -> b o.irq); "st_cnt", (fun o -> o.cnt)
  ; "st_crc", (fun o -> o.crc); "st_drops", (fun o -> o.drops); "st_halted_viol", (fun o -> b o.halted_viol); "st_lane_status", (fun o -> o.lane_status)
  ; "st_rx_data", (fun o -> if o.rx_empty then 0 else o.rx_data); "st_vlog_data", (fun o -> if o.vlog_empty then 0 else o.vlog_data) ]
;;

let watched_get = Array.of_list_map watched ~f:snd
let replay_bin = Stdlib.Sys.getenv_opt "SPEX_REPLAY_BIN"

(* ---- the record of a run: one line per cycle with the changes, or a count of cycles without any ---- *)

type recorder =
  { put : string -> unit
  ; last_in : Hardcaml.Bits.t array
  ; last_out : int array
  ; mutable quiet : int
  }

let recorder put = { put; last_in = Array.map input_ports ~f:(fun (_, w) -> Hardcaml.Bits.zero w); last_out = Array.map watched_get ~f:(fun _ -> -1); quiet = 0 }

let flush r =
  if r.quiet > 0 then r.put (Printf.sprintf "r%d\n" r.quiet);
  r.quiet <- 0
;;

let note r ins (o : Model.outputs) =
  let buf = Buffer.create 64 in
  Array.iteri ins ~f:(fun k v ->
    let v = !v in
    if not (phys_equal v r.last_in.(k))
    then (
      if not (Hardcaml.Bits.equal v r.last_in.(k)) then Buffer.add_string buf (Printf.sprintf " i%d=%x" k (Hardcaml.Bits.to_int v));
      r.last_in.(k) <- v));
  Array.iteri watched_get ~f:(fun k f ->
    let v = f o in
    if v <> r.last_out.(k)
    then (
      Buffer.add_string buf (Printf.sprintf " o%d=%x" k v);
      r.last_out.(k) <- v));
  if Buffer.length buf = 0
  then r.quiet <- r.quiet + 1
  else (
    flush r;
    r.put ("c" ^ Buffer.contents buf ^ "\n"))
;;

(* ---- a spec, loaded once ---- *)

type loaded =
  { h : H.t
  ; spec : Spec.t
  ; model : string (** the model after the load *)
  ; ports : Hardcaml.Bits.t array
  ; prefix : string (** the record of the load *)
  ; names : string array
  }

(** Loads [spec] through the lockstep harness. [setup] sets more host ports. [table]: only the spec's own locations are protected, so that [setup] can fill a data
    table; otherwise the chip refuses the host's writes to all of its memory. [rx_lanes]: the lanes that [setup] makes receivers, for the compiler's check. *)
let load ?host ?rx_lanes ?(table = false) ?(setup = ignore) (spec : Spec.t) =
  let h = H.create () in
  let buf = Buffer.create 100_000 in
  let r = recorder (Buffer.add_string buf) in
  let ins = inputs h in
  h.on_cycle <- Some (fun ~inputs:_ ~outputs:_ -> note r ins (Model.outputs h.model (H.model_inputs h)));
  (match host with
   | Some x when table -> Spex_test.Table_env.load h spec x
   | Some x -> H.load_v2 ?rx_lanes h spec x
   | None -> H.load ?rx_lanes h spec);
  setup h;
  H.cycles h 2;
  flush r;
  { h; spec; model = Stdlib.Marshal.to_string h.model []; ports = Array.map ins ~f:( ! ); prefix = Buffer.contents buf; names = Array.of_list_map spec.locs ~f:(fun l -> l.name) }
;;

(* ---- a run ---- *)

type t =
  { h : H.t
  ; ins : Hardcaml.Bits.t ref array
  ; seen : Hardcaml.Bits.t array (** the ports that [mi] was made from *)
  ; mutable mi : Model.inputs
  ; mutable o : Model.outputs
  ; mutable cycle : int
  ; rtl : (recorder * Stdlib.out_channel) option
  ; names : string array
  }

let step t ~pins =
  let i = t.h.i in
  let old = !(i.pins_in) in
  if H.get i.pins_hn <> Hardcaml.Bits.to_int old then i.pins_hn := old;
  if Hardcaml.Bits.to_int old <> pins then H.set i.pins_in pins;
  let fresh = ref false in
  for k = 0 to Array.length t.ins - 1 do
    let v = !(Array.unsafe_get t.ins k) in
    if not (phys_equal v (Array.unsafe_get t.seen k)) then (t.seen.(k) <- v; fresh := true)
  done;
  if !fresh then t.mi <- H.model_inputs t.h;
  Model.step t.h.model t.mi;
  t.o <- Model.outputs t.h.model t.mi;
  t.cycle <- t.cycle + 1;
  Option.iter t.rtl ~f:(fun (r, _) -> note r t.ins t.o)
;;

(** Starts a fresh copy of the loaded chip; [f] runs it, and the RTL must agree with all of it at the end. *)
let run (l : loaded) ~role ?(recover = 0) ~idle f =
  let h = { l.h with model = (Stdlib.Marshal.from_string l.model 0 : Model.t) } in
  let ins = inputs h in
  Array.iteri ins ~f:(fun k p -> p := l.ports.(k));
  let rtl =
    Option.map replay_bin ~f:(fun bin ->
      let c = Unix.open_process_out bin in
      let r = recorder (Stdlib.output_string c) in
      Stdlib.output_string c l.prefix;
      (* what the load left at the ports and outputs *)
      Array.iteri l.ports ~f:(fun k v -> r.last_in.(k) <- v);
      let o = Model.outputs h.model (H.model_inputs h) in
      Array.iteri watched_get ~f:(fun k f -> r.last_out.(k) <- f o);
      r, c)
  in
  let t = { h; ins; seen = Array.map ins ~f:( ! ); mi = H.model_inputs h; o = Model.outputs h.model (H.model_inputs h); cycle = 0; rtl; names = l.names } in
  for _ = 1 to 10 do step t ~pins:idle done;
  H.set h.i.host.role role;
  H.set h.i.host.recover_loc recover;
  H.set h.i.host.start 1;
  step t ~pins:idle;
  H.set h.i.host.start 0;
  t.cycle <- 0;
  let x = f t in
  Option.iter rtl ~f:(fun (r, c) ->
    flush r;
    match Unix.close_process_out c with
    | WEXITED 0 -> ()
    | _ -> failwith "the RTL and the model differ (see stderr)");
  x
;;

(** [f] on each of [l], in up to [jobs] processes at a time. *)
let pmap (type a b) ?(jobs = 10) (l : a list) ~(f : a -> b) : b list =
  Stdlib.flush_all ();
  List.chunks_of l ~length:jobs
  |> List.concat_map ~f:(fun group ->
    List.map group ~f:(fun x ->
      let rd, wr = Unix.pipe ~cloexec:true () in
      match Unix.fork () with
      | 0 ->
        Unix.close rd;
        let r : (b, string) Result.t = try Ok (f x) with e -> Error (Exn.to_string e) in
        let c = Unix.out_channel_of_descr wr in
        Stdlib.Marshal.to_channel c r [];
        Stdlib.flush c;
        Unix._exit 0
      | pid -> Unix.close wr; pid, Unix.in_channel_of_descr rd)
    |> List.map ~f:(fun (pid, c) ->
      let r : (b, string) Result.t = try Stdlib.Marshal.from_channel c with Stdlib.End_of_file -> Error "a child process died" in
      Stdlib.close_in c;
      ignore (Unix.waitpid [] pid : int * Unix.process_status);
      match r with Ok v -> v | Error e -> failwith e))
;;
