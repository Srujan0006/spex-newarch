(** SPEX engine core (v3 location-record engine).

    One timed-automaton engine. Each cycle in EVAL it evaluates the 4 edges of the
    active location record against the synchronised pins, 3 clocks and data flags,
    takes the lowest-index true edge, and applies its actions. The record lives in
    flops; the SRAM is read only on location entry (FETCH, 5 cycles).

    The SRAMs are outside this module (ports [ram_in] / [ram_out]) so the generated
    Verilog synthesises without memories and the chip top can instantiate IHP macros.
    [Top] below wraps the core with behavioural RAMs for simulation. *)

open! Base
open! Hardcaml
open Signal
open Layout

(** Hardcaml's [Always], with registers whose value may be read somewhere else than where it is written: a context's state goes
    through two registers in series (ENGINE.md, Two contexts). [other] is the other context's value; for a plain register the same as [value]. *)
module Always = struct
  module A = Hardcaml.Always

  module Variable = struct
    type t =
      { value : Signal.t
      ; other : Signal.t
      ; d : A.Variable.t
      }

    let reg spec ~width =
      let d = A.Variable.reg spec ~width in
      { value = d.value; other = d.value; d }
    ;;

    (** [next] is what the block assigns, [value] when it assigns nothing. *)
    let read_as ~value ~make =
      let d = A.Variable.wire ~default:value in
      { value; other = make d.value; d }
    ;;
  end

  let ( <-- ) (v : Variable.t) x = A.( <-- ) v.d x
  let ( <--. ) (v : Variable.t) x = A.( <--. ) v.d x
  let compile = A.compile
  let if_ = A.if_
  let elif = A.elif
  let when_ = A.when_
  let switch = A.switch
  let proc = A.proc
end

(** A lane's packet-mode settings (ENGINE.md, Packet mode; lane CSR bytes 24..27). *)
module Pkt_cfg = struct
  type 'a t =
    { en : 'a
    ; start : 'a [@bits 12] (** byte address *)
    ; len : 'a [@bits 12] (** bytes *)
    }
  [@@deriving hardcaml]
end

module Host_in = struct
  type 'a t =
    { start : 'a (** pulse: begin at [start_loc] in [role] *)
    ; stop : 'a
    ; role : 'a [@bits 2]
    ; start_loc : 'a [@bits 6]
    ; recover_loc : 'a [@bits 6]
    ; cover_en : 'a
    ; open_drain : 'a [@bits 8]
    ; match_addr : 'a [@bits 8] (** flag 7: the I2C target address (bits 6:0), or with [match8] value A *)
    ; irq_ack : 'a
    ; rec_we : 'a (** location store write, ignored while running *)
    ; rec_waddr : 'a [@bits 12] (** {loc 6, beat 2, byte 4} *)
    ; rec_wdata : 'a [@bits 8]
    ; tx_push : 'a
    ; tx_data : 'a [@bits 8]
    ; tx_mark : 'a (** R3: the pushed byte is its frame's last (host SPI: TX address bit 15) *)
    ; rx_pop : 'a
    ; vlog_pop : 'a
    ; cov_addr : 'a [@bits 8] (** {loc, edge}; read data appears next cycle *)
    ; cov_we : 'a (** ignored while running *)
    ; cov_wdata : 'a [@bits 32]
    ; lane0 : 'a Lane_cfg.t [@rtlprefix "lane0_"] (** bit lane CSRs (ENGINE.md, Bit lanes) *)
    ; lane1 : 'a Lane_cfg.t [@rtlprefix "lane1_"]
    ; pin_src : 'a [@bits 24] (** 3 bits per pin, [Pin_src] *)
    ; pin_src_hi : 'a [@bits 8] (** V2: the fourth source bit of each pin *)
    ; cov_re : 'a (** the host reads coverage this cycle (refused while running) *)
    ; lane_we : 'a [@bits 2] (** the host writes lane l's CSRs this cycle *)
    ; err_clear : 'a (** clears host_err *)
    ; verify : 'a (** start the image check sweep (idle only) *)
    ; crc_expect : 'a [@bits 32] (** CRC-32 the host expects over the whole store *)
    ; crc_expect_we : 'a (** crc_expect was written: clears image_valid *)
    ; rx_wm : 'a [@bits 5] (** IRQ while the RX FIFO holds >= rx_wm bytes (0 acts as 1) *)
    ; tx_wm : 'a [@bits 5]
    ; tx_wm_en : 'a (** IRQ while the TX FIFO holds <= tx_wm bytes *)
    ; drop_clear : 'a (** clears the drop counters *)
    ; rx_to_tx : 'a
    ; rx_commit : 'a (** R5: CONFIG bit 6, the host sees committed RX bytes only *)
    ; cnt_updown : 'a (** R6: CONFIG bit 7, cnt_op 2 increments *)
    ; cnt_a : 'a [@bits 8] (** R6: CSR 0x0E, what cnt_op 2 loads (reset 7) *)
    ; cnt_b : 'a [@bits 8] (** R6: CSR 0x0F, what cnt_op 3 loads (reset 8) *)
    ; crc_cfg : 'a [@bits 3] (** R7: CSR 0x1F {src 2, mode 1:0} *)
    ; rx_group : 'a [@bits 5] (** R8: CSR 0x2C {width code 4:3, base 2:0} *)
    ; rx_map : 'a [@bits 40] (** G2: CSRs 0x30..0x37, entry r in bits 5r+4:5r *)
    ; keep_chg : 'a (** M1: CSR 0x2D bit 0, keep unused unwatched changes in EVAL *)
    ; stress_mode : 'a [@bits 2] (** V6: one stress mode per context, A's: CSR 0x02 bits 7:6 *)
    ; stress_mode_b : 'a [@bits 2] (** CSR 0x50 bits 3:2 *)
        (** bridge: lane RX bytes go into the TX FIFO instead of the RX FIFO; host TX
            pushes are refused (host_err cause 6) *)
    ; rx_inv : 'a (** CSR 0x2D bit 2: RX shifts take the inverted pin levels *)
    ; par_run : 'a (** CSR 0x2D bit 3: flag 6 is the running parity of the shifted-in bits *)
    ; pre_entry : 'a (** CSR 0x2D bit 4: a clock reset on the way into a /N location counts at /N only *)
    ; trace_en : 'a (** V1: CSR 0x2D bit 5, latched at an accepted start *)
    ; trace_wrap : 'a (** V1: CSR 0x2D bit 6, keep the newest entries *)
    ; trace_mask : 'a [@bits 8] (** V1: CSR 0x2E, the pins whose changes make an entry *)
    ; match8 : 'a (** V3: CSR 0x2D bit 7, flags 7, 15 and 13 compare rx_sr with A, B and ~prev_rx *)
    ; match_b : 'a [@bits 8] (** V3: CSR 0x3D *)
    ; match_mask : 'a [@bits 8] (** V3: CSR 0x3F, 1 = the bit is compared *)
    ; spec_locs_we : 'a (** CSR 0x1E written (value [spec_locs]); taken while Idle *)
    ; spec_locs : 'a [@bits 8] (** V6: records in the spec region, 1..128 *)
    ; main_locs_we : 'a (** CSR 0x40 written (value [main_locs]); taken while Idle *)
    ; main_locs : 'a [@bits 7] (** V6: A's main records, 1..64; the overflow record of location l is record main_locs + l *)
    ; base_b_we : 'a (** CSR 0x41: B's first record *)
    ; main_b_we : 'a (** CSR 0x42: B's main records. Both take their value from [main_locs] *)
    ; pkt0 : 'a Pkt_cfg.t [@rtlprefix "pkt0_"]
    ; pkt1 : 'a Pkt_cfg.t [@rtlprefix "pkt1_"]
    ; pkt_req : 'a (** host packet byte access (SPI space 7), one per request *)
    ; pkt_we : 'a
    ; pkt_addr : 'a [@bits 12]
    ; pkt_wdata : 'a [@bits 8]
    ; tbl_en : 'a (** the data table (version 3; ENGINE.md, Data table): CSR 0x49 bit 7. Settings change only while Idle *)
    ; tbl_ro : 'a (** CSR 0x49 bit 6: stores write nothing *)
    ; tbl_size : 'a [@bits 4] (** CSR 0x49 bits 3:0: log2 of the size; 0 to 3 act as 4, 12 to 15 as 11 *)
    ; tbl_base : 'a [@bits 8] (** CSR 0x48: start / 16 *)
    ; tbl_we : 'a (** the host writes CSR 0x48 or 0x49 this cycle (refused while running) *)
    ; dual : 'a (** two contexts, A and B, on alternate clocks (ENGINE.md, Two contexts): CSR 0x50 bit 7. This and the next ones change only while Idle *)
    ; halt_both : 'a (** a halt in one context stops the other *)
    ; cov_wait : 'a (** a coverage update that finds the memory busy may wait (rule 21) *)
    ; role_b : 'a [@bits 2]
    ; start_loc_b : 'a [@bits 6]
    ; recover_loc_b : 'a [@bits 6]
    ; own : 'a [@bits 8] (** CSR 0x51: 1 = the pin is B's *)
    ; owners : 'a [@bits 6] (** CSR 0x52, 1 = B's: TX FIFO 0, RX FIFO 1, lane 0 2, lane 1 3, table 4, byte CRC 5 *)
    ; two_we : 'a (** the host writes CSR 0x50 to 0x52 or 0x43 to 0x47 this clock (refused while running) *)
    ; alt_a : 'a [@bits 8] (** F3 (ENGINE.md, More pins): CSR 0x43, logical pin p of A reads ui[3 + p] or wire p - 5 *)
    ; alt_b : 'a [@bits 8] (** CSR 0x44 *)
    ; out_sel : 'a [@bits 16] (** CSRs 0x45 and 0x46: per output uo[4 + k] {on, context, logical pin 2} *)
    ; wire_own : 'a [@bits 3] (** CSR 0x47: 1 = B sets the wire *)
    }
  [@@deriving hardcaml]
end

module Status = struct
  type 'a t =
    { running : 'a
    ; in_entry : 'a
    ; cur_loc : 'a [@bits 6]
    ; accepting : 'a
    ; taken : 'a (** pulse, one cycle after the edge fired *)
    ; taken_edge : 'a [@bits 2]
    ; viol : 'a (** pulse, one cycle after the violation was seen (uo[2]) *)
    ; viol_kind : 'a [@bits 2] (** 0 AMBIGUOUS, 1 UNEXPECTED, 2 TIMEOUT, 3 both *)
    ; timestamp : 'a [@bits 32]
    ; tx_full : 'a
    ; tx_empty : 'a
    ; rx_data : 'a [@bits 8]
    ; rx_empty : 'a
    ; vlog_data : 'a [@bits 48] (** {timestamp 32, loc 6, kind 2, pins 8} *)
    ; vlog_empty : 'a
    ; cov_rdata : 'a [@bits 32] (** {count 8, min 12, max 12} *)
    ; irq : 'a
    ; halted_viol : 'a
    ; rx_overflow : 'a
    ; vlog_overflow : 'a
    ; cov_overrun : 'a
    ; host_err : 'a (** sticky: a host access was refused (ENGINE.md, Host access rules) *)
    ; host_err_cause : 'a [@bits 3]
        (** first cause: 1 store or spec_locs write, 2 coverage, 3 lane CSR, 4 start while
            the image is invalid or at a location outside the spec, 5 access during the
            image check, 6 TX push while bridging, 7 packet access refused *)
    ; lane_active : 'a [@bits 2] (** lane l is Armed or Run *)
    ; image_valid : 'a (** the store passed the last image check; start needs it *)
    ; verify_busy : 'a (** the image check sweep is running *)
    ; tx_collision : 'a (** sticky: the engine and a lane popped TX in one cycle *)
    ; tx_underrun : 'a (** sticky: the engine or a lane loaded from an empty TX FIFO (or packet head) *)
    ; digest : 'a [@bits 32] (** signature of every taken edge and violation since start (CSRs 0x38-0x3B) *)
    ; trip : 'a [@bits 4]
        (** sticky proof tripwires (CSR 0x3C): 0 the Check role drives a pin, 1 an open-drain
            pin is driven high, 2 an illegal phase or beat, 3 a FIFO count out of range *)
    ; drops : 'a [@bits 40]
        (** saturating drop counters, 8 bits each from bit 0: RX lane 0, RX lane 1, RX
            engine, violation log, coverage *)
    ; lane_status : 'a [@bits 16]
        (** per lane, lane 1 in the high byte: {done, crc_ok, sync_hit, error, 0, kind 3} *)
    ; pkt_busy : 'a (** a host packet request waits or its read is in flight *)
    ; pkt_rdata : 'a [@bits 8] (** the last host packet read *)
    ; pkt_cnt : 'a [@bits 24] (** per lane, lane 1 high: bytes moved since GO *)
    ; cnt : 'a [@bits 8] (** R6: the bit counter (CSR 0x29) *)
    ; crc : 'a [@bits 16] (** R7: the byte CRC unit (CSRs 0x2A-0x2B) *)
    ; spec_locs : 'a [@bits 8] (** 1..128 records *)
    ; main_locs : 'a [@bits 7] (** 1..64 *)
    ; base_b : 'a [@bits 7]
    ; main_b : 'a [@bits 7]
    ; trace_ptr : 'a [@bits 8] (** V1: entries written since start, modulo 256 (CSR 0x2F) *)
    ; trace_full : 'a (** at least 256 (CSR 0x3D bit 7) *)
    ; trace_wrapped : 'a (** more than 256 (CSR 0x3D bit 6) *)
    ; tbl_late : 'a (** the data table: a load came too early, or a store was dropped or refused (CSR 0x4A bit 7) *)
    ; tbl_drops : 'a [@bits 4] (** stores dropped or refused since start, stops at 15 *)
    ; busy : 'a (** a context runs ([running], [in_entry], [cur_loc], [accepting] and [halted_viol] are A's) *)
    ; running_b : 'a (** B's status, 0 with one context: CSRs 0x55 and 0x56 *)
    ; halted_viol_b : 'a
    ; accepting_b : 'a
    ; in_entry_b : 'a
    ; cur_loc_b : 'a [@bits 6]
    ; own_err : 'a (** sticky: a spec used something it does not own (CSR 0x57) *)
    ; own_err_what : 'a [@bits 4] (** the first case: {context, part 3} *)
    }
  [@@deriving hardcaml]
end

(** Single-port SRAM side: one access per cycle, like the IHP 1P macros. *)
module Ram_out = struct
  type 'a t =
    { rec_addr : 'a [@bits 8]
    ; rec_re : 'a
    ; rec_we : 'a
    ; rec_wdata : 'a [@bits 128]
    ; rec_bm : 'a [@bits 16] (** one bit per byte of rec_wdata, one-hot in a write *)
    ; cov_addr : 'a [@bits 8]
    ; cov_re : 'a
    ; cov_we : 'a
    ; cov_wdata : 'a [@bits 32]
    }
  [@@deriving hardcaml]
end

module Ram_in = struct
  type 'a t =
    { rec_rdata : 'a [@bits 128]
    ; cov_rdata : 'a [@bits 32]
    }
  [@@deriving hardcaml]
end

module I = struct
  type 'a t =
    { clock : 'a
    ; clear : 'a
    ; pins_in : 'a [@bits 8]
    ; pins_hn : 'a [@bits 8]
      (** the pads sampled on the falling clock edge, in the chip wrapper (WO-3.3) *)
    ; ui_in : 'a [@bits 5] (** F3: ui[3..7] *)
    ; host : 'a Host_in.t [@rtlprefix "host_"]
    ; ram : 'a Ram_in.t [@rtlprefix "ram_"]
    }
  [@@deriving hardcaml]
