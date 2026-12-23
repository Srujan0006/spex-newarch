(** Reference model of one bit lane, in plain OCaml, written from ENGINE.md (Bit lanes)
    separately from the RTL ([Lane]). The lane lockstep test compares the two every
    cycle; the engine model ([Model]) uses this model for its lanes. *)

open! Base
open Layout

type mode =
  | Idle
  | Armed
  | Run
  | Done
[@@deriving sexp_of, equal]

type t =
  { mutable mode : mode
  ; mutable ph : int
  ; mutable acc : int
  ; mutable extra : int
  ; mutable cnt : int
  ; mutable bitpos : int
  ; mutable byte : int
  ; mutable crc : int
  ; mutable crc_left : int
  ; mutable crc_bad : bool
  ; mutable run : int
  ; mutable last : int
  ; mutable sr : int
  ; mutable out : int
  ; mutable cur : int
  ; mutable prev : int
  ; mutable crc_ok : bool
  ; mutable sync_hit : bool
  ; mutable error : bool
  ; mutable kind : int (* {lost arbitration, bit error, stuff error} *)
  ; mutable len_cap : bool (* RX: the length field's last bit came in the previous step *)
  ; mutable len_known : bool
  ; mutable lim : int (* the data length the field gave, once known and below frame_bits *)
  ; mutable resid_chk : bool (* CRC residual: a byte was pushed in the previous step *)
  ; mutable end_stage : int option (* END's partial byte, pushed in the next step *)
  ; mutable push_stage : int option (* a completed RX byte, pushed in the next step *)
  ; mutable hoff : int (* Manchester RX: the bit grid's half-cycle offset *)
  ; mutable mbit : int option (* Manchester RX: the level after this bit's mid edge *)
  ; mutable act : int (* TX clock output: the clock is away from its idle level *)
  ; mutable hunt : bool (* V4: the start pattern has not come yet *)
  ; mutable slip : bool (* V4: hunting, a bit had no mid-bit change: the grid is half a bit off *)
  ; mutable slot : bool (* TX clock output: a bit is being sent *)
  }

let create () =
  { mode = Idle
  ; ph = 0
  ; acc = 0
  ; extra = 0
  ; cnt = 0
  ; bitpos = 0
  ; byte = 0
  ; crc = 0
  ; crc_left = 0
  ; crc_bad = false
  ; run = 0
  ; last = 1
  ; sr = 0
  ; out = 1
  ; cur = 0
  ; prev = 1
  ; crc_ok = false
  ; sync_hit = false
  ; error = false
  ; kind = 0
  ; len_cap = false
  ; len_known = false
  ; lim = 0
  ; resid_chk = false
  ; end_stage = None
  ; push_stage = None
  ; hoff = 0
  ; mbit = None
  ; act = 0
  ; hunt = false
  ; slip = false
  ; slot = false
  }
;;

type cmd =
  { go : bool
  ; end_ : bool
  ; crc : bool
  ; reset : bool
  }

let no_cmd = { go = false; end_ = false; crc = false; reset = false }

(** What the lane shows this cycle, and what it does to the FIFOs. *)
type step =
  { pop : bool
  ; under : bool (** a byte was due and none was there *)
  ; push : int option
  ; lost : bool (** reset (or stop) dropped a partial RX byte *)
  ; strobe : bool (** clock output: the other lane's sample point, before its delay *)
  }

let bit v k = (v lsr k) land 1

(** Armed or Run: the host may not write this lane's CSRs. *)
let active t =
  match t.mode with
  | Armed | Run -> true
  | Idle | Done -> false
;;

(** The clock output as the pins see it this cycle. *)
let clock t (c : int Lane_cfg.t) = c.cpol lxor t.act

let flags t =
  [ Bool.equal (equal_mode t.mode Done) true; t.crc_ok; t.sync_hit; t.error ]
;;

(** One cycle. [tx_head] is the TX FIFO head ([None] when empty), or in packet mode the
    lane's head register. [pkt_ready] is [Some r] for a TX lane in packet mode (ENGINE.md,
    Packet mode): GO arms it, and it starts in the first cycle with [r] (its head is full,
    or no read can be made). [samp] is the delayed strobe of the other lane (ENGINE.md, Lane clock output). *)
let step ?pkt_ready ?(samp = false) t (c : int Lane_cfg.t) (k : cmd) ~pins_s ~pins_q ~pins_h ~tx_head =
  let pkt_tx = Option.is_some pkt_ready && c.dir = 0 in
  let ready = Option.value pkt_ready ~default:false in
  let rx = c.dir = 1 in
  let mode0 = t.mode in
  let resid = c.crc_resid = 1 in
  let crc0 = t.crc in
  let d = bit pins_s c.data_pin in
  let dedge = d <> bit pins_q c.data_pin in
  let cedge =
    let s = bit pins_s c.clk_pin
    and q = bit pins_q c.clk_pin in
    if c.clk_edge = 1 then q = 1 && s = 0 else s = 1 && q = 0
  in
  let by_lane = rx && c.samp_lane = 1 in
  (* no divider: the bits come with a pin's edges, or with the other lane's strobes *)
  let clk_mode = c.clk_pin_en = 1 || by_lane in
  (* bit timing: an RX lane resynchronises to a change on its data pin *)
  let edge = rx && dedge && not clk_mode in
  let manch = c.code = Code.manchester in
  let armed = equal_mode t.mode Armed in
  let timing_on =
    match t.mode with
    | Run | Done -> true
    | Armed -> if pkt_tx then ready else edge
    | Idle -> false
  in
  let mid = c.div_int lsr 1 in
  let samp_pt = if rx && manch then mid + (c.div_int lsr 2) else mid in
  (* Manchester RX phase tracker (WO-3.3): [pins_h] holds the pins half a cycle before
     [pins_s]; a change already in it came in the first half of the cycle ([early]) *)
  let dpll = rx && manch && not clk_mode in
  let early = dpll && edge && bit pins_h c.data_pin = d in
  let e =
    if dpll
    then
      if edge && armed
      then (
        t.hoff <- Bool.to_int early;
        0 (* a bit start *))
      else if edge && (equal_mode t.mode Run || equal_mode t.mode Done)
      then (
        (* the change's grid phase in quarter cycles *)
        if t.slip
        then (
          (* V4: this change is the middle of a bit, whatever the phase says *)
          t.slip <- false;
          t.mbit <- Some d;
          t.hoff <- Bool.to_int early;
          mid)
        else
        let p = (2 * t.ph) + t.hoff in
        let q = (2 * p) - if early then 3 else 1 in
        let m = 4 * mid in
        if q > m - c.div_int && q < m + c.div_int
        then (
          (* the mid-bit transition: its level is the bit; nudge the grid half a cycle *)
          t.mbit <- Some d;
          let err = q - m in
          let p' = if err >= 2 then p - 1 else if err <= -2 then p + 1 else p in
          t.hoff <- p' land 1;
          p' lsr 1)
        else t.ph)
      else t.ph
    else if edge && (armed || not manch)
    then 0 (* a bit start *)
    else t.ph
  in
  let start, sample, last_cycle =
    if by_lane
    then samp, samp, false
    else if clk_mode
    then cedge, cedge, false
    else e = 0, e = samp_pt, e = c.div_int + t.extra - 1
  in
  if timing_on && not clk_mode
  then
    if last_cycle
    then (
      let s = t.acc + c.div_frac in
      t.ph <- 0;
      t.acc <- s land 0xFF;
      t.extra <- s lsr 8)
    else t.ph <- (e + 1) land 0xFFFF;
  if armed && edge then t.mode <- Run;
  if armed && pkt_tx && ready then t.mode <- Run;
  let in_run = equal_mode t.mode Run in
  let stuff_due = c.stuff <> 0 && t.run = c.stuff_len in
  let stuff_bit = if c.stuff = 1 then 1 - t.last else 0 in
  let count slot =
    t.run
    <- (if c.stuff = 2
        then if slot = 1 then (t.run + 1) land 7 else 0
        else if t.run <> 0 && slot = t.last
        then (t.run + 1) land 7
        else 1);
    t.last <- slot
  in
  let crc_update b =
    let fb = b lxor bit t.crc 31 in
    t.crc <- ((t.crc lsl 1) lxor if fb = 1 then c.poly else 0) land 0xFFFF_FFFF
  in
  let crc_bit () = bit t.crc 31 lxor c.crc_inv in
  let limit = if t.len_known then t.lim else c.frame_bits in
  let pop = ref false in
  let under = ref false in
  (* END's partial byte of the previous step goes out now (the lane is Idle, so no byte
     of its own can meet it), whatever this step's commands are *)
  (* WO-1.2 round 3: a byte completed in the previous step goes out now too; the two
     stages never hold a byte together *)
  let push = ref (match t.push_stage with Some _ as p -> p | None -> t.end_stage) in
  t.end_stage <- None;
  t.push_stage <- None;
  let became_done = ref false in
  let strobe = ref false in
  let has_clock = (not rx) && c.ck_en = 1 && not clk_mode in
  let clock_idle () =
    t.act <- 0;
    t.slot <- false
  in
  let len_now = ref false in
  let pushed = ref false in
  (* TX: pick the slot at a bit start *)
  if in_run && has_clock && sample && (not start) && t.slot
  then (
    (* mid-bit: the sampling edge in every mode *)
    t.act <- 1 - c.cpha;
    strobe := true);
  if in_run && (not rx) && start
  then (
    if has_clock
    then
      if stuff_due || t.cnt < limit || t.crc_left > 0
      then (
        t.act <- c.cpha;
        t.slot <- true)
      else clock_idle ();
    let data_avail = t.cnt < limit in
    if stuff_due
    then (
      count stuff_bit;
      t.cur <- stuff_bit;
      t.out <- (match c.code with 1 -> if stuff_bit = 1 then t.out else 1 - t.out | 2 -> 1 - stuff_bit | _ -> stuff_bit))
    else if data_avail
    then (
      if t.bitpos = 0
      then (
        match tx_head with
        | Some b ->
          t.byte <- b;
          pop := true
        | None ->
          t.byte <- 0xFF;
          under := true);
      let slot = if c.lsb_first = 1 then bit t.byte t.bitpos else bit t.byte (7 - t.bitpos) in
      crc_update slot;
      t.cnt <- t.cnt + 1;
      t.bitpos <- (t.bitpos + 1) land 7;
      count slot;
      t.cur <- slot;
      t.out <- (match c.code with 1 -> if slot = 1 then t.out else 1 - t.out | 2 -> 1 - slot | _ -> slot))
    else if t.crc_left > 0
    then (
      let slot = crc_bit () in
      t.crc <- (t.crc lsl 1) land 0xFFFF_FFFF;
      t.crc_left <- t.crc_left - 1;
      count slot;
      t.cur <- slot;
      t.out <- (match c.code with 1 -> if slot = 1 then t.out else 1 - t.out | 2 -> 1 - slot | _ -> slot))
    else (
      t.mode <- Done;
      t.out <- 1;
      became_done := true));
  (* Manchester TX: second half of the bit *)
  if in_run && (not rx) && c.code = Code.manchester && sample && not start then t.out <- t.cur;
  (* TX readback *)
  if in_run
     && (not rx)
     && c.readback = 1
     && (not clk_mode)
     && c.code <> Code.manchester
     && sample
     && d <> t.out
  then (
    t.error <- true;
    t.kind <- (if t.out = 1 then 4 else 2);
    clock_idle ();
    t.mode <- Idle;
    t.out <- 1);
  (* RX: the bit at a sample point *)
  if in_run && rx && sample
  then (
    let b = if c.code = Code.nrzi then Bool.to_int (d = t.prev) else d in
    (* V4: only while hunting: no mid-bit change came in this bit *)
    let no_mid = dpll && t.hunt && Option.is_none t.mbit in
    let b = if dpll then Option.value t.mbit ~default:b else b in
    t.mbit <- None;
    if c.code = Code.nrzi then t.prev <- d;
    let hunting = t.hunt in
    let finish () =
      (* Done once the frame and its CRC are in and no stuff bit is due; never while hunting *)
      if (not hunting)
         && t.cnt = limit
         && t.crc_left = 0
         && not (c.stuff <> 0 && t.run = c.stuff_len)
      then (
        t.mode <- Done;
        became_done := true)
    in
    if stuff_due
    then
      if b <> stuff_bit
      then (
        t.error <- true;
        t.kind <- 1;
        t.mode <- Idle)
      else (
        count b;
        finish ())
    else (
      count b;
      t.sr <- ((t.sr lsl 1) lor b) land 0xFFFF;
      let hit = (t.sr lxor c.sync) land c.sync_mask = 0 in
      if hunting && hit
      then (
        t.hunt <- false;
        t.sync_hit <- true);
      t.slip <- no_mid && t.hunt;
      if (not resid) && hit then t.sync_hit <- true;
      if hunting
      then () (* V4: the bit is only looked at; the next one may be data *)
      else if t.cnt < limit
      then (
        (* CRC residual mode: data bits below [len_pos] stay out of the CRC *)
        if (not resid) || t.cnt >= c.len_pos then crc_update b;
        (* bits before [skip]: CRC and sr only; the length field ends at [len_pos] *)
        if t.cnt >= c.skip
        then (
          t.byte <- (if c.lsb_first = 1 then (b lsl 7) lor (t.byte lsr 1) else ((t.byte lsl 1) lor b) land 0xFF);
          if t.bitpos = 7
          then (
            t.push_stage <- Some t.byte;
            pushed := true);
          t.bitpos <- (t.bitpos + 1) land 7);
        if c.len_en = 1 && (not resid) && t.cnt = c.len_pos then len_now := true;
        t.cnt <- t.cnt + 1)
      else if t.crc_left > 0
      then (
        t.crc_bad <- t.crc_bad || b <> crc_bit ();
        t.crc <- (t.crc lsl 1) land 0xFFFF_FFFF;
        t.crc_left <- t.crc_left - 1;
        if t.crc_left = 0 then t.crc_ok <- not t.crc_bad);
      finish ()));
  (* the length, a step after the field's last bit: skip + 8 min(field, len_max),
     used when below frame_bits *)
  if t.len_cap
  then (
    let l = c.skip + (8 * min (t.sr land 0xF) c.len_max) in
    if l < c.frame_bits
    then (
      t.lim <- l;
      t.len_known <- true));
  t.len_cap <- !len_now;
  (* CRC residual: the result for the byte pushed in the previous step, from the CRC as
     this step found it *)
  if t.resid_chk
  then
    t.crc_ok
    <- (if c.align = 1
        then crc0 = crc32_residual
        else ((crc0 lsr 16) lxor c.sync) land c.sync_mask = 0);
  t.resid_chk <- !pushed && resid && (not k.go) && not k.reset;
  (* commands, after this cycle's step *)
  if k.end_ || k.go || k.reset then clock_idle ();
  let lost =
    k.reset
    && (not k.end_)
    && rx
    && (equal_mode mode0 Run || equal_mode mode0 Done)
    && t.bitpos <> 0
    && not !pushed
  in
  if k.end_
  then (
    if rx && c.align = 0 && t.bitpos <> 0 && not !pushed then t.end_stage <- Some t.byte;
    t.mode <- Idle;
    t.out <- 1);
  if k.crc
  then (
    t.crc_left <- c.crc_width;
    if equal_mode t.mode Done || !became_done then t.mode <- Run);
  if k.go
  then (
    (* V4: the byte that completed in this very cycle belongs to the frame given up *)
    if rx && c.align = 1 then t.push_stage <- None;
    t.mode <- (if (rx && not clk_mode) || pkt_tx then Armed else Run);
    t.ph <- 0;
    t.hoff <- 0;
    t.mbit <- None;
    t.hunt <- rx && c.align = 1;
    t.slip <- false;
    t.acc <- 0;
    t.extra <- 0;
    t.cnt <- 0;
    t.bitpos <- 0;
    t.crc <- c.init;
    t.crc_left <- 0;
    t.crc_bad <- false;
    t.run <- 0;
    t.last <- 1;
    t.prev <- 1;
    t.sr <- 0;
    t.out <- 1;
    t.len_cap <- false;
    t.len_known <- false;
    t.crc_ok <- false;
    t.sync_hit <- false;
    t.error <- false;
    t.kind <- 0);
  if k.reset
  then (
    t.mode <- Idle;
    t.out <- 1;
    t.crc <- 0;
    t.crc_ok <- false;
    t.sync_hit <- false;
    t.error <- false;
    t.kind <- 0);
  { pop = !pop; under = !under; push = !push; lost; strobe = !strobe }
;;
