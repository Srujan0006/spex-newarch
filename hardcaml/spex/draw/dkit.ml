(** Helpers for the specs of the drawn protocols (d_<pick>.ml): waves in true time, a log entry matched with the planted fault, and sigrok. Nothing here
    knows a protocol. Times are in ns; the chip samples every 25 ns. *)

open! Base
open! Stdio
open Spex
module H = Spex_test.Harness
module Hr3 = Spex_test.Hr3

let cycle = 25
let bit p = 1 lsl p
let has v p = v land bit p <> 0

(* ---- limits as clock values ---- *)

(* A time of [ns] between two pin changes is seen as floor or ceiling of ns/25 cycles, and a clock reset by the first change reads one less at the second. *)
let least ns = max 0 ((ns / cycle) - 1)
let most ns = ((ns + cycle - 1) / cycle) - 1
let at_least ?clk ns = Spec.after ?clk (least ns)
let at_most ?clk ns = Spec.window ?clk 0 (most ns)
let between ?clk lo hi = Spec.window ?clk (least lo) (most hi)

(* ---- waves: what the bus does, as (pins, ns) in order ---- *)

type wave = (int * int) list

let length (w : wave) = List.sum (module Int) w ~f:snd

(** The pins in every clock cycle as (pins, cycles), the first sample [phase] ns after the start. *)
let sample ?(phase = 0) (w : wave) =
  List.folding_map w ~init:(0, phase) ~f:(fun (t, next) (p, ns) ->
    let fin = t + ns in
    let n = if fin > next then (fin - next + cycle - 1) / cycle else 0 in
    (fin, next + (n * cycle)), (p, n))
  |> List.filter ~f:(fun (_, n) -> n > 0)
;;

let phases = [ 0; 6; 12; 18; 24 ]

(* ---- Check ---- *)

type entry =
  { at : int (** ns from the start of the wave; the synchroniser adds about 50 *)
  ; kind : string
  ; loc : string
  ; pins : int
  }
[@@deriving sexp_of]

type report =
  { rx : int list
  ; log : entry list
  }
[@@deriving sexp_of]

(** Takes a byte from the RX FIFO and an entry from the log as soon as there is one, as a host does. Call it before each step. *)
let take (t : Fast.t) ~t0 ~rx ~log =
  let h = t.h.i.host and o = t.o in
  let pop r v = if Bool.( <> ) (H.getb r) v then H.set r (Bool.to_int v) in
  if not o.rx_empty then rx := o.rx_data :: !rx;
  if not o.vlog_empty
  then (
    let e = o.vlog_data in
    log := { at = (H.log_time t.h e - t0) * cycle; kind = H.kind_name ((e lsr 8) land 3); loc = t.names.((e lsr 10) land 63); pins = e land 0xFF } :: !log);
  pop h.rx_pop (not o.rx_empty);
  pop h.vlog_pop (not o.vlog_empty)
;;

(** One run in the Check role. Fails if the chip drives a pin or a FIFO drops something. [after]: cycles after the wave, its last pins held. *)
let check ?recover ?(after = 500) ?(phase = 0) (l : Fast.loaded) (w : wave) =
  let w = sample ~phase w in
  Fast.run l ~role:Layout.Role.check ?recover ~idle:(fst (List.hd_exn w)) (fun t ->
    let t0 = t.o.timestamp in
    let rx = ref [] and log = ref [] in
    let hold pins n =
      for _ = 1 to n do
        if t.o.pins_oe <> 0 then failwith "Check role drove a pin";
        take t ~t0 ~rx ~log;
        Fast.step t ~pins
      done
    in
    List.iter w ~f:(fun (p, n) -> hold p n);
    hold (fst (List.last_exn w)) after;
    if t.o.drops <> 0 then failwith "a FIFO or the log dropped something";
    { rx = List.rev !rx; log = List.rev !log })
;;

(** The traffic at every phase: nothing may be logged, and the bytes must be [rx]. *)
let silent ?recover ?after ?(phases = phases) name l w ~rx =
  Fast.pmap phases ~f:(fun phase -> phase, check ?recover ?after ~phase l w)
  |> List.iter ~f:(fun (phase, r) ->
    if not (List.is_empty r.log) then raise_s [%message "FAILED: an entry on correct traffic" name (phase : int) (r.log : entry list)];
    if not (List.equal Int.equal r.rx rx) then raise_s [%message "FAILED: wrong bytes" name (phase : int) (r.rx : int list) (rx : int list)]);
  printf "silent: %s (%d phases)\n" name (List.length phases)
;;

(** Planted faults in the traffic [base], which must log nothing at any phase: else none of them counts. Each fault counts as caught only if, at every phase,
    the first entry has the kind and location that say what the fault breaks ([want]), at the moment [at] of the fault (plus or minus [within] ns). *)
