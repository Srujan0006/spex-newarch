(** Helpers for the held-out round 3 tests (test_hr3_*.ml): run a spec against a device or
    a made waveform, and plant faults in a spec. Nothing here knows a protocol. *)

open! Base
open Spex
module H = Harness

(* ---- planted faults: a spec with one location or edge changed ---- *)

let map_loc (t : Spec.t) name f =
  if not (List.exists t.locs ~f:(fun l -> String.equal l.name name))
  then raise_s [%message "no such location" (name : string)];
  { t with locs = List.map t.locs ~f:(fun l -> if String.equal l.name name then f l else l) }
;;

let map_edge t name k f =
  map_loc t name (fun l ->
    if k >= List.length l.edges then raise_s [%message "no such edge" (name : string) (k : int)];
    { l with edges = List.mapi l.edges ~f:(fun j e -> if j = k then f e else e) })
;;

let window t name k lo hi =
  map_edge t name k (fun e -> { e with guard = { e.guard with lo; hi } })
;;

let drop_edge t name k =
  map_loc t name (fun l -> { l with edges = List.filteri l.edges ~f:(fun j _ -> j <> k) })
;;

let action t name k f = map_edge t name k (fun e -> { e with action = f e.action })

(* ---- Drive ---- *)

type sample =
  { pins : int
  ; oe : int
  }

(** Run [spec] in Drive. [device] gives the 8 pins from the engine's outputs, one call a
    cycle. [tx] is (byte, mark) pairs, pushed as the FIFO takes them from cycle [push_at] on.
    Returns the pins and enables of every cycle, and the harness. *)
let drive ?host ?(push_at = 0) ~device ~tx ~cycles spec =
  let t = H.create () in
  H.load t spec;
  Option.iter host ~f:(H.apply_host t);
  let trace = Array.create ~len:cycles { pins = 0; oe = 0 } in
  t.device <- device;
  H.start t ();
  let tx = ref tx in
  for n = 0 to cycles - 1 do
    let h = t.i.host in
    (match !tx with
     | (b, m) :: rest when n >= push_at && not (H.getb t.o.status.tx_full) ->
       H.set h.tx_data b;
       H.set h.tx_mark (Bool.to_int m);
       H.set h.tx_push 1;
       tx := rest
     | _ -> H.set h.tx_push 0);
    let oe = H.get t.o.pins_oe in
    H.cycle t;
    trace.(n) <- { pins = H.get t.i.pins_in; oe }
  done;
  H.set t.i.host.tx_push 0;
  trace, t
;;

(* ---- Check ---- *)

(** A waveform: pin levels and how many cycles each lasts. *)
type wave = (int * int) list

type report =
  { rx : int list
  ; violations : (string * string) list (** kind, location name *)
  }
[@@deriving sexp_of, equal]

(** Run [spec] in Check on [wave]; the last level is held for [after] cycles. Fails if the
    engine drives a pin. *)
let check ?host ?(after = 500) (spec : Spec.t) (wave : wave) =
  let t = H.create () in
  H.load t spec;
  Option.iter host ~f:(H.apply_host t);
  let left = ref wave
  and level = ref (match wave with (p, _) :: _ -> p | [] -> 0)
  and n = ref 0 in
  t.device
  <- (fun ~out:_ ~oe ->
       if oe <> 0 then failwith "Check role drove a pin";
       let rec next () =
         if !n = 0
         then (
           match !left with
           | [] -> ()
           | (p, c) :: rest ->
             left := rest;
             level := p;
             n := c;
             next ())
       in
       next ();
       if !n > 0 then Int.decr n;
       !level);
  H.start t ~role:Layout.Role.check ();
  let rx = ref []
  and viol = ref [] in
  let total = List.sum (module Int) wave ~f:snd + after in
  let names = Array.of_list_map spec.locs ~f:(fun l -> l.name) in
  for _ = 1 to total do
    let o = t.o.status
    and h = t.i.host in
    let r = not (H.getb o.rx_empty)
    and v = not (H.getb o.vlog_empty) in
    if r then rx := H.get o.rx_data :: !rx;
    if v
    then (
      let w = H.get o.vlog_data in
      viol := (H.kind_name ((w lsr 8) land 3), names.((w lsr 10) land 0x3F)) :: !viol);
    H.set h.rx_pop (Bool.to_int r);
    H.set h.vlog_pop (Bool.to_int v);
    H.cycle t
  done;
  if H.get t.o.status.drops <> 0 then failwith "a FIFO or the log dropped something";
  { rx = List.rev !rx; violations = List.rev !viol }
;;

(* ---- reports ---- *)

let ok name b = if not b then raise_s [%message "FAILED" (name : string)]

(** One line per planted fault. [verdict] is [Some reason] if the test noticed it. *)
let fault name verdict =
  Stdio.printf
    "fault: %-58s %s\n"
    name
    (match verdict with
     | Some why -> "caught: " ^ why
     | None -> "NOT CAUGHT")
;;

(** A fault on the wire is caught by the monitor if it logs a violation. *)
let monitor_verdict r =
  match r.violations with
  | [] -> None
  | (k, l) :: _ -> Some (Printf.sprintf "%s in %s" k l)
;;