end

module O = struct
  type 'a t =
    { pins_out : 'a [@bits 8]
    ; pins_oe : 'a [@bits 8]
    ; uo_on : 'a [@bits 4] (** F3: uo[4 + k] shows a logical pin, with the level in uo_val; else the debug nibble *)
    ; uo_val : 'a [@bits 4]
    ; status : 'a Status.t [@rtlprefix "st_"]
    ; ram : 'a Ram_out.t [@rtlprefix "ram_"]
    }
  [@@deriving hardcaml]
end

(** Register FIFO: push when full is dropped, pop when empty is ignored, [q] shows
    the head combinationally. *)
(** FIFO depths (ENGINE.md, Limits): TX and RX 32 bytes since review F2 (2026-11-14; 8
    before), the violation log 4 entries since version 3 (8 before; 48 bits each, the costly one). *)
let data_fifo_depth = 16
let vlog_depth = 4

let small_fifo spec ~depth ~push ~pop ~d =
  let ab = Int.ceil_log2 depth in
  let used = wire (ab + 1) in
  let full = used ==:. depth in
  let empty = used ==:. 0 in
  let do_push = push &: ~:full in
  let do_pop = pop &: ~:empty in
  let wp = reg_fb spec ~width:ab ~f:(fun x -> mux2 do_push (x +:. 1) x) in
  let rp = reg_fb spec ~width:ab ~f:(fun x -> mux2 do_pop (x +:. 1) x) in
  (* +1 / -1 are computed from flops; push and pop only select *)
  used
  <== reg
        spec
        (mux2 (do_push ^: do_pop) (mux2 do_push (used +:. 1) (used -:. 1)) used);
  let mem = List.init depth ~f:(fun k -> reg spec ~enable:(do_push &: (wp ==:. k)) d) in
  mux rp mem, empty, full, push &: full, used
;;

