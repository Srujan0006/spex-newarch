(** Capture a protocol and write its spec (2026-12-18): the chip watches a bus it knows nothing
    about and logs every pin change with its cycle; the host turns that capture into

    - a checker ([checker]): a timed automaton with one location per recent pin history, an edge
      per change seen there and, on each edge, the window of the times seen, widened by [tol]
      percent. In the Check role it flags any change or timing the capture did not show.
    - a player ([player]): the captured changes driven back, one location per change.

    The capture spec is one location with no edges that watches every pin: each change is an
    UNEXPECTED violation, logged as {timestamp, pins} without stopping the engine. The log holds
    8 entries, so the host must read one per change on average; drop counter 3 (CSR 0x23) says
    whether any was lost, and a capture with a loss must not be used. On version 2 the same spec run
    with trace mode on records up to 256 entries at any speed ([of_trace]).

    What a learned checker cannot know: anything older than its history ([depth] pin
    patterns), such as how many bits a frame has, what the bits mean, or a rare case that the
    capture did not contain. Set CONFIG2 pre_entry with the learned specs ([host]): slow locations
    use the prescaler and their windows start on entry. *)

open! Base

type change =
  { at : int (** cycle *)
  ; pins : int (** the levels after it *)
  }
[@@deriving sexp_of]

let host = { Spec.Host.default with pre_entry = true }

let capture_spec ?(watch = 0xFF) () : Spec.t =
  { name = "capture"; locs = [ Spec.loc "watch" ~watch ~policy:Layout.Policy.continue [] ] }
;;

(** V1 (ENGINE.md, Trace): a trace's entries, oldest first, as the levels before the first change and
    the changes under [mask]. Pure markers only move the time on. The oldest entry's own delta is
    not used. *)
let of_trace ?(mask = 0xFF) entries =
  match entries with
  | [] -> 0, []
  | (_, first) :: rest ->
    let _, _, out =
      List.fold rest ~init:(0, first, []) ~f:(fun (at, last, out) (delta, pins) ->
        let at = at + delta in
        at, pins, if (pins lxor last) land mask <> 0 then { at; pins } :: out else out)
    in
    first, List.rev out
;;

(** The timestamps are 32 bits and wrap (every 107 s at 40 MHz): unwrap a log in order. *)
let unwrap log =
  List.folding_map log ~init:(0, 0) ~f:(fun (hi, last) c ->
    let hi = if c.at < last then hi + 0x1_0000_0000 else hi in
    (hi, c.at), { c with at = hi + c.at })
;;

type seen =
  { next : int (** pin pattern *)
  ; mutable n : int
  ; mutable dmin : int
  ; mutable dmax : int
  ; dst : int list
  }

let pattern p = String.init 8 ~f:(fun k -> if (p lsr (7 - k)) land 1 = 1 then '1' else '0')

(* the smallest prescaler at which [c] cycles fit a 16-bit clock *)
let prescale_for c =
  List.find_exn [ 0, 1; 1, 8; 2, 64; 3, 512 ] ~f:(fun (code, n) -> code = 3 || c / n < Spec.max_clock - 64)
;;

(** [checker ~idle changes]: [first] is the level of the pins before the first change. A wait
    that was ever [idle] cycles or longer has no upper bound (the gap between frames). *)
let checker ?(name = "learned") ?(depth = 2) ?(tol = 10) ~idle ~first changes : Spec.t Or_error.t =
  let used = List.fold changes ~init:0 ~f:(fun m c -> m lor (c.pins lxor first)) in
  let pat p = p land used in
  let states : (int list, seen list) Hashtbl.t = Hashtbl.Poly.create () in
  let order = Queue.create () in
  let push h p = List.take (p :: h) depth in
  let rec walk h last = function
    | [] -> ()
    | c :: rest ->
      let p = pat c.pins in
      let dst = push h p in
      (match last with
       | None -> () (* the wait before the first change was not measured *)
       | Some l ->
         if not (Hashtbl.mem states h) then Queue.enqueue order h;
         let d = c.at - l in
         let es = Option.value (Hashtbl.find states h) ~default:[] in
         (match List.find es ~f:(fun e -> e.next = p) with
          | Some e ->
            e.n <- e.n + 1;
            e.dmin <- min e.dmin d;
            e.dmax <- max e.dmax d
          | None -> Hashtbl.set states ~key:h ~data:(es @ [ { next = p; n = 1; dmin = d; dmax = d; dst } ])));
      walk dst (Some c.at) rest
  in
  walk [ pat first ] None changes;
  let loc_name h = String.concat ~sep:"_" ("s" :: List.rev_map h ~f:pattern) in
  let known h = Hashtbl.mem states h in
  let location ~start lname h es =
    let es = List.sort es ~compare:(fun a b -> Int.compare b.n a.n) in
    let cur = List.hd_exn h in
    let hi_of e = (e.dmax * (100 + tol) / 100) + 2 in
    let open_ e = start || e.dmax >= idle in
    let code, n = if start then 0, 1 else prescale_for (List.fold es ~init:0 ~f:(fun m e -> if open_ e then max m (e.dmin * 2) else max m (hi_of e))) in
    let edge_of e =
      (* a clock reset [d] cycles ago reads about d / n: one tick of slack each way *)
      let lo = if start then 0 else max 0 ((((e.dmin * (100 - tol) / 100) - 2) / n) - 1) in
      let hi = if open_ e then Spec.max_clock else (hi_of e / n) + 1 in
      let g = { Spec.always with mask = used; value = e.next; changed = cur lxor e.next; lo; hi } in
      Spec.edge ~goto:(loc_name e.dst) g Spec.(nop |> reset 0)
    in
    if List.length es > Layout.num_edges
    then
      Or_error.errorf "%s: %d different changes follow the same %d patterns, at most %d fit; use a longer history"
        lname (List.length es) depth Layout.num_edges
    else
      Ok
        (Spec.loc lname ~watch:used ~policy:Layout.Policy.halt ~accepting:start ~prescale:code
           (List.map es ~f:edge_of))
  in
  (* edges into a state the capture never left are its unfinished end: dropped *)
  let usable h = List.filter (Hashtbl.find_exn states h) ~f:(fun e -> known e.dst) in
  let hs = List.filter (Queue.to_list order) ~f:(fun h -> not (List.is_empty (usable h))) in
  let idle_edges =
    List.concat_map hs ~f:(fun h -> if List.hd_exn h = pat first then usable h else [])
    |> List.fold ~init:[] ~f:(fun acc e -> if List.exists acc ~f:(fun a -> a.next = e.next) then acc else acc @ [ e ])
  in
  let open Or_error.Let_syntax in
  let%bind () = if used = 0 then Or_error.error_string "no pin changed" else Ok () in
  let%bind () =
    if List.is_empty idle_edges
    then Or_error.error_string "the bus never came back to its first state and left it: capture more frames"
    else Ok ()
  in
  let%bind start = location ~start:true "start" [ pat first ] idle_edges in
  let%bind rest = Or_error.all (List.map hs ~f:(fun h -> location ~start:false (loc_name h) h (usable h))) in
  let locs = start :: rest in
  if List.length locs > Layout.num_locs
  then
    Or_error.errorf "%d locations, the chip has %d: use a shorter history or watch fewer pins" (List.length locs)
      Layout.num_locs
  else Ok { Spec.name; locs }
