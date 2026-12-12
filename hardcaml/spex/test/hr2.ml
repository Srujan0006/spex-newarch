(* Helpers for the held-out round 2 tests (test_ssi, test_ppm, test_knx, test_midi):
   running a spec in Drive against a device, or in Check against a recorded waveform, and
   naming the logged violations. No protocol knowledge here; the oracles are in each test. *)
open! Base
open! Stdio
open Spex
module H = Harness

let loc_name (spec : Spec.t) k =
  match List.nth spec.locs k with
  | Some l -> l.name
  | None -> Printf.sprintf "loc%d" k
;;

let load t ?host spec =
  match host with
  | Some h -> H.load_v2 t spec h
  | None -> H.load t spec
;;

(* Pop RX bytes and log entries as they come, so neither FIFO overflows. *)
let collect t ~rx ~viols =
  if not (H.getb t.H.o.status.rx_empty)
  then (
    rx := H.get t.o.status.rx_data :: !rx;
    H.pulse t t.i.host.rx_pop 1);
  if not (H.getb t.o.status.vlog_empty)
  then (
    let w = H.get t.o.status.vlog_data in
    viols := ((w lsr 16) land 0xFFFF_FFFF, ((w lsr 10) land 0x3F) lor (((w lsr 48) land 1) lsl 6), (w lsr 8) land 3) :: !viols;
    H.pulse t t.i.host.vlog_pop 1)
;;

type result =
  { rx : int list
  ; viols : (int * string * string) list (** time (in wave cycles), location, kind *)
  }

(** Run [spec] in Check role on [wave] (one 8-pin vector per cycle; the last one is held
    for [tail] more cycles). Times are wave indices (to within the synchroniser's 2 to 3
    cycles: the log stamps the cycle the synchronised change was seen). *)
let check ?host ?(tail = 200) (spec : Spec.t) (wave : int array) =
  let t = H.create () in
  load t ?host spec;
  H.start t ~role:Layout.Role.check ();
  let base = t.cycle in
  let ts0 = H.get t.o.status.timestamp - 1 in
  let len = Array.length wave in
  t.device <- (fun ~out:_ ~oe:_ -> wave.(Int.min (t.cycle - base) (len - 1)));
  let rx = ref [] and viols = ref [] in
  while t.cycle - base < len + tail do
    H.cycle t;
    collect t ~rx ~viols
  done;
  { rx = List.rev !rx
  ; viols =
      List.rev_map !viols ~f:(fun (ts, l, k) -> ts - ts0, loc_name spec l, H.kind_name k)
  }
;;

let print_viols r =
  if List.is_empty r.viols then printf "violations: none\n"
  else List.iter r.viols ~f:(fun (ts, l, k) -> printf "violation: %s at %s, t=%d\n" k l ts)
;;

(** Run [spec] in Drive role for [cycles] cycles. [device ~cycle ~out ~oe] gives the pins
    (cycle counted from the start); [record] sees every cycle's pins. Returns the RX bytes
    and the violations. *)
let drive ?host ?(setup = fun _ -> ()) (spec : Spec.t) ~cycles ~device =
  let t = H.create () in
  load t ?host spec;
  setup t;
  H.start t ();
  let base = t.cycle in
  t.device <- (fun ~out ~oe -> device ~cycle:(t.cycle - base) ~out ~oe);
  let rx = ref [] and viols = ref [] in
  while t.cycle - base < cycles do
    H.cycle t;
    collect t ~rx ~viols
  done;
  { rx = List.rev !rx; viols = List.rev_map !viols ~f:(fun (ts, l, k) -> ts, loc_name spec l, H.kind_name k) }
;;

(** Edit edge [k] of location [loc] (planted faults). *)
let edit (s : Spec.t) loc k f =
  { Spec.name = s.name ^ "_planted"
  ; locs =
      List.map s.locs ~f:(fun (l : Spec.loc) ->
        if String.equal l.name loc
        then { l with edges = List.mapi l.edges ~f:(fun j e -> if j = k then f e else e) }
        else l)
  }
;;

let win lo hi (e : Spec.edge) = { e with guard = { e.guard with lo; hi } }