let faults ?recover ?after ?(phases = phases) l ~base =
  let run w = Fast.pmap phases ~f:(fun phase -> check ?recover ?after ~phase l w) in
  let clean = List.for_all (run base) ~f:(fun r -> List.is_empty r.log) in
  printf "traffic without a fault: %s\n" (if clean then "nothing logged" else "ENTRIES, so no fault below counts");
  fun name ?(within = 150) ?(pins = fun _ -> true) ~faulty ~at ~want () ->
    let bad =
      List.filter_map (run faulty) ~f:(fun r ->
        if not clean
        then Some "an entry without the fault"
        else (
          match r.log with
          | [] -> Some "no entry"
          | e :: _ when [%equal: string * string] (e.kind, e.loc) want && abs (e.at - at) <= within && pins e.pins -> None
          | e :: _ -> Some (Printf.sprintf "another entry: %s in %s at %d ns, the fault is at %d ns" e.kind e.loc e.at at)))
    in
    match bad with
    | [] -> printf "fault: %-58s caught at %d of %d phases: %s in %s\n" name (List.length phases) (List.length phases) (fst want) (snd want)
    | why :: _ -> printf "fault: %-58s NOT CAUGHT at %d of %d phases: %s\n" name (List.length bad) (List.length phases) why
;;

(* ---- Drive ---- *)

type driven =
  { levels : (int * int) list (** (pins, cycles) from the start *)
  ; rx : int list
  ; log : entry list
  }

(** One run in the Drive role; [device] sees the chip's pins each cycle and gives the levels on the wires. [tx]: the bytes a host pushes as the FIFO takes them,
    each with its end-of-frame mark. [stop]: ends the run early. *)
let drive ?(role = Layout.Role.drive) ?recover ?(stop = fun (_ : Fast.t) -> false) ?(idle = 0xFF) ~device ~tx ~cycles (l : Fast.loaded) =
  Fast.run l ~role ?recover ~idle (fun t ->
    let t0 = t.o.timestamp in
    let tx = ref tx and rx = ref [] and log = ref [] and levels = ref [] and c = ref 0 in
    let h = t.h.i.host in
    while !c < cycles && not (stop t) do
      take t ~t0 ~rx ~log;
      (match !tx with
       | (b, m) :: rest when Queue.length t.h.model.tx_fifo < Model.fifo_depth ->
         H.set h.tx_data b;
         H.set h.tx_mark (Bool.to_int m);
         H.set h.tx_push 1;
         tx := rest
       | _ -> if H.getb h.tx_push then H.set h.tx_push 0);
      let pins = device ~out:t.o.pins_out ~oe:t.o.pins_oe land 0xFF in
      Fast.step t ~pins;
      (match !levels with
       | (p, n) :: rest when p = pins -> levels := (p, n + 1) :: rest
       | l -> levels := (pins, 1) :: l);
      Int.incr c
    done;
    { levels = List.rev !levels; rx = List.rev !rx; log = List.rev !log })
;;

(* ---- sigrok ---- *)

(** Writes the levels as a VCD and gives sigrok's annotations, one per line. [ns]: sigrok's sample time. *)
let sigrok ?(ns = cycle) ~dir levels ~names ~decoder ?(filter = "") name =
  let vcd = Stdlib.Filename.concat dir (name ^ ".vcd") and out = Stdlib.Filename.concat dir (name ^ ".txt") in
  Out_channel.with_file vcd ~f:(fun oc ->
    let fprintf = Out_channel.fprintf in
    fprintf oc "$timescale 1 ns $end\n$scope module draw $end\n";
    List.iteri names ~f:(fun p s -> fprintf oc "$var wire 1 %c %s $end\n" (Char.of_int_exn (33 + p)) s);
    fprintf oc "$upscope $end\n$enddefinitions $end\n";
    let fin =
      List.fold levels ~init:0 ~f:(fun t (pins, n) ->
        fprintf oc "#%d\n" (t * cycle);
        List.iteri names ~f:(fun p _ -> fprintf oc "%d%c\n" (Bool.to_int (has pins p)) (Char.of_int_exn (33 + p)));
        t + n)
    in
    fprintf oc "#%d\n" (fin * cycle));
  let q = Stdlib.Filename.quote in
  let code = Stdlib.Sys.command (Printf.sprintf "sigrok-cli -I vcd:downsample=%d -i %s -P %s %s > %s 2>&1" ns (q vcd) (q decoder) (if String.is_empty filter then "" else "-A " ^ q filter) (q out)) in
  let text = In_channel.read_all out in
  if code <> 0 then failwith ("sigrok-cli failed: " ^ text);
  String.split_lines text |> List.map ~f:(fun l -> match String.lsplit2 l ~on:' ' with Some (_, r) -> r | None -> l)
;;

let in_temp f =
  let d = Stdlib.Filename.temp_dir "spex" "draw" in
  Exn.protect ~f:(fun () -> f d) ~finally:(fun () -> ignore (Stdlib.Sys.command ("rm -r " ^ Stdlib.Filename.quote d) : int))
;;