;;

(** The captured changes as a driver of the pins in [drive], once, then hold. A change of other
    pins only adds to the wait. Waits longer than [gap] cycles are cut to it. *)
let player ?(name = "player") ?(gap = 30_000) ~drive ~first changes : Spec.t Or_error.t =
  let set_all p a = List.fold (List.init 8 ~f:Fn.id) ~init:a ~f:(fun a k -> if (drive lsr k) land 1 = 1 then Spec.set k ((p lsr k) land 1 = 1) a else a) in
  let _, _, steps =
    List.fold changes ~init:(first land drive, None, []) ~f:(fun (lvl, last, acc) c ->
      let p = c.pins land drive in
      if p = lvl
      then lvl, last, acc
      else (
        let d = match last with None -> gap | Some l -> min gap (c.at - l) in
        p, Some c.at, (p, d) :: acc))
  in
  let steps = List.rev steps in
  let n = List.length steps in
  if n = 0
  then Or_error.error_string "none of the driven pins changed"
  else if n + 1 > Layout.num_locs
  then Or_error.errorf "%d changes, the chip can play %d" n (Layout.num_locs - 1)
  else (
    match List.find steps ~f:(fun (_, d) -> d < 6) with
    | Some (_, d) -> Or_error.errorf "two changes %d cycles apart: entering a location takes 5 cycles, so at least 6" d
    | None ->
      let step k (p, d) =
        let code, m = prescale_for d in
        let goto = Printf.sprintf "c%d" (k + 1) in
        let entry = if k = 0 then set_all first Spec.nop else Spec.nop in
        Spec.loc (Printf.sprintf "c%d" k) ~entry ~prescale:code
          [ Spec.edge ~goto Spec.(always |> after ((d / m) - 1)) Spec.(set_all p nop |> reset 0) ]
      in
      Ok { Spec.name; locs = List.mapi steps ~f:step @ [ Spec.loc (Printf.sprintf "c%d" n) ~accepting:true [] ] })
;;

(** One line per location: the spec as a person reads it. *)
let describe (t : Spec.t) =
  List.map t.locs ~f:(fun l ->
    let _, n = List.nth_exn [ 0, 1; 1, 8; 2, 64; 3, 512 ] l.prescale in
    let edge (e : Spec.edge) =
      Printf.sprintf "pins %s after %d..%s cycles -> %s" (pattern e.guard.value) (e.guard.lo * n)
        (if e.guard.hi = Spec.max_clock then "any" else Int.to_string (e.guard.hi * n))
        e.goto
    in
    Printf.sprintf "%s: %s" l.name (String.concat ~sep:"; " (List.map l.edges ~f:edge)))
;;

(** Capture file: "first PINS", then "AT PINS" per change (decimal or 0x). *)
let parse_capture text =
  let lines = String.split_lines text |> List.map ~f:String.strip |> List.filter ~f:(fun l -> not (String.is_empty l || Char.equal l.[0] '#')) in
  Or_error.try_with (fun () ->
    match lines with
    | f :: rest ->
      let first = Stdlib.Scanf.sscanf f "first %i" Fn.id in
      first, unwrap (List.map rest ~f:(fun l -> Stdlib.Scanf.sscanf l "%i %i" (fun at pins -> { at; pins })))
    | [] -> failwith "empty capture")
;;
