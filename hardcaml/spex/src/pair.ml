(** Two specs for one chip, contexts A and B (ENGINE.md, Two contexts, rules 5 and 7 to 11, 24): their own checks with two-context rules, who owns
    what, the shared settings, then one spec whose locations are A's followed by B's. Nothing is refused that the hardware could run: a setting only
    if both specs depend on it with different values, a part or pin only if a spec uses it, looking at its role as well. *)

open! Base
open Layout

type side =
  { spec : Spec.t
  ; host : Spec.Host.t
  ; role : int
  ; rx_lanes : int list
  ; lane_pins : (int * int) list (** pins that show a lane (their pin source): pin, lane *)
  ; strobe : (int * int) list (** lanes that sample on another lane's strobe ([samp_lane]): lane, that lane *)
  ; address : int option (** the 7-bit I2C address (CSR 0x05), if the spec compares with it *)
  ; alt : int (** F3.2: logical pins that read their other input *)
  ; outputs : (int * int) list (** F3.5: uo pin (4 to 7), the logical pin it shows (0 to 3) *)
  ; gap : int (** shortest time between two changes of its pins, in turns; 1 = not known. For the warning of rule 21 *)
  }

let side ?(host = Spec.Host.default) ?(role = Role.drive) ?(rx_lanes = []) ?(lane_pins = []) ?(strobe = []) ?address ?(alt = 0) ?(outputs = []) ?(gap = 1) spec =
  { spec; host; role; rx_lanes; lane_pins; strobe; address; alt; outputs; gap }
;;

(** Bits of [owners] (CSR 0x52). *)
let tx = 0
let rx = 1
let lane l = 2 + l
let table = 4
let crc = 5
let part_name = [| "the TX FIFO"; "the RX FIFO"; "lane 0"; "lane 1"; "the data table"; "the byte CRC" |]

type t =
  { spec : Spec.t
  ; host : Spec.Host.t (** the settings for both *)
  ; start_b : int
  ; role_a : int
  ; role_b : int
  ; own : int
  ; owners : int
  ; pins : Loader.pins (** F3 *)
  ; rx_lanes : int list
  ; address : int option
  ; warnings : string list
  }

let actions (s : Spec.t) = List.map (Spec.all_actions s) ~f:(fun (_, _, a) -> a)
let flags (s : Spec.t) = List.concat_map s.locs ~f:(fun l -> List.map l.edges ~f:(fun e -> e.guard.flag))
let mem l x = List.mem l x ~equal:Int.equal
let shifts (a : Spec.action) = a.rx_op = Rx_op.shift_lsb || a.rx_op = Rx_op.shift_msb

(** The pins a spec's actions touch. *)
let pins (s : side) =
  List.fold (actions s.spec) ~init:0 ~f:(fun m a ->
    let sent =
      match a.tx_pin with
      | Some p -> ((1 lsl if a.rx_op = Rx_op.none then 1 lsl (a.rx_pin land 3) else 1) - 1) lsl p land 0xFF
      | None -> 0
    in
    m lor a.drive_mask lor sent)
;;

(** The parts a spec needs to own (rule 8). *)
let parts (s : side) : int list =
  let acts = actions s.spec and fl = flags s.spec in
  let any f = List.exists acts ~f in
  let check = s.role = Role.check in
  let lane_used l =
    any (fun a -> Option.is_none a.tx_pin && a.lane_cmd <> 0 && a.lane_cmd <> Lane_cmd.reset && (a.lane_cmd - 1) / 4 = l)
    || List.exists fl ~f:(fun f -> f >= 8 + (4 * l) && f < 12 + (4 * l) && not (f = Flag.crc_good && s.host.crc_mode <> 0))
    || List.exists s.lane_pins ~f:(fun (_, k) -> k = l)
  in
  let on c x = if c then [ x ] else [] in
  let load (a : Spec.action) = (a.tx_op = Tx_op.load || a.tx_op = Tx_op.load_rev) && a.tbl <> Tbl_op.load in
  let push (a : Spec.action) = a.rx_op = Rx_op.push && a.tbl <> Tbl_op.store in
  on (any load || mem fl Flag.tx_empty) tx
  @ on ((any push && not check) || mem fl Flag.rx_full) rx
  @ List.concat_map [ 0; 1 ] ~f:(fun l ->
    if lane_used l
    then [ lane l; (if mem s.rx_lanes l then rx else tx) ]
    else [])
  @ on (any (fun a -> a.tbl <> Tbl_op.none)) table
  @ on (s.host.crc_mode <> 0 && (mem fl Flag.crc_good || any (fun a -> a.rx_op = Rx_op.none && a.rx_pin land 4 <> 0))) crc
;;

(** The shared settings a spec depends on (rule 10), as names and values. *)
let settings (s : side) : (string * string) list =
  let h = s.host and acts = actions s.spec and fl = flags s.spec in
  let edges = List.concat_map s.spec.locs ~f:(fun l -> List.map l.edges ~f:(fun e -> l, e)) in
  let any f = List.exists acts ~f in
  let on c k v = if c then [ k, v ] else [] in
  let i = Int.to_string and b = Bool.to_string in
  let op2 = any (fun a -> a.cnt_op = 2) in
  let compares = mem fl Flag.match_a || mem fl Flag.match_b || mem fl Flag.match_inv in
  let into_prescaled ((l : Spec.loc), (e : Spec.edge)) =
    (not (List.is_empty e.action.reset))
    && (not (String.equal e.goto l.name))
    && List.exists s.spec.locs ~f:(fun m -> String.equal m.name e.goto && m.prescale <> 0)
  in
  on op2 "cnt_updown" (b h.cnt_updown)
  @ on (op2 && not h.cnt_updown) "cnt_a" (i h.cnt_a)
  @ on (any (fun a -> a.cnt_op = 3)) "cnt_b" (i h.cnt_b)
  @ on (any shifts) "rx_inv" (b h.rx_inv)
  @ on compares "match8" (b h.match8)
  @ on (compares && h.match8) "match_mask" (i h.match_mask)
  @ on (mem fl Flag.match_a && h.match8) "match_a" (i h.match_a)
  @ (match s.address with
     | Some a when mem fl Flag.addr_match && not h.match8 -> [ "address", i a ]
     | _ -> [])
  @ on (mem fl Flag.match_b) "match_b" (i h.match_b)
  @ on (mem fl Flag.rx_parity) "par_run" (b h.par_run)
  @ on (List.exists edges ~f:(fun (_, e) -> e.guard.changed <> 0)) "keep_chg" (b h.keep_chg)
  @ on (List.exists edges ~f:into_prescaled) "pre_entry" (b h.pre_entry)
  @ (List.filter acts ~f:shifts
     |> List.map ~f:(fun a -> a.rx_pin)
     |> List.dedup_and_sort ~compare:Int.compare
     |> List.map ~f:(fun p ->
       ( Printf.sprintf "rx group of pin %d" p
       , match List.find h.rx_map ~f:(fun (r, _, _) -> r = p), h.rx_group with
         | Some (_, w, base), _ -> Printf.sprintf "%d from %d" w base
         | None, Some (w, base) when base = p -> Printf.sprintf "%d from %d" w base
         | None, _ -> Printf.sprintf "1 from %d" p )))
;;

let conflicts (a : side) (b : side) =
  let ub = settings b in
  List.filter_map (settings a) ~f:(fun (k, v) ->
    match List.Assoc.find ub k ~equal:String.equal with
    | Some w when not (String.equal v w) -> Some (Printf.sprintf "both specs use %s: A needs %s, B needs %s" k v w)
    | _ -> None)
;;

(** The logical pins an output shows. *)
let shown (s : side) = List.fold s.outputs ~init:0 ~f:(fun m (_, p) -> m lor (1 lsl p))

(** The pins it drives, by its actions or a lane. *)
let driven (s : side) =
  (if s.role = Role.check then 0 else pins s) lor List.fold s.lane_pins ~init:0 ~f:(fun m (p, _) -> m lor (1 lsl p))
;;

(** The wires a spec may set to 1. *)
let wires (s : side) = List.fold (Spec.wire_writes s.spec) ~init:0 ~f:(fun m (_, _, v) -> m lor match v with `Exactly v | `At_most v -> v)

(** F3.5 to F3.7: one output for two pins, two sources for one logical pin number, a wire set by the other context. Errors and warnings. *)
let more_pins (a : side) (b : side) ~wire_own =
  let source (s : side) p = List.Assoc.find s.lane_pins p ~equal:Int.equal in
  let show = function Some l -> Printf.sprintf "lane %d" l | None -> "the engine" in
  let outputs = List.map (a.outputs @ b.outputs) ~f:fst in
  let errors =
    (match List.find_a_dup outputs ~compare:Int.compare with Some u -> [ Printf.sprintf "uo[%d] shows two pins" u ] | None -> [])
    @ (match List.find (a.outputs @ b.outputs) ~f:(fun (u, p) -> u < 4 || u > 7 || p < 0 || p > 3) with
       | Some (u, p) -> [ Printf.sprintf "uo[%d] cannot show logical pin %d" u p ]
       | None -> [])
    @ List.filter_map (List.range 0 8) ~f:(fun p ->
      if (driven a land driven b) lsr p land 1 = 1 && not (Option.equal Int.equal (source a p) (source b p))
      then Some (Printf.sprintf "logical pin %d has one source for both: A needs %s, B needs %s" p (show (source a p)) (show (source b p)))
      else None)
  in
  let of_side who (s : side) mine =
    List.map (Spec.wire_writes s.spec) ~f:(fun (loc, k, v) ->
      let at = Printf.sprintf "%s: %s operation %d" who loc k in
      match v with
      | `Exactly v when v land lnot mine <> 0 -> Either.First (Printf.sprintf "%s sets a wire it does not own: 0x%x" at (v land lnot mine))
      | `At_most v when v land lnot mine <> 0 -> Either.Second (Printf.sprintf "%s: the bits it writes to wires it does not own (0x%x) are not known; they are ignored" at (v land lnot mine))
      | _ -> Either.Second "")
  in
  let e, w = List.partition_map (of_side "A" a (lnot wire_own land 7) @ of_side "B" b wire_own) ~f:Fn.id in
  let released who (s : side) =
    List.filter_map s.outputs ~f:(fun (u, p) ->
      if (Spec.releases s.spec lsr p) land 1 = 1 then Some (Printf.sprintf "%s: releases pin %d, and uo[%d] shows it: a released pin is 1 there" who p u) else None)
  in
  errors @ e, List.filter w ~f:(fun s -> not (String.is_empty s)) @ released "A" a @ released "B" b
;;

(** Everything wrong with an ownership ([own], [owners]) for the two specs (rules 5, 7, 8 and 9). *)
let ownership (a : side) (b : side) ~own ~owners =
  let owner k = (owners lsr k) land 1 in
  let side_errors ctx (s : side) =
    let who = if ctx = 0 then "A" else "B" in
    let mine = if ctx = 0 then lnot own land 0xFF else own in
    let foreign = if s.role = Role.check then 0 else pins s land lnot mine land lnot (shown s) in
    (if foreign <> 0 then [ Printf.sprintf "%s drives pins it does not own: 0x%02x" who foreign ] else [])
    @ List.filter_map s.lane_pins ~f:(fun (p, l) ->
      if ((mine lor shown s) lsr p) land 1 = 0 then Some (Printf.sprintf "pin %d shows lane %d of %s and belongs to the other context" p l who) else None)
    @ (parts s
       |> List.dedup_and_sort ~compare:Int.compare
       |> List.filter_map ~f:(fun k -> if owner k = ctx then None else Some (Printf.sprintf "%s uses %s and does not own it" who part_name.(k))))
    @ List.filter_map s.strobe ~f:(fun (l, m) ->
      if owner (lane l) <> owner (lane m) then Some (Printf.sprintf "lane %d samples on lane %d's strobe and they have different owners" l m) else None)
  in
  side_errors 0 a @ side_errors 1 b
;;

(** The [uio] pins a spec looks at: guards, watch, RX (each entry of the map as one pin or its group). *)
let reads_uio (s : side) =
  let width w = (1 lsl w) - 1 in
  let rx (a : Spec.action) =
    if not (shifts a)
    then 0
    else (
      match List.find s.host.rx_map ~f:(fun (r, _, _) -> r = a.rx_pin), s.host.rx_group with
      | Some (_, w, base), _ -> width w lsl base
      | None, Some (w, base) when base = a.rx_pin -> width w lsl base
      | _ -> 1 lsl a.rx_pin)
  in
  let m =
    List.fold s.spec.locs ~init:0 ~f:(fun m l -> List.fold l.edges ~init:(m lor l.watch) ~f:(fun m e -> m lor e.guard.mask lor e.guard.changed lor rx e.action))
  in
  m land lnot s.alt land 0xFF
;;

(** F3.5: an output is one more place for a pin, so a context that owns [uio[p]] drives that too: said if the other context reads it. *)
let also_on_uio (a : side) (b : side) ~own =
  let one who (s : side) (other : side) mine =
    let m = shown s land driven s land mine land reads_uio other in
    if m = 0 then [] else [ Printf.sprintf "%s owns uio pins 0x%02x and drives them besides the outputs that show them; the other context reads them" who m ]
  in
  one "A" a b (lnot own land 0xFF) @ one "B" b a own
;;

(** Who should own what: B what only B uses, else A. A pin that an output shows needs no [uio] pin, and its [uio] pin goes to the other context if that
    one does not drive it either, so that the pin comes out in one place only. A push in Check needs no ownership, but without it the byte goes nowhere, so it counts here. *)
let suggest (a : side) (b : side) =
  let drives (s : side) = driven s land lnot (shown s) in
  let uses (s : side) = parts { s with role = Role.drive } in
  let a_uses = uses a in
  ( (drives b lor (shown a land lnot (shown b))) land lnot (drives a)
  , List.fold (uses b) ~init:0 ~f:(fun m k -> if mem a_uses k then m else m lor (1 lsl k)) )
;;

let rename pre (s : Spec.t) =
  { s with
    locs = List.map s.locs ~f:(fun l -> { l with name = pre ^ l.name; edges = List.map l.edges ~f:(fun e -> { e with goto = pre ^ e.goto }) })
  }
;;

(** Both specs' settings in one record. A setting that both use is equal in both here, one that neither uses is A's. *)
let merge_host (a : side) (b : side) ~own ~owners =
  let ha = a.host and hb = b.host in
  let ua = settings a and ub = settings b in
  let uses u k = List.Assoc.mem u k ~equal:String.equal in
  let pick : type v. string -> v -> v -> v = fun k va vb -> if uses ub k && not (uses ua k) then vb else va in
  let of_part : type v. int -> v -> v -> v = fun k va vb -> if (owners lsr k) land 1 = 1 then vb else va in
  let group (h : Spec.Host.t) p =
    match List.find h.rx_map ~f:(fun (r, _, _) -> r = p), h.rx_group with
    | Some (_, w, base), _ -> Some (p, w, base)
    | None, Some (w, base) when base = p -> Some (p, w, base)
    | _ -> None
  in
  let rx_map =
    List.filter_map (List.range 0 8) ~f:(fun p ->
      let k = Printf.sprintf "rx group of pin %d" p in
      match uses ua k, uses ub k with
      | true, _ -> group ha p
      | false, true -> group hb p
      | false, false -> group (if (own lsr p) land 1 = 1 then hb else ha) p)
  in
  { Spec.Host.rx_commit = of_part rx ha.rx_commit hb.rx_commit
  ; cnt_updown = pick "cnt_updown" ha.cnt_updown hb.cnt_updown
  ; cnt_a = pick "cnt_a" ha.cnt_a hb.cnt_a
  ; cnt_b = pick "cnt_b" ha.cnt_b hb.cnt_b
  ; crc_mode = of_part crc ha.crc_mode hb.crc_mode
  ; rx_group = None
  ; keep_chg = pick "keep_chg" ha.keep_chg hb.keep_chg
  ; rx_inv = pick "rx_inv" ha.rx_inv hb.rx_inv
  ; par_run = pick "par_run" ha.par_run hb.par_run
  ; pre_entry = pick "pre_entry" ha.pre_entry hb.pre_entry
  ; rx_map
  ; match8 = pick "match8" ha.match8 hb.match8
  ; match_a = pick "match_a" ha.match_a hb.match_a
  ; match_b = pick "match_b" ha.match_b hb.match_b
  ; match_mask = pick "match_mask" ha.match_mask hb.match_mask
  ; tbl = of_part table ha.tbl hb.tbl
  ; pkt_lanes = of_part table ha.pkt_lanes hb.pkt_lanes (* the table's owner says how many run beside its table *)
  ; pkt_rx_clock = ha.pkt_rx_clock @ hb.pkt_rx_clock
  }
;;

(** [own], [owners] and [wire_own] default to [suggest], and to B for the wires that only B may set. Each spec's locations with overflow come first in the pair ([Spec.overflow_first]). *)
let join ?own ?owners ?wire_own (a : side) (b : side) =
  let ordered (s : side) = { s with spec = Spec.overflow_first s.spec } in
  let a = ordered a and b = ordered b in
  let own', owners' = suggest a b in
  let own = Option.value own ~default:own'
  and owners = Option.value owners ~default:owners' in
  let wire_own = Option.value wire_own ~default:(wires b land lnot (wires a)) in
  let pin_errors, pin_warnings = more_pins a b ~wire_own in
  let warnings = ref [] in
  let alone who (s : side) =
    match
      Or_error.try_with (fun () ->
        Spec.compile ~warn:(fun w -> warnings := (who ^ ": " ^ w) :: !warnings) ~rx_lanes:s.rx_lanes ~host:s.host ~contexts:2 s.spec)
    with
    | Ok _ ->
      let blind = if s.role = Role.check then List.map (Spec.unconfirmed s.spec) ~f:snd else [] in
      warnings := List.rev_map (Spec.fires_twice ~gap:s.gap s.spec @ blind) ~f:(fun w -> who ^ ": " ^ w) @ !warnings;
      []
    | Error e -> [ who ^ ": " ^ Error.to_string_hum e ]
  in
  let na = List.length a.spec.locs in
  let size =
    let n (s : side) = List.length s.spec.locs + Spec.overflow_records s.spec in
    if n a + n b > 2 * num_locs then [ Printf.sprintf "%d + %d = %d records, the chip has %d" (n a) (n b) (n a + n b) (2 * num_locs) ] else []
  in
  let ea = alone "A" a in
  let eb = alone "B" b in
  match size @ ea @ eb @ conflicts a b @ ownership a b ~own ~owners @ pin_errors with
  | _ :: _ as e -> Error e
  | [] ->
    Ok
      { spec = { name = a.spec.name ^ " + " ^ b.spec.name; locs = (rename "a:" a.spec).locs @ (rename "b:" b.spec).locs }
      ; host = merge_host a b ~own ~owners
      ; start_b = na
      ; role_a = a.role
      ; role_b = b.role
      ; own
      ; owners
      ; pins =
          (let out b (s : side) = List.fold s.outputs ~init:0 ~f:(fun m (uo, p) -> m lor Loader.output ~b ~uo p) in
           { alt_a = a.alt; alt_b = b.alt; out_sel = out false a lor out true b; wire_own })
      ; rx_lanes = List.dedup_and_sort (a.rx_lanes @ b.rx_lanes) ~compare:Int.compare
      ; address = Option.first_some (if mem (flags a.spec) Flag.addr_match then a.address else None) b.address
      ; warnings = List.rev !warnings @ pin_warnings @ also_on_uio a b ~own
      }
;;

(** The image for two contexts. The pair's checks were made in [join]. *)
let image (p : t) =
  Loader.of_spec ~rx_lanes:p.rx_lanes ~host:p.host ~contexts:2 ~start_b:p.start_b p.spec
;;

(** Set the chip to two contexts with the pair's owners, then load its image. The host settings of [p.host] are the caller's to write, as for one spec. *)
let load ?cov_wait ?halt_both ?polls transport (p : t) =
  Result.bind
    (Loader.set_contexts ?cov_wait ?halt_both ~role_b:p.role_b ~own:p.own ~owners:p.owners transport ~dual:true)
    ~f:(fun () -> Result.bind (Loader.set_pins transport p.pins) ~f:(fun () -> Loader.load ?polls transport (image p)))
;;
