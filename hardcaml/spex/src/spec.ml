(** SPEX protocol specs: a small OCaml DSL and the compiler to location records.

    A spec is a timed automaton. Each location has an entry action, an optional
    invariant (a clock bound whose overrun is a TIMEOUT), a watch mask (pin changes
    no edge takes are UNEXPECTED) and up to four edges. Each edge has a guard
    (pins, pin change, a clock window, a data flag) and an action. *)

open! Base
open! Hardcaml
open Layout

type guard =
  { mask : int
  ; value : int
  ; changed : int
  ; clk : int
  ; lo : int
  ; hi : int
  ; flag : int
  ; flag_inv : bool
  }
[@@deriving sexp_of]

type action =
  { drive_mask : int
  ; out_val : int
  ; out_oe : int
  ; tx_pin : int option
  ; lane_cmd : int (** [Lane_cmd]; shares the edge's [tx_pin] field with [send_bit] *)
  ; reset : int list
  ; tx_op : int
  ; rx_op : int
  ; rx_pin : int
  ; cnt_op : int
  ; tbl : int (** [Tbl_op]: marks a data table operation (its code is in [rx_pin] already) *)
  }
[@@deriving sexp_of]

type edge =
  { guard : guard
  ; action : action
  ; stress : int
  ; goto : string
  }
[@@deriving sexp_of]

type loc =
  { name : string
  ; entry : action
  ; inv : (int * int) option (** clock, upper bound *)
  ; watch : int
  ; policy : int
  ; accepting : bool
  ; irq : bool
  ; prescale : int (** [Prescale]: clocks count every 1, 8, 64 or 512 cycles here *)
  ; edges : edge list
  }
[@@deriving sexp_of]

type t =
  { name : string
  ; locs : loc list (** the first location is index 0 *)
  }
[@@deriving sexp_of]

let max_clock = 0xFFFF
let bit p = 1 lsl p

(* ---- guards ---- *)

let always =
  { mask = 0; value = 0; changed = 0; clk = 0; lo = 0; hi = max_clock; flag = 0; flag_inv = false }
;;

let pin_hi p g = { g with mask = g.mask lor bit p; value = g.value lor bit p }
let pin_lo p g = { g with mask = g.mask lor bit p; value = g.value land lnot (bit p) }
let changes p g = { g with changed = g.changed lor bit p }
let rises p g = g |> pin_hi p |> changes p
let falls p g = g |> pin_lo p |> changes p
let window ?(clk = 0) lo hi g = { g with clk; lo; hi }

(** Fire exactly when the clock reads [n]. With the clock reset by the previous
    edge, the time between the two edges is [n + 1] cycles. *)
let at ?clk n g = window ?clk n n g

let after ?clk n g = window ?clk n max_clock g
let flag f g = { g with flag = f; flag_inv = false }
let not_flag f g = { g with flag = f; flag_inv = true }

(** R3 (2026-12-06): the byte in tx_sr was marked by the host as its frame's last. Encoded
    as flag 0 inverted (otherwise "never"); there is no negated form: put this edge
    before the one for the other case. *)
let last_byte g = { g with flag = Flag.true_; flag_inv = true }

(* ---- actions ---- *)

let nop =
  { drive_mask = 0
  ; out_val = 0
  ; out_oe = 0
  ; tx_pin = None
  ; lane_cmd = Lane_cmd.none
  ; reset = []
  ; tx_op = Tx_op.none
  ; rx_op = Rx_op.none
  ; rx_pin = 0
  ; cnt_op = Cnt_op.none
  ; tbl = Tbl_op.none
  }
;;

(** Drive pin [p] to [v] (an open-drain pin releases on [true]). *)
let set p v a =
  { a with
    drive_mask = a.drive_mask lor bit p
  ; out_val = (if v then a.out_val lor bit p else a.out_val land lnot (bit p))
  ; out_oe = a.out_oe lor bit p
  }
;;

(** Stop driving pin [p]. *)
let release p a =
  { a with drive_mask = a.drive_mask lor bit p; out_oe = a.out_oe land lnot (bit p) }
;;

let send_bit p a = { a with tx_pin = Some p }
let lane c a = { a with lane_cmd = c }
let reset c a = { a with reset = c :: a.reset }
let tx op a = { a with tx_op = op }
let rx ?(pin = 0) op a =
  (* rx_pin also carries tx_width / crc_init on an edge with no RX op (R7, R8): an RX op
     added after them would silently drop them (compiler check, 2026-12-09) *)
  if a.rx_op = Rx_op.none && a.rx_pin <> 0
  then raise_s [%message "rx after tx_width or crc_init: they need an edge with no RX op"];
  { a with rx_op = op; rx_pin = pin }
;;

(** Partial push (R2, 2026-12-06): push the bits shifted into rx_sr since the last push,
    as if zeros were shifted in until the byte was complete (MSB-first: left-aligned;
    LSB-first: right-aligned); nothing if none were shifted. Encoded as a push with
    rx_pin bit 0 set. *)
let rx_push_partial a = { a with rx_op = Rx_op.push; rx_pin = 1 }
(** R5 (2026-12-08): a push that commits (ENGINE.md, RX frame commit): with CONFIG
    [rx_commit], the host sees the RX bytes up to and including this one. [~partial] makes
    it a partial push (R2); with nothing shifted it commits without a byte. Encoded as a
    push with rx_pin bit 1 set. *)
let rx_push_commit ?(partial = false) a =
  { a with rx_op = Rx_op.push; rx_pin = (if partial then 3 else 2) }
;;

let cnt op a = { a with cnt_op = op }

(** R8 (2026-12-08): this edge's send_bit drives pins p .. p + w - 1 with tx_sr[w-1 .. 0]
    and its TX shift (tx_op 3) shifts by w (1, 2, 4 or 8). Encoded in rx_pin bits 1:0 of an
    edge with no RX op, so it refuses an edge that shifts or pushes RX. *)
let tx_width w a =
  if a.rx_op <> Rx_op.none then raise_s [%message "tx_width needs an edge with no RX op"];
  let code =
    match w with
    | 1 -> 0
    | 2 -> 1
    | 4 -> 2
    | 8 -> 3
    | _ -> raise_s [%message "tx_width: 1, 2, 4 or 8" (w : int)]
  in
  { a with rx_pin = a.rx_pin land lnot 3 lor code }
;;

(** R7 (2026-12-08): the byte CRC unit's next byte starts from the initial value. Encoded
    as rx_pin bit 2 of an edge with no RX op. *)
let crc_init a =
  if a.rx_op <> Rx_op.none then raise_s [%message "crc_init needs an edge with no RX op"];
  { a with rx_pin = a.rx_pin lor 4 }
;;
(* ---- data table (version 3; ENGINE.md, Data table): at most one operation per edge ---- *)
let tbl_code op a =
  if a.rx_op <> Rx_op.none || Option.is_some a.tx_pin || a.rx_pin land 3 <> 0
  then raise_s [%message "a table operation needs an edge with no RX op, send_bit or tx_width"];
  { a with tbl = op; rx_pin = a.rx_pin lor op }
;;

(** The table pointer goes to 0. *)
let tbl_home a = tbl_code Tbl_op.home a

(** The table pointer takes [rx_sr] as its low byte; its old low bits move up. *)
let tbl_addr a = tbl_code Tbl_op.addr a

(** [tx_sr] takes the table's byte at the pointer, then the pointer moves on. *)
let tbl_load a = tx Tx_op.load (tbl_code Tbl_op.load a)

(** The same with the byte reversed (MSB-first protocols). *)
let tbl_load_rev a = tx Tx_op.load_rev (tbl_code Tbl_op.load a)

(** [rx_sr] goes into the table at the pointer, then the pointer moves on. Nothing goes to the RX FIFO. *)
let tbl_store a =
  if a.rx_op <> Rx_op.none || a.rx_pin <> 0 then raise_s [%message "tbl_store needs an edge with no RX op, tx_width, crc_init or table operation"];
  { a with tbl = Tbl_op.store; rx_op = Rx_op.push; rx_pin = 4 }
;;

let edge ?(stress = Stress.asap) ~goto guard action = { guard; action; stress; goto }

let loc ?(entry = nop) ?inv ?(watch = 0) ?(policy = Policy.halt) ?(accepting = false)
  ?(irq = false) ?(prescale = Prescale.div1) name edges
  =
  { name; entry; inv; watch; policy; accepting; irq; prescale; edges }
;;

(* ---- compiler ---- *)

let index_of (t : t) name =
  match List.findi t.locs ~f:(fun _ l -> String.equal l.name name) with
  | Some (k, _) -> k
  | None -> raise_s [%message "unknown location" (name : string) (t.name : string)]
;;

let check_field what v w =
  if v < 0 || v >= 1 lsl w
  then raise_s [%message "field out of range" (what : string) (v : int) (w : int)]
;;

let resets l = List.fold l ~init:0 ~f:(fun acc c -> acc lor bit c)

(** Deadlock guard. If every edge of a location has a closed window on the same
    clock, the location can only be left before that clock passes the largest [hi].
    Without an invariant a missed window would hang the engine silently, so the
    compiler adds that bound as the invariant and a miss becomes a TIMEOUT. *)
let auto_invariant (l : loc) =
  match l.edges with
  | [] -> None
  | e :: _ ->
    let c = e.guard.clk in
    if List.for_all l.edges ~f:(fun e -> e.guard.clk = c && e.guard.hi < max_clock)
    then Some (c, List.fold l.edges ~init:0 ~f:(fun acc e -> max acc e.guard.hi))
    else None
;;

let header_of (l : loc) : int Header.t =
  if Option.is_some l.entry.tx_pin || l.entry.rx_op <> Rx_op.none || l.entry.lane_cmd <> 0 || l.entry.tbl <> 0
  then
    raise_s
      [%message "entry actions cannot send a bit, touch rx, use the table or command a lane" (l.name : string)];
  let inv_en, inv_clk, inv_hi =
    match l.inv, auto_invariant l with
    | Some (c, hi), _ | None, Some (c, hi) -> 1, c, hi
    | None, None -> 0, 0, 0
  in
  { drive_mask = l.entry.drive_mask
  ; out_val = l.entry.out_val
  ; out_oe = l.entry.out_oe
  ; clk_reset = resets l.entry.reset
  ; tx_op = l.entry.tx_op
  ; cnt_op = l.entry.cnt_op
  ; inv_en
  ; inv_clk
  ; inv_hi
  ; watch = l.watch
  ; policy = l.policy
  ; accepting = Bool.to_int l.accepting
  ; irq_on_entry = Bool.to_int l.irq
  ; prescale = l.prescale
  }
;;

let edge_of t (e : edge) : int Edge.t =
  let g = e.guard
  and a = e.action in
  { pin_mask = g.mask
  ; pin_val = g.value land g.mask
  ; chg_mask = g.changed
  ; clk = g.clk
  ; lo = g.lo
  ; hi = g.hi
  ; flag = Flag.code g.flag
  ; flag_inv = Bool.to_int g.flag_inv
  ; drive_mask = a.drive_mask
  ; out_val = a.out_val
  ; out_oe = a.out_oe
  ; tx_pin_en = Bool.to_int (Option.is_some a.tx_pin)
  ; tx_pin =
      (match a.tx_pin with
       | Some p ->
         if a.lane_cmd <> Lane_cmd.none
         then raise_s [%message "an edge cannot send_bit and command a lane" (e.goto : string)];
         p
       | None -> a.lane_cmd)
  ; clk_reset = resets a.reset
  ; tx_op = a.tx_op
  ; rx_op = a.rx_op
  ; cnt_op = a.cnt_op
  ; rx_pin = a.rx_pin
  ; stress = e.stress
  ; target = index_of t e.goto
  ; valid = 1
  }
;;

module Pack (X : Interface.S) = struct
  let pack (v : int X.t) =
    X.iter2 v X.port_names_and_widths ~f:(fun v (n, w) -> check_field n v w);
    X.Of_bits.pack (X.map2 v X.port_widths ~f:(fun v w -> Bits.of_int ~width:w v))
  ;;
end

module Pack_header = Pack (Header)
module Pack_edge = Pack (Edge)

(** Entry-time warning. A location entered from another location spends 5 cycles in
    FETCH. A pin change seen then is judged at the clock it was seen (ENGINE.md), but
    its edge can only fire in the first EVAL cycle, up to 5 cycles later. For a window
    narrower than 6 cycles that delay is as long as the window: the edge's action lands
    outside the window it was judged in. *)
let entry_window_cycles = 6

let warnings (t : t) =
  let entered =
    0
    :: List.concat_mapi t.locs ~f:(fun k l ->
      List.filter_map l.edges ~f:(fun e ->
        let target = index_of t e.goto in
        if target <> k then Some target else None))
  in
  List.concat_mapi t.locs ~f:(fun k l ->
    if not (List.mem entered k ~equal:Int.equal)
    then []
    else
      List.filter_mapi l.edges ~f:(fun j e ->
        let g = e.guard in
        let width = g.hi - g.lo + 1 in
        if g.changed <> 0 && g.hi < max_clock && width < entry_window_cycles
        then
          Some
            (Printf.sprintf
               "%s: location %s edge %d waits on a pin change with a %d-cycle window \
                [%d, %d] on clock %d; a change during the 5-cycle entry fires up to 5 \
                cycles late"
               t.name
               l.name
               j
               width
               g.lo
               g.hi
               g.clk)
        else None))
;;

(** Host configuration a spec runs with (compiler checks, musts plan 4.1 / 4.2,
    2026-12-09): the CSRs that change what an edge's encoding means. Passed to [compile] /
    [check_rules] as [~host]; without it only the checks inside the spec run. *)
module Host = struct
  type t =
    { rx_commit : bool (** CONFIG bit 6 (R5) *)
    ; cnt_updown : bool (** CONFIG bit 7 (R6): cnt op 2 increments *)
    ; cnt_a : int (** CSR 0x0E, loaded by cnt op 2 (reset 7) *)
    ; cnt_b : int (** CSR 0x0F, loaded by cnt op 3 (reset 8) *)
    ; crc_mode : int (** CSR 0x1F bits 1:0 (R7): 0 off *)
    ; rx_group : (int * int) option (** CSR 0x2C (R8): width (1, 2, 4, 8), base pin *)
    ; keep_chg : bool (** CSR 0x2D bit 0 (M1) *)
    ; rx_inv : bool (** CSR 0x2D bit 2: RX shifts take the inverted levels *)
    ; par_run : bool (** CSR 0x2D bit 3: flag 6 is the running parity (since start, crc_init or a commit) *)
    ; pre_entry : bool (** CSR 0x2D bit 4: a clock reset on the way into a /N location counts at /N only *)
    ; rx_map : (int * int * int) list (** CSRs 0x30-0x37 (G2): rx_pin, width (1, 2, 4, 8), base pin *)
    ; match8 : bool (** CSR 0x2D bit 7 (V3): the byte compares *)
    ; match_a : int (** CSR 0x05, written with [match8] only *)
    ; match_b : int (** CSR 0x3D (V3) *)
    ; match_mask : int (** CSR 0x3F (V3), reset 0xFF *)
    ; tbl : bool (** CSR 0x49 bit 7 (version 3): the data table is on *)
    ; pkt_lanes : int
        (** how many bit lanes run in packet mode, 0 to 2 (version 3): sets the least distance between table operations. 2 unless told otherwise *)
    ; pkt_rx_clock : (int * float) list
        (** bit lanes that receive in packet mode on an external clock: lane, shortest bit time in chip cycles. No CSR:
            the clock comes from outside, so only the user knows it. A lane on its own divider is not listed (it is 4 cycles or more). *)
    }

  (** The reset values: every spec written before batch 2 runs with these. *)
  let default =
    { rx_commit = false; cnt_updown = false; cnt_a = 7; cnt_b = 8; crc_mode = 0; rx_group = None; keep_chg = false
    ; rx_inv = false; par_run = false; pre_entry = false; rx_map = []
    ; match8 = false; match_a = 0; match_b = 0; match_mask = 0xFF; tbl = false; pkt_lanes = 2; pkt_rx_clock = [] }
  ;;
end

(** One 512-bit record per location. *)
let records (t : t) =
  List.map t.locs ~f:(fun l ->
    if List.length l.edges > num_edges
    then raise_s [%message "too many edges" (l.name : string)];
    let hdr = Pack_header.pack (header_of l) in
    let edges =
      List.init num_edges ~f:(fun k ->
        match List.nth l.edges k with
        | Some e -> Pack_edge.pack (edge_of t e)
        | None -> Bits.zero edge_bits)
    in
    Bits.concat_lsb (hdr :: edges))
  |> Array.of_list
;;

(** CRC-32 as zlib's crc32: reflected, poly 0xEDB88320, init and final XOR all ones. *)
let crc32 bytes =
  List.fold bytes ~init:0xFFFF_FFFF ~f:(fun c b ->
    let c = ref (c lxor b) in
    for _ = 1 to 8 do
      c := if !c land 1 = 1 then (!c lsr 1) lxor 0xEDB8_8320 else !c lsr 1
    done;
    !c)
  lxor 0xFFFF_FFFF
;;

let all_actions (t : t) =
  List.concat_map t.locs ~f:(fun l ->
    (l.name, "entry", l.entry) :: List.mapi l.edges ~f:(fun j e -> l.name, Printf.sprintf "edge %d" j, e.action))
;;

(** Errors and warnings from the encoding rules of R5-R8 and M1. Errors: a TX group
    running past pin 7 (R8); with [~host], an RX group that is not 1, 2, 4 or 8 pins or
    runs past pin 7, a commit push with [rx_commit] off (it would be a plain push), flag 14
    read as crc_good with the CRC unit off and lane 1 unused (it would read lane 1's
    sync_hit); V3: a byte compare with match8
    off, lane 1's error or crc_ok with it on, match8 with mask 0, a value over 8 bits. Warnings (with [~host]): the RX group's base pin never shifted, rx_commit on
    with no commit, crc_init with the CRC unit off, a counter load of 0, and with keep_chg an edge waiting on a pin change and the TX
    FIFO flag (a change from before the byte would fire it: ENGINE.md, Kept changes);
    END on lane 1 with [pkt_rx_clock] below 3 cycles per bit (ENGINE.md, One-cycle byte writes, rule 10). *)
let check_rules ?host (t : t) =
  let errors = ref [] and warns = ref [] in
  let err fmt = Printf.ksprintf (fun s -> errors := (t.name ^ ": " ^ s) :: !errors) fmt in
  let warn fmt = Printf.ksprintf (fun s -> warns := (t.name ^ ": " ^ s) :: !warns) fmt in
  let acts = all_actions t in
  List.iter acts ~f:(fun (l, w, a) ->
    if a.tbl <> Tbl_op.none
    then (
      let bad =
        if a.tbl = Tbl_op.store
        then a.rx_op <> Rx_op.push || a.rx_pin <> 4
        else a.rx_op <> Rx_op.none || Option.is_some a.tx_pin || a.rx_pin land 3 <> a.tbl
      in
      if bad then err "location %s %s: a table operation shares its edge with an RX op, a send_bit, a tx_width, a partial or a commit" l w;
      if a.tbl <> Tbl_op.store && a.tx_op = Tx_op.shift
      then err "location %s %s: a TX shift on an edge with a table operation (it would shift by the operation's code)" l w;
      if a.tbl = Tbl_op.load && a.tx_op <> Tx_op.load && a.tx_op <> Tx_op.load_rev
      then err "location %s %s: a table load without a TX load" l w));
  let width code = 1 lsl code in
  List.iter acts ~f:(fun (l, w, a) ->
    match a.tx_pin with
    | Some p when a.rx_op = Rx_op.none && p + width (a.rx_pin land 3) > 8 ->
      err "location %s %s: TX group of %d pins from pin %d runs past pin 7" l w (width (a.rx_pin land 3)) p
    | _ -> ());
  (match host with
   | None -> ()
   | Some (h : Host.t) ->
     let uses f = List.exists acts ~f:(fun (_, _, a) -> f a) in
     let edges = List.concat_map t.locs ~f:(fun l -> List.mapi l.edges ~f:(fun j e -> l, j, e)) in
     (match h.rx_group with
      | None -> ()
      | Some (w, b) ->
        if not (List.mem [ 1; 2; 4; 8 ] w ~equal:Int.equal)
        then err "rx_group width %d: 1, 2, 4 or 8" w
        else if b < 0 || b + w > 8
        then err "rx_group of %d pins from pin %d runs past pin 7" w b
        else if not
                  (uses (fun a ->
                     (a.rx_op = Rx_op.shift_lsb || a.rx_op = Rx_op.shift_msb) && a.rx_pin = b))
        then warn "rx_group base pin %d is never shifted: the group is unused" b);
     let commits = uses (fun a -> a.rx_op = Rx_op.push && a.rx_pin land 2 <> 0) in
     if commits && not h.rx_commit
     then err "a commit push with rx_commit off: it is a plain push, and a violation drops nothing";
     if h.rx_commit && not commits
     then warn "rx_commit on but no edge commits: the host never sees an RX byte";
     let lane1 = uses (fun a -> a.lane_cmd <> Lane_cmd.none && a.lane_cmd <> Lane_cmd.reset && (a.lane_cmd - 1) / 4 = 1) in
     if h.crc_mode = 0
        && (not lane1)
        && List.exists edges ~f:(fun (_, _, e) -> e.guard.flag = Flag.crc_good)
     then err "flag 14 (crc_good) read with the CRC unit off: it reads lane 1's sync_hit";
     List.iter edges ~f:(fun (l, j, e) ->
       let f = e.guard.flag in
       if (f = Flag.match_b || f = Flag.match_inv) && not h.match8
       then err "location %s edge %d: a byte compare with match8 off: it reads lane 1's %s" l.name j (if f = Flag.match_b then "error" else "crc_ok");
       if (f = Flag.lane_error 1 || f = Flag.lane_crc_ok 1) && h.match8
       then err "location %s edge %d: lane 1's %s with match8 on: it reads a byte compare" l.name j (if f = Flag.lane_error 1 then "error" else "crc_ok"));
     if h.match8 && h.match_mask = 0 then err "match8 on with match_mask 0: every compare is true";
     List.iter [ "match_a", h.match_a; "match_b", h.match_b; "match_mask", h.match_mask ] ~f:(fun (n, v) ->
       if v < 0 || v > 0xFF then err "%s 0x%x: 8 bits" n v);
     List.iter h.rx_map ~f:(fun (r, w, b) ->
       if not (List.mem [ 1; 2; 4; 8 ] w ~equal:Int.equal) || r < 0 || r > 7
       then err "rx_map entry: pin 0..7, width 1, 2, 4 or 8 (got width %d)" w
       else if b < 0 || b + w > 8
       then err "rx_map group of %d pins from pin %d runs past pin 7" w b);
     if h.crc_mode = 0 && (not h.par_run) && uses (fun a -> a.rx_op = Rx_op.none && a.rx_pin land 4 <> 0)
     then warn "crc_init with the CRC unit off";
     if (not h.cnt_updown) && h.cnt_a = 0 && uses (fun a -> a.cnt_op = Cnt_op.load_a)
     then warn "cnt op 2 loads cnt_a = 0: cnt_zero is true at once";
     if h.cnt_b = 0 && uses (fun a -> a.cnt_op = Cnt_op.load_b)
     then warn "cnt op 3 loads cnt_b = 0: cnt_zero is true at once";
     (* one context loses the byte at 2 cycles; an average below 3 has bits of 2 *)
     List.iter h.pkt_rx_clock ~f:(fun (l, c) ->
       if l = 1 && Float.(c < 3.) && uses (fun a -> a.lane_cmd = Lane_cmd.end_ 1)
       then
         warn
           "END on lane 1 with an external clock of %g cycles per bit (below 3): in packet mode the last, partial byte can be \
            lost (rx_overflow and the lane's drop counter show it); use lane 0 or a slower clock"
           c);
     List.iter acts ~f:(fun (l, w, a) ->
       if a.tbl <> Tbl_op.none && not h.tbl then err "location %s %s: a table operation with the table off" l w;
       if a.tbl = Tbl_op.none && h.tbl
          && ((a.rx_op = Rx_op.none && Option.is_none a.tx_pin && a.rx_pin land 3 <> 0) || (a.rx_op = Rx_op.push && a.rx_pin land 4 <> 0))
       then err "location %s %s: with the table on this tx_width without a send_bit (or push with rx_pin bit 2) is a table operation" l w);
     if h.pkt_lanes < 0 || h.pkt_lanes > 2 then err "pkt_lanes %d: 0, 1 or 2" h.pkt_lanes;
     if h.keep_chg
     then
       List.iter edges ~f:(fun (l, j, e) ->
         if e.guard.changed <> 0 && e.guard.flag = Flag.tx_empty
         then
           warn
             "location %s edge %d waits on a pin change and the TX FIFO flag: with keep_chg \
              a change from before the byte fires it (wait for the byte in a location of its own)"
             l.name j));
  List.rev !errors, List.rev !warns
;;

(** TX FIFO collisions (ENGINE.md, Bit lanes). A TX lane pops the TX FIFO while it runs;
    an engine [tx load] in the same cycle reads the same byte. Reject any engine load
    that can happen while a TX lane may be active.

    The analysis searches (location, lanes that may be active). It over-approximates:
    every location may be the start location with no lane active (start_loc is a host
    CSR); a recover-policy location may jump to any location (recover_loc is a host
    CSR); GO and CRC make a lane active, END and the reset command make it inactive, and
    an edge guarded on the lane's done flag knows the lane is Done (it no longer pops).
    Lanes are TX unless listed in [rx_lanes] (direction is a host CSR). Commands act at
    the end of the cycle, so an edge's own load is checked against the lanes active
    before its command, and the target's entry load against those after. Returns one
    message per offending load, naming the loading location, the location that started
    the lane and the path between them. *)
let lane_conflicts ?(rx_lanes = []) (t : t) =
  let locs = Array.of_list t.locs in
  let n = Array.length locs in
  let tx_lanes = List.filter [ 0; 1 ] ~f:(fun l -> not (List.mem rx_lanes l ~equal:Int.equal)) in
  let tx_mask = List.fold tx_lanes ~init:0 ~f:(fun acc l -> acc lor bit l) in
  let is_load (a : action) = (a.tx_op = Tx_op.load || a.tx_op = Tx_op.load_rev) && a.tbl <> Tbl_op.load in
  let done_known (g : guard) a =
    List.fold [ 0; 1 ] ~init:a ~f:(fun a l ->
      if g.flag = Flag.lane_done l && not g.flag_inv then a land lnot (bit l) else a)
  in
  let command (e : edge) a =
    let c = if Option.is_some e.action.tx_pin then Lane_cmd.none else e.action.lane_cmd in
    let a =
      List.fold [ 0; 1 ] ~init:a ~f:(fun a l ->
        if c = Lane_cmd.go l || c = Lane_cmd.crc l
        then a lor bit l
        else if c = Lane_cmd.end_ l
        then a land lnot (bit l)
        else a)
    in
    (if c = Lane_cmd.reset then 0 else a) land tx_mask
  in
  (* parent of each reached state: the state and the step taken from it *)
  let parent = Hashtbl.Poly.create () in
  let queue = Queue.create () in
  let visit st from =
    if not (Hashtbl.mem parent st)
    then (
      Hashtbl.set parent ~key:st ~data:from;
      Queue.enqueue queue st)
  in
  for k = 0 to n - 1 do
    visit (k, 0) None
  done;
  let errors = ref [] in
  let reported = Hash_set.Poly.create () in
  (* the path from the step that last started lane [l] to state [st] *)
  let path_to st l =
    let rec back ((k, _) as st) acc =
      match Hashtbl.find_exn parent st with
      | Some (((pk, pa) as prev), step) ->
        if pa land bit l = 0
        then Printf.sprintf "location %s %s" locs.(pk).name step, pk :: k :: acc
        else back prev (k :: acc)
      | None -> "a host start", k :: acc
    in
    let started, ks = back st [] in
    started, String.concat ~sep:" -> " (List.map ks ~f:(fun k -> locs.(k).name))
  in
  let report st where a =
    let k = fst st in
    if not (Hash_set.mem reported (k, where))
    then (
      Hash_set.add reported (k, where);
      let l = if a land 1 <> 0 then 0 else 1 in
      let started, path = path_to st l in
      errors
      := Printf.sprintf
           "%s: location %s loads TX (%s) while TX lane %d may be active: lane %d started by %s, path %s"
           t.name
           locs.(k).name
           where
           l
           l
           started
           path
         :: !errors)
  in
  while not (Queue.is_empty queue) do
    let ((k, a) as st) = Queue.dequeue_exn queue in
    let l = locs.(k) in
    if a <> 0 && is_load l.entry then report st "entry action" a;
    List.iteri l.edges ~f:(fun j e ->
      let a_edge = done_known e.guard a in
      if a_edge <> 0 && is_load e.action then report st (Printf.sprintf "edge %d" j) a_edge;
      visit (index_of t e.goto, command e a_edge) (Some (st, Printf.sprintf "edge %d" j)));
    if l.policy = Policy.recover
    then
      for r = 0 to n - 1 do
        visit (r, a) (Some (st, "recover"))
      done
  done;
  List.rev !errors
;;

(* ---- the least distance between two table operations (ENGINE.md, Data table, rules 23 and 24) ---- *)

(** Cycles needed after home, addr and load, and after a store, with 0, 1 and 2 lanes in packet mode. With two contexts the owner's
    turns are counted (ENGINE.md, Two contexts, rule 24). *)
let table_distance ?(contexts = 1) ~lanes op =
  match lanes, op = Tbl_op.store with
  | 0, false when contexts = 2 -> 6
  | 0, true when contexts = 2 -> 7
  | 1, false when contexts = 2 -> 10
  | 1, true when contexts = 2 -> 12
  | _, false when contexts = 2 -> 18
  | _, true when contexts = 2 -> 22
  | 0, false -> 7
  | 0, true -> 8
  | 1, false -> 13
  | 1, true -> 14
  | _ -> 25
;;

(** Cycles needed after a [start]: like a store's, but with two lanes a store of the run before may still wait and the lanes may ask again
    before both it and the read are served (29 cycles, then 2). *)
let table_start_distance ?(contexts = 1) ~lanes () = if lanes >= 2 && contexts = 1 then 31 else table_distance ~contexts ~lanes Tbl_op.store

(** A clock that an edge resets starts at the age of the pin change the edge waited on (R1b): at most this. *)
let max_change_age = 5

(** Every way to reach a table operation too soon after another one or after a [start], one message per pair of edges.

    From each table operation, and from a [start] at each location, the search follows every edge at the earliest cycle it can fire.
    [t] = cycles since the operation; [off.(c)] = the largest value clock c can have, minus [t] (None: not reset since, so unknown).
    An edge that needs clock c >= lo fires at [lo - off.(c)] or later. Firing as early as possible gives the smallest [t] and the
    largest offsets, so later firings need no search of their own. Pins, flags and upper limits are ignored: they can only delay an edge. *)
let table_spacing ?(contexts = 1) ~lanes (t : t) =
  let locs = Array.of_list t.locs in
  let errors = ref [] in
  let name k j = Printf.sprintf "location %s edge %d" locs.(k).name j in
  let reset off cs v = Array.mapi off ~f:(fun c o -> if List.mem cs c ~equal:Int.equal then Some v else o) in
  let search ~from ~need ~add_first =
    let seen = Array.map locs ~f:(fun _ -> ref []) in
    let todo = Queue.create () in
    let covers (t1, o1) (t2, o2) =
      t1 <= t2 && Array.for_all2_exn o1 o2 ~f:(fun a b -> match a, b with None, _ -> true | Some _, None -> false | Some a, Some b -> a >= b)
    in
    let add k t off =
      if t < need && not (List.exists !(seen.(k)) ~f:(fun s -> covers s (t, off)))
      then (
        seen.(k) := (t, off) :: !(seen.(k));
        Queue.enqueue todo (k, t, off))
    in
    (* a change of location in cycle [t]: FETCH and the entry action, first EVAL 6 cycles later; an entry reset reads 0 then *)
    let enter k t off = add k (t + 6) (reset off locs.(k).entry.reset (-(t + 6))) in
    let fire k (e : edge) t off =
      let age = if e.guard.changed <> 0 then max_change_age else 0 in
      let off = reset off e.action.reset (age - t - 1) in
      let target = index_of { name = ""; locs = Array.to_list locs } e.goto in
      if target = k then add k (t + 1) off else enter target t off
    in
    add_first ~enter ~fire;
    while not (Queue.is_empty todo) do
      let k, t, off = Queue.dequeue_exn todo in
      List.iteri locs.(k).edges ~f:(fun j e ->
        let g = e.guard in
        let at = match off.(min g.clk 2) with Some o when g.lo > 0 -> max t (g.lo - o) | _ -> t in
        if at < need
        then
          if e.action.tbl <> Tbl_op.none
          then errors := (from, name k j, at, need) :: !errors
          else fire k e at off);
      if locs.(k).policy = Policy.recover then Array.iteri locs ~f:(fun r _ -> enter r t off)
    done
  in
  if List.exists t.locs ~f:(fun l -> List.exists l.edges ~f:(fun e -> e.action.tbl <> Tbl_op.none))
  then (
    Array.iteri locs ~f:(fun k l ->
      search
        ~from:(Printf.sprintf "a start at location %s" l.name)
        ~need:(table_start_distance ~contexts ~lanes ())
        ~add_first:(fun ~enter ~fire:_ -> enter k 0 (Array.create ~len:3 (Some (-1))));
      List.iteri l.edges ~f:(fun j e ->
        if e.action.tbl <> Tbl_op.none
        then
          search
            ~from:(name k j)
            ~need:(table_distance ~contexts ~lanes e.action.tbl)
            ~add_first:(fun ~enter:_ ~fire -> fire k e 0 (Array.create ~len:3 None)))));
  (* the shortest way per pair *)
  List.sort !errors ~compare:Poly.compare
  |> List.group ~break:(fun (a, b, _, _) (a', b', _, _) -> not (String.equal a a' && String.equal b b'))
  |> List.map ~f:(fun g ->
    let a, b, at, need = List.hd_exn g in
    Printf.sprintf "%s: %s can fire %d cycles after %s: a table operation needs %d (%d packet lanes)" t.name b at a need lanes)
;;

(** Header byte 14 of the image: 0 no table operation, else 1 + the most packet lanes the spec is safe for (-1: not even none). *)
let table_level ?(contexts = 1) (t : t) =
  if not (List.exists (all_actions t) ~f:(fun (_, _, a) -> a.tbl <> Tbl_op.none))
  then 0
  else (
    match List.find [ 2; 1; 0 ] ~f:(fun lanes -> List.is_empty (table_spacing ~contexts ~lanes t)) with
    | Some lanes -> lanes + 1
    | None -> -1)
;;

(** Ways to take edges in two evaluations in a row (ENGINE.md, Two contexts, rule 21): then a coverage update can be lost even with [cov_wait].
    A self loop is taken, and an edge of the same location can be true one turn later; an edge is ruled out if its clock window cannot be open yet.
    [gap]: the shortest time between two changes of the pins the spec reads, in turns (1 = not known): with 2 or more, a second edge that needs a pin
    change or another level is ruled out too. On the safe side: flags are not looked at. *)
let fires_twice ?(gap = 1) (t : t) =
  List.concat_map t.locs ~f:(fun l ->
    List.concat_mapi l.edges ~f:(fun i e ->
      if not (String.equal e.goto l.name)
      then []
      else
        List.filter_mapi l.edges ~f:(fun j f ->
          let g = e.guard and h = f.guard in
          let closed =
            if List.mem e.action.reset h.clk ~equal:Int.equal
            then h.lo > (if g.changed <> 0 then max_change_age else 0)
            else g.clk = h.clk && l.prescale = 0 && (h.lo > g.hi + 1 || h.hi <= g.lo)
          in
          let pins = h.changed <> 0 || g.mask land h.mask land (g.value lxor h.value) <> 0 in
          if closed || (pins && gap >= 2)
          then None
          else
            Some
              (Printf.sprintf "%s: location %s takes edge %d and can take edge %d one turn later%s: a coverage update can be lost" t.name l.name i j
                 (if pins
                  then
                    Printf.sprintf " (only if pins 0x%02x change on two turns in a row: state the shortest time between changes to rule it out)"
                      (h.changed lor (g.mask land h.mask land (g.value lxor h.value)))
                  else "")))))
;;

(** For a spec in the Check role (ENGINE.md, Two contexts, rule 9a): its pin actions do nothing there, so the pin is checked only where an edge reads it back.
    One line for every edge or entry action that changes a pin and from which the spec can go on to that pin's next change, or go round for ever,
    without an edge that confirms the change: one that tests the pin at the level it was set to, or at any level after a [send_bit] or a [release]. *)
let unconfirmed (t : t) =
  let find name = List.find t.locs ~f:(fun l -> String.equal l.name name) in
  (* pin, level it should have if known *)
  let changes (a : action) =
    let sent = match a.tx_pin with None -> 0 | Some p -> ((1 lsl if a.rx_op = Rx_op.none then 1 lsl (a.rx_pin land 3) else 1) - 1) lsl p land 0xFF in
    List.filter_map (List.range 0 8) ~f:(fun p ->
      if sent land bit p <> 0 then Some (p, None)
      else if a.drive_mask land bit p = 0 then None
      else if a.out_oe land bit p = 0 then Some (p, None)
      else Some (p, Some ((a.out_val lsr p) land 1)))
  in
  let touches p a = List.exists (changes a) ~f:(fun (q, _) -> q = p) in
  let confirms p level (e : edge) =
    e.guard.mask land bit p <> 0 && (match level with None -> true | Some v -> (e.guard.value lsr p) land 1 = v)
  in
  (* every way on from location [l]: false as soon as one reaches the next change unconfirmed; [met]: a confirming edge was seen on some way *)
  let confirmed ~entered p level name =
    let seen = Hash_set.create (module String) and met = ref false in
    let rec from ~entered name =
      match find name with
      | None -> true
      | Some l ->
        if entered && touches p l.entry
        then false
        else if Hash_set.mem seen name
        then true
        else (
          Hash_set.add seen name;
          List.for_all l.edges ~f:(fun e ->
            if confirms p level e
            then (met := true; true)
            else (not (touches p e.action)) && from ~entered:(not (String.equal e.goto name)) e.goto))
    in
    let ok = from ~entered name in
    ok && !met
  in
  let line where (p, level) =
    ( p
    , Printf.sprintf "%s: %s %s and no edge confirms it before the pin's next change: in Check this spec does not check pin %d there" t.name where
        (match level with Some v -> Printf.sprintf "sets pin %d to %d" p v | None -> Printf.sprintf "sends on or releases pin %d" p)
        p )
  in
  List.concat_map t.locs ~f:(fun l ->
    (List.filter (changes l.entry) ~f:(fun (p, v) -> not (confirmed ~entered:false p v l.name)) |> List.map ~f:(line ("the entry of location " ^ l.name)))
    @ List.concat_mapi l.edges ~f:(fun k e ->
      List.filter (changes e.action) ~f:(fun (p, v) -> not (confirmed ~entered:(not (String.equal e.goto l.name)) p v e.goto))
      |> List.map ~f:(line (Printf.sprintf "location %s edge %d" l.name k))))
;;

(** Compile to one 512-bit record per location. Entry-time warnings go to [warn]
    (stderr by default). A spec whose engine may load TX while a TX lane is active is
    rejected ([lane_conflicts]); [lane_check = false] skips that check (tests of the RTL
    backstop, random specs). *)
let compile
  ?(warn = fun s -> Stdio.eprintf "warning: %s\n%!" s)
  ?(lane_check = true)
  ?rx_lanes
  ?host
  ?(contexts = 1)
  (t : t)
  : Bits.t array
  =
  if List.length t.locs > num_locs then raise_s [%message "too many locations" t.name];
  (* [lane_check = false] (tests of the RTL with random specs) skips the rules too *)
  (let errs, ws = if lane_check then check_rules ?host t else [], [] in
   List.iter ws ~f:warn;
   if not (List.is_empty errs) then raise_s [%message "spec check" (errs : string list)]);
  (match List.find_a_dup (List.map t.locs ~f:(fun l -> l.name)) ~compare:String.compare with
   | Some name -> raise_s [%message "duplicate location name (an edge to it goes to the first)" t.name name]
   | None -> ());
  List.iter (warnings t) ~f:warn;
  if lane_check
  then (
    match lane_conflicts ?rx_lanes t with
    | [] -> ()
    | errs -> raise_s [%message "TX FIFO collision" (errs : string list)]);
  if lane_check
  then (
    let lanes = match host with Some (h : Host.t) -> h.pkt_lanes | None -> 2 in
    match table_spacing ~contexts ~lanes t with
    | [] -> ()
    | errs -> raise_s [%message "table operations too close" (errs : string list)]);
  records t
;;

(** The spec region as the loader writes it: the spec's records, then zero records (no
    valid edges) up to [spec_locs] (default [num_locs], the whole store), 4 words each.
    The image check (CRC-32 over the spec region) needs every word of it written. *)
let store_image ?lane_check ?rx_lanes ?host ?contexts ?(spec_locs = num_locs) (t : t) =
  if spec_locs < 1 || spec_locs > num_locs then raise_s [%message "spec_locs out of range" (spec_locs : int)];
  if List.length t.locs > spec_locs
  then raise_s [%message "more locations than spec_locs" t.name (spec_locs : int)];
  let records = compile ~warn:ignore ?lane_check ?rx_lanes ?host ?contexts t in
  Array.init (spec_locs * beats) ~f:(fun a ->
    let loc = a / beats
    and b = a % beats in
    if loc < Array.length records
    then Bits.select records.(loc) (((b + 1) * beat_bits) - 1) (b * beat_bits)
    else Bits.zero beat_bits)
;;

(** Split a record into the 128-bit words written to the location store at
    address {loc, beat}. *)
let beats_of record =
  List.init beats ~f:(fun b -> Bits.select record (((b + 1) * beat_bits) - 1) (b * beat_bits))
;;

(* ---- decoder (for the model, listings and round-trip tests) ---- *)

let decode record : int Header.t * int Edge.t array =
  let hdr = Header.Of_bits.unpack (Bits.select record (header_bits - 1) 0) |> Header.map ~f:Bits.to_int in
  let edges =
    Array.init num_edges ~f:(fun k ->
      let lo = header_bits + (edge_bits * k) in
      Edge.Of_bits.unpack (Bits.select record (lo + edge_bits - 1) lo) |> Edge.map ~f:Bits.to_int)
  in
  hdr, edges
;;

let listing (t : t) =
  let records = compile t in
  List.iteri t.locs ~f:(fun k l ->
    let hdr, edges = decode records.(k) in
    Stdio.printf
      "%2d %-10s inv=%s watch=%02x policy=%d\n"
      k
      l.name
      (if hdr.inv_en = 1 then Printf.sprintf "c%d<=%d" hdr.inv_clk hdr.inv_hi else "-")
      hdr.watch
      hdr.policy;
    Array.iteri edges ~f:(fun j (e : int Edge.t) ->
      if e.valid = 1
      then
        Stdio.printf
          "     e%d pins %02x/%02x chg %02x c%d in [%d,%d] flag %s%d -> %d\n"
          j
          e.pin_mask
          e.pin_val
          e.chg_mask
          e.clk
          e.lo
          e.hi
          (if e.flag_inv = 1 then "!" else "")
          e.flag
          e.target))
;;
