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

(** Compute records (version 4; ENGINE.md, Compute records). *)
module Op = struct
  type source =
    | R of int (** r0 to r3 *)
    | Rx (** the byte in [rx_sr] *)
    | Table (** the table's byte at the pointer; the pointer stays *)
    | Count
    | Clock_low (** clock 0, as it is in this operation's cycle *)
    | Clock_high
    | Const of int
  [@@deriving sexp_of, equal]

  type dest =
    | Reg of int
    | Tx
    | To_count
    | Pointer (** the table's pointer: the byte goes in at the bottom, high byte first *)
    | Wires (** bits 2:0, the wires its context owns (F3.7) *)
    | Nowhere
  [@@deriving sexp_of, equal]

  type t =
    { code : int
    ; with_carry : bool
    ; dest : dest
    ; a : source option
    ; b : source option
    ; set_flags : bool
    }
  [@@deriving sexp_of]

  type cond =
    | Always
    | Zero
    | Not_zero
    | Carry
    | No_carry
    | Negative
    | Not_negative
  [@@deriving sexp_of, equal, enumerate]

  let two ?(flags = false) ?(with_carry = false) code dest a b = { code; with_carry; dest; a = Some a; b = Some b; set_flags = flags }

  (* [flags]: Z, N and C take the result's *)
  let add ?flags d a b = two ?flags Compute.Op.add d a b
  let sub ?flags d a b = two ?flags Compute.Op.sub d a b
  let adc ?flags d a b = two ?flags Compute.Op.adc d a b
  let sbc ?flags d a b = two ?flags ~with_carry:true Compute.Op.sub d a b
  let and_ ?flags d a b = two ?flags Compute.Op.and_ d a b
  let xor ?flags d a b = two ?flags Compute.Op.xor d a b
  let cmp a b = two ~flags:true Compute.Op.cmp Nowhere a b
  let mov ?(flags = false) d b = { code = Compute.Op.move; with_carry = false; dest = d; a = None; b = Some b; set_flags = flags }
  let shr ?(flags = false) d a = { code = Compute.Op.shr; with_carry = false; dest = d; a = Some a; b = None; set_flags = flags }

  (** The carry comes in at the top: 16-bit shifts. *)
  let rrc ?flags d a = { (shr ?flags d a) with with_carry = true }

  (** F2.10: clock 0 as it is in the first of these three operations; 0xFFFF reads as 0xFFFE. *)
  let clock ~high ~low = [ mov (Reg high) Clock_high; mov (Reg low) Clock_low; sub (Reg low) (R low) (Const 1) ]

  let reads o = List.filter_opt [ o.a; o.b ]
  let reads_table o = List.mem (reads o) Table ~equal:equal_source
  let moves_pointer o = equal_dest o.dest Pointer
end

type compute =
  { ops : Op.t list
  ; cond : Op.cond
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
  ; edges : edge list (** of a compute record: the way taken if the condition holds, then the other one *)
  ; compute : compute option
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
  { name; entry; inv; watch; policy; accepting; irq; prescale; edges; compute = None }
;;

(** A compute record: its operations, then [goto] if [cond] holds (after the last operation), else [otherwise]. *)
let compute ?(entry = nop) ?(accepting = false) ?(irq = false) ?(prescale = Prescale.div1) ?(cond = Op.Always) ?otherwise name ops ~goto =
  let way goto = edge ~goto always nop in
  { name; entry; inv = None; watch = 0; policy = Policy.compute; accepting; irq; prescale
  ; edges = [ way goto; way (Option.value otherwise ~default:goto) ]
  ; compute = Some { ops; cond }
  }
;;

(** Cycles a compute record adds to the way through it (F2.3). *)
let compute_cycles (l : loc) = Option.map l.compute ~f:(fun c -> List.length c.ops + 3)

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

(* ---- compute records ---- *)

(** What is wrong with the operations themselves (F2.13). *)
let op_errors (l : loc) (c : compute) =
  let n = List.length c.ops in
  let ptr = List.findi c.ops ~f:(fun _ o -> Op.moves_pointer o) in
  (if n < 1 || n > Compute.operations then [ Printf.sprintf "%d operations: 1 to %d" n Compute.operations ] else [])
  @ (if l.watch <> 0 || Option.is_some l.inv || l.policy <> Policy.compute || List.length l.edges <> 2
     then [ "a compute record has no watch, invariant, policy or edges of its own" ]
     else [])
  @ List.concat_mapi c.ops ~f:(fun k o ->
    let bad b m = if b then [ Printf.sprintf "operation %d: %s" k m ] else [] in
    let high = List.mem (Op.reads o) Op.Clock_high ~equal:Op.equal_source and low = List.mem (Op.reads o) Op.Clock_low ~equal:Op.equal_source in
    let const = List.exists (Op.reads o) ~f:(function Const _ -> true | _ -> false) in
    bad (o.code = Compute.Op.cmp && not o.set_flags) "a compare without flags does nothing"
    @ bad (o.with_carry && o.code <> Compute.Op.sub && o.code <> Compute.Op.shr) "only a subtract and a shift take the carry this way"
    @ bad (match o.a with Some (Const _) -> true | _ -> false) "a constant can be the second source only"
    @ bad (match o.b with Some (Const v) -> v < 0 || v > 255 | _ -> false) "the constant has 8 bits"
    @ bad (List.exists (Op.reads o) ~f:(function R r -> r < 0 || r > 3 | _ -> false) || match o.dest with Reg r -> r < 0 || r > 3 | _ -> false)
        "the registers are r0 to r3"
    @ bad (Bool.( <> ) (Option.is_some o.a) (o.code <> Compute.Op.move) || Bool.( <> ) (Option.is_some o.b) (o.code <> Compute.Op.shr))
        "this operation's sources"
    @ bad (Bool.( <> ) (Op.equal_dest o.dest Nowhere) (o.code = Compute.Op.cmp)) "a compare writes nothing, every other operation does"
    @ bad (high && low) "both bytes of clock 0 in one operation"
    @ bad (high && const) "the high byte of clock 0 beside a constant"
    @ bad (high && l.prescale <> 0) "clock 0 in two bytes with a prescaler: it may not count between the two reads"
    @ bad (Op.reads_table o && match ptr with Some (p, _) -> p < k | None -> false)
        "reads the table after a pointer write in the same record: the byte cannot be there yet")
;;

let compute_record t (l : loc) (c : compute) =
  (match op_errors l c with
   | [] -> ()
   | errs -> raise_s [%message "compute record" (t.name : string) (l.name : string) (errs : string list)]);
  let src = function
    | Op.R r -> r
    | Rx -> Compute.src_rx
    | Table -> Compute.src_table
    | Count -> Compute.src_cnt
    | Clock_low | Clock_high -> Compute.src_clk
    | Const _ -> 0
  in
  let dst = function
    | Op.Reg r -> r
    | Tx -> Compute.dst_tx
    | To_count -> Compute.dst_cnt
    | Pointer -> Compute.dst_ptr
    | Wires -> Compute.dst_wires
    | Nowhere -> 0
  in
  let last = List.length c.ops - 1 in
  let ops =
    List.mapi c.ops ~f:(fun k (o : Op.t) ->
      let use_const, const =
        match o.b with
        | Some (Const v) -> true, v
        | _ -> false, Bool.to_int (List.mem (Op.reads o) Op.Clock_high ~equal:Op.equal_source)
      in
      let field = Option.value_map ~default:0 ~f:src in
      Compute.enc_op ~code:o.code ~with_carry:o.with_carry ~dest:(dst o.dest) ~a:(field o.a) ~b:(field o.b) ~use_const ~const ~set_flags:o.set_flags
        ~last:(k = last))
  in
  let cond = List.findi_exn Op.all_of_cond ~f:(fun _ x -> Op.equal_cond x c.cond) |> fst in
  match l.edges with
  | [ yes; no ] ->
    Compute.record
      ~header:(Compact.enc_header ~ovf:false (header_of l))
      ~ops ~cond ~if_true:(index_of t yes.goto) ~if_false:(index_of t no.goto)
  | _ -> assert false
;;

(** F3.7: the operations that write the wires: location, operation, and the bits (2:0) that can become 1; [`Exactly] for a move of a constant. *)
let wire_writes (t : t) =
  List.concat_map t.locs ~f:(fun l ->
    match l.compute with
    | None -> []
    | Some c ->
      List.filter_mapi c.ops ~f:(fun k (o : Op.t) ->
        if not (Op.equal_dest o.dest Wires)
        then None
        else
          Some
            ( l.name
            , k
            , match o.code, o.b with
              | code, Some (Const v) when code = Compute.Op.move -> `Exactly (v land 7)
              | code, Some (Const v) when code = Compute.Op.and_ -> `At_most (v land 7)
              | _ -> `At_most 7 )))
;;

(** The chains of compute records that lead into [name], each as its records in order (without the empty chain): a chain begins where an edge of an
    ordinary location, a start or a recovery enters it, so every record on the way begins one too. [Error] names a loop. *)
let chains_into (t : t) name =
  let exception Loop of string in
  let rec back name seen =
    List.concat_map t.locs ~f:(fun (m : loc) ->
      if Option.is_none m.compute || not (List.exists m.edges ~f:(fun e -> String.equal e.goto name))
      then []
      else if List.mem seen m.name ~equal:String.equal
      then raise (Loop m.name)
      else [ m ] :: List.map (back m.name (m.name :: seen)) ~f:(fun c -> c @ [ m ]))
  in
  match back name [ name ] with
  | c -> Ok c
  | exception Loop l -> Error l
;;

let chain_cycles c = List.sum (module Int) c ~f:(fun l -> Option.value_exn (compute_cycles l))

(** The most cycles that compute records add to a way into [name]; a loop of them is refused elsewhere. *)
let longest_chain t name =
  match chains_into t name with
  | Ok c -> List.fold c ~init:0 ~f:(fun a c -> max a (chain_cycles c))
  | Error _ -> 0
;;

(** Cycles from an edge into a location to the first cycle in which its edge [k] counts (ENGINE.md, F1.5). *)
let first_check k = if k >= 2 then 6 else Layout.entry + 1

(** Entry-time warning. A pin change seen while a location is loaded is judged at the clock it was seen (ENGINE.md), but its edge can fire
    only when it counts: 3 cycles after the earliest change for edges 0 and 1, 5 for edges 2 and 3. For a window not wider than that the
    edge's action lands outside the window it was judged in. *)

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
        let late = first_check j - 1 + longest_chain t l.name in
        if g.changed <> 0 && g.hi < max_clock && width <= late
        then
          Some
            (Printf.sprintf
               "%s: location %s edge %d waits on a pin change with a %d-cycle window \
                [%d, %d] on clock %d; a change during the entry fires up to %d \
                cycles late"
               t.name
               l.name
               j
               width
               g.lo
               g.hi
               g.clk
               late)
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

(** Cycles per bit that a packet lane needs beside a table operation, for the distances above (32 cycles per byte; every divider gives that). *)
let table_lane_bit = 4.

(** For every way into [name] whose last part is a chain of compute records: what clock [c] reads at the first check (None: not reset on that way,
    so not known; a clock reset by the [start] or on the edge into the chain counts through it), and the chain. A chain that begins with a start or a
    recovery counts as one from an edge that resets nothing. The second list: the same as text, for messages. *)
let chain_clocks (t : t) name c =
  let chains = match chains_into t name with Ok l -> l | Error _ -> [] in
  let ways =
    List.concat_map chains ~f:(fun chain ->
      let through v = List.fold chain ~init:v ~f:(fun v (m : loc) ->
        (* [v]: what it reads in this record's first operation *)
        let v = if List.mem m.entry.reset c ~equal:Int.equal then Some 0 else v in
        Option.map v ~f:(fun v -> v + Option.value_exn (compute_cycles m)))
      in
      let head = (List.hd_exn chain).name in
      List.concat_map t.locs ~f:(fun m ->
        if Option.is_some m.compute
        then []
        else
          List.filter_map m.edges ~f:(fun e ->
            if String.equal e.goto head
            then Some (through (if List.mem e.action.reset c ~equal:Int.equal then Some 3 else None), chain)
            else None)))
  in
  ways, List.map ways ~f:(fun (_, chain) -> String.concat ~sep:", " (List.map chain ~f:(fun (l : loc) -> l.name)))
;;

(** F2.6 to F2.8, the rules for whole ways: errors and warnings. *)
let compute_rules (t : t) =
  let clk c = if c = 3 then 2 else c in
  let sees (l : loc) = List.fold l.edges ~init:l.watch ~f:(fun a e -> a lor e.guard.changed) in
  let names chain = String.concat ~sep:", " (List.map chain ~f:(fun (l : loc) -> l.name)) in
  let first_loc = (List.hd_exn t.locs).name in
  List.concat_map t.locs ~f:(fun (l : loc) ->
    match chains_into t l.name with
    | Error m -> if Option.is_some l.compute then [ `Error (Printf.sprintf "location %s: a loop of compute records alone (%s)" l.name m) ] else []
    | Ok _ when Option.is_some l.compute -> []
    | Ok chains ->
      let late = if List.length l.edges > 2 then 2 else 0 in
      let too_old =
        if sees l = 0
        then []
        else
          List.filter_map chains ~f:(fun c ->
            let age = chain_cycles c + 3 + late in
            if age > age_max
            then Some (`Error (Printf.sprintf "location %s: a pin change can be %d cycles old after the compute records %s, at most %d" l.name age (names c) age_max))
            else None)
      in
      let over =
        List.concat_map [ 0; 1; 2 ] ~f:(fun c ->
          if List.mem l.entry.reset c ~equal:Int.equal || l.prescale <> 0
          then []
          else
            List.concat_map (fst (chain_clocks t l.name c)) ~f:(fun (v, chain) ->
              match v with
              | None -> []
              | Some v ->
                let inv = match l.inv, auto_invariant l with Some i, _ | None, Some i -> Some i | None, None -> None in
                (match inv with
                 (* a location without edges only reports (F2.12): its invariant is meant to be over *)
                 | Some (c', hi) when clk c' = c && hi < v && not (List.is_empty l.edges) ->
                   [ `Error (Printf.sprintf "location %s: its invariant (at most %d) is over before its first check, clock %d reads %d after %s" l.name hi c v (names chain)) ]
                 | _ -> [])
                @ List.filter_mapi l.edges ~f:(fun k e ->
                  let v = if k >= 2 then v + 2 else v in
                  if clk e.guard.clk = c && e.guard.changed = 0 && e.guard.hi < v
                  then
                    Some
                      (`Error
                          (Printf.sprintf "location %s edge %d: its window (up to %d) is over before it counts, clock %d reads %d after %s" l.name k e.guard.hi c v
                             (names chain)))
                  else None)))
      in
      let blind =
        List.concat_map chains ~f:(fun chain ->
          let head = (List.hd_exn chain).name in
          List.concat_map t.locs ~f:(fun (m : loc) ->
            let leads = List.exists m.edges ~f:(fun e -> String.equal e.goto head) || (m.policy = Policy.recover && String.equal head first_loc) in
            if Option.is_some m.compute || not leads
            then []
            else
              List.filter_map (List.range 0 8) ~f:(fun p ->
                if m.watch land bit p <> 0 && sees l land bit p = 0
                then Some (`Warning (Printf.sprintf "pin %d is not watched for %d cycles between %s and %s" p (chain_cycles chain + 3) m.name l.name))
                else None)))
      in
      too_old @ over @ blind)
  |> List.dedup_and_sort ~compare:Poly.compare
;;

(** Per compute record, for the listing: operations, cycles added, the oldest change after it. *)
let compute_report (t : t) =
  List.filter_map t.locs ~f:(fun l ->
    Option.map l.compute ~f:(fun c ->
      let used =
        List.concat_map t.locs ~f:(fun (m : loc) ->
          match chains_into t m.name with
          | Ok chains when Option.is_none m.compute ->
            List.filter chains ~f:(List.exists ~f:(fun (x : loc) -> String.equal x.name l.name))
            |> List.map ~f:(fun c -> chain_cycles c + 3 + if List.length m.edges > 2 then 2 else 0)
          | _ -> [])
        |> List.fold ~init:0 ~f:max
      in
      Printf.sprintf "%s: compute record %s: %d operations, %d cycles added, age %d of %d" t.name l.name (List.length c.ops) (List.length c.ops + 3) used age_max))
;;

(** V6 (ENGINE.md, 256-bit records): what each edge can lose to the entry. For an edge without a pin change (one with a change
    is judged by the clock as it was when seen) and with an upper bound: the largest value its clock can have when the edge first
    counts, if every way into the location resets it. Kinds: [`Never]: the window is closed before the edge counts at all;
    [`Held]: edge 0 or 1 can be held (rule 3) until edges 2 and 3 count, and its window closes before that;
    [`Unproved]: the same, but the clock is not reset on every way in. The 5-cycle entry would evaluate a held edge in the same cycle
    as the end of the hold, so it saves a [`Held] edge only if the entry action resets the clock. *)
let entry_risks (t : t) =
  let clk c = if c = 3 then 2 else c in
  List.concat_map (List.filter t.locs ~f:(fun l -> Option.is_none l.compute)) ~f:(fun l ->
    let edges = List.map l.edges ~f:(edge_of t) in
    let ovf = List.length edges > 2 in
    let hdr = header_of l in
    let index = index_of t l.name in
    (* what clock [c] reads at the first check, one entry per way in; None: not reset on the way *)
    let into c =
      List.concat_map t.locs ~f:(fun m ->
        if Option.is_some m.compute || String.equal m.name l.name
        then []
        else
          List.filter_map m.edges ~f:(fun e ->
            if index_of t e.goto = index then Some (if List.mem e.action.reset c ~equal:Int.equal then Some 3 else None) else None))
      @ List.map (fst (chain_clocks t l.name c)) ~f:fst
    in
    (* from a location with a prescaler the clock may count one cycle only until the new header is in *)
    let slow_from =
      List.exists t.locs ~f:(fun m ->
        (header_of m).Header.prescale <> 0 && List.exists m.edges ~f:(fun e -> (edge_of t e).Edge.target = index))
    in
    let chg k = match List.nth edges k with Some e -> e.Edge.chg_mask | None -> 0 in
    List.filter_mapi edges ~f:(fun k e ->
      if e.Edge.hi = 0xFFFF || e.chg_mask <> 0
      then None
      else (
        let b = 1 lsl clk e.clk in
        let at_entry = hdr.Header.clk_reset land b <> 0 in
        let ways = into (clk e.clk) in
        let at_edge = (not (List.is_empty ways)) && List.for_all ways ~f:Option.is_some in
        let latest = List.fold (List.filter_opt ways) ~init:3 ~f:max in
        let first, full = if at_entry then 0, 2 else latest, latest + 2 in
        let counts = if k >= 2 then full else first in
        let held = ovf && k < 2 && hdr.watch lor chg 0 lor chg 1 <> 0 in
        let known = at_entry || at_edge in
        if known && e.hi < (if at_entry || not slow_from then counts else counts - 2) && hdr.prescale = 0
        then Some (l.name, k, `Never, at_entry)
        else if held && known && e.hi < full
        then Some (l.name, k, `Held, at_entry)
        else if held && not known
        then Some (l.name, k, `Unproved, at_entry)
        else None)))
;;

(** F1.9: an order of location [name]'s edges in which none of them loses its window to the entry, if there is one: the one that moves the
    fewest edges. Only said, never applied: the order is also the priority. *)
let fitting_order (t : t) name =
  let rec orders = function
    | [] -> [ [] ]
    | l -> List.concat_map l ~f:(fun x -> List.map (orders (List.filter l ~f:(fun y -> y <> x))) ~f:(fun r -> x :: r))
  in
  let n = List.length (List.find_exn t.locs ~f:(fun l -> String.equal l.name name)).edges in
  let fits order =
    let s =
      { t with locs = List.map t.locs ~f:(fun l -> if String.equal l.name name then { l with edges = List.map order ~f:(List.nth_exn l.edges) } else l) }
    in
    not (List.exists (entry_risks s) ~f:(fun (l, _, _, _) -> String.equal l name))
  in
  let moved = List.counti ~f:(fun k x -> k <> x) in
  orders (List.range 0 n) |> List.filter ~f:fits |> List.min_elt ~compare:(fun a b -> Int.compare (moved a) (moved b))
;;

(** One 512-bit record per location. *)
let records (t : t) =
  List.map t.locs ~f:(fun l ->
    if List.length l.edges > num_edges
    then raise_s [%message "too many edges" (l.name : string)];
    ignore (Pack_header.pack (header_of l) : Bits.t);
    match l.compute with
    | Some c -> Bits.uresize (compute_record t l c) record_bits
    | None ->
    let hdr = Compact.enc_header ~ovf:(List.length l.edges > 2) (header_of l) in
    let edge k =
      match List.nth l.edges k with
      | Some e ->
        ignore (Pack_edge.pack (edge_of t e) : Bits.t);
        Compact.enc_edge (edge_of t e)
      | None -> Bits.zero Compact.edge_bits
    in
    Bits.concat_lsb [ hdr; edge 0; edge 1; Bits.zero Compact.hdr_bits; edge 2; edge 3 ])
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

(** F3.5: the pins that some action of the spec releases. *)
let releases (t : t) =
  List.fold (all_actions t) ~init:0 ~f:(fun m (_, _, a) -> m lor (a.drive_mask land lnot a.out_oe))
;;

(** Errors and warnings from the encoding rules of R5-R8 and M1. Errors: a TX group
    running past pin 7 (R8); with [~host], an RX group that is not 1, 2, 4 or 8 pins or
    runs past pin 7, a commit push with [rx_commit] off (it would be a plain push), flag 14
    read as crc_good with the CRC unit off and lane 1 unused (it would read lane 1's
    sync_hit); V3: a byte compare with match8
    off, lane 1's error or crc_ok with it on, match8 with mask 0, a value over 8 bits. Warnings (with [~host]): the RX group's base pin never shifted, rx_commit on
    with no commit, crc_init with the CRC unit off, a counter load of 0, and with keep_chg an edge waiting on a pin change and the TX
    FIFO flag (a change from before the byte would fire it: ENGINE.md, Kept changes);
    END on a lane whose [pkt_rx_clock] is too fast for the last partial byte (ENGINE.md, F1.10). *)
let check_rules ?host ?(contexts = 1) (t : t) =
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
  List.iter (compute_rules t) ~f:(function `Error m -> err "%s" m | `Warning m -> warn "%s" m);
  let computes = List.filter_map t.locs ~f:(fun l -> Option.map l.compute ~f:(fun c -> l, c)) in
  List.iter t.locs ~f:(fun l ->
    if l.policy = Policy.compute && Option.is_none l.compute then err "location %s: policy 3 belongs to compute records" l.name);
  let width code = 1 lsl code in
  List.iter acts ~f:(fun (l, w, a) ->
    match a.tx_pin with
    | Some p when a.rx_op = Rx_op.none && p + width (a.rx_pin land 3) > 8 ->
      err "location %s %s: TX group of %d pins from pin %d runs past pin 7" l w (width (a.rx_pin land 3)) p
    | _ -> ());
  (* F1.1: over 32,766 a time is stored halved, 32,767 means no upper bound. So these two limits cannot be stored, and 65,532 would be narrower than asked *)
  List.iter t.locs ~f:(fun l ->
    List.iteri l.edges ~f:(fun j e ->
      if e.guard.hi = max_clock - 1 || e.guard.hi = max_clock - 2
      then err "location %s edge %d: an upper limit of %d does not fit the record: at most %d, or none" l.name j e.guard.hi (max_clock - 3)));
  (* V6 rule 2: an edge that a hold can push past its window is refused *)
  List.iter (entry_risks t) ~f:(fun (l, k, w, _) ->
    let order =
      match fitting_order t l with
      | Some o -> Printf.sprintf "; the edge order %s would fit, if that priority is right too" (String.concat ~sep:", " (List.map o ~f:Int.to_string))
      | None -> ""
    in
    match w with
    | `Never -> warn "location %s edge %d: its window closes before the edge counts (3 cycles after entry, 5 for edges 2 and 3)%s" l k order
    | `Held ->
      err "location %s edge %d: a watched or double change can hold it until edges 2 and 3 count, past its window; widen the window or put the edge in a location with at most two edges%s" l k order
    | `Unproved ->
      err "location %s edge %d: a watched or double change can hold it for two cycles and its clock is not reset on every way in, so its window may be missed; reset the clock or leave at most two edges%s" l k order);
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
     (* searched, formal/port and ENGINE.md F1.10: one context can lose the byte on lane 1 up to 6 cycles per bit, two on lane 0 up to 8, on lane 1 up to 9 *)
     List.iter h.pkt_rx_clock ~f:(fun (l, c) ->
       let least = match contexts, l with 2, 0 -> 9. | 2, _ -> 10. | _, 0 -> 0. | _ -> 7. in
       if Float.(c < least) && uses (fun a -> a.lane_cmd = Lane_cmd.end_ l)
       then
         warn
           "END on lane %d with an external clock of %g cycles per bit (below %g): in packet mode the last, partial byte can be \
            lost (rx_overflow and the lane's drop counter show it); use %sa slower clock"
           l c least (if l = 1 && contexts = 1 then "lane 0 or " else ""));
     if h.tbl
     then List.iter h.pkt_rx_clock ~f:(fun (l, c) ->
       if Float.(c < table_lane_bit) && uses (fun a -> a.tbl <> Tbl_op.none)
       then err "lane %d's external clock of %g cycles per bit is too fast beside table operations: at least %g" l c table_lane_bit);
     List.iter acts ~f:(fun (l, w, a) ->
       if a.tbl <> Tbl_op.none && not h.tbl then err "location %s %s: a table operation with the table off" l w;
       if a.tbl = Tbl_op.none && h.tbl
          && ((a.rx_op = Rx_op.none && Option.is_none a.tx_pin && a.rx_pin land 3 <> 0) || (a.rx_op = Rx_op.push && a.rx_pin land 4 <> 0))
       then err "location %s %s: with the table on this tx_width without a send_bit (or push with rx_pin bit 2) is a table operation" l w);
     List.iter computes ~f:(fun (l, c) ->
       if (not h.tbl) && List.exists c.ops ~f:(fun o -> Op.reads_table o || Op.moves_pointer o)
       then err "location %s: an operation on the table with the table off" l.name);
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
    turns are counted. Searched over all states of the store port: formal/port, ENGINE.md, F1.10. *)
let table_distance ?(contexts = 1) ~lanes op =
  match lanes, op = Tbl_op.store with
  | 0, false when contexts = 2 -> 6
  | 0, true when contexts = 2 -> 10
  | 1, false when contexts = 2 -> 11
  | 1, true when contexts = 2 -> 15
  | _, false when contexts = 2 -> 16
  | _, true when contexts = 2 -> 20
  | 0, false -> 7
  | 0, true -> 12
  | 1, false -> 17
  | 1, true -> 22
  | _, false -> 31
  | _, true -> 36
;;

(** Cycles needed after a [start]: like a store's, but with two contexts and two lanes the other context's own [start] can come between a store
    of the run before and the read (50 clocks, then 2). [stores] = false: the spec has no store, so none can wait from the run before (another
    image's is written long before this one is loaded and checked), and the distance is a load's. *)
let table_start_distance ?(contexts = 1) ?(stores = true) ~lanes () =
  if not stores
  then table_distance ~contexts ~lanes Tbl_op.load
  else if lanes >= 2 && contexts = 2
  then 26
  else table_distance ~contexts ~lanes Tbl_op.store
;;

(** A clock that an edge resets starts at the age of the pin change the edge waited on (R1b): at most this. *)
let max_change_age = 5

(** The same in one location: 3 where only edges 0 and 1 exist, since they count 3 cycles after the earliest change; else 5, as they can be held. *)
let change_age ?(chain = 0) (l : loc) = chain + if List.length l.edges > 2 then max_change_age else Layout.entry

(** An edge or an operation of a compute record uses the data table. *)
let uses_table (t : t) =
  List.exists t.locs ~f:(fun l ->
    List.exists l.edges ~f:(fun e -> e.action.tbl <> Tbl_op.none)
    || match l.compute with Some c -> List.exists c.ops ~f:(fun o -> Op.reads_table o || Op.moves_pointer o) | None -> false)
;;

(** Every way to reach a table operation too soon after another one or after a [start], one message per pair of edges.
    [starts], [recovers]: the locations a start and a recovery lead into; [ops] = false: only the ways from a start.

    From each table operation, and from a [start] at each of [starts], the search follows every edge at the earliest cycle it can fire.
    [t] = cycles since the operation; [off.(c)] = the largest value clock c can have, minus [t] (None: not reset since, so unknown).
    An edge that needs clock c >= lo fires at [lo - off.(c)] or later. Firing as early as possible gives the smallest [t] and the
    largest offsets, so later firings need no search of their own. Pins, flags and upper limits are ignored: they can only delay an edge. *)
let table_paths ?(contexts = 1) ?(ops = true) ~starts ~recovers ~lanes (t : t) =
  let locs = Array.of_list t.locs in
  let errors = ref [] in
  let name k j = Printf.sprintf "location %s edge %d" locs.(k).name j in
  let chain = Array.map locs ~f:(fun l -> longest_chain t l.name) in
  (* F2.9: a pointer write counts in the cycle of the record's last operation, a byte read in its own operation's *)
  let moves_pointer (l : loc) = match l.compute with Some c -> List.exists c.ops ~f:Op.moves_pointer | None -> false in
  let reset off cs v = Array.mapi off ~f:(fun c o -> if List.mem cs c ~equal:Int.equal then Some v else o) in
  let search ~from ~need ~add_first =
    let seen = Array.map locs ~f:(fun _ -> ref []) in
    let todo = Queue.create () in
    let covers (t1, w1, o1) (t2, w2, o2) =
      t1 <= t2 && w1 <= w2 && Array.for_all2_exn o1 o2 ~f:(fun a b -> match a, b with None, _ -> true | Some _, None -> false | Some a, Some b -> a >= b)
    in
    (* [w]: the cycle from which edges 2 and 3 count *)
    let add k t w off =
      if t < need && not (List.exists !(seen.(k)) ~f:(fun s -> covers s (t, w, off)))
      then (
        seen.(k) := (t, w, off) :: !(seen.(k));
        Queue.enqueue todo (k, t, w, off))
    in
    (* a change of location in cycle [t]: FETCH and the entry action, then the first EVAL; an entry reset reads 0 then *)
    let enter k t off = let first = t + first_check 0 in add k first (t + first_check 2) (reset off locs.(k).entry.reset (-first)) in
    let fire k (e : edge) t w off =
      let age = if e.guard.changed <> 0 then change_age ~chain:chain.(k) locs.(k) else 0 in
      let off = reset off e.action.reset (age - t - 1) in
      let target = index_of { name = ""; locs = Array.to_list locs } e.goto in
      if target = k then add k (t + 1) w off else enter target t off
    in
    add_first ~enter ~fire;
    while not (Queue.is_empty todo) do
      let k, t, w, off = Queue.dequeue_exn todo in
      match locs.(k).compute with
      | Some c ->
        let too_early o at = if at < need then errors := (from, Printf.sprintf "location %s operation %d" locs.(k).name o, at, need) :: !errors in
        List.iteri c.ops ~f:(fun o op -> if Op.reads_table op then too_early o (t + o));
        let last = List.length c.ops - 1 in
        if moves_pointer locs.(k) then too_early last (t + last);
        if t + last < need then List.iter locs.(k).edges ~f:(fun e -> fire k e (t + last) w off)
      | None ->
      List.iteri locs.(k).edges ~f:(fun j e ->
        let g = e.guard in
        let t = if j >= 2 then max t w else t in
        let at = match off.(min g.clk 2) with Some o when g.lo > 0 -> max t (g.lo - o) | _ -> t in
        if at < need
        then
          if e.action.tbl <> Tbl_op.none
          then errors := (from, name k j, at, need) :: !errors
          else fire k e at w off);
      if locs.(k).policy = Policy.recover then List.iter recovers ~f:(fun r -> enter r t off)
    done
  in
  let stores = List.exists t.locs ~f:(fun l -> List.exists l.edges ~f:(fun e -> e.action.tbl = Tbl_op.store)) in
  if uses_table t
  then (
    List.iter starts ~f:(fun k ->
      search
        ~from:(Printf.sprintf "a start at location %s" locs.(k).name)
        ~need:(table_start_distance ~contexts ~stores ~lanes ())
        ~add_first:(fun ~enter ~fire:_ -> enter k 0 (Array.create ~len:3 (Some (-1)))));
    if ops then Array.iteri locs ~f:(fun k l ->
      if moves_pointer l
      then
        search
          ~from:(Printf.sprintf "the pointer write of location %s" l.name)
          ~need:(table_distance ~contexts ~lanes Tbl_op.addr)
          ~add_first:(fun ~enter:_ ~fire -> List.iter l.edges ~f:(fun e -> fire k e 0 0 (Array.create ~len:3 None)));
      List.iteri l.edges ~f:(fun j e ->
        if e.action.tbl <> Tbl_op.none
        then
          search
            ~from:(name k j)
            ~need:(table_distance ~contexts ~lanes e.action.tbl)
            ~add_first:(fun ~enter:_ ~fire -> fire k e 0 0 (Array.create ~len:3 None)))));
  (* the shortest way per pair *)
  List.sort !errors ~compare:Poly.compare
  |> List.group ~break:(fun (a, b, _, _) (a', b', _, _) -> not (String.equal a a' && String.equal b b'))
  |> List.map ~f:(fun g ->
    let a, b, at, need = List.hd_exn g in
    Printf.sprintf "%s: %s can fire %d cycles after %s: a table operation needs %d (%d packet lanes)" t.name b at a need lanes)
;;

(** What the compiler refuses: location 0 is where a start and a recovery lead, unless the host says otherwise ([table_entry]). *)
let table_spacing ?contexts ~lanes t = table_paths ?contexts ~starts:[ 0 ] ~recovers:[ 0 ] ~lanes t

(** 1 + the most packet lanes for which [clean] holds, 0 if not even for none. *)
let level clean = match List.find [ 2; 1; 0 ] ~f:clean with Some lanes -> lanes + 1 | None -> 0

(** Header byte 14 of the image: 0 no table operation, else 1 + the most packet lanes the spec is safe for (-1: not even none). *)
let table_level ?(contexts = 1) (t : t) =
  if not (uses_table t) then 0 else (match level (fun lanes -> List.is_empty (table_spacing ~contexts ~lanes t)) with 0 -> -1 | l -> l)
;;

(** Per location: 1 + the most packet lanes with which the host may name it as start location, and as recover location; 0 not at all (Data table,
    rule 24c). A recovery comes later after the start than a start at the same place, and every clock then reads at most what it reads there: so
    the ways from a start need no recoveries, and a recover location must be good for a start too. *)
let table_entry ?(contexts = 1) (t : t) =
  let recovers = List.exists t.locs ~f:(fun l -> l.policy = Policy.recover) in
  List.mapi t.locs ~f:(fun k _ ->
    if not (uses_table t)
    then 3, 3
    else (
      let start = level (fun lanes -> List.is_empty (table_paths ~contexts ~ops:false ~starts:[ k ] ~recovers:[] ~lanes t)) in
      let after_op = if recovers then level (fun lanes -> List.is_empty (table_paths ~contexts ~starts:[] ~recovers:[ k ] ~lanes t)) else 3 in
      start, min start after_op))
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
            then h.lo > (if g.changed <> 0 then change_age ~chain:(longest_chain t l.name) l else 0)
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
  (let errs, ws = if lane_check then check_rules ?host ~contexts t else [], [] in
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

(** More than two edges: the location has an overflow record. *)
let has_overflow (l : loc) = List.length l.edges > 2

(** The locations with overflow first, so that the overflow records leave no gaps; location 0 stays the start (ENGINE.md, F1.9). The order of the
    edges is not touched. For whoever makes an image: every location number (log, CUR_LOC, recover location) is then a place in the spec returned
    here. A spec in another order also works, its region is only larger. *)
let overflow_first (t : t) =
  match t.locs with
  | first :: rest when not Layout.padded ->
    let ovf, others = List.partition_tf rest ~f:has_overflow in
    { t with locs = (first :: ovf) @ others }
  | _ -> t
;;

(** Overflow records a spec's region needs: up to its last location with overflow. *)
let overflow_records (t : t) =
  if Layout.padded
  then List.length t.locs
  else List.foldi t.locs ~init:0 ~f:(fun k n l -> if has_overflow l then k + 1 else n)
;;

(** The layout of the spec region (F1.1): main counts, B's first record and the number of records. [start_b] = 0: one context. *)
type region =
  { main_a : int
  ; base_b : int
  ; main_b : int
  ; records : int
  }

let parts (t : t) ~start_b =
  let a, b = List.split_n t.locs start_b in
  { t with locs = a }, { t with locs = b }
;;

(** [main]: at least so many main records (one context). *)
let region ?(main = 1) ?(start_b = 0) (t : t) =
  if start_b = 0
  then (
    let main_a = max main (List.length t.locs) in
    { main_a; base_b = 0; main_b = 0; records = main_a + overflow_records t })
  else (
    let a, b = parts t ~start_b in
    let main_b = List.length b.locs in
    let base_b = start_b + overflow_records a in
    { main_a = start_b; base_b; main_b; records = base_b + main_b + overflow_records b })
;;

(** V6: the store's word address of word [b] of location [loc], with [main] main records from record [base] on. *)
let word_addr ?(base = 0) ~main loc b = ((base + if b < 2 then loc else main + loc) lsl 1) lor (b land 1)

(** The words of the spec region in address order: A's main records, A's overflow records, then B's. [main] as in [region]. [whole]: the whole store,
    with 64 main records, as after reset (one context). *)
let store_image ?lane_check ?rx_lanes ?host ?contexts ?(start_b = 0) ?(whole = false) ?main (t : t) =
  let main = if whole then Some num_locs else main in
  let r = region ?main ~start_b t in
  let r = if whole then { r with records = 2 * num_locs } else r in
  if r.main_a > num_locs || r.main_b > num_locs then raise_s [%message "more locations than the chip has" t.name];
  if r.records > 2 * num_locs then raise_s [%message "more records than the store has" t.name (r.records : int)];
  let compile = compile ~warn:ignore ?lane_check ?rx_lanes ?host ?contexts in
  let words = Array.create ~len:(2 * r.records) (Bits.zero beat_bits) in
  let put (t : t) ~records ~base ~main =
    List.iteri t.locs ~f:(fun loc l ->
      for b = 0 to if has_overflow l then 3 else 1 do
        words.(word_addr ~base ~main loc b) <- Bits.select records.(loc) (((b + 1) * beat_bits) - 1) (b * beat_bits)
      done)
  in
  if start_b = 0
  then put t ~records:(compile t) ~base:0 ~main:r.main_a
  else (
    let a, b = parts t ~start_b in
    put a ~records:(compile a) ~base:0 ~main:r.main_a;
    put b ~records:(compile b) ~base:r.base_b ~main:r.main_b);
  words
;;

(** The run's stress mode (one per context): the highest any edge asks for. *)
let stress_mode (t : t) = List.fold t.locs ~init:0 ~f:(fun a l -> List.fold l.edges ~init:a ~f:(fun a e -> max a e.stress))

(** Split a record into the 128-bit words written to the location store at
    address {loc, beat}. *)
let beats_of record =
  List.init beats ~f:(fun b -> Bits.select record (((b + 1) * beat_bits) - 1) (b * beat_bits))
;;

(* ---- decoder (for the model, listings and round-trip tests) ---- *)

let decode record : int Header.t * int Edge.t array =
  let module D = Compact.Dec (Bits) in
  let hdr = D.header record |> Header.map ~f:Bits.to_int in
  let ovf = Bits.to_bool (Bits.bit record Compact.ovf_bit) in
  let edges =
    Array.init num_edges ~f:(fun k ->
      let lo = Compact.edge_lsb k in
      let e = D.edge (Bits.select record (lo + Compact.edge_bits - 1) lo) |> Edge.map ~f:Bits.to_int in
      if k >= 2 && not ovf then { e with valid = 0 } else e)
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
    Option.iter l.compute ~f:(fun c -> Stdio.print_s [%sexp (c : compute)]);
    Array.iteri edges ~f:(fun j (e : int Edge.t) ->
      if e.valid = 1 && Option.is_none l.compute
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
