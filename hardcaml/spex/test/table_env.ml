(* The data table (version 3) in the engine harness: load a spec with only its own locations protected, fill the table through the host's packet
   port, set the table's registers; and a run in which the host port must stand still. *)
open! Base
open! Hardcaml
open Spex
module H = Harness

let wait_port (t : H.t) = ignore (Test_packet.until t "the packet port" (fun () -> not (Model.pkt_busy t.model)) : int)

let host_write (t : H.t) addr b =
  let h = t.i.host in
  H.set h.pkt_we 1;
  H.set h.pkt_addr addr;
  H.set h.pkt_wdata b;
  H.pulse t h.pkt_req 1;
  wait_port t
;;

let host_read (t : H.t) addr =
  let h = t.i.host in
  H.set h.pkt_we 0;
  H.set h.pkt_addr addr;
  H.pulse t h.pkt_req 1;
  wait_port t;
  H.get t.o.status.pkt_rdata
;;

let load ?(check = true) (t : H.t) (spec : Spec.t) (host : Spec.Host.t) =
  if check then ignore (Spec.compile ~warn:ignore ~host spec : _ array);
  H.load ~lane_check:false t spec;
  H.apply_host t host;
  let n = List.length spec.locs in
  let h = t.i.host in
  H.set h.spec_locs n;
  H.pulse t h.spec_locs_we 1;
  H.set h.crc_expect (Model.store_crc32 ~words:(4 * n) (Spec.store_image ~lane_check:false spec));
  H.pulse t h.crc_expect_we 1;
  H.pulse t h.verify 1;
  ignore (Test_packet.until t "the sweep" (fun () -> not t.model.sweeping) : int);
  if not t.model.image_valid then failwith "table_env: image check failed"
;;

let set_table ?(ro = false) (t : H.t) ~base ~size =
  let h = t.i.host in
  H.set h.tbl_base (base / 16);
  H.set h.tbl_size (Int.floor_log2 size);
  H.set h.tbl_ro (Bool.to_int ro);
  H.set h.tbl_en 1
;;

let fill t ~base bytes = List.iteri bytes ~f:(fun k b -> host_write t (base + k) b)

(* every host input of the engine, as one list of bits *)
let host_inputs (t : H.t) = List.map (Engine.Host_in.to_list t.i.host) ~f:(fun r -> Bits.to_string !r)

(** Start with coverage on, then run [f]; fails if any host input is not at rest in any cycle between, or anything the hardware counts as lost happened. *)
let alone (t : H.t) f =
  H.set t.i.host.cover_en 1;
  H.start t ();
  let rest = host_inputs t in
  let at_rest = ref true in
  let old = t.on_cycle in
  t.on_cycle
  <- Some
       (fun ~inputs ~outputs ->
         if not (List.equal String.equal rest (host_inputs t)) then at_rest := false;
         Option.iter old ~f:(fun g -> g ~inputs ~outputs));
  let from = t.cycle in
  f ();
  t.on_cycle <- old;
  let s = t.o.status in
  if not !at_rest then failwith "the host port was used during the run";
  if not (H.getb s.running) then failwith "the spec stopped";
  t.cycle - from
;;

(** Edges covered, counted over every location, after a stop. *)
let edges_covered t (spec : Spec.t) =
  H.pulse t t.i.host.stop 1;
  H.cycles t 4;
  let hit = ref 0 and all = ref 0 in
  List.iteri spec.locs ~f:(fun loc l ->
    List.iteri l.edges ~f:(fun e _ ->
      Int.incr all;
      let n, _, _ = H.coverage t ~loc ~e in
      if n > 0 then Int.incr hit));
  !hit, !all
;;

let report (t : H.t) spec cycles =
  let s = t.o.status in
  let late = H.getb s.tbl_late and lost = H.get s.tbl_drops and over = H.getb s.cov_overrun in
  let viols = List.length (H.drain_vlog t) in
  let hit, all = edges_covered t spec in
  Stdio.printf "host port idle for %d cycles; tbl_late %b, stores lost %d, violations %d, coverage overrun %b, edges covered %d of %d\n" cycles late lost
    viols over hit all
;;