(** The RX FIFO with a committed count (R5, ENGINE.md, RX frame commit): the host sees
    [rc] bytes (empty, pop, watermark), [full] counts all [used]. [commit] makes every byte
    in the FIFO after this cycle's push committed; [rewind] (only with [mode]) drops the
    uncommitted ones, this cycle's push included. Without [mode], [rc] follows [used]. *)
let rx_commit_fifo spec ~depth ~push ~pop ~d ~commit ~rewind ~mode =
  let ab = Int.ceil_log2 depth in
  let used = wire (ab + 1) in
  let rc = wire (ab + 1) in
  let full = used ==:. depth in
  let hempty = rc ==:. 0 in
  let do_push = push &: ~:full in
  let do_pop = pop &: ~:hempty in
  let wr = do_push &: ~:rewind in
  let rp = reg_fb spec ~width:ab ~f:(fun x -> mux2 do_pop (x +:. 1) x) in
  let wp = wire ab in
  wp <== reg spec (mux2 rewind (rp +: select rc (ab - 1) 0) (mux2 wr (wp +:. 1) wp));
  let used_next = mux2 (wr ^: do_pop) (mux2 wr (used +:. 1) (used -:. 1)) used in
  let rc_pop = mux2 do_pop (rc -:. 1) rc in
  used <== reg spec (mux2 rewind rc_pop used_next);
  rc <== reg spec (mux2 (~:mode |: (commit &: ~:rewind)) used_next rc_pop);
  let mem = List.init depth ~f:(fun k -> reg spec ~enable:(wr &: (wp ==:. k)) d) in
  (* names for formal P21 *)
  ignore (rc -- "f_rx_rc" : Signal.t);
  ignore (used -- "f_rx_used" : Signal.t);
  let bad = (used >:. depth) |: (rc >: used) in
  mux rp mem, hempty, full, push &: full, rc, bad
;;

let phase_idle = 0
let phase_fetch = 1
let phase_eval = 2
let phase_compute = 3
let age_bits = 4
let c2 n = Signal.of_int ~width:2 n

(** Bit lanes in the chip (1 or 2; ENGINE.md). *)
let num_lanes = 2

(** One lane's packet unit (ENGINE.md, Packet mode). *)
type pkt_unit =
  { pl : int
  ; o : Signal.t Lane.O.t
  ; p : Always.Variable.t (** bytes moved since GO *)
  ; on : Always.Variable.t (** TX: GO seen, no END, reset or stop since *)
  ; hv : Always.Variable.t (** TX head register full *)
  ; hd : Always.Variable.t
  ; infl : Always.Variable.t (** TX: a read granted last cycle *)
  ; wv : Always.Variable.t (** RX write register full *)
  ; wa : Always.Variable.t
  ; wd : Always.Variable.t
  ; addr : Signal.t (** pkt_start + p, 13 bits *)
  ; room : Signal.t (** that byte is in the lane's region and above the spec *)
  ; tx_req : Signal.t
  ; rx_req : Signal.t
  }

let create (_ : Scope.t) (i : _ I.t) : _ O.t =
  let h = i.host in
  let spec = Reg_spec.create ~clock:i.clock ~reset:i.clear () in
  let open Always in
  let rv w = Variable.reg spec ~width:w in
  (* ---- two contexts (ENGINE.md, Two contexts) ----
     With [dual] = 1 the state of a context goes round two registers in series, so each context finds its own in its turn and the
     logic between them is used by both. With [dual] = 0 the second register is not read. *)
  let dual = h.dual in
  let slot = (dual &: reg_fb spec ~width:1 ~f:(fun x -> dual &: ~:x)) -- "f_slot" in
  let regc2 d =
    let first = reg spec d in
    mux2 dual (reg spec first) first, first
  in
  let regc d = fst (regc2 d) in
  (* names for formal P55: every register pair of the two contexts, so that a new one is in the proof by itself *)
  let pairs = ref 0 in
  let rvc w =
    let value = wire w in
    let v =
      Variable.read_as ~value ~make:(fun next ->
        let mine, other = regc2 next in
        value <== mine;
        ignore (value -- Printf.sprintf "x_v%d" !pairs : Signal.t);
        ignore (other -- Printf.sprintf "x_o%d" !pairs : Signal.t);
        Int.incr pairs;
        other)
    in
    v
  in
  (* a register per context, for what the outside sees in every clock: [bank], A's and B's *)
  let rvb w =
    let value = wire w in
    let a = wire w and b = wire w in
    let v =
      Variable.read_as ~value ~make:(fun next ->
        a <== reg spec ~enable:~:slot next;
        b <== reg spec ~enable:slot next;
        value <== mux2 slot b a;
        a)
    in
    v, a, b
  in
  let of_a (v : Variable.t) = mux2 slot v.other v.value in
  let of_b (v : Variable.t) = mux2 slot v.value v.other in
  (* the part (or its bit of [owners]) belongs to the context whose turn it is *)
  let owns part = ~:(dual &: (h.owners.:(part) ^: slot)) in
  let own_tx = owns 0 and own_rx = owns 1 and own_tbl = owns 4 and own_crc = owns 5 in
  let own_lane l = owns (2 + l) in
  (* F3.5: the code of output k *)
  let out_code k = select h.out_sel ((4 * k) + 3) (4 * k) in
  (* the uio pins the context owns, and (F3.6) the logical pins of it that an output shows *)
  let my_pins =
    let shown p =
      if p > 3 then gnd
      else reduce ~f:( |: ) (List.init 4 ~f:(fun k -> let c = out_code k in c.:(3) &: (c.:(2) ==: slot) &: (select c 1 0 ==:. p)))
    in
    ~:(repeat dual 8 &: (h.own ^: repeat slot 8)) |: concat_lsb (List.init 8 ~f:shown)
  in
  (* the lane's owner has the FIFO too *)
  let lane_has part l = ~:(dual &: (h.owners.:(part) ^: h.owners.:(2 + l))) in
  let halt_now = wire 1 in
  let stop_now = h.stop |: (dual &: reg spec h.stop) in
  let halted_last = dual &: reg spec halt_now in
  let stop_me = (stop_now |: (halted_last &: h.halt_both)) -- "f_stop_me" in
  (* ---- pin input stage: 2-flop synchroniser and change detect ---- *)
  let sync1 = reg spec i.pins_in in
  let pins_c = reg spec sync1 in
  (* the half-cycle sample's rising-edge flop, aligned with sync1 (the lanes register
     their data pin from both) *)
  let hsync = reg spec i.pins_hn in
  let pins_q = reg spec pins_c in
  let chg_clk = pins_c ^: pins_q in
  (* F3: what a logical pin with [alt] = 1 reads: ui[3..7] behind two flops, and the wires, which are flops of this clock. The wires' past
     samples are 0 after a clock with both contexts Idle, as the wires are, so that a run never sees them go back to 0 *)
  let chip_idle = wire 1 in
  let wires = rv 3 in
  let ui_1 = reg spec i.ui_in in
  let ui_s = reg spec ui_1 in
  let past w = reg spec (concat_msb [ mux2 chip_idle (zero 3) (select w 7 5); select w 4 0 ]) in
  let more = concat_msb [ wires.value; ui_s ] in
  let more_q = past more in
  let alt = mux2 slot h.alt_b h.alt_a -- "f_alt" in
  let through alt pins more = (pins &: ~:alt) |: (more &: alt) in
  let pins_s = through alt pins_c more in
  (* a context compares with the pins of its own last turn (rule 2a), both through the present [alt] (F3.3) *)
  let chg_now = pins_s ^: through alt (mux2 dual (reg spec pins_q) pins_q) (mux2 dual (past more_q) more_q) in
  (* ---- state ---- *)
  let phase = rvc 2 in
  let beat = rvc 3 in
  let cur_loc = rvc 6 in
  (* a register per context like the pins, so that tripwire 0 always compares a role with its own pins *)
  let role, _, _ = rvb 2 in
  let rec_b = List.init beats ~f:(fun _ -> rvc beat_bits) in
  let changed = rvc 8 in
  let clocks = List.init 3 ~f:(fun _ -> rvc clock_bits) in
  ignore ((List.hd_exn clocks).other -- "ck0_reg" : Signal.t); (* test_compute.ml sets it *)
  let pout, pout_a, pout_b = rvb 8 in
  let poe, poe_a, poe_b = rvb 8 in
  let tx_sr = rvc 8 in
  let rx_sr = rvc 8 in
  let prev_rx = rvc 8 in (* V3: the byte of the last engine RX push *)
  let rx_n = rvc 4 in
  let rx_msb = rvc 1 in
  let cnt = rvc 8 in
  (* R7: the byte CRC unit (ENGINE.md, Byte CRC / checksum unit) *)
  let crc_reg = rv 16 in
  let crc_good = rv 1 in
  let crc_fresh = rv 1 in
  let lfsr =
    Variable.reg (Reg_spec.override spec ~reset_to:(of_int ~width:16 0xACE1)) ~width:16
  in
  let to_logged = rvc 1 in
  let halted_viol, halted_a, halted_b = rvb 1 in
  let irq_flag = rv 1 in
  let rx_ovf = rv 1 in
  let vlog_ovf = rv 1 in
  let cov_ovr = rv 1 in
  let timestamp = reg_fb spec ~width:32 ~f:(fun t -> t +:. 1) -- "ts_reg" in
  (* the chip is Idle when both contexts are *)
  let in_idle = phase.value ==:. phase_idle &: (~:dual |: (phase.other ==:. phase_idle)) in
  chip_idle <== in_idle;
  let in_fetch = phase.value ==:. phase_fetch in
  let in_eval = phase.value ==:. phase_eval in
  let in_compute = phase.value ==:. phase_compute in
  (* the store's word comes one clock after the read, in the other context's turn: it is held for one more *)
  let rec_rd = mux2 dual (reg spec i.ram.rec_rdata) i.ram.rec_rdata in
  (* ---- the active record (flops) ---- *)
  let record = concat_lsb (List.map rec_b ~f:(fun v -> v.value)) in
  ignore (record -- "f_rec" : Signal.t);
  let module Dec = Compact.Dec (Signal) in
  let hdr = Dec.header record in
  let ovf = record.:(Compact.ovf_bit) in
  (* late overflow: a location with an overflow record is entered after 3 cycles like any other; edges 2 and 3
     are read in its first two EVAL cycles (beats 3 and 4) and count from the third. Until then changes stay
     latched and age as in FETCH, and nothing is judged a violation *)
  let late = (if Layout.padded then gnd else in_eval &: ovf &: (beat.value <:. 5)) -- "f_late" in
  let loading = in_fetch |: late in
  let edges =
    List.init num_edges ~f:(fun k ->
      let lo = Compact.edge_lsb k in
      let e = Dec.edge (select record (lo + Compact.edge_bits - 1) lo) in
      { e with stress = mux2 slot h.stress_mode_b h.stress_mode; valid = (if k >= 2 then e.valid &: ovf &: ~:late else e.valid) })
  in
  let clock_v = List.map clocks ~f:(fun c -> c.value) in
  let clk_of sel = mux sel (clock_v @ [ List.nth_exn clock_v 2 ]) in
  (* ---- FIFOs ---- *)
  let tx_pop = wire 1 in
  (* bridge (rx_to_tx): a lane's RX byte goes into the TX FIFO; the host's TX push is
     refused then *)
  let br_push = wire 1 in
  let br_d = wire 8 in
  (* R3: 9-bit entries, bit 8 the frame-end mark (bridge pushes are unmarked) *)
  let tx_q9, tx_empty, tx_full, _, tx_used =
    small_fifo
      spec
      ~depth:data_fifo_depth
      ~push:(br_push |: (h.tx_push &: ~:(h.rx_to_tx)))
      ~pop:tx_pop
      ~d:(mux2 br_push (concat_msb [ gnd; br_d ]) (concat_msb [ h.tx_mark; h.tx_data ]))
  in
  let tx_q = select tx_q9 7 0 in
  let tx_last = rvc 1 in
  (* names for formal P20; every reader takes the mark from the named net, so that a cut there reaches them all *)
  let tx_q9 = concat_msb [ tx_q9.:(8) -- "f_tx_head_mark"; tx_q ] in
  (* the FIFO as this context sees it: empty for the one that does not own it (rule 8) *)
  let my_empty = tx_empty |: ~:own_tx in
  ignore (tx_empty -- "f_tx_empty" : Signal.t);
  let rx_push = wire 1 in
  let rx_push_d = wire 8 in
  let rx_commit_now = wire 1 in
  let rx_rewind = wire 1 in
  let rx_q, rx_empty, rx_full, rx_drop, rx_used, rx_bad =
    rx_commit_fifo
      spec
      ~depth:data_fifo_depth
      ~push:rx_push
      ~pop:h.rx_pop
      ~d:rx_push_d
      ~commit:rx_commit_now
      ~rewind:rx_rewind
      ~mode:h.rx_commit
  in
  (* ---- bit lanes ---- *)
  let lane_cmd = wire 3 in
  ignore (lane_cmd -- "f_lane_cmd" : Signal.t);
  let cmd_is k = lane_cmd ==:. k in
  (* a command reaches only the lanes of the context that gives it; a halted context's lanes are reset in the clock after (rule 15a) *)
  let lane_go l = own_lane l &: cmd_is (Lane_cmd.go l) in
  let lane_end l = own_lane l &: cmd_is (Lane_cmd.end_ l) in
  let lane_crc l = own_lane l &: cmd_is (Lane_cmd.crc l) in
  let lane_reset l =
    own_lane l &: cmd_is Lane_cmd.reset |: stop_now |: (halted_last &: (h.halt_both |: ~:(own_lane l)))
  in
  (* packet mode (ENGINE.md, Packet mode): per lane, the head register a TX lane loads
     from, and whether it may start; assigned by the packet unit below *)
  let pkt_cfg l = if l = 0 then h.pkt0 else h.pkt1 in
  let lane_dir l = (if l = 0 then h.lane0 else h.lane1).Lane_cfg.dir in
  let pkt_tx l = (pkt_cfg l).Pkt_cfg.en &: ~:(lane_dir l) in
  let pkt_rx l = (pkt_cfg l).Pkt_cfg.en &: lane_dir l in
  let pkt_head = List.init num_lanes ~f:(fun _ -> wire 8) in
  let pkt_hv = List.init num_lanes ~f:(fun _ -> wire 1) in
  let pkt_ready = List.init num_lanes ~f:(fun _ -> wire 1) in
  let pkt_drop = List.init 2 ~f:(fun _ -> wire 1) in
  let pkt_busy = wire 1 in
  let spec_locs = Variable.reg (Reg_spec.override spec ~reset_to:(of_int ~width:8 128)) ~width:8 in
  let main_locs = Variable.reg (Reg_spec.override spec ~reset_to:(of_int ~width:7 64)) ~width:7 in
  let spec_end = concat_msb [ spec_locs.value; zero 5 ] in
  (* each context has its own records: A's from 0, B's from [base_b] *)
  let base_b = rv 7 in
  let main_b = Variable.reg (Reg_spec.override spec ~reset_to:(of_int ~width:7 64)) ~width:7 in
  let rec_main = uresize cur_loc.value 7 +: mux2 slot base_b.value (zero 7) in
  let rec_ovf = rec_main +: mux2 slot main_b.value main_locs.value in
  (* V2: the clock strobes on their way to the lane that samples by them; bit k is from
     k + 1 cycles ago (ENGINE.md, Lane clock output) *)
  let strobe_now = wire 1 in
  let strobe_drop = wire 1 in
  let strobes = rv 8 in
  compile [ strobes <-- mux2 strobe_drop (zero 8) (concat_msb [ select strobes.value 6 0; strobe_now ]) ];
  ignore (strobes.value -- "f_strobes" : Signal.t);
  let lanes =
    List.init num_lanes ~f:(fun l ->
      Lane.create
        (Scope.create ~flatten_design:true ())
        { Lane.I.clock = i.clock
        ; clear = i.clear
        ; cfg = (if l = 0 then h.lane0 else h.lane1)
        ; go = lane_go l
        ; end_ = lane_end l
        ; crc_cmd = lane_crc l
        ; reset = lane_reset l
        ; sync1 = through (mux2 (dual &: h.owners.:(2 + l)) h.alt_b h.alt_a) sync1 (concat_msb [ wires.value; ui_1 ])
        ; hsync
        ; tx_head = mux2 (pkt_tx l) (List.nth_exn pkt_head l) tx_q
        ; tx_empty = mux2 (pkt_tx l) ~:(List.nth_exn pkt_hv l) (tx_empty |: ~:(lane_has 0 l))
        ; pkt_tx = pkt_tx l
        ; pkt_ready = List.nth_exn pkt_ready l
        ; samp =
            mux (if l = 0 then h.lane0 else h.lane1).Lane_cfg.samp_dly (bits_lsb strobes.value)
            -- Printf.sprintf "f_samp%d" l
        })
  in
  strobe_now <== reduce ~f:( |: ) (List.mapi lanes ~f:(fun l o -> o.Lane.O.strobe -- Printf.sprintf "f_strobe%d" l));
  strobe_drop
  <== (lane_reset 0
       |: lane_reset 1
       |: reduce
            ~f:( |: )
            (List.init num_lanes ~f:(fun l ->
               let c = if l = 0 then h.lane0 else h.lane1 in
               lane_go l &: c.Lane_cfg.dir &: c.Lane_cfg.samp_lane)));
  let lane_flags =
    List.init 2 ~f:(fun l ->
      match List.nth lanes l with
      | Some (o : _ Lane.O.t) -> List.map [ o.done_; o.crc_ok; o.sync_hit; o.error ] ~f:(fun f -> f &: own_lane l)
      | None -> [ gnd; gnd; gnd; gnd ])
    |> List.concat
  in
  let lane_out l = match List.nth lanes l with Some (o : _ Lane.O.t) -> o.out | None -> vdd in
  let vlog_push = wire 1 in
  let vlog_d = wire 48 in
  let vlog_q, vlog_empty, _, vlog_drop, _ =
    small_fifo spec ~depth:vlog_depth ~push:vlog_push ~pop:h.vlog_pop ~d:vlog_d
  in
  (* ---- guard evaluation ---- *)
  (* flag 6: the parity of rx_sr (ENGINE.md, 2026-12-05; was lfsr[0]) *)
  (* par_run (CSR 0x2D bit 3): the running parity of every bit shifted in since the last
     start, crc_init edge or committing push. The last shift's bits wait one cycle in
     par_g, so the group's XOR tree starts at flops, as rx_sr's does *)
  let par_r = rvc 1 in
  let par_g = rvc 8 in
  let xor_all v = reduce ~f:( ^: ) (bits_lsb v) in
  let par_now = par_r.value ^: xor_all par_g.value in
  let rx_parity = mux2 h.par_run par_now (xor_all rx_sr.value) in
  (* named at the flag mux input for formal P16 (an unused named wire is dropped) *)
  let flag6 = rx_parity -- "f_flag6" in
  ignore (rx_sr.value -- "f_rx_sr" : Signal.t);
  (* V3 (ENGINE.md, Byte compares): flags 7, 15 and 13. The value and mask of flag 7 are chosen
     from host registers, so its path from rx_sr is one masked compare in both modes: the old
     compare (bits 7:1 with match_addr[6:0]) is value match_addr << 1 with mask 0xFE *)
  let rx_is value mask = (rx_sr.value ^: value) &: mask ==:. 0 in
  let match_a =
    rx_is
      (mux2 h.match8 h.match_addr (concat_msb [ select h.match_addr 6 0; gnd ]))
      (mux2 h.match8 h.match_mask (of_int ~width:8 0xFE))
  in
  let match_b = rx_is h.match_b h.match_mask in
  let match_inv = rx_is ~:(prev_rx.value) h.match_mask in
  let flags =
    [ vdd
    ; cnt.value ==:. 0
    ; tx_sr.value.:(0)
    ; rx_sr.value.:(0)
    ; my_empty
    ; rx_full &: own_rx
    ; flag6
    ; match_a -- "f_match_a"
    ]
    @ List.mapi lane_flags ~f:(fun k f ->
      (* R7: flag 14 reads the byte CRC unit's check while it is on *)
      if k = 6
      then mux2 (select h.crc_cfg 1 0 <>:. 0) (crc_good.value &: own_crc) f
      else if k = 5
      then mux2 h.match8 match_inv f -- "f_flag13"
      else if k = 7
      then mux2 h.match8 match_b f -- "f_flag15"
      else f)
  in
  (* M1 (ENGINE.md, Kept changes): with keep_chg, an unwatched change that no taken edge
     used stays visible in the later EVAL cycles of the same visit, until an edge uses it *)
  let kept = wire 8 in
  let changed_all = changed.value |: chg_now |: (kept &: repeat in_eval 8) in
  let is_stress = role.value ==:. Role.stress in
  (* prescaler: a free-running 9-bit counter, 0 at start; with /N the clocks count in
     cycles where its low log2 N bits are all 1 *)
  let pre = rvc 9 in
  let tick =
    mux
      hdr.prescale
      [ vdd
      ; select pre.value 2 0 ==:. 7
      ; select pre.value 5 0 ==:. 63
      ; pre.value ==:. 511
      ]
  in
  (* each pin keeps the age of its latched change (cycles since it was seen) *)
  let ages = List.init 8 ~f:(fun _ -> rvc age_bits) in
  (* and its tick age: the clock increments since then (R1, 2026-12-06; = age at /1) *)
  let tages = List.init 8 ~f:(fun _ -> rvc age_bits) in
  (* pre_entry (CSR 0x2D bit 4): the cycle in which FETCH starts to count at the new
     record's rate (beat 2), if that has a prescaler. The ages of
     changes already latched restart there, as the clocks the entering edge reset do *)
  let pre_fix = h.pre_entry &: in_fetch &: (beat.value ==:. 2) &: (hdr.prescale <>:. 0) in
  ignore (pre_fix -- "f_pre_fix" : Signal.t);
  let tage_fetch =
    List.mapi tages ~f:(fun p a ->
      mux2 (pre_fix &: (chg_now.:(p) |: changed.value.:(p))) (uresize tick age_bits)
      @@ mux2
        (chg_now.:(p) &: ~:(changed.value.:(p)))
        (uresize tick age_bits)
        (mux2 (changed.value.:(p) &: (a.value <>:. age_max) &: tick) (a.value +:. 1) a.value))
  in
  let max3 l =
    tree l ~arity:2 ~f:(function
      | [ a ] -> a
      | [ a; b ] -> mux2 (a >: b) a b
      | _ -> assert false)
  in
  (* A pin change is judged against the clocks as they were when it was seen: an edge
     waiting on a change is judged with v = max(clock - age, 0), age = the earliest
     matching latched change; a saturated clock stays saturated (ENGINE.md).

     Ages are only nonzero in the first EVAL cycle after FETCH, so the subtract is kept
     out of the EVAL loop: every cycle computes, from the record, ages and change
     latches as they will be next cycle, each edge's age and lo + age, hi + age into
     registers. EVAL then compares the raw clock with them:
       lo <= v <= hi  <=>  (clock >= lo + age | lo = 0) & clock <= hi + age
       v = x          <=>  clock = x + age | (x = 0 & clock < age) *)
  (* a field of the next record, muxed from its beat (no field crosses a beat), so only the
     bits the window registers read are built (Verilator UNUSEDSIGNAL, 2026-12-13) *)
  let field_next ~lsb ~width =
    let k = lsb / beat_bits and o = lsb % beat_bits in
    assert (o + width <= beat_bits);
    let sel s = select s (o + width - 1) o in
    mux2 (loading &: (beat.value ==:. k + 1)) (sel rec_rd) (sel (List.nth_exn rec_b k).value)
  in
  let edges_next =
    List.init num_edges ~f:(fun k ->
      let f off width = field_next ~lsb:(Compact.edge_lsb k + off) ~width in
      let lo, hi = Dec.window ~lo:(f 8 15) ~hi:(f 23 15) ~scale:(f 38 1) in
      f 0 8, lo, hi)
  in
  (* in FETCH a latched change ages, a new one starts; EVAL clears them *)
  let taged_next = List.mapi tage_fetch ~f:(fun p a -> mux2 (loading &: changed_all.:(p)) a (zero age_bits)) in
  let adj =
    List.map edges_next ~f:(fun (chg_mask, lo, hi) ->
      let age_next =
        List.mapi taged_next ~f:(fun p a -> mux2 chg_mask.:(p) a (zero age_bits)) |> max3
      in
      let a17 = uresize age_next (clock_bits + 1) in
      ( regc age_next
      , regc (uresize lo (clock_bits + 1) +: a17)
      , regc (uresize hi (clock_bits + 1) +: a17) ))
  in
  (* R3: flag 0 inverted reads tx_last; input 0 is ~(that code & tx_last), from
     registers, so the flag mux and its inversion stay as they were *)
  let dat_ok_of (e : Signal.t Edge.t) =
    let flags_e =
      (~:((e.flag ==:. 0) &: e.flag_inv &: tx_last.value)) :: List.tl_exn flags
    in
    mux e.flag flags_e ^: e.flag_inv
  in
  let dat_oks = List.map edges ~f:dat_ok_of in
  (* Stress 3: B draws from other bits of the one LFSR, the same sequence 33,091 clocks away (rule 2c) *)
  let draw = mux2 slot (select lfsr.value 15 12 ^: select lfsr.value 7 4) (select lfsr.value 3 0) in
  let fire_of (e : Signal.t Edge.t) dat_ok (age, lo_adj, hi_adj) =
    let c = clk_of e.clk in
    let c17 = uresize c (clock_bits + 1) in
    let sat = c ==:. 0xFFFF in
    let c_lt_age = c <: uresize age clock_bits in
    let v_eq x x_adj = mux2 sat (x ==:. 0xFFFF) (c17 ==: x_adj |: (x ==:. 0 &: c_lt_age)) in
    let pin_ok = (pins_s ^: e.pin_val) &: e.pin_mask ==:. 0 in
    let chg_ok = e.chg_mask ==:. 0 |: (changed_all &: e.chg_mask <>:. 0) in
    let win_ok =
      mux2 sat (e.hi ==:. 0xFFFF) ((c17 >=: lo_adj |: (e.lo ==:. 0)) &: (c17 <=: hi_adj))
    in
    let str_ok =
      ~:is_stress
      |: (e.hi ==:. 0xFFFF)
      |: mux
           e.stress
           [ vdd
           ; v_eq e.lo lo_adj
           ; v_eq e.hi hi_adj
           ; draw ==:. 0 |: v_eq e.hi hi_adj
           ]
    in
    e.valid &: pin_ok &: chg_ok &: win_ok &: dat_ok &: str_ok
  in
  (* AMBIGUOUS (ENGINE.md, Pins): a relevant pin that changed more than once before
     EVAL. multi is set in FETCH; a change in the first EVAL cycle on a pin whose change
     is already latched counts too. Edges waiting on such a pin cannot fire; with any
     ambiguity only the continue policy lets an edge fire. *)
  let multi = rvc 8 in
  (* age of each pin's second change (the AMBIGUOUS timestamp) *)
  let ages2 = List.init 8 ~f:(fun _ -> rvc age_bits) in
  let multi_eff = multi.value |: (changed.value &: chg_now) in
  (* named here and used below, so the f_valid probes stay in the netlist (N27) *)
  let valids = List.mapi edges ~f:(fun k e -> e.valid -- Printf.sprintf "f_valid%d" k) in
  let relevant =
    reduce ~f:( |: ) (hdr.watch :: List.map2_exn edges valids ~f:(fun e v -> mux2 v e.chg_mask (zero 8)))
  in
  let amb_pins = multi_eff &: relevant in
  let amb_now = in_eval &: ~:late &: (amb_pins <>:. 0) in
  let may_fire = mux2 late (amb_pins ==:. 0) (~:amb_now |: (hdr.policy ==:. Policy.continue)) in
  (* in the late cycles an edge may not hide a watched change that it does not use, and a self-loop that
     waits on a change is judged when the record is complete *)
  let late_ok (e : Signal.t Edge.t) =
    ~:late
    |: ((changed.value &: hdr.watch &: ~:(e.chg_mask) ==:. 0)
        &: ((e.chg_mask ==:. 0) |: (e.target <>: cur_loc.value)))
  in
  let fires =
    List.map3_exn edges dat_oks adj ~f:(fun e d a ->
      in_eval &: fire_of e d a &: (e.chg_mask &: multi_eff ==:. 0) &: may_fire &: late_ok e)
  in
  let any_fire = reduce ~f:( |: ) fires in
  (* a late cycle's edge leaves the location (edges 0 and 1 alone count there; each target is compared before the winner is known) *)
  let late_leaves =
    match fires, List.map edges ~f:(fun e -> e.Edge.target <>: cur_loc.value) with
    | f0 :: f1 :: _, l0 :: l1 :: _ -> (mux2 f0 l0 (f1 &: l1)) -- "f_late_leaves"
    | _ -> assert false
  in
  let winner =
    match fires with
    | [ f0; f1; f2; _ ] ->
      mux2 f0 (of_int ~width:2 0) (mux2 f1 (of_int ~width:2 1) (mux2 f2 (of_int ~width:2 2) (of_int ~width:2 3)))
    | _ -> assert false
  in
  (* names for the formal properties (formal/spex_props.sv) *)
  List.iteri fires ~f:(fun k f -> ignore (f -- Printf.sprintf "f_fire%d" k : Signal.t));
  ignore (winner -- "f_winner" : Signal.t);
  ignore (changed_all -- "f_changed_all" : Signal.t);
  ignore (chg_now -- "f_chg_now" : Signal.t);
  ignore (in_eval -- "f_in_eval" : Signal.t);
  ignore (in_fetch -- "f_in_fetch" : Signal.t);
  ignore (hdr.watch -- "f_watch" : Signal.t);
  List.iteri edges ~f:(fun k e ->
    ignore (e.chg_mask -- Printf.sprintf "f_chgmask%d" k : Signal.t));
  let we = Edge.Of_signal.mux winner edges in
  (* ---- data table (version 3; ENGINE.md, Data table): the winning edge's operation ---- *)
  let tb_plain = h.tbl_en &: any_fire &: (we.rx_op ==:. Rx_op.none) &: ~:(we.tx_pin_en) in
  let tb_code k = tb_plain &: (select we.rx_pin 1 0 ==:. k) in
  let tb_home = tb_code Tbl_op.home -- "f_tb_home" in
  let tb_addr = tb_code Tbl_op.addr -- "f_tb_addr" in
  let tb_load =
    (tb_code Tbl_op.load &: ((we.tx_op ==:. Tx_op.load) |: (we.tx_op ==:. Tx_op.load_rev))) -- "f_tb_load"
  in
  (* a store's edge, without any_fire: only used where act_en is *)
  let tb_push = h.tbl_en &: we.rx_pin.:(2) &: (we.rx_op ==:. Rx_op.push) in
  let tb_store = (tb_push &: any_fire) -- "f_tb_store" in
  (* the operation counts only for the table's owner; another context's load gives 0xFF and its store nothing *)
  let tb_any = tb_home |: tb_addr |: tb_load |: tb_store in
  let tb_op = tb_any &: own_tbl in
  let tb_ptr = rv 11 in
  let tb_q = rv 8 in
  let tb_ok = rv 1 in
  let self_loop = we.target ==: cur_loc.value in
  let kept_used = mux2 any_fire we.chg_mask (zero 8) in
  kept
  <== regc
        (mux2
           (in_eval &: h.keep_chg)
           (changed_all &: ~:(hdr.watch) &: ~:kept_used)
           (zero 8));
  ignore (kept -- "f_kept" : Signal.t);
  (* ---- violations ---- *)
  let ic = clk_of hdr.inv_clk in
  let timeout_now =
    in_eval &: ~:late &: ~:any_fire &: hdr.inv_en &: (ic >: hdr.inv_hi) &: ~:(to_logged.value)
  in
  let unexp_now = in_eval &: ~:late &: ~:any_fire &: (changed_all &: hdr.watch <>:. 0) in
  ignore (unexp_now -- "f_unexp_now" : Signal.t);
  ignore (amb_now -- "f_amb_now" : Signal.t);
  ignore (multi_eff -- "f_multi_eff" : Signal.t);
  ignore (relevant -- "f_relevant" : Signal.t);
  (* one entry per cycle: AMBIGUOUS (kind 0) wins; a TIMEOUT that loses is deferred
     (to_logged stays clear), an UNEXPECTED that loses is covered by it *)
  let viol_now = timeout_now |: unexp_now |: amb_now in
  let viol_kind_now = mux2 amb_now (zero 2) (concat_msb [ timeout_now; unexp_now ]) in
  ignore (viol_now -- "f_viol_now" : Signal.t);
  ignore (hdr.policy -- "f_policy" : Signal.t);
  (* WO-1.1: the log is written one cycle after the violation, from a stage register,
     so the guards -> viol_now -> timestamp path ends at 49 flops, not at the 8 log
     slots; the staged entry is always written (stop / start do not touch it) *)
  vlog_push <== reg spec viol_now;
  (* A change latched during entry is logged with the cycle it was seen, not the
     cycle EVAL got to it. *)
  let watched_age =
    List.mapi ages ~f:(fun p a ->
      mux2 (changed.value.:(p) &: hdr.watch.:(p)) a.value (zero age_bits))
    |> max3
  in
  (* timestamp - age without a 32-bit subtract: a 5-bit subtract on the low bits (an age is at most 2 x 15),
     and a register that always holds timestamp[31:5] - 1 for the borrow case *)
  let ts_hi_m1 =
    (* held complemented, so it clears to 0: ~(x + 1) = ~x - 1 *)
    ~:(reg_fb spec ~width:27 ~f:(fun x -> mux2 (select timestamp 4 0 ==:. 31) (x -:. 1) x) -- "ts_hi_m1_n")
    -- "ts_hi_m1"
  in
  (* AMBIGUOUS: the second change on the lowest ambiguous pin (age 0 if it is seen in
     this first EVAL cycle) *)
  let amb_age =
    priority_select_with_default
      (List.mapi ages2 ~f:(fun p a ->
         { With_valid.valid = amb_pins.:(p); value = mux2 multi.value.:(p) a.value (zero age_bits) }))
      ~default:(zero age_bits)
  in
  let age = mux2 amb_now amb_age (mux2 unexp_now watched_age (zero age_bits)) in
  (* an age counts turns: 2 clocks each with two contexts (rule 16) *)
  let age = mux2 dual (concat_msb [ age; gnd ]) (concat_msb [ gnd; age ]) in
  let ts_lo = select timestamp 4 0 in
  let log_ts =
    concat_msb
      [ mux2 (ts_lo <: age) ts_hi_m1 (select timestamp 31 5); ts_lo -: age ]
  in
  vlog_d <== reg spec (concat_msb [ mux2 dual slot log_ts.:(31); select log_ts 30 0; cur_loc.value; viol_kind_now; pins_s ]);
  (* ---- the action: entry actions (last fetch beat) or the winning edge ---- *)
  let entry_now = in_fetch &: (beat.value ==:. Layout.entry - 1) in
  let act_en = entry_now |: any_fire in
  let pick a b = mux2 entry_now a b in
  let a_mask_all = pick hdr.drive_mask we.drive_mask in
  let a_mask = a_mask_all &: my_pins in
  let a_val = pick hdr.out_val we.out_val in
  let a_oe = pick hdr.out_oe we.out_oe in
  let a_tx_en = ~:entry_now &: we.tx_pin_en in
  let a_rst = pick hdr.clk_reset we.clk_reset in
  let a_tx_op = pick hdr.tx_op we.tx_op in
  let a_cnt_op = pick hdr.cnt_op we.cnt_op in
  let a_rx_op = mux2 entry_now (zero 2) we.rx_op in
  let drive = role.value ==:. Role.drive |: is_stress in
  let p1 = pout.value &: ~:a_mask |: (a_val &: a_mask) in
  let o1 = poe.value &: ~:a_mask |: (a_oe &: a_mask) in
  (* R8 (2026-12-08): an edge with no RX op takes its send_bit / TX shift width from
     rx_pin bits 1:0 (1, 2, 4, 8 pins); the RX group (width, base) from CSR rx_group.
     Harden 15 (2026-12-09): computing every edge's shifts before the winner was known
     (4 copies of each shifter) failed global routing on congestion; now one copy, from
     the winning edge's fields *)
  let wmask code = mux code (List.map [ 0x01; 0x03; 0x0F; 0xFF ] ~f:(of_int ~width:8)) in
  let a_tw = mux2 (we.rx_op ==:. Rx_op.none) (select we.rx_pin 1 0) (zero 2) in
  let a_tsh =
    mux
      a_tw
      [ concat_msb [ vdd; select tx_sr.value 7 1 ]
      ; concat_msb [ ones 2; select tx_sr.value 7 2 ]
      ; concat_msb [ ones 4; select tx_sr.value 7 4 ]
      ; ones 8
      ]
  in
  (* G2: the edge's rx_pin picks rx_map entry {width code, base}; a width code 0 on
     rx_group's base takes rx_group's width (R8) *)
  let g_base = select h.rx_group 2 0 in
  let m = mux we.rx_pin (List.init 8 ~f:(fun r -> select h.rx_map ((5 * r) + 4) (5 * r))) in
  let m_base = select m 2 0 in
  let m_w = select m 4 3 in
  let a_rw = mux2 (m_w <>:. 0) m_w (mux2 (m_base ==: g_base) (select h.rx_group 4 3) (zero 2)) in
  let a_rg = log_shift srl (pins_s ^: repeat h.rx_inv 8) m_base &: wmask a_rw in
  let a_rx_lsb =
    mux
      a_rw
      [ concat_msb [ a_rg.:(0); select rx_sr.value 7 1 ]
      ; concat_msb [ select a_rg 1 0; select rx_sr.value 7 2 ]
      ; concat_msb [ select a_rg 3 0; select rx_sr.value 7 4 ]
      ; a_rg
      ]
  in
  let a_rx_msb =
    mux
      a_rw
      [ concat_msb [ select rx_sr.value 6 0; a_rg.:(0) ]
      ; concat_msb [ select rx_sr.value 5 0; select a_rg 1 0 ]
      ; concat_msb [ select rx_sr.value 3 0; select a_rg 3 0 ]
      ; a_rg
      ]
  in
  (* rx_n after a shift: + 1, 2, 4 or 8, saturating at 8 *)
  let a_rn =
    let sum = uresize rx_n.value 5 +: mux a_rw (List.map [ 1; 2; 4; 8 ] ~f:(of_int ~width:5)) in
    mux2 (sum >:. 8) (of_int ~width:4 8) (select sum 3 0)
  in
  let tmask_all = mux2 a_tx_en (log_shift sll (wmask a_tw) we.tx_pin) (zero 8) in
  let tmask = tmask_all &: my_pins in
  let p2 = p1 &: ~:tmask |: (log_shift sll tx_sr.value we.tx_pin &: tmask) in
  let o2 = o1 |: tmask in
  let is_load = a_tx_op ==:. Tx_op.load |: (a_tx_op ==:. Tx_op.load_rev) in
  (* a lane pop and an engine load in the same cycle both read the head; one pop *)
  (* a packet TX lane loads from its head register, not the TX FIFO *)
  let lane_pop =
    reduce ~f:( |: ) (gnd :: List.mapi lanes ~f:(fun l o -> o.Lane.O.pop &: ~:(pkt_tx l)))
  in
  (* a table load takes the byte read ahead and leaves the TX FIFO alone *)
  let fifo_load = act_en &: is_load &: ~:tb_load &: own_tx in
  tx_pop <== (fifo_load |: lane_pop);
  let tx_collision_now = fifo_load &: lane_pop in
  (* lane commands: the winning edge's tx_pin field when tx_pin_en = 0 *)
  lane_cmd <== mux2 (any_fire &: ~:(we.tx_pin_en)) we.tx_pin (zero 3);
  let loaded = mux2 tb_load (tb_q.value |: repeat ~:(tb_ok.value &: own_tbl) 8) (mux2 my_empty (ones 8) tx_q) in
  let tx_next =
    mux
      a_tx_op
      [ tx_sr.value
      ; loaded
      ; reverse loaded
      ; mux2 entry_now (concat_msb [ vdd; select tx_sr.value 7 1 ]) a_tsh
      ]
  in
  let rx_next = mux a_rx_op [ rx_sr.value; a_rx_lsb; a_rx_msb; rx_sr.value ] in
  (* RX FIFO: lane 0, lane 1, engine; a push that loses waits in a one-entry buffer *)
  (* WO-1.2: the engine's push enters the arbitration one cycle after its action, from a
     one-flop stage, so the guards -> action path ends at one flop, not at the 32 RX FIFO
     slots; a staged push is always delivered. The byte needs no stage: a push action
     leaves rx_sr as it is, so rx_sr in the next cycle is the byte of the action cycle.
     f_eng_push (formal P12) is the staged request, the push the arbitration sees. *)
  (* R2 (2026-12-06): a push with rx_pin bit 0 set is a partial push: the bits shifted in
     since the last push (rx_n, saturating at 8), as if zeros were shifted in until the
     byte was complete; nothing when rx_n is 0. The staged byte is registered (for a full
     push it equals rx_sr in the next cycle, as before) *)
  let partial = ~:entry_now &: we.rx_pin.:(0) in
  let rx_k = zero 3 -: select rx_n.value 2 0 in  (* (8 - rx_n) mod 8, rx_n 0..8 *)
  let aligned =
    mux
      rx_k
      (List.init 8 ~f:(fun k ->
         mux2 rx_msb.value (sll rx_sr.value k) (srl rx_sr.value k)))
  in
  let push_now = act_en &: (a_rx_op ==:. Rx_op.push) &: ~:tb_store in
  let push_byte = push_now &: (~:partial |: (rx_n.value <>:. 0)) in
  let eng_push =
    reg spec (push_byte &: own_rx) -- "f_eng_push"
  in
  let eng_byte = mux2 partial aligned rx_sr.value in
  let eng_d = reg spec eng_byte in
  (* R5: the push commits (with or without a byte), staged with it *)
  let commit_now = push_now &: ~:entry_now &: we.rx_pin.:(1) in
  let eng_commit = reg spec (commit_now &: own_rx) in
  (* the byte CRC takes its own owner's pushes, whoever has the RX FIFO *)
  let crc_push = reg spec (push_byte &: own_crc) in
  let crc_commit = reg spec (commit_now &: own_crc) in
  (* names for formal P19 *)
  ignore (rx_n.value -- "f_rx_n" : Signal.t);
  ignore (rx_msb.value -- "f_rx_msb" : Signal.t);
  ignore (eng_d -- "f_eng_d" : Signal.t);
  ignore (a_rx_op -- "f_a_rx_op" : Signal.t);
  ignore (partial -- "f_partial" : Signal.t);
  let lane_push l =
    match List.nth lanes l with
    | Some (o : _ Lane.O.t) -> o.push &: ~:(pkt_rx l) &: mux2 h.rx_to_tx (lane_has 0 l) (lane_has 1 l), o.push_data
    | None -> gnd, zero 8
  in
  let l0_push, l0_data = lane_push 0 in
  let bufs =
    List.map [ lane_push 1; eng_push, eng_d ] ~f:(fun (n, nd) ->
      let bv = Always.Variable.reg spec ~width:1 in
      let bd = Always.Variable.reg spec ~width:8 in
      n, nd, bv, bd)
  in
  let req (n, _, (bv : Always.Variable.t), _) = bv.value |: n in
  let dat (_, nd, (bv : Always.Variable.t), (bd : Always.Variable.t)) = mux2 bv.value bd.value nd in
  let b1, b2 = match bufs with [ a; b ] -> a, b | _ -> assert false in
  let acc1 = ~:l0_push &: req b1 in
  let acc2 = ~:l0_push &: ~:(req b1) &: req b2 in
  (* one push a cycle; with rx_to_tx a lane's byte goes to the TX FIFO instead *)
  let any_push = l0_push |: req b1 |: req b2 in
  let to_tx = h.rx_to_tx &: (l0_push |: acc1) in
  rx_push <== (any_push &: ~:to_tx);
  ignore (rx_push -- "f_rx_push" : Signal.t);
  rx_push_d <== mux2 l0_push l0_data (mux2 acc1 (dat b1) (dat b2));
  br_push <== to_tx;
  br_d <== rx_push_d;
  (* a lane byte's FIFO: RX, or TX when bridging *)
  let lane_full = mux2 h.rx_to_tx tx_full rx_full in
  let buf_drop = wire 1 in
  let buf_logic =
    List.mapi [ b1, acc1; b2, acc2 ] ~f:(fun k ((n, nd, bv, bd), accepted) ->
      let open Always in
      let upd =
        if_
          accepted
          [ (* the buffered one went in; a new push takes its place *)
            if_ (bv.value &: n) [ bd <-- nd ] [ bv <--. 0 ] ]
          [ when_ (~:(bv.value) &: n) [ bv <--. 1; bd <-- nd ] ]
      in
      (* R5: a violation's rewind empties the engine's wait buffer *)
      ( (if k = 1 then if_ rx_rewind [ bv <--. 0 ] [ upd ] else upd)
      , bv.value &: n &: ~:accepted ))
  in
  Always.compile (List.map buf_logic ~f:fst);
  buf_drop <== reduce ~f:( |: ) (List.map buf_logic ~f:snd);
  (* R5: the engine slot's commit (ENGINE.md, RX frame commit): a byte's commit applies
     when the byte enters, a commit with no byte at once or with the waiting byte *)
  let (_, _, (bv2 : Always.Variable.t), _) = b2 in
  let bv2 = bv2.value in
  ignore (bv2 -- "f_eng_wait" : Signal.t);
  let bc = Always.Variable.reg spec ~width:1 in
  let sv = eng_push
  and sc = eng_commit in
  rx_commit_now
  <== ((~:bv2 &: sc &: (~:sv |: acc2)) |: (bv2 &: acc2 &: (bc.value |: (sc &: ~:sv))));
  (* only a violation of the FIFO's owner drops its bytes (rule 15a) *)
  rx_rewind <== (vlog_push &: h.rx_commit &: reg spec own_rx);
  let crc_rewind = vlog_push &: h.rx_commit &: reg spec own_crc in
  Always.(
    compile
      [ if_
          (rx_rewind |: (~:bv2 &: ~:sv))
          [ bc <--. 0 ]
          [ if_
              bv2
              [ if_ acc2 [ bc <-- (sc &: sv) ] [ bc <-- (bc.value |: sc) ] ]
              [ bc <-- (~:acc2 &: sc) ]
          ]
      ]);
  (* RX drops per source: a full FIFO, a full wait buffer, or a partial byte that a lane
     reset or stop dropped *)
  let lane_lost l = match List.nth lanes l with Some (o : _ Lane.O.t) -> o.lost | None -> gnd in
  let buf_drop_of k = snd (List.nth_exn buf_logic k) in
  let rx_drops =
    [ l0_push &: lane_full |: lane_lost 0 |: List.nth_exn pkt_drop 0
    ; buf_drop_of 0 |: (acc1 &: lane_full) |: lane_lost 1 |: List.nth_exn pkt_drop 1
    ; buf_drop_of 1 |: (acc2 &: rx_full)
    ]
  in
  let cnt_next =
    (* R6: op 2 loads cnt_a (increments with cnt_updown), op 3 loads cnt_b *)
    mux a_cnt_op [ cnt.value; cnt.value -:. 1; mux2 h.cnt_updown (cnt.value +:. 1) h.cnt_a; h.cnt_b ]
  in
  (* ---- coverage: read in S1, merge and write in S2; 1 SRAM access per cycle ---- *)
  (* V1 (ENGINE.md, Trace): a traced run has no coverage: the two share the SRAM port. The start
     that begins one needs cover_en = 0, so its own cycle updates none either *)
  let tr_on = rv 1 in
  (* a compute record's branch: taken in its last operation's cycle; [cmp_no] = the condition is false. Assigned by the compute unit *)
  let cmp_fire = wire 1 in
  let cmp_no = wire 1 in
  let cov_fire = (any_fire |: cmp_fire) &: h.cover_en &: ~:(tr_on.value) in
  let cov_addr_now = concat_msb [ mux2 (winner.:(1) &: ~:in_compute) rec_ovf rec_main; mux2 in_compute cmp_no winner.:(0) ] in
  (* the fired edge's clock and age; the subtract happens in S1 -> S2, off the EVAL path *)
  let c_w = clk_of (we.clk &: repeat ~:in_compute 2) in
  let a_w = mux winner (List.map adj ~f:(fun (a, _, _) -> a)) &: repeat ~:in_compute age_bits in
  let clip w v = mux2 (v >:. (1 lsl w) - 1) (ones w) (select v (w - 1) 0) in
  (* only a merge uses this: a fire of the same edge in the cycle after another one is never a first EVAL cycle, so its age is
     0 and the raw clock is its offset. The other context is never at the same address (F1.4; on version 3 it could be, BUGS 62) *)
  let off_now = clip 12 c_w in
  let s1_v = rv 1 in
  let s1_addr = rv 8 in
  let s1_raw = rv 13 in
  let s1_sat = rv 1 in
  let s1_age = rv age_bits in
  let s1_off =
    mux2
      s1_sat.value
      (ones 12)
      (clip
         12
         (mux2
            (s1_raw.value <: uresize s1_age.value 13)
            (zero 13)
            (s1_raw.value -: uresize s1_age.value 13)))
  in
  let s2_v = rv 1 in
  let s2_addr = rv 8 in
  let s2_two = rv 1 in
  let s2_off1 = rv 12 in
  let s2_off2 = rv 12 in
  (* min/max of the one or two offsets are formed in S2, from flops *)
  let s2_n = mux2 s2_two.value (of_int ~width:2 2) (of_int ~width:2 1) in
  let s2_min = mux2 (s2_two.value &: (s2_off2.value <: s2_off1.value)) s2_off2.value s2_off1.value in
  let s2_max = mux2 (s2_two.value &: (s2_off2.value >: s2_off1.value)) s2_off2.value s2_off1.value in
  let merge_now = cov_fire &: s1_v.value &: (cov_addr_now ==: s1_addr.value) in
  (* rule 21: one update of either context may wait. S1 takes the waiting one first, else a new one *)
  let wt_v = rv 1 in
  let wt_d = rv 26 in
  let wt_pop = wt_v.value &: ~:(s1_v.value) in
  let wt_want = cov_fire &: ~:merge_now &: (s1_v.value |: wt_v.value) in
  let wt_put = wt_want &: h.cov_wait &: (~:(wt_v.value) |: wt_pop) in
  let drop_now = wt_want &: ~:wt_put in
  (* names for formal P46 to P49 *)
  List.iter
    [ cov_fire, "f_cov_fire"; cov_addr_now, "f_cov_addr"; drop_now, "f_cov_drop"; wt_v.value, "f_wt_v"; wt_d.value, "f_wt_d"; s1_v.value, "f_s1_v"
    ; s2_v.value, "f_s2_v"; s2_two.value, "f_s2_two"; s1_addr.value, "f_s1_addr"; s2_addr.value, "f_s2_addr" ]
    ~f:(fun (x, n) -> ignore (x -- n : Signal.t));
  let old = i.ram.cov_rdata in
  let old_cnt = select old 31 24 in
  let old_min = select old 23 12 in
  let old_max = select old 11 0 in
  let sum = uresize old_cnt 9 +: uresize s2_n 9 in
  let new_cnt = mux2 sum.:(8) (ones 8) (select sum 7 0) in
  let umin a b = mux2 (a <: b) a b in
  let umax a b = mux2 (a >: b) a b in
  let fresh = old_cnt ==:. 0 in
  let cov_word =
    concat_msb
      [ new_cnt
      ; mux2 fresh s2_min (umin old_min s2_min)
      ; mux2 fresh s2_max (umax old_max s2_max)
      ]
  in
  (* ---- image check (ENGINE.md, Image validation): a sweep over the whole store
     computes CRC-32 (zlib) one byte per cycle; image_valid only from a matching sweep ---- *)
  let image_valid = rv 1 in
  let sweeping = rv 1 in
  let sw_cnt = rv 13 in
  let sw_crc = Variable.reg (Reg_spec.override spec ~reset_to:(ones 32)) ~width:32 in
  let sw_byte =
    mux
      (select sw_cnt.value 3 0 -:. 1)
      (List.init 16 ~f:(fun k -> select i.ram.rec_rdata ((8 * k) + 7) (8 * k)))
  in
  let crc_byte crc b =
    List.fold (List.init 8 ~f:Fn.id) ~init:(crc ^: uresize b 32) ~f:(fun c _ ->
      mux2 c.:(0) (srl c 1 ^: of_int ~width:32 0xEDB88320) (srl c 1))
  in
  let sw_crc_next = crc_byte sw_crc.value sw_byte in
  (* the sweep covers the spec region only: 64 x spec_locs bytes (ENGINE.md, Packet mode) *)
  let sw_last = sw_cnt.value ==: spec_end in
  let sw_match = sw_crc_next ^: ones 32 ==: h.crc_expect in
  let verify_go = h.verify &: in_idle &: ~:(sweeping.value) in
  let main_we = (h.main_locs_we |: h.base_b_we |: h.main_b_we) &: in_idle in
  let spec_we = h.spec_locs_we &: in_idle |: main_we in
  ignore (spec_we -- "f_spec_we" : Signal.t);
  let sweep_abort = sweeping.value &: (h.start |: h.rec_we |: h.crc_expect_we |: spec_we) in
  let store_we = h.rec_we &: in_idle &: ~:(sweeping.value) in
  let locs_ok =
    (* a start or recover location is a main record; both main regions lie in the spec region and do not overlap. The hardware does not
       know how many overflow records there are: the loader checks those *)
    let inside l m = uresize l 7 <: m.Always.Variable.value in
    inside h.start_loc main_locs
    &: inside h.recover_loc main_locs
    &: (uresize main_locs.value 8 <=: spec_locs.value)
    &: (~:dual
        |: (inside h.start_loc_b main_b
            &: inside h.recover_loc_b main_b
            &: (base_b.value >=: main_locs.value)
            &: (uresize base_b.value 8 +: uresize main_b.value 8 <=: spec_locs.value)))
  in
  let start_go = h.start &: image_valid.value &: locs_ok &: ~:(h.trace_en &: h.cover_en) in
  (* rule 12: A starts in its next turn, B in the clock after. [start_ok] is the start of the context whose turn it is *)
  let start_chip = ~:slot &: (start_go |: reg spec (start_go &: slot)) in
  let start_ok = start_chip |: (slot &: reg spec (start_chip &: dual)) in
  (* R7: the byte CRC unit. Its byte is last cycle's engine push (staged, src 0) or load
     (src 1), so the unrolled byte step runs from flops into flops, off the EVAL path *)
  let crc_mode = select h.crc_cfg 1 0 in
  let tx_ld = reg spec (act_en &: is_load &: own_crc) in
  let tx_ld_d = reg spec loaded in
  let crc_v = mux2 h.crc_cfg.:(2) tx_ld crc_push in
  let crc_b = mux2 h.crc_cfg.:(2) tx_ld_d eng_d in
  let crc_init = mux2 (crc_mode ==:. 2) (ones 16) (zero 16) in
  let c0 = mux2 crc_fresh.value crc_init crc_reg.value in
  let crc8 =
    List.fold (List.init 8 ~f:Fn.id) ~init:(select c0 7 0 ^: crc_b) ~f:(fun c _ ->
      mux2 c.:(7) (sll c 1 ^: of_int ~width:8 0x07) (sll c 1))
  in
  let crc16 =
    List.fold (List.init 8 ~f:Fn.id) ~init:(c0 ^: uresize crc_b 16) ~f:(fun c _ ->
      mux2 c.:(0) (srl c 1 ^: of_int ~width:16 0xA001) (srl c 1))
  in
  let csum = select c0 7 0 +: crc_b in
  let crc_new = mux crc_mode [ c0; uresize crc8 16; crc16; uresize csum 16 ] in
  (* the running parity restarts where the byte CRC does: crc_init edge, committing push *)
  let rx_shift_now = any_fire &: ((we.rx_op ==:. Rx_op.shift_lsb) |: (we.rx_op ==:. Rx_op.shift_msb)) in
  let par_clr =
    any_fire
    &: ((we.rx_op ==:. Rx_op.none) &: we.rx_pin.:(2) |: ((we.rx_op ==:. Rx_op.push) &: we.rx_pin.:(1) &: ~:tb_push))
  in
  Always.(
    compile
      [ if_
          (start_ok |: par_clr)
          [ par_r <--. 0; par_g <--. 0 ]
          [ par_r <-- par_now; par_g <-- mux2 rx_shift_now a_rg (zero 8) ]
      ]);
  (* V3: the byte an edge pushes, whether or not the RX FIFO has room for it *)
  Always.(compile [ if_ start_ok [ prev_rx <--. 0 ] [ when_ push_byte [ prev_rx <-- eng_byte ] ] ]);
  ignore (prev_rx.value -- "f_prev_rx" : Signal.t);
  let good_new = mux2 (crc_mode ==:. 3) (select c0 7 0 ==: crc_b) (crc_new ==:. 0) in
  let crc_init_edge = own_crc &: any_fire &: (we.rx_op ==:. Rx_op.none) &: we.rx_pin.:(2) in
  let crc_fresh_set = crc_commit |: crc_rewind |: crc_init_edge in
  Always.(
    compile
      [ if_
          (start_ok &: own_crc |: (crc_mode ==:. 0))
          [ crc_reg <-- mux2 (crc_mode ==:. 0) (zero 16) crc_init; crc_good <--. 0; crc_fresh <--. 0 ]
          [ when_ crc_v [ crc_reg <-- crc_new; crc_good <-- good_new; crc_fresh <--. 0 ]
          ; when_ crc_fresh_set [ crc_fresh <--. 1 ]
          ]
      ]);
  let pkt_refused =
    h.pkt_req &: (pkt_busy |: (h.pkt_we &: (uresize h.pkt_addr 13 <: spec_end)))
  in
  ignore (image_valid.value -- "f_image_valid" : Signal.t);
  ignore (sweeping.value -- "f_sweeping" : Signal.t);
  ignore (sw_last -- "f_sw_last" : Signal.t);
  ignore (sw_cnt.value -- "f_sw_cnt" : Signal.t);
  ignore (sw_match -- "f_sw_match" : Signal.t);
  ignore (store_we -- "f_store_we" : Signal.t);
  (* ---- trace (V1): what cycle t decides is written in t + 1; pins_q then holds the levels of t ---- *)
  let tr_first = rv 1 in
  let tr_gap = rv 24 in
  let tr_ptr = rv 8 in
  let tr_full = rv 1 in
  let tr_wrapped = rv 1 in
  let tr_live = tr_on.value &: ~:in_idle in
  let tr_change = tr_live &: ~:(tr_first.value) &: (chg_clk &: h.trace_mask <>:. 0) in
  let tr_due = tr_live &: (tr_first.value |: tr_change |: (tr_gap.value ==: ones 24)) in
  let tr_write = tr_due &: (~:(tr_full.value) |: h.trace_wrap) in
  let tr_lost = tr_change &: tr_full.value &: ~:(h.trace_wrap) in
  let tw_v = rv 1 in
  let tw_addr = rv 8 in
  let tw_gap = rv 24 in
  compile
    [ tw_v <-- tr_write
    ; tw_addr <-- tr_ptr.value
    ; when_ tr_write [ tw_gap <-- mux2 tr_first.value (zero 24) tr_gap.value ]
    ; when_ tr_live [ tr_gap <-- mux2 tr_due (one 24) (tr_gap.value +:. 1); tr_first <--. 0 ]
    ; when_
        tr_write
        [ tr_ptr <-- tr_ptr.value +:. 1
        ; when_ (tr_ptr.value ==: ones 8) [ tr_full <--. 1 ]
        ; when_ tr_full.value [ tr_wrapped <--. 1 ]
        ]
    ; when_
        start_chip
        [ tr_on <-- h.trace_en; tr_first <--. 1; tr_ptr <--. 0; tr_full <--. 0; tr_wrapped <--. 0 ]
    ];
  ignore (tr_gap.value -- "tr_gap" : Signal.t);
  ignore (tr_full.value -- "tr_full" : Signal.t);
  ignore (tw_v.value -- "f_tw_v" : Signal.t);
  ignore (tr_on.value -- "f_tr_on" : Signal.t);
  ignore (tr_first.value -- "f_tr_first" : Signal.t);
  ignore (tr_gap.value -- "f_tr_gap" : Signal.t);
  let host_cov_we =
    h.cov_we &: in_idle &: ~:(s2_v.value) &: ~:(s1_v.value) &: ~:(wt_v.value) &: ~:(tw_v.value) &: ~:(sweeping.value)
  in
  ignore (host_cov_we -- "f_host_cov_we" : Signal.t);
  (* host access rules: refused accesses set host_err; the first cause is kept *)
  let recover_lat = rvc 6 in
  let host_err = rv 1 in
  let host_err_cause = rv 3 in
  let tx_collision = rv 1 in
  let tx_underrun = rv 1 in
  let under_now =
    fifo_load &: tx_empty |: reduce ~f:( |: ) (List.map lanes ~f:(fun o -> o.Lane.O.under))
  in
  let drop_cnt = List.init 5 ~f:(fun _ -> rv 8) in
  let drop_events = rx_drops @ [ vlog_drop; drop_now |: tr_lost ] in
  let lane_active l = match List.nth lanes l with Some o -> o.Lane.O.active | None -> gnd in
  let err_cause =
    priority_select_with_default
      [ { With_valid.valid = (h.rec_we |: h.spec_locs_we |: h.main_locs_we |: h.base_b_we |: h.main_b_we |: h.tbl_we |: h.two_we) &: ~:in_idle; value = of_int ~width:3 1 }
      ; { With_valid.valid =
            (h.cov_we |: h.cov_re) &: ~:in_idle
            |: (h.cov_we &: in_idle &: (s1_v.value |: s2_v.value |: wt_v.value))
            |: ((h.cov_we |: h.cov_re) &: tw_v.value)
        ; value = of_int ~width:3 2
        }
      ; { With_valid.valid =
            h.lane_we.:(0) &: lane_active 0 |: (h.lane_we.:(1) &: lane_active 1)
        ; value = of_int ~width:3 3
        }
      ; { With_valid.valid = h.start &: ~:(image_valid.value &: locs_ok &: ~:(h.trace_en &: h.cover_en)); value = of_int ~width:3 4 }
      ; { With_valid.valid = sweeping.value &: (h.rec_we |: h.cov_we |: h.cov_re |: h.pkt_req)
        ; value = of_int ~width:3 5
        }
      ; { With_valid.valid = h.tx_push &: h.rx_to_tx; value = of_int ~width:3 6 }
      ; { With_valid.valid = pkt_refused; value = of_int ~width:3 7 }
      ]
      ~default:(zero 3)
  in
  let err_now = err_cause <>:. 0 in
  (* ---- sequential logic ---- *)
  (* R1b (2026-12-06): a clock the winning edge resets reads that edge's tick age (0
     for an edge without a change, and for an entry action) *)
  let rst_val =
    mux2 entry_now (zero age_bits) (mux winner (List.map adj ~f:(fun (a, _, _) -> a)))
  in
  (* names for formal P17 / P18 (formal/spex_props.sv) *)
  List.iteri tages ~f:(fun p a -> ignore (a.value -- Printf.sprintf "f_tage%d" p : Signal.t));
  List.iteri adj ~f:(fun k (a, _, _) -> ignore (a -- Printf.sprintf "f_adjage%d" k : Signal.t));
  ignore ((List.hd_exn clocks).value -- "f_clk0" : Signal.t);
  ignore (tick -- "f_tick" : Signal.t);
  ignore (changed.value -- "f_changed" : Signal.t);
  ignore (act_en -- "f_act_en" : Signal.t);
  (* names for formal P22 (R8: what an action may change on the pins) *)
  ignore (a_mask -- "f_a_mask" : Signal.t);
  ignore (a_tx_en -- "f_a_tx_en" : Signal.t);
  ignore (we.tx_pin -- "f_w_tx_pin" : Signal.t);
  ignore (we.rx_op -- "f_w_rx_op" : Signal.t);
  ignore (we.rx_pin -- "f_w_rx_pin" : Signal.t);
  ignore (pins_s -- "f_pins_s" : Signal.t);
  (* names for formal P57 and P58 (F3), and P30: the trace takes the chip's pins, not the logical ones *)
  ignore (pins_c -- "f_pins_c" : Signal.t);
  ignore (wires.value -- "f_wires" : Signal.t);
  ignore (chip_idle -- "f_chip_idle" : Signal.t);
  ignore (drive -- "f_drive" : Signal.t);
  ignore (tx_sr.value -- "f_tx_sr" : Signal.t);
  ignore (a_rst -- "f_a_rst" : Signal.t);
  ignore (entry_now -- "f_entry_now" : Signal.t);
  ignore (tx_last.value -- "f_tx_last" : Signal.t);
  ignore (a_tx_op -- "f_a_tx_op" : Signal.t);
  (* pre_entry (CSR 0x2D bit 4; ENGINE.md, Prescaler): FETCH counts at the old record's rate
     until the new header is in. A clock the entering edge (or start) reset is set back to 0
     then, so into a /N location it counts /N ticks only. ent_rst: the clocks reset by the
     edge that began this FETCH *)
  let ent_rst = rvc 3 in
  ignore (ent_rst.value -- "f_ent_rst" : Signal.t);
  compile
    [ if_
        start_ok
        [ ent_rst <--. 7 ]
        [ when_ in_eval [ ent_rst <-- mux2 any_fire we.clk_reset (zero 3) ] ]
    ];
  let incr_clocks =
    List.mapi clocks ~f:(fun k c ->
      if_
        (act_en &: a_rst.:(k))
        [ c <-- uresize rst_val clock_bits ]
      @@ elif (pre_fix &: ent_rst.value.:(k))
        [ c <-- uresize (pre_fix &: tick) clock_bits ]
        [ when_ (tick &: (c.value <>:. 0xFFFF)) [ c <-- c.value +:. 1 ] ])
  in
  (* ---- compute records (version 4; ENGINE.md, F2): one operation a turn, from the record's registers ---- *)
  let module C = Compute in
  let regs = List.init 4 ~f:(fun _ -> rvc 8) in
  let flag_z = rvc 1 in
  let flag_c = rvc 1 in
  let flag_n = rvc 1 in
  (* a [start] in the operation's turn wins: the operation writes nothing (F2.14) *)
  let cmp_run = in_compute &: ~:start_ok in
  let op = mux beat.value (List.init C.operations ~f:(fun k -> select record (C.op_lsb k + C.op_bits - 1) (C.op_lsb k))) in
  let op_code = select op 2 0 in
  let is_op k = op_code ==:. k in
  let op_const = op.:(13) in
  let source ~high sel =
    let clk0 = List.hd_exn clock_v in
    mux
      sel
      (List.map regs ~f:(fun r -> r.value)
       @ [ rx_sr.value
         ; tb_q.value |: repeat ~:(tb_ok.value &: own_tbl) 8
         ; cnt.value
         ; mux2 high (select clk0 15 8) (select clk0 7 0)
         ])
  in
  let high = ~:op_const &: op.:(14) in
  let op_a = source ~high (select op 9 7) in
  let op_b = mux2 op_const (select op 21 14) (source ~high (select op 12 10)) in
  let { Alu.O.result; z_next = z'; c_next = c'; n_next = n' } =
    Alu.create { code = op_code; with_carry = op.:(3); set_flags = op.:(22); a = op_a; b = op_b; z = flag_z.value; c = flag_c.value; n = flag_n.value }
  in
  let op_last = op.:(23) |: (beat.value ==:. C.operations - 1) in
  let branch = select record (C.branch_lsb + 15) C.branch_lsb in
  let holds = mux (select branch 2 0) [ vdd; z'; ~:z'; c'; ~:c'; n'; ~:n'; gnd ] in
  cmp_fire <== (cmp_run &: op_last);
  cmp_no <== ~:holds;
  let writes k = cmp_run &: ~:(is_op C.Op.cmp) &: (select op 6 4 ==:. k) in
  let cmp_ptr_any = writes C.dst_ptr &: h.tbl_en in
  let cmp_ptr = (cmp_ptr_any &: own_tbl) -- "f_cmp_ptr" in
  let cmp_tbl_any =
    cmp_run &: h.tbl_en
    &: ((select op 9 7 ==:. C.src_table) &: ~:(is_op C.Op.move)
        |: ((select op 12 10 ==:. C.src_table) &: ~:op_const &: ~:(is_op C.Op.shr)))
  in
  List.iter
    [ in_compute, "f_in_compute"; cmp_run, "f_cmp_run"; cmp_fire, "f_cmp_fire"; op, "f_cmp_op"; op_a, "f_cmp_a"; op_b, "f_cmp_b"; result, "f_cmp_res"
    ; z', "f_cmp_z1"; c', "f_cmp_c1"; n', "f_cmp_n1"; cmp_no, "f_cmp_no"; flag_z.value, "f_cmp_z"; flag_c.value, "f_cmp_c"; flag_n.value, "f_cmp_n" ]
    ~f:(fun (x, n) -> ignore (x -- n : Signal.t));
  List.iteri regs ~f:(fun k r ->
    ignore (r.value -- Printf.sprintf "f_cmp_r%d" k : Signal.t);
    ignore (r.other -- Printf.sprintf "f_cmp_o%d" k : Signal.t));
  List.iteri ages ~f:(fun p a -> ignore (a.value -- Printf.sprintf "f_age%d" p : Signal.t));
  let cmp_tbl = (cmp_tbl_any &: own_tbl) -- "f_cmp_tbl" in
  (* F3.7: an operation writes the wires its context owns *)
  let wire_mine = ~:(repeat dual 3 &: (h.wire_own ^: repeat slot 3)) in
  Always.(
    compile
      [ if_
          in_idle
          [ wires <--. 0 ]
          [ when_ (writes C.dst_wires) [ wires <-- (wires.value &: ~:wire_mine |: (select result 2 0 &: wire_mine)) ] ]
      ]);
  let compute_step =
    [ beat <-- beat.value +:. 1
    ; when_
        cmp_run
        [ flag_z <-- z'
        ; flag_c <-- c'
        ; flag_n <-- n'
        ; proc (List.mapi regs ~f:(fun k r -> when_ (writes k) [ r <-- result ]))
        ; when_ (writes C.dst_tx) [ tx_sr <-- result ]
        ; when_ (writes C.dst_cnt) [ cnt <-- result ]
        ; when_
            op_last
            [ cur_loc <-- ~:(mux2 holds (select branch 9 4) (select branch 15 10)); phase <--. phase_fetch; beat <--. 0 ]
        ]
    ]
  in
  (* FETCH and the late cycles, and the operations of a compute record: changes latch and age, the record's words land *)
  let latch =
    [ changed <-- changed_all
    ; multi <-- (multi.value |: (changed.value &: chg_now))
            ; proc
                (List.mapi ages2 ~f:(fun p a ->
                   if_
                     (chg_now.:(p) &: changed.value.:(p) &: ~:(multi.value.:(p)))
                     [ a <--. 1 ]
                     [ when_ (multi.value.:(p) &: (a.value <>:. age_max)) [ a <-- a.value +:. 1 ] ]))
            ; proc
                (List.mapi ages ~f:(fun p a ->
                   if_
                     (chg_now.:(p) &: ~:(changed.value.:(p)))
                     [ a <--. 1 ]
                     [ when_ (changed.value.:(p) &: (a.value <>:. age_max)) [ a <-- a.value +:. 1 ] ]))
            ; proc (List.map2_exn tages tage_fetch ~f:(fun a n -> a <-- n))
            ; proc
                (List.mapi rec_b ~f:(fun k b ->
                   when_ (~:in_compute &: (beat.value ==:. k + 1)) [ b <-- rec_rd ]))
    ]
  in
  compile
    [ lfsr
      <-- concat_msb
            [ select lfsr.value 14 0
            ; lfsr.value.:(15) ^: lfsr.value.:(13) ^: lfsr.value.:(12) ^: lfsr.value.:(10)
            ]
    ; pre <-- pre.value +:. 1
    ; proc incr_clocks
    ; when_ act_en [ to_logged <--. 0 ]
    ; when_
        (act_en &: drive)
        [ pout <-- p2; poe <-- o2 ]
    ; when_ act_en [ tx_sr <-- tx_next; rx_sr <-- rx_next; cnt <-- cnt_next ]
    ; (* R3: an engine load takes the head's mark (0 from an empty FIFO) *)
      when_
        (act_en &: ((a_tx_op ==:. Tx_op.load) |: (a_tx_op ==:. Tx_op.load_rev)))
        [ tx_last <-- (~:tb_load &: ~:my_empty &: tx_q9.:(8)) ]
    ; when_
        act_en
        [ switch
            a_rx_op
            [ c2 Rx_op.shift_lsb, [ rx_msb <--. 0; rx_n <-- a_rn ]
            ; c2 Rx_op.shift_msb, [ rx_msb <--. 1; rx_n <-- a_rn ]
            ; c2 Rx_op.push, [ rx_n <--. 0 ]
            ; c2 Rx_op.none, []
            ]
        ]
    ; when_ (entry_now &: hdr.irq_on_entry) [ irq_flag <--. 1 ]
    ; when_ h.irq_ack [ irq_flag <--. 0 ]
    ; when_
        (rx_drop |: buf_drop |: (br_push &: tx_full) |: reduce ~f:( |: ) pkt_drop)
        [ rx_ovf <--. 1 ]
    ; when_ vlog_drop [ vlog_ovf <--. 1 ]
    ; when_ (drop_now |: tr_lost) [ cov_ovr <--. 1 ]
    ; (* coverage pipeline *)
      s1_v <-- ((cov_fire |: wt_v.value) &: ~:(s1_v.value))
    ; s1_addr <-- mux2 wt_pop (select wt_d.value 25 18) cov_addr_now
    ; s1_raw <-- mux2 wt_pop (select wt_d.value 17 5) (clip 13 c_w)
    ; s1_sat <-- mux2 wt_pop wt_d.value.:(4) (c_w ==:. 0xFFFF)
    ; s1_age <-- mux2 wt_pop (select wt_d.value 3 0) a_w
    ; wt_v <-- (wt_put |: (wt_v.value &: ~:wt_pop))
    ; when_ wt_put [ wt_d <-- concat_msb [ cov_addr_now; clip 13 c_w; c_w ==:. 0xFFFF; a_w ] ]
    ; s2_v <-- s1_v.value
    ; s2_addr <-- s1_addr.value
    ; s2_two <-- merge_now
    ; s2_off1 <-- s1_off
    ; s2_off2 <-- off_now
    ; (* engine phases *)
      switch
        phase.value
        [ c2 phase_idle, []
        ; ( c2 phase_fetch
          , [ beat <-- beat.value +:. 1
            ; proc latch
            ; when_ entry_now [ phase <--. phase_eval; when_ (hdr.policy ==:. Policy.compute) [ phase <--. phase_compute; beat <--. 0 ] ]
            ] )
        ; ( c2 phase_eval
          , [ if_
                late
                [ beat <-- beat.value +:. 1; proc latch ]
                [ changed <--. 0
                ; multi <--. 0
                ; proc (List.map ages ~f:(fun a -> a <--. 0))
                ; proc (List.map tages ~f:(fun a -> a <--. 0))
                ]
            ; if_
                any_fire
                [ when_
                    ~:self_loop
                    [ cur_loc <-- we.target; phase <--. phase_fetch; beat <--. 0; changed <--. 0; multi <--. 0 ]
                ]
                [ when_ (timeout_now &: ~:amb_now) [ to_logged <--. 1 ]
                ; when_
                    viol_now
                    [ switch
                        hdr.policy
                        [ c2 Policy.halt, [ phase <--. phase_idle; halted_viol <--. 1 ]
                        ; c2 Policy.continue, []
                        ; ( c2 Policy.recover
                          , [ cur_loc <-- recover_lat.value
                            ; phase <--. phase_fetch
                            ; beat <--. 0
                            ] )
                        ; c2 3, [ phase <--. phase_idle; halted_viol <--. 1 ]
                        ]
                    ]
                ]
            ] )
        ; c2 phase_compute, (proc latch :: compute_step)
        ]
    ; when_ stop_me [ phase <--. phase_idle; poe <--. 0 ]
    ; (* image check *)
      when_ (store_we |: h.crc_expect_we |: spec_we) [ image_valid <--. 0 ]
    ; when_
        verify_go
        [ sweeping <--. 1; sw_cnt <--. 0; sw_crc <-- ones 32; image_valid <--. 0 ]
    ; when_
        sweeping.value
        [ sw_cnt <-- sw_cnt.value +:. 1
        ; when_ (sw_cnt.value <>:. 0) [ sw_crc <-- sw_crc_next ]
        ; when_ sw_last [ sweeping <--. 0; image_valid <-- sw_match ]
        ; when_ sweep_abort [ sweeping <--. 0; image_valid <--. 0 ]
        ]
    ; if_
        h.err_clear
        [ host_err <--. 0; host_err_cause <--. 0 ]
        [ when_ (err_now &: ~:(host_err.value)) [ host_err <--. 1; host_err_cause <-- err_cause ] ]
    ; if_ h.err_clear [ tx_collision <--. 0 ] [ when_ tx_collision_now [ tx_collision <--. 1 ] ]
    ; if_ h.err_clear [ tx_underrun <--. 0 ] [ when_ under_now [ tx_underrun <--. 1 ] ]
    ; proc
        (List.map2_exn drop_cnt drop_events ~f:(fun c ev ->
           if_
             h.drop_clear
             [ c <--. 0 ]
             [ when_ (ev &: (c.value <>:. 255)) [ c <-- c.value +:. 1 ] ]))
    ; when_
        start_ok
        [ phase <--. phase_fetch
        ; beat <--. 0
        ; cur_loc <-- mux2 slot h.start_loc_b h.start_loc
        ; recover_lat <-- mux2 slot h.recover_loc_b h.recover_loc
        ; role <-- mux2 slot h.role_b h.role
        ; pout <--. 0
        ; poe <--. 0
        ; changed <--. 0
        ; multi <--. 0
        ; halted_viol <--. 0
        ; when_ start_chip [ irq_flag <--. 0; rx_ovf <--. 0; vlog_ovf <--. 0; cov_ovr <--. 0 ]
        ; proc (List.map clocks ~f:(fun c -> c <--. 0))
        ; proc (List.map (regs @ [ flag_z; flag_c; flag_n ]) ~f:(fun r -> r <--. 0))
        ; pre <--. 0
        ]
    ];
  (* ---- SRAM ports ---- *)
  let fetch_rd = in_fetch &: (beat.value <:. 2 |: (if Layout.padded then beat.value <:. 4 else ovf)) |: (late &: (beat.value ==:. 3) &: ~:late_leaves) in
  ignore (beat.value -- "f_beat" : Signal.t);
  (* ---- packet mode (ENGINE.md, Packet mode): the store port goes to the engine (FETCH,
     the sweep, a record write), then lane 0, lane 1, the data table, the host; one access per cycle ---- *)
  let byte_of w k = mux k (List.init 16 ~f:(fun j -> select w ((8 * j) + 7) (8 * j))) in
  let engine_port = fetch_rd |: sweeping.value |: store_we in
  ignore (fetch_rd -- "f_fetch_rd" : Signal.t);
  let units =
    List.init num_lanes ~f:(fun l ->
      let pk = pkt_cfg l in
      let o = List.nth_exn lanes l in
      let p = rv 12 in
      let hv = rv 1 in
      let hd = rv 8 in
      let infl = rv 1 in
      let wv = rv 1 in
      let wa = rv 12 in
      let wd = rv 8 in
      let on = rv 1 in
      let addr = uresize pk.Pkt_cfg.start 13 +: uresize p.value 13 in
      let room = (p.value <: pk.len) &: ~:(addr.:(12)) &: (addr >=: spec_end) in
      let tx_req =
        pkt_tx l &: on.value &: o.Lane.O.active &: ~:(hv.value) &: ~:(infl.value) &: room
      in
      let rx_req = pkt_rx l &: wv.value in
      List.nth_exn pkt_head l <== hd.value;
      List.nth_exn pkt_hv l <== hv.value;
      List.nth_exn pkt_ready l <== (hv.value |: ~:room);
      ignore (tx_req -- Printf.sprintf "f_pkt_tx_req%d" l : Signal.t);
      ignore (wv.value -- Printf.sprintf "f_pkt_wv%d" l : Signal.t);
      ignore (wa.value -- Printf.sprintf "f_pkt_wa%d" l : Signal.t);
      ignore (addr -- Printf.sprintf "f_pkt_addr%d" l : Signal.t);
      ignore (wd.value -- Printf.sprintf "f_pkt_wd%d" l : Signal.t);
      { pl = l; o; p; on; hv; hd; infl; wv; wa; wd; addr; room; tx_req; rx_req })
  in
  let req u = u.tx_req |: u.rx_req in
  let u0 = List.nth_exn units 0 in
  let u1 = List.nth_exn units 1 in
  let host_v = rv 1 in
  let host_we = rv 1 in
  let host_a = rv 12 in
  let host_d = rv 8 in
  let hinfl = rv 1 in
  (* one byte selector on the store's read data for every packet reader (a lane's head, the
     host's pkt_rdata): one read lands per cycle, so its byte index is one register, set
     from the granted address. Keeps the macros' 128 output bits off three 16:1 muxes *)
  let rd_idx = rv 4 in
  let pkt_rdata = rv 8 in
  pkt_busy <== (host_v.value |: hinfl.value);
  (* a granted byte write is done in its grant cycle (ENGINE.md, One-cycle byte writes): the byte on all 16
     places, one mask bit *)
  let free = ~:engine_port in
  let g0 = free &: req u0 in
  let g1 = free &: ~:(req u0) &: req u1 in
  (* the data table: below the lanes, above the host; its waiting write goes before its read *)
  let tb_rv = rv 1 in
  let tb_infl = rv 1 in
  let tb_w = rv 8 in
  let tb_wa = rv 12 in
  let tb_wv = rv 1 in
  let gt = free &: ~:(req u0) &: ~:(req u1) in
  let g_tw = (gt &: tb_wv.value) -- "f_tb_wr" in
  let g_tr = (gt &: ~:(tb_wv.value) &: tb_rv.value) -- "f_tb_rd" in
  let gh = gt &: ~:(tb_wv.value) &: ~:(tb_rv.value) &: host_v.value in
  (* base | (pointer mod size): the base is a multiple of the size (the loader's check) *)
  let tb_addr_now =
    let bit_of k = if k < 4 then vdd else h.tbl_size >=:. k + 1 in
    let mask = concat_lsb (List.init 11 ~f:bit_of) in
    concat_msb [ h.tbl_base; zero 4 ] |: uresize (tb_ptr.value &: mask) 12
  in
  ignore (g0 -- "f_pkt_g0" : Signal.t);
  ignore (g1 -- "f_pkt_g1" : Signal.t);
  ignore (gh -- "f_pkt_gh" : Signal.t);
  ignore (host_v.value -- "f_pkt_host_v" : Signal.t);
  let uaddr u = mux2 u.tx_req (select u.addr 11 0) u.wa.value in
  let tb_a = mux2 tb_wv.value tb_wa.value tb_addr_now in
  let pkt_a = mux2 g0 (uaddr u0) (mux2 g1 (uaddr u1) (mux2 (tb_wv.value |: tb_rv.value) tb_a host_a.value)) in
  let pkt_d = mux2 g0 u0.wd.value (mux2 g1 u1.wd.value (mux2 tb_wv.value tb_w.value host_d.value)) in
  let wgrant = (g0 &: u0.rx_req) |: (g1 &: u1.rx_req) |: g_tw |: (gh &: host_we.value) in
  let pkt_re = (g0 |: g1 |: g_tr |: gh) &: ~:wgrant in
  let rd_byte = byte_of i.ram.rec_rdata rd_idx.value in
  let take = h.pkt_req &: ~:pkt_refused &: ~:(sweeping.value) in
  let pkt_logic =
    let open Always in
    List.concat_map units ~f:(fun u ->
      let l = u.pl in
      let granted = if l = 0 then g0 else g1 in
      let written = granted &: u.rx_req in
      ignore (written -- Printf.sprintf "f_pkt_wr%d" l : Signal.t);
      let push = u.o.Lane.O.push &: pkt_rx l in
      let accept = push &: (~:(u.wv.value) |: written) &: u.room in
      let drop = push &: ~:accept in
      List.nth_exn pkt_drop l <== drop;
      ignore (accept -- Printf.sprintf "f_pkt_acc%d" l : Signal.t);
      ignore (push -- Printf.sprintf "f_pkt_push%d" l : Signal.t);
      ignore (drop -- Printf.sprintf "f_pkt_drop%d" l : Signal.t);
      (* a wire of its own: push_data is the lane's byte register (WO-1.2 round 3), and
         prove.sh's P14/P15 cut must free the packet unit's input, not that register *)
      let pd = wireof u.o.Lane.O.push_data -- Printf.sprintf "f_pkt_pd%d" l in
      [ (* a read granted last cycle lands in the head register *)
        when_ u.infl.value [ u.hv <--. 1; u.hd <-- rd_byte ]
      ; u.infl <-- (granted &: u.tx_req)
      ; when_ (granted &: u.tx_req) [ u.p <-- u.p.value +:. 1 ]
      ; when_ (pkt_tx l &: u.o.Lane.O.pop) [ u.hv <--. 0 ]
      ; when_ written [ u.wv <--. 0 ]
      ; when_
          accept
          [ u.wv <--. 1
          ; u.wa <-- select u.addr 11 0
          ; u.wd <-- pd
          ; u.p <-- u.p.value +:. 1
          ]
      ; when_ (lane_go l) [ u.p <--. 0; u.on <--. 1; u.hv <--. 0; u.infl <--. 0 ]
      ; when_
          (lane_end l |: lane_reset l)
          [ u.on <--. 0; u.hv <--. 0; u.infl <--. 0 ]
        (* a spec_locs write discards a waiting byte (checked against the old region) *)
      ; when_ spec_we [ u.wv <--. 0 ]
      ])
    @ [ when_ hinfl.value [ pkt_rdata <-- rd_byte ]
      ; rd_idx <-- select pkt_a 3 0
      ; hinfl <-- (gh &: ~:(host_we.value))
      ; when_ gh [ host_v <--. 0 ]
      ; when_
          take
          [ host_v <--. 1; host_we <-- h.pkt_we; host_a <-- h.pkt_addr; host_d <-- h.pkt_wdata ]
      ; when_ spec_we [ host_v <--. 0 ]
      ; when_
          (h.spec_locs_we &: in_idle)
          [ spec_locs
            <-- mux2
                  ((h.spec_locs ==:. 0) |: (h.spec_locs >:. 128))
                  (of_int ~width:8 128)
                  h.spec_locs
          ]
      ; when_
          (h.main_locs_we &: in_idle)
          [ main_locs
            <-- mux2
                  ((h.main_locs ==:. 0) |: (h.main_locs >:. 64))
                  (of_int ~width:7 64)
                  h.main_locs
          ]
      ; when_ (h.base_b_we &: in_idle) [ base_b <-- h.main_locs ]
      ; when_ (h.main_b_we &: in_idle) [ main_b <-- mux2 ((h.main_locs ==:. 0) |: (h.main_locs >:. 64)) (of_int ~width:7 64) h.main_locs ]
      ]
  in
  Always.compile pkt_logic;
  (* ---- data table registers (ENGINE.md, Data table) ---- *)
  let tb_late = rv 1 in
  let tb_drops = rv 4 in
  (* a compute record has moved the pointer; the byte is asked for after its last operation (F2.9) *)
  let tb_moved = rv 1 in
  ignore (tb_moved.value -- "f_tb_moved" : Signal.t);
  let cmp_ask = (cmp_fire &: own_tbl &: (cmp_ptr |: tb_moved.value)) -- "f_cmp_ask" in
  let tb_room = uresize tb_addr_now 13 >=: spec_end in
  let tb_st = tb_store &: own_tbl &: ~:(h.tbl_ro) in
  let tb_acc = (tb_st &: tb_room &: (~:(tb_wv.value) |: g_tw)) -- "f_tb_acc" in
  let tb_lost = (tb_st &: ~:tb_acc) -- "f_tb_lost" in
  (* any way into Idle: a stop, or a violation with a halting policy *)
  halt_now <== (in_eval &: ~:any_fire &: viol_now &: ~:((hdr.policy ==:. Policy.continue) |: (hdr.policy ==:. Policy.recover)));
  let ptr_inc = tb_ptr.value +:. 1 in
  Always.(
    compile
      [ when_ tb_infl.value [ tb_q <-- rd_byte; tb_ok <--. 1 ]
      ; tb_infl <-- g_tr
      ; when_ g_tr [ tb_rv <--. 0 ]
      ; when_ g_tw [ tb_wv <--. 0 ]
      ; when_ tb_acc [ tb_wv <--. 1; tb_wa <-- tb_addr_now; tb_w <-- rx_sr.value ]
      ; when_
          tb_op
          [ tb_ptr <-- mux2 tb_home (zero 11) (mux2 tb_addr (concat_msb [ select tb_ptr.value 2 0; rx_sr.value ]) ptr_inc)
          ; tb_ok <--. 0
          ; tb_infl <--. 0
          ; tb_rv <--. 1
          ]
      ; when_
          cmp_ptr
          [ tb_ptr <-- concat_msb [ select tb_ptr.value 2 0; result ]; tb_ok <--. 0; tb_infl <--. 0; tb_rv <--. 0; tb_moved <--. 1 ]
      ; when_ cmp_ask [ tb_rv <--. 1; tb_moved <--. 0 ]
      ; when_ (own_tbl &: (stop_me |: halt_now)) [ tb_rv <--. 0; tb_infl <--. 0 ]
      ; when_ spec_we [ tb_wv <--. 0 ]
      ; when_ ((tb_load &: own_tbl |: cmp_tbl) &: ~:(tb_ok.value) |: tb_lost) [ tb_late <--. 1 ]
      ; when_ (tb_lost &: (tb_drops.value <>:. 15)) [ tb_drops <-- tb_drops.value +:. 1 ]
      ; when_
          (start_ok &: own_tbl)
          [ tb_ptr <--. 0; tb_ok <--. 0; tb_infl <--. 0; tb_rv <-- h.tbl_en; tb_moved <--. 0; tb_late <--. 0; tb_drops <--. 0 ]
      ]);
  (* names for formal P37 to P41 *)
  List.iter
    [ tb_ptr, "f_tb_ptr"; tb_q, "f_tb_q"; tb_ok, "f_tb_ok"; tb_rv, "f_tb_rv"; tb_infl, "f_tb_infl"; tb_wv, "f_tb_wv"
    ; tb_wa, "f_tb_wa"; tb_w, "f_tb_w" ]
    ~f:(fun ((v : Always.Variable.t), n) -> ignore (v.value -- n : Signal.t));
  ignore (tb_addr_now -- "f_tb_addr_now" : Signal.t);
  ignore (start_ok -- "f_start_ok" : Signal.t);
  let pkt_cnt = concat_msb (List.rev_map units ~f:(fun u -> u.p.value)) in
  let ram : _ Ram_out.t =
    { rec_addr =
        mux2
          fetch_rd
          (concat_msb [ mux2 beat.value.:(1) rec_ovf rec_main; beat.value.:(0) ])
          (mux2
             sweeping.value
             (select sw_cnt.value 11 4)
             (mux2
                store_we
                (select h.rec_waddr 11 4)
                (select pkt_a 11 4)))
    ; rec_re = fetch_rd |: sweeping.value |: pkt_re
    ; rec_we = store_we |: wgrant
    ; rec_wdata = repeat (mux2 store_we h.rec_wdata pkt_d) 16
    ; rec_bm = binary_to_onehot (mux2 store_we (select h.rec_waddr 3 0) (select pkt_a 3 0))
    ; cov_addr =
        mux2 tw_v.value tw_addr.value (mux2 s2_v.value s2_addr.value (mux2 s1_v.value s1_addr.value h.cov_addr))
    ; cov_re = ~:(s2_v.value) &: ~:host_cov_we &: ~:(tw_v.value)
    ; cov_we = s2_v.value |: host_cov_we |: tw_v.value
    ; cov_wdata =
        mux2 tw_v.value (concat_msb [ tw_gap.value; pins_q ]) (mux2 s2_v.value cov_word h.cov_wdata)
    }
  in
  (* ---- execution digest (ENGINE.md): one 20-bit word per cycle with a taken edge or a
     violation, folded one cycle later from registers: d <- 20 steps of the LFSR
     x^32 + x^22 + x^2 + x + 1 over d xor (word << 12). Cleared by an accepted start ---- *)
  let taken_q = reg spec (any_fire |: cmp_fire) in
  let taken_edge_q = reg spec (mux2 cmp_fire (concat_msb [ gnd; cmp_no ]) winner) in
  let viol_q = reg spec viol_now in
  let viol_kind_q = reg spec viol_kind_now in
  let digest = rv 32 in
  let dig_clr = reg spec start_ok in
  let dig_word =
    concat_msb
      [ taken_q; viol_q; viol_kind_q; taken_edge_q &: repeat taken_q 2; select vlog_d 15 10; select vlog_d 7 0 ]
  in
  let dig_next =
    List.fold (List.init 20 ~f:Fn.id) ~init:(digest.value ^: concat_msb [ dig_word; zero 12 ]) ~f:(fun d _ ->
      sll d 1 ^: mux2 d.:(31) (of_int ~width:32 0x0040_0007) (zero 32))
  in
  (* ---- proof tripwires (ENGINE.md): properties proved in formal/ (P27), so a flag set on
     silicon means a fault or a broken assumption. Sticky until err_clear ---- *)
  let pins_val = wire 8 in
  (* a pin shows its owner's registers in every clock (rule 6) *)
  let of_owner a b = let m = h.own &: repeat dual 8 in (m &: b) |: (~:m &: a) in
  let pins_en = of_owner poe_a poe_b in
  (* ---- the first use of something the context does not own (rule 9) ---- *)
  let own_err = rv 1 in
  let own_what = rv 4 in
  let not_checking = role.value <>:. Role.check in
  let tb_shift = (tb_home |: tb_addr) &: (we.tx_op ==:. Tx_op.shift) in
  let of_lane l k = any_fire &: (lane_cmd ==:. k) &: ~:(own_lane l) in
  let own_cmd l = reduce ~f:( |: ) (List.map [ Lane_cmd.go l; Lane_cmd.end_ l; Lane_cmd.crc l ] ~f:(of_lane l)) in
  let mine =
    [ act_en &: drive &: ((a_mask_all |: tmask_all) &: ~:my_pins <>:. 0), 0
    ; act_en &: is_load &: ~:tb_load &: ~:own_tx, 1
    ; push_byte &: ~:own_rx &: not_checking, 2
    ; of_lane 1 Lane_cmd.reset &: ~:(own_lane 0) |: own_cmd 0, 3
    ; own_cmd 1, 4
    ; (tb_any &: ~:tb_shift |: cmp_ptr_any |: cmp_tbl_any) &: ~:own_tbl, 5
    ]
    |> List.map ~f:(fun (valid, k) -> { With_valid.valid; value = concat_msb [ slot; of_int ~width:3 k ] })
  in
  let lanes_use =
    List.concat_mapi lanes ~f:(fun l (o : _ Lane.O.t) ->
      let who k = concat_msb [ h.owners.:(2 + l); of_int ~width:3 k ] in
      [ { With_valid.valid = o.under &: ~:(pkt_tx l) &: ~:(lane_has 0 l); value = who 1 }
      ; { With_valid.valid = o.push &: ~:(pkt_rx l) &: ~:(mux2 h.rx_to_tx (lane_has 0 l) (lane_has 1 l)); value = who 2 }
      ])
  in
  let first_use = priority_select (mine @ lanes_use) in
  Always.(
    compile
      [ if_
          h.err_clear
          [ own_err <--. 0; own_what <--. 0 ]
          [ when_ (first_use.valid &: ~:(own_err.value)) [ own_err <--. 1; own_what <-- first_use.value ] ]
      ]);
  let po_q = reg spec (pins_val &: ~:(h.open_drain)) in
  let oe_q = reg spec (pins_en &: ~:(h.open_drain &: pins_val)) in
  let od_q = reg spec h.open_drain in
  let trip_now =
    concat_lsb
      [ role.value ==:. Role.check &: (poe.value <>:. 0)
      ; po_q &: oe_q &: od_q <>:. 0
      ; in_compute &: (beat.value ==:. C.operations) |: (in_fetch &: (beat.value >:. beats))
      ; tx_used >:. data_fifo_depth |: rx_bad
      ]
    -- "f_trip_now"
  in
  let trip = rv 4 in
  ignore (trip.value -- "trip_r" : Signal.t);
  Always.(
    compile
      [ if_
          (start_ok |: dig_clr)  (* dig_clr drops an event of the start's own cycle *)
          [ digest <--. 0 ]
          [ when_ (taken_q |: viol_q) [ digest <-- dig_next ] ]
      ; if_ h.err_clear [ trip <--. 0 ] [ trip <-- (trip.value |: trip_now) ]
      ]);
  let accepts of_ =
    (Dec.header (concat_lsb (List.map rec_b ~f:of_))).accepting
  in
  let status : _ Status.t =
    { running = of_a phase <>:. phase_idle
    ; in_entry = (of_a phase ==:. phase_fetch) |: (of_a phase ==:. phase_compute)
    ; cur_loc = of_a cur_loc
    ; accepting = of_a phase ==:. phase_eval &: accepts of_a
    ; busy = ~:in_idle
    ; running_b = dual &: (of_b phase <>:. phase_idle)
    ; in_entry_b = dual &: ((of_b phase ==:. phase_fetch) |: (of_b phase ==:. phase_compute))
    ; cur_loc_b = repeat dual 6 &: of_b cur_loc
    ; accepting_b = dual &: (of_b phase ==:. phase_eval) &: accepts of_b
    ; halted_viol_b = dual &: halted_b
    ; own_err = own_err.value
    ; own_err_what = own_what.value
    ; taken = taken_q
    ; taken_edge = taken_edge_q
    ; viol = viol_q
    ; viol_kind = viol_kind_q
    ; timestamp
    ; tx_full
    ; tx_empty
    ; rx_data = rx_q
    ; rx_empty
    ; vlog_data = vlog_q
    ; vlog_empty
    ; cov_rdata = mux2 (in_idle &: ~:(sweeping.value)) i.ram.cov_rdata (zero 32)
    ; irq =
        rx_used >=: uresize (mux2 (h.rx_wm ==:. 0) (of_int ~width:5 1) h.rx_wm) (width rx_used)
        |: (h.tx_wm_en &: (tx_used <=: uresize h.tx_wm (width tx_used)))
        |: ~:vlog_empty
        |: halted_a
        |: (dual &: halted_b)
        |: irq_flag.value
    ; halted_viol = halted_a
    ; rx_overflow = rx_ovf.value
    ; vlog_overflow = vlog_ovf.value
    ; cov_overrun = cov_ovr.value
    ; image_valid = image_valid.value
    ; verify_busy = sweeping.value
    ; tx_collision = tx_collision.value
    ; tx_underrun = tx_underrun.value
    ; digest = digest.value
    ; trip = trip.value
    ; drops = concat_lsb (List.map drop_cnt ~f:(fun c -> c.value))
    ; host_err = host_err.value
    ; host_err_cause = host_err_cause.value
    ; lane_active = concat_lsb (List.init 2 ~f:(fun l -> match List.nth lanes l with Some o -> o.Lane.O.active | None -> gnd))
    ; lane_status =
        concat_msb
          (List.rev
             (List.init 2 ~f:(fun l ->
                match List.nth lanes l with
                | Some (o : _ Lane.O.t) ->
                  concat_msb [ o.done_; o.crc_ok; o.sync_hit; o.error; gnd; o.err_kind ]
                | None -> zero 8)))
    ; pkt_busy
    ; pkt_rdata = pkt_rdata.value
    ; pkt_cnt
    ; cnt = of_a cnt
    ; crc = crc_reg.value
    ; spec_locs = spec_locs.value
    ; main_locs = main_locs.value
    ; base_b = base_b.value
    ; main_b = main_b.value
    ; trace_ptr = tr_ptr.value
    ; trace_full = tr_full.value
    ; trace_wrapped = tr_wrapped.value
    ; tbl_late = tb_late.value
    ; tbl_drops = tb_drops.value
    }
  in
  (* open-drain pins drive only 0; a 1 releases the pin *)
  (* pin source select, then the open-drain output stage *)
  (* named for formal L4 (formal/lane_props.sv): prove.sh cuts the lane outputs there *)
  let l0 = lane_out 0 -- "f_lane0_out"
  and l1 = lane_out 1 -- "f_lane1_out"
  and pout_v = of_owner pout_a pout_b -- "f_pout" in
  let ck l name = (match List.nth lanes l with Some (o : _ Lane.O.t) -> o.ck | None -> gnd) -- name in
  let ck0 = ck 0 "f_lane0_ck"
  and ck1 = ck 1 "f_lane1_ck" in
  ignore (pins_en -- "f_poe" : Signal.t);
  let src_code p = concat_msb [ h.pin_src_hi.:(p); select h.pin_src ((3 * p) + 2) (3 * p) ] in
  let sourced code e =
    mux2
      code.:(3)
      (mux (select code 2 0) [ ck0; ck1; e ])
      (mux (select code 2 0) [ e; l0; ~:l0; l0 &: e; ~:l0 &: e; l1; ~:l1; l1 &: e ])
  in
  let pin_val = List.init 8 ~f:(fun p -> sourced (src_code p) pout_v.:(p)) |> concat_lsb in
  (* F3.5: uo[4 + k] shows a logical pin 0 to 3 of either context behind its source, 1 if it is released *)
  let uo =
    List.init 4 ~f:(fun k ->
      let c = out_code k in
      let p = select c 1 0 and b = c.:(2) in
      let of_pin v = mux p (List.init 4 ~f:(fun q -> v.:(q))) in
      let e = mux2 b (of_pin pout_b) (of_pin pout_a) and oe = mux2 b (dual &: of_pin poe_b) (of_pin poe_a) in
      c.:(3), c.:(3) &: (~:oe |: sourced (mux p (List.init 4 ~f:src_code)) e))
  in
  pins_val <== pin_val;
  { pins_out = pin_val &: ~:(h.open_drain)
  ; pins_oe = pins_en &: ~:(h.open_drain &: pin_val)
  ; uo_on = concat_lsb (List.map uo ~f:fst)
  ; uo_val = concat_lsb (List.map uo ~f:snd)
  ; status
  ; ram
  }
;;

let hierarchical scope i =
  let module H = Hierarchy.In_scope (I) (O) in
  H.hierarchical ~scope ~name:"spex_core" create i
;;

module Core_i = I

(** Simulation top: the core plus behavioural single-port RAMs standing in for the
    2 x 1P_256x64 record macros (one 256 x 128 store) and the 1P_256x32 coverage macro. *)
module Top = struct
  module I = struct
    type 'a t =
      { clock : 'a
      ; clear : 'a
      ; pins_in : 'a [@bits 8]
      ; pins_hn : 'a [@bits 8]
      ; ui_in : 'a [@bits 5]
      ; host : 'a Host_in.t [@rtlprefix "host_"]
      }
    [@@deriving hardcaml]
  end

  module O = struct
    type 'a t =
      { pins_out : 'a [@bits 8]
      ; pins_oe : 'a [@bits 8]
      ; uo_on : 'a [@bits 4]
      ; uo_val : 'a [@bits 4]
      ; status : 'a Status.t [@rtlprefix "st_"]
      }
    [@@deriving hardcaml]
  end

  let sp_ram ~clock ~size ~addr ~re ~we ~wdata =
    (Ram.create
       ~collision_mode:Read_before_write
       ~size
       ~write_ports:
         [| { write_clock = clock; write_address = addr; write_enable = we; write_data = wdata }
         |]
       ~read_ports:[| { read_clock = clock; read_address = addr; read_enable = re } |]
       ()).(0)
  ;;

  (** The location store: 16 byte-wide memories, so that a write changes only the byte of its mask bit. *)
  let store ~clock (r : _ Ram_out.t) =
    concat_lsb
      (List.init 16 ~f:(fun j ->
         sp_ram ~clock ~size:256 ~addr:r.rec_addr ~re:r.rec_re ~we:(r.rec_we &: r.rec_bm.:(j))
           ~wdata:(select r.rec_wdata ((8 * j) + 7) (8 * j))))
  ;;

  let create scope (i : _ I.t) : _ O.t =
    let ram_in = Ram_in.Of_signal.wires () in
    let core =
      hierarchical scope
        { Core_i.clock = i.clock; clear = i.clear; pins_in = i.pins_in; pins_hn = i.pins_hn; ui_in = i.ui_in; host = i.host; ram = ram_in }
    in
    let r = core.ram in
    Ram_in.Of_signal.assign
      ram_in
      { rec_rdata = store ~clock:i.clock r
      ; cov_rdata =
          sp_ram ~clock:i.clock ~size:256 ~addr:r.cov_addr ~re:r.cov_re ~we:r.cov_we ~wdata:r.cov_wdata
      };
    { pins_out = core.pins_out; pins_oe = core.pins_oe; uo_on = core.uo_on; uo_val = core.uo_val; status = core.status }
  ;;
end
