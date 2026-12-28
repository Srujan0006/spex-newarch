(** Cycle-accurate reference model of the SPEX engine, in plain OCaml.

    Written separately from [Engine] from the same semantics document (ENGINE.md),
    so that a lockstep test between the two catches RTL bugs. It shares only the
    record layout ([Layout]) with the RTL. *)

open! Base
open Layout

(** A lane's packet-mode settings (ENGINE.md, Packet mode: lane CSR bytes 24..27). *)
type pkt_cfg =
  { en : bool
  ; start : int (** byte address, 12 bits *)
  ; len : int (** bytes, 12 bits *)
  }
[@@deriving sexp_of]

let pkt_off = { en = false; start = 0; len = 0 }

type inputs =
  { pins_in : int
  ; pins_hn : int (** the pads at the falling clock edge (chip wrapper; WO-3.3) *)
  ; ui_in : int (** F3: ui[3..7] in bits 0 to 4 *)
  ; start : bool
  ; stop : bool
  ; role : int
  ; start_loc : int
  ; recover_loc : int
  ; cover_en : bool
  ; open_drain : int
  ; match_addr : int
  ; irq_ack : bool
  ; rec_we : bool
  ; rec_waddr : int (** byte address *)
  ; rec_wdata : int
  ; tx_push : bool
  ; tx_data : int
  ; tx_mark : bool (** R3: the pushed byte is its frame's last *)
  ; rx_pop : bool
  ; vlog_pop : bool
  ; cov_addr : int
  ; cov_we : bool
  ; cov_wdata : int
  ; lane0 : int Lane_cfg.t
  ; lane1 : int Lane_cfg.t
  ; pin_src : int
  ; pin_src_hi : int (** V2: the fourth source bit of each pin *)
  ; cov_re : bool
  ; lane_we : int
  ; err_clear : bool
  ; verify : bool
  ; crc_expect : int
  ; crc_expect_we : bool
  ; rx_wm : int
  ; tx_wm : int
  ; tx_wm_en : bool
  ; drop_clear : bool
  ; rx_to_tx : bool
  ; rx_commit : bool (** R5: CONFIG bit 6, the host sees committed RX bytes only *)
  ; cnt_updown : bool (** R6: CONFIG bit 7, cnt_op 2 increments *)
  ; cnt_a : int (** R6: CSR 0x0E, what cnt_op 2 loads (reset 7) *)
  ; cnt_b : int (** R6: CSR 0x0F, what cnt_op 3 loads (reset 8) *)
  ; crc_cfg : int (** R7: CSR 0x1F {src 2, mode 1:0} *)
  ; rx_group : int (** R8: CSR 0x2C {width code 4:3, base 2:0} *)
  ; rx_map : int list (** G2: CSRs 0x30..0x37 {width code 4:3, base 2:0}, reset {0, r} *)
  ; keep_chg : bool (** M1: CSR 0x2D bit 0, keep unused unwatched changes in EVAL *)
  ; stress_mode : int
  ; stress_mode_b : int
  ; rx_inv : bool (** CSR 0x2D bit 2: RX shifts take the inverted pin levels *)
  ; par_run : bool (** CSR 0x2D bit 3: flag 6 reads the running parity *)
  ; pre_entry : bool (** CSR 0x2D bit 4: clocks reset on the way into a /N location *)
  ; trace_en : bool (** V1: CSR 0x2D bit 5, latched at start *)
  ; trace_wrap : bool (** V1: CSR 0x2D bit 6 *)
  ; trace_mask : int (** V1: CSR 0x2E, reset 0xFF *)
  ; match8 : bool (** V3: CSR 0x2D bit 7, flags 7, 15 and 13 are the byte compares *)
  ; match_b : int (** V3: CSR 0x3D *)
  ; match_mask : int (** V3: CSR 0x3F, reset 0xFF: the bits compared *)
  ; spec_locs_we : bool (** CSR 0x1E write; [spec_locs] is the value written *)
  ; main_locs_we : bool (** CSR 0x40 write *)
  ; main_locs : int
  ; base_b_we : bool
  ; main_b_we : bool
  ; spec_locs : int
  ; pkt0 : pkt_cfg
  ; pkt1 : pkt_cfg
  ; pkt_req : bool (** host packet byte access (SPI space 7) *)
  ; pkt_we : bool
  ; pkt_addr : int
  ; pkt_wdata : int
  ; tbl_en : bool (** the data table (CSRs 0x48, 0x49): on *)
  ; tbl_ro : bool (** stores write nothing *)
  ; tbl_size : int (** log2 of the size; 0 to 3 act as 4, 12 to 15 as 11 *)
  ; tbl_base : int (** start / 16 *)
  ; tbl_we : bool (** the host writes one of those CSRs this cycle *)
  ; dual : bool (** two contexts, on alternate clocks (ENGINE.md, Two contexts): CSR 0x50 bit 7 *)
  ; halt_both : bool
  ; cov_wait : bool
  ; role_b : int
  ; start_loc_b : int
  ; recover_loc_b : int
  ; own : int (** pin p belongs to B if bit p is 1 *)
  ; owners : int (** CSR 0x52: TX 0, RX 1, lane 0 2, lane 1 3, table 4, CRC 5 *)
  ; two_we : bool (** the host writes CSR 0x50 to 0x52 or 0x43 to 0x47 this clock *)
  ; alt_a : int (** F3.2: logical pin p of A reads ui[3 + p] (p < 5) or wire p - 5 *)
  ; alt_b : int
  ; out_sel : int (** F3.5: 4 bits per output uo[4 + k]: on, context, logical pin 2 *)
  ; wire_own : int (** F3.7: wire k is set by B if bit k is 1 *)
  }

let zero_lane_cfg = Lane_cfg.map Lane_cfg.port_widths ~f:(fun _ -> 0)

let idle_inputs =
  { pins_in = 0
  ; pins_hn = 0
  ; ui_in = 0
  ; start = false
  ; stop = false
  ; role = 0
  ; start_loc = 0
  ; recover_loc = 0
  ; cover_en = false
  ; open_drain = 0
  ; match_addr = 0
  ; irq_ack = false
  ; rec_we = false
  ; rec_waddr = 0
  ; rec_wdata = 0
  ; tx_push = false
  ; tx_data = 0
  ; tx_mark = false
  ; rx_pop = false
  ; vlog_pop = false
  ; cov_addr = 0
  ; cov_we = false
  ; cov_wdata = 0
  ; lane0 = zero_lane_cfg
  ; lane1 = zero_lane_cfg
  ; pin_src = 0
  ; pin_src_hi = 0
  ; cov_re = false
  ; lane_we = 0
  ; err_clear = false
  ; verify = false
  ; crc_expect = 0
  ; crc_expect_we = false
  ; rx_wm = 0
  ; tx_wm = 0
  ; tx_wm_en = false
  ; drop_clear = false
  ; rx_to_tx = false
  ; rx_commit = false
  ; cnt_updown = false
  ; cnt_a = 7
  ; cnt_b = 8
  ; crc_cfg = 0
  ; rx_group = 0
  ; rx_map = List.init 8 ~f:Fn.id
  ; keep_chg = false
  ; stress_mode = 0
  ; stress_mode_b = 0
  ; rx_inv = false
  ; par_run = false
  ; pre_entry = false
  ; trace_en = false
  ; trace_wrap = false
  ; trace_mask = 0xFF
  ; match8 = false
  ; match_b = 0
  ; match_mask = 0xFF
  ; spec_locs_we = false
  ; main_locs_we = false
  ; main_locs = 0
  ; base_b_we = false
  ; main_b_we = false
  ; spec_locs = 0
  ; pkt0 = pkt_off
  ; pkt1 = pkt_off
  ; pkt_req = false
  ; pkt_we = false
  ; pkt_addr = 0
  ; pkt_wdata = 0
  ; tbl_en = false
  ; tbl_ro = false
  ; tbl_size = 0
  ; tbl_base = 0
  ; tbl_we = false
  ; dual = false
  ; halt_both = false
  ; cov_wait = false
  ; role_b = 0
  ; start_loc_b = 0
  ; recover_loc_b = 0
  ; own = 0
  ; owners = 0
  ; two_we = false
  ; alt_a = 0
  ; alt_b = 0
  ; out_sel = 0
  ; wire_own = 0
  }
;;

(** What the RTL shows on its outputs (pins and [Engine.Status]). *)
type outputs =
  { pins_out : int
  ; pins_oe : int
  ; uo_on : int (** F3.5: which of uo[4..7] show a logical pin, and their levels *)
  ; uo_val : int
  ; running : bool
  ; in_entry : bool
  ; cur_loc : int
  ; accepting : bool
  ; taken : bool
  ; taken_edge : int
  ; viol : bool
  ; viol_kind : int
  ; timestamp : int
  ; tx_full : bool
  ; tx_empty : bool
  ; rx_data : int
  ; rx_empty : bool
  ; vlog_data : int
  ; vlog_empty : bool
  ; cov_rdata : int
  ; irq : bool
  ; halted_viol : bool
  ; rx_overflow : bool
  ; vlog_overflow : bool
  ; cov_overrun : bool
  ; image_valid : bool
  ; verify_busy : bool
  ; host_err : bool
  ; host_err_cause : int
  ; tx_collision : bool
  ; tx_underrun : bool
  ; digest : int
  ; trip : int (** always 0: the tripwires watch proved properties *)
  ; drops : int
  ; lane_active : int
  ; lane_status : int
  ; pkt_busy : bool
  ; pkt_rdata : int
  ; pkt_cnt : int (** lane 1 in bits 23:12 *)
  ; cnt : int (** R6: the bit counter, host CSR 0x29 *)
  ; crc : int (** R7: the byte CRC unit's register, host CSRs 0x2A-0x2B *)
  ; spec_locs : int
  ; trace_ptr : int (** V1: CSR 0x2F *)
  ; trace_full : bool
  ; trace_wrapped : bool
  ; tbl_late : bool (** CSR 0x4A bit 7 *)
  ; tbl_drops : int (** CSR 0x4A bits 3:0 *)
  ; running_b : bool (** B's part of the status, 0 with one context *)
  ; halted_viol_b : bool
  ; accepting_b : bool
  ; in_entry_b : bool
  ; cur_loc_b : int
  ; own_err : int option (** the first use of something not owned: context * 8 + part *)
  }
[@@deriving sexp_of, equal]

type table_event =
  | Nothing
  | Home
  | Addr
  | Load
  | Load_early
  | Store
  | Store_protected
  | Store_busy
  | Store_refused
[@@deriving equal]

(** The data table's state (ENGINE.md, Data table). *)
type table =
  { mutable ptr : int
  ; mutable ahead : int option (** the byte at the pointer, once it has arrived *)
  ; mutable want : bool (** a read of it is asked for *)
  ; mutable coming : int option (** a read granted last cycle: the byte's place in its word *)
  ; mutable waiting : (int * int) option (** a store not yet written: address, byte *)
  ; mutable late : bool
  ; mutable lost : int (** stores dropped or refused, stops at 15 *)
  ; mutable event : table_event (** what the last cycle did, for the tests' counts *)
  ; mutable moved : bool (** a compute record has written the pointer and its last operation is still to come (F2.9) *)
  }

type phase =
  | Idle
  | Fetch of int
  | Eval
  | Compute of int (** the operation of a compute record that runs in this turn (ENGINE.md, Compute records) *)

(** The state of one spec (ENGINE.md, Two contexts, rule 2a), while the other context has its turn. *)
type held =
  { h_pins_prev : int
  ; h_more_prev : int
  ; h_phase : phase
  ; h_cur_loc : int
  ; h_role : int
  ; h_beats : Hardcaml.Bits.t array
  ; h_hdr : int Header.t
  ; h_edges : int Edge.t array
  ; h_changed : int
  ; h_multi : int
  ; h_kept : int
  ; h_ages2 : int array
  ; h_ages : int array
  ; h_tages : int array
  ; h_clocks : int array
  ; h_tx_sr : int
  ; h_tx_last : bool
  ; h_rx_sr : int
  ; h_prev_rx : int
  ; h_rx_n : int
  ; h_rx_msb : bool
  ; h_cnt : int
  ; h_to_logged : bool
  ; h_pre : int
  ; h_recover_lat : int
  ; h_par : bool
  ; h_ent_rst : int
  ; h_late : int
  ; h_regs : int array
  ; h_z : bool
  ; h_c : bool
  ; h_n : bool
  }

type t =
  { rec_mem : Hardcaml.Bits.t array
  ; cov_mem : int array
  ; mutable rec_rdata : Hardcaml.Bits.t
  ; mutable cov_rdata : int
  ; mutable sync1 : int
  ; mutable hsync : int (* the half-cycle sample's rising-edge flop *)
  ; mutable pins_h : int (* aligned with pins_s *)
  ; mutable pins_s : int
  ; mutable pins_q : int
  ; mutable pins_prev : int (* the pins at this context's last turn; = pins_q with one context *)
  ; mutable ui1 : int (* F3: the two synchroniser flops of ui[3..7] *)
  ; mutable ui_s : int
  ; mutable wires : int
  ; mutable more_prev : int (* what the pins with [alt] = 1 read at this context's last turn: ui 4:0, wires 7:5 *)
  ; lane_s : int array (* the logical pins as each lane has them behind its own flop, and one clock older *)
  ; lane_q : int array
  ; mutable phase : phase
  ; mutable cur_loc : int
  ; mutable role : int
  ; mutable beats : Hardcaml.Bits.t array
  ; mutable hdr : int Header.t
  ; mutable edges : int Edge.t array
  ; mutable changed : int
  ; mutable multi : int (* pins that changed again before EVAL (AMBIGUOUS) *)
  ; mutable kept : int (* M1: unwatched changes no taken edge used, kept in EVAL *)
  ; mutable ages2 : int array (* age of each pin's second change *)
  ; mutable ages : int array
  ; mutable tages : int array
      (* prescaler ticks since each pin's latched change (R1, 2026-12-06): the clock
         increments since the change was seen; equals [ages] at /1 *)
  ; mutable clocks : int array
  ; mutable pout : int
  ; mutable poe : int
  ; mutable tx_sr : int
  ; mutable rx_sr : int
  ; mutable prev_rx : int (** V3: the byte of the engine's last RX push of this run *)
  ; mutable rx_n : int (* shifts into rx_sr since the last push, saturating at 8 (R2) *)
  ; mutable rx_msb : bool (* the last shift was MSB-first (shift_msb) *)
  ; mutable cnt : int
  ; mutable lfsr : int
  ; mutable to_logged : bool
  ; mutable halted_viol : bool
  ; mutable irq_flag : bool
  ; mutable rx_ovf : bool
  ; mutable vlog_ovf : bool
  ; mutable cov_ovr : bool
  ; (* V1, trace: on for this run, the run's first cycle, cycles since the last entry, entries
       written since start, the entry decided last cycle *)
    mutable tr_on : bool
  ; mutable tr_first : bool
  ; mutable tr_gap : int
  ; mutable tr_n : int
  ; mutable tr_stage : (int * int) option
  ; mutable timestamp : int
  ; tx_fifo : int Queue.t (* entries: bit 8 the frame-end mark (R3), bits 7:0 the byte *)
  ; mutable tx_last : bool (* R3: the last engine load's mark *)
  ; rx_fifo : int Queue.t
  ; vlog_fifo : int Queue.t
  ; mutable vlog_stage : int option
      (** the entry of last cycle's violation, written into the log this cycle *)
  ; mutable taken : bool
  ; mutable taken_edge : int
  ; mutable viol : bool
  ; mutable viol_kind : int
  ; lanes : Lane_model.t array
  ; mutable strobes : int (* V2: clock strobes on their way, bit k from k + 1 cycles ago *)
  ; rx_wait : int option array (* lane 1, engine: one-entry wait buffers *)
  ; mutable rx_stage : int option
      (** the engine's push of last cycle (rx_sr then), entering the arbitration now *)
  ; mutable rx_stage_c : bool (** R5: that push commits (with or without a byte) *)
  ; mutable rx_wait_c : bool (** R5: the engine's waiting byte commits when it enters *)
  ; mutable rx_rc : int (** R5: committed bytes at the RX FIFO's head *)
  ; mutable crc : int (** R7 *)
  ; mutable crc_good : bool
  ; mutable crc_fresh : bool (** the next byte starts from the initial value *)
  ; mutable crc_tx_stage : int option (** last cycle's engine load, for src 1 *)
  ; mutable pre : int
  ; mutable recover_lat : int
  ; mutable host_err : bool
  ; mutable image_valid : bool
  ; mutable sweeping : bool
  ; mutable sw_cnt : int
  ; mutable host_err_cause : int
  ; mutable tx_collision : bool
  ; mutable tx_underrun : bool
  ; mutable par : bool (** odd number of ones shifted in since start, crc_init or commit *)
  ; mutable digest : int
  ; mutable dig_ev : int option (** last cycle's event word, folded in this cycle *)
  ; mutable ent_rst : int (** clocks reset by the edge (or start) that began this FETCH *)
  ; drops : int array (* RX lane 0, RX lane 1, RX engine, violation log, coverage *)
  ; (* coverage pipeline *)
    mutable s1 : (int * int) option (* addr, offset *)
  ; mutable s2 : (int * int * int * int) option (* addr, n, min, max *)
  ; (* packet mode (ENGINE.md, Packet mode) *)
    mutable spec_locs : int (** V6: records in the spec region, 1..128 *)
  ; mutable main_locs : int (** V6: main records, 1..64 *)
  ; pkt_p : int array (** per lane: bytes moved since GO *)
  ; pkt_on : bool array (** TX: GO seen, no END, reset or stop since *)
  ; pkt_head : int option array (** TX head register *)
  ; pkt_inflight : int option array (** TX: byte index of a read granted last cycle *)
  ; pkt_wreg : (int * int) option array (** RX write register: address, byte *)
  ; mutable host_req : (bool * int * int) option (** we, address, data *)
  ; mutable host_inflight : int option (** byte index of a host read granted last cycle *)
  ; mutable pkt_rdata : int
  ; table : table
  ; (* two contexts (ENGINE.md, Two contexts). The fields above hold the state of the context whose turn was last *)
    mutable two : bool (** [dual] in the last clock *)
  ; mutable turn : int (** whose turn the last clock was: 0 A, 1 B *)
  ; mutable parked : held option (** the other one's state *)
  ; bank_out : int array (** pin values and enables, a register per context *)
  ; bank_oe : int array
  ; halted : bool array
  ; mutable rec_rdata_q : Hardcaml.Bits.t (** the store's word one clock later *)
  ; mutable start_waits : bool (** a start came in B's turn *)
  ; mutable start_b : bool (** A started in the last clock *)
  ; mutable stop_q : bool
  ; mutable halt_q : bool (** a context halted in the last clock *)
  ; mutable viol_rx : bool (** last clock's violation came from the RX FIFO's owner *)
  ; mutable viol_crc : bool
  ; mutable crc_rx_stage : int option (** last clock's push, if the byte CRC's owner made it *)
  ; mutable crc_commit : bool
  ; mutable cov_waiting : (int * int) option (** rule 21: address, offset *)
  ; mutable own_err : int option
  ; mutable late : int (** late overflow: 3 or 4 in the two turns before edges 2 and 3 count *)
  ; mutable regs : int array (** r0 to r3 and the flags of compute records *)
  ; mutable z : bool
  ; mutable c : bool
  ; mutable n : bool
  ; mutable base_b : int (** B's first record *)
  ; mutable main_b : int
  }

(* ENGINE.md, Limits: TX and RX 16 bytes (32 until version 4), the violation log 4 *)
let fifo_depth = 16
let vlog_depth = 4

(** Bit lanes in the chip; must match [Engine.num_lanes]. *)
let num_lanes = 2

let decode_now t =
  let record = Hardcaml.Bits.concat_lsb (Array.to_list t.beats) in
  let hdr, edges = Spec.decode record in
  t.hdr <- hdr;
  t.edges <- edges
;;

let create () =
  let t =
    { rec_mem = Array.init 256 ~f:(fun _ -> Hardcaml.Bits.zero beat_bits)
    ; cov_mem = Array.create ~len:256 0
    ; rec_rdata = Hardcaml.Bits.zero beat_bits
    ; cov_rdata = 0
    ; sync1 = 0
    ; hsync = 0
    ; pins_h = 0
    ; pins_s = 0
    ; pins_q = 0
    ; pins_prev = 0
    ; ui1 = 0
    ; ui_s = 0
    ; wires = 0
    ; more_prev = 0
    ; lane_s = Array.create ~len:num_lanes 0
    ; lane_q = Array.create ~len:num_lanes 0
    ; phase = Idle
    ; cur_loc = 0
    ; role = 0
    ; beats = Array.init beats ~f:(fun _ -> Hardcaml.Bits.zero beat_bits)
    ; hdr = Header.map Header.port_widths ~f:(fun _ -> 0)
    ; edges = [||]
    ; changed = 0
    ; multi = 0
    ; kept = 0
    ; ages2 = Array.create ~len:8 0
    ; ages = Array.create ~len:8 0
    ; tages = Array.create ~len:8 0
    ; clocks = Array.create ~len:3 0
    ; pout = 0
    ; poe = 0
    ; tx_sr = 0
    ; rx_sr = 0
    ; prev_rx = 0
    ; rx_n = 0
    ; rx_msb = false
    ; cnt = 0
    ; lfsr = 0xACE1
    ; to_logged = false
    ; halted_viol = false
    ; irq_flag = false
    ; rx_ovf = false
    ; vlog_ovf = false
    ; cov_ovr = false
    ; tr_on = false
    ; tr_first = false
    ; tr_gap = 0
    ; tr_n = 0
    ; tr_stage = None
    ; timestamp = 0
    ; tx_fifo = Queue.create ()
    ; tx_last = false
    ; rx_fifo = Queue.create ()
    ; vlog_fifo = Queue.create ()
    ; vlog_stage = None
    ; taken = false
    ; taken_edge = 0
    ; viol = false
    ; viol_kind = 0
    ; lanes = Array.init num_lanes ~f:(fun _ -> Lane_model.create ())
    ; strobes = 0
    ; rx_wait = Array.create ~len:2 None
    ; rx_stage = None
    ; rx_stage_c = false
    ; rx_wait_c = false
    ; rx_rc = 0
    ; crc = 0
    ; crc_good = false
    ; crc_fresh = false
    ; crc_tx_stage = None
    ; pre = 0
    ; recover_lat = 0
    ; host_err = false
    ; image_valid = false
    ; sweeping = false
    ; sw_cnt = 0
    ; host_err_cause = 0
    ; tx_collision = false
    ; tx_underrun = false
    ; par = false
    ; digest = 0
    ; dig_ev = None
    ; ent_rst = 0
    ; drops = Array.create ~len:5 0
    ; s1 = None
    ; s2 = None
    ; spec_locs = 128
    ; main_locs = 64
    ; pkt_p = Array.create ~len:num_lanes 0
    ; pkt_on = Array.create ~len:num_lanes false
    ; pkt_head = Array.create ~len:num_lanes None
    ; pkt_inflight = Array.create ~len:num_lanes None
    ; pkt_wreg = Array.create ~len:num_lanes None
    ; host_req = None
    ; host_inflight = None
    ; pkt_rdata = 0
    ; two = false
    ; turn = 0
    ; parked = None
    ; bank_out = [| 0; 0 |]
    ; bank_oe = [| 0; 0 |]
    ; halted = [| false; false |]
    ; rec_rdata_q = Hardcaml.Bits.zero beat_bits
    ; start_waits = false
    ; start_b = false
    ; stop_q = false
    ; halt_q = false
    ; viol_rx = false
    ; viol_crc = false
    ; crc_rx_stage = None
    ; crc_commit = false
    ; cov_waiting = None
    ; own_err = None
    ; table = { ptr = 0; ahead = None; want = false; coming = None; waiting = None; late = false; lost = 0; event = Nothing; moved = false }
    ; late = 0
    ; regs = Array.create ~len:4 0
    ; z = false
    ; c = false
    ; n = false
    ; base_b = 0
    ; main_b = 64
    }
  in
  decode_now t;
  t
;;

let bit v k = (v lsr k) land 1 = 1
let b2i b = if b then 1 else 0
let is_idle = function Idle -> true | _ -> false

(** The context whose turn it is, does nothing. *)
let turn_idle t = is_idle t.phase

let hold t =
  { h_pins_prev = t.pins_prev
  ; h_more_prev = t.more_prev
  ; h_phase = t.phase
  ; h_cur_loc = t.cur_loc
  ; h_role = t.role
  ; h_beats = Array.copy t.beats
  ; h_hdr = t.hdr
  ; h_edges = t.edges
  ; h_changed = t.changed
  ; h_multi = t.multi
  ; h_kept = t.kept
  ; h_ages2 = Array.copy t.ages2
  ; h_ages = Array.copy t.ages
  ; h_tages = Array.copy t.tages
  ; h_clocks = Array.copy t.clocks
  ; h_tx_sr = t.tx_sr
  ; h_tx_last = t.tx_last
  ; h_rx_sr = t.rx_sr
  ; h_prev_rx = t.prev_rx
  ; h_rx_n = t.rx_n
  ; h_rx_msb = t.rx_msb
  ; h_cnt = t.cnt
  ; h_to_logged = t.to_logged
  ; h_pre = t.pre
  ; h_recover_lat = t.recover_lat
  ; h_par = t.par
  ; h_ent_rst = t.ent_rst
  ; h_late = t.late
  ; h_regs = Array.copy t.regs
  ; h_z = t.z
  ; h_c = t.c
  ; h_n = t.n
  }
;;

let take t (h : held) =
  t.pins_prev <- h.h_pins_prev;
  t.more_prev <- h.h_more_prev;
  t.phase <- h.h_phase;
  t.cur_loc <- h.h_cur_loc;
  t.role <- h.h_role;
  t.beats <- h.h_beats;
  t.hdr <- h.h_hdr;
  t.edges <- h.h_edges;
  t.changed <- h.h_changed;
  t.multi <- h.h_multi;
  t.kept <- h.h_kept;
  t.ages2 <- h.h_ages2;
  t.ages <- h.h_ages;
  t.tages <- h.h_tages;
  t.clocks <- h.h_clocks;
  t.tx_sr <- h.h_tx_sr;
  t.tx_last <- h.h_tx_last;
  t.rx_sr <- h.h_rx_sr;
  t.prev_rx <- h.h_prev_rx;
  t.rx_n <- h.h_rx_n;
  t.rx_msb <- h.h_rx_msb;
  t.cnt <- h.h_cnt;
  t.to_logged <- h.h_to_logged;
  t.pre <- h.h_pre;
  t.recover_lat <- h.h_recover_lat;
  t.par <- h.h_par;
  t.ent_rst <- h.h_ent_rst;
  t.late <- h.h_late;
  t.regs <- h.h_regs;
  t.z <- h.h_z;
  t.c <- h.h_c;
  t.n <- h.h_n
;;

(** The chip is Idle: with two contexts, both. *)
let in_idle t =
  turn_idle t && ((not t.two) || Option.for_all t.parked ~f:(fun h -> is_idle h.h_phase))
;;

(** What the status shows of context [k] (0 A, 1 B): phase, location, accepting. *)
let view t k =
  let ph, loc, (hdr : int Header.t) =
    match t.parked with
    | Some h when t.two && k <> t.turn -> h.h_phase, h.h_cur_loc, h.h_hdr
    | _ -> t.phase, t.cur_loc, t.hdr
  in
  ph, loc, match ph with Eval -> hdr.accepting = 1 | _ -> false
;;

let lane_out t l = if l < num_lanes then t.lanes.(l).Lane_model.out else 1

(** ENGINE.md, Pins: the value of pin [p] by its source select, for the context [k] (0 A, 1 B) that drives it. *)
let pin_value t (i : inputs) p k =
    let e = (t.bank_out.(k) lsr p) land 1
    and l0 = lane_out t 0
    and l1 = lane_out t 1 in
      match ((i.pin_src lsr (3 * p)) land 7) + (8 * ((i.pin_src_hi lsr p) land 1)) with
      | 0 -> e
      | 1 -> l0
      | 2 -> 1 - l0
      | 3 -> l0 land e
      | 4 -> (1 - l0) land e
      | 5 -> l1
      | 6 -> 1 - l1
      | 7 -> l1 land e
      | 8 -> Lane_model.clock t.lanes.(0) i.lane0
      | 9 -> Lane_model.clock t.lanes.(1) i.lane1
      | _ -> e
;;

let pin_values t (i : inputs) =
  List.init 8 ~f:(fun p -> pin_value t i p (if i.dual then (i.own lsr p) land 1 else 0) lsl p) |> List.fold ~init:0 ~f:( lor )
;;

(** F3.5: (on, context, logical pin) of output uo[4 + k]. *)
let output_of (i : inputs) k =
  let c = (i.out_sel lsr (4 * k)) land 15 in
  c land 8 <> 0, (c lsr 2) land 1, c land 3
;;

(** Its level: the logical pin behind its source, 1 if that is released; 1 too if it names B with one context. *)
let output_level t (i : inputs) k =
  let on, ctx, p = output_of i k in
  if not on then 0 else if (ctx = 1 && not i.dual) || (t.bank_oe.(ctx) lsr p) land 1 = 0 then 1 else pin_value t i p ctx
;;

(** F3.2: the logical pins of a context (or of the owner of a lane), from the chip's pins and the ui inputs and wires. *)
let logical ~alt ~pins ~more = pins land lnot alt land 0xFF lor (more land alt)

let lane_status t =
  List.init 2 ~f:(fun l ->
    if l >= num_lanes
    then 0
    else (
      let s = t.lanes.(l) in
      let b x = if x then 1 else 0 in
      ((b (Lane_model.equal_mode s.mode Done) lsl 7)
       lor (b s.crc_ok lsl 6)
       lor (b s.sync_hit lsl 5)
       lor (b s.error lsl 4)
       lor s.kind)
      lsl (8 * l)))
  |> List.fold ~init:0 ~f:( lor )
;;

let outputs t (i : inputs) =
  let v = pin_values t i in
  let poe = if i.dual then (t.bank_oe.(1) land i.own) lor (t.bank_oe.(0) land lnot i.own) else t.bank_oe.(0) in
  let phase_a, loc_a, acc_a = view t 0 in
  let phase_b, loc_b, acc_b = if i.dual then view t 1 else Idle, 0, false in
  let halted_b = i.dual && t.halted.(1) in
  { pins_out = v land lnot i.open_drain land 0xFF
  ; pins_oe = poe land lnot (i.open_drain land v) land 0xFF
  ; uo_on = List.fold (List.range 0 4) ~init:0 ~f:(fun a k -> let on, _, _ = output_of i k in if on then a lor (1 lsl k) else a)
  ; uo_val = List.fold (List.range 0 4) ~init:0 ~f:(fun a k -> a lor (output_level t i k lsl k))
  ; running = not (is_idle phase_a)
  ; in_entry = (match phase_a with Fetch _ | Compute _ -> true | _ -> false)
  ; cur_loc = loc_a
  ; accepting = acc_a
  ; running_b = not (is_idle phase_b)
  ; in_entry_b = (match phase_b with Fetch _ | Compute _ -> true | _ -> false)
  ; cur_loc_b = loc_b
  ; accepting_b = acc_b
  ; halted_viol_b = halted_b
  ; own_err = t.own_err
  ; taken = t.taken
  ; taken_edge = t.taken_edge
  ; viol = t.viol
  ; viol_kind = t.viol_kind
  ; timestamp = t.timestamp
  ; tx_full = Queue.length t.tx_fifo = fifo_depth
  ; tx_empty = Queue.is_empty t.tx_fifo
  ; rx_data = Option.value (Queue.peek t.rx_fifo) ~default:0
  ; rx_empty = t.rx_rc = 0
  ; vlog_data = Option.value (Queue.peek t.vlog_fifo) ~default:0
  ; vlog_empty = Queue.is_empty t.vlog_fifo
  ; cov_rdata =
      (* refused while running or while the image check sweep runs *)
      (if in_idle t && not t.sweeping then t.cov_rdata else 0)
  ; irq =
      (* watermarks: RX holds at least rx_wm bytes (0 acts as 1); TX at most tx_wm *)
      t.rx_rc >= max 1 i.rx_wm
      || (i.tx_wm_en && Queue.length t.tx_fifo <= i.tx_wm)
      || (not (Queue.is_empty t.vlog_fifo))
      || t.halted.(0)
      || halted_b
      || t.irq_flag
  ; halted_viol = t.halted.(0)
  ; rx_overflow = t.rx_ovf
  ; vlog_overflow = t.vlog_ovf
  ; cov_overrun = t.cov_ovr
  ; image_valid = t.image_valid
  ; verify_busy = t.sweeping
  ; host_err = t.host_err
  ; host_err_cause = t.host_err_cause
  ; tx_collision = t.tx_collision
  ; tx_underrun = t.tx_underrun
  ; digest = t.digest
  ; trip = 0
  ; drops = Array.foldi t.drops ~init:0 ~f:(fun k acc c -> acc lor (c lsl (8 * k)))
  ; lane_active =
      List.init num_lanes ~f:(fun l -> if Lane_model.active t.lanes.(l) then 1 lsl l else 0)
      |> List.fold ~init:0 ~f:( lor )
  ; lane_status = lane_status t
  ; pkt_busy = Option.is_some t.host_req || Option.is_some t.host_inflight
  ; pkt_rdata = t.pkt_rdata
  ; pkt_cnt = t.pkt_p.(0) lor (t.pkt_p.(1) lsl 12)
  ; cnt = (match t.parked with Some h when t.two && t.turn = 1 -> h.h_cnt | _ -> t.cnt)
  ; crc = t.crc
  ; spec_locs = t.spec_locs
  ; trace_ptr = t.tr_n % 256
  ; trace_full = t.tr_n >= 256
  ; trace_wrapped = t.tr_n > 256
  ; tbl_late = t.table.late
  ; tbl_drops = t.table.lost
  }
;;

(** CRC-32 (IEEE 802.3, as zlib's crc32) over the first [words] words of the location store
    (the spec region; all 256 by default): words in address order, each as 16 bytes
    little-endian. *)
let store_crc32 ?(words = 256) (mem : Hardcaml.Bits.t array) =
  let crc = ref 0xFFFF_FFFF in
  Array.iter (Array.sub mem ~pos:0 ~len:words) ~f:(fun w ->
    for k = 0 to 15 do
      let b = Hardcaml.Bits.to_int (Hardcaml.Bits.select w ((8 * k) + 7) (8 * k)) in
      crc := !crc lxor b;
      for _ = 1 to 8 do
        crc := if !crc land 1 = 1 then (!crc lsr 1) lxor 0xEDB8_8320 else !crc lsr 1
      done
    done);
  !crc lxor 0xFFFF_FFFF
;;

let byte_of (w : Hardcaml.Bits.t) k = Hardcaml.Bits.to_int (Hardcaml.Bits.select w ((8 * k) + 7) (8 * k))

let set_byte (w : Hardcaml.Bits.t) k v =
  Hardcaml.Bits.concat_lsb
    (List.init 16 ~f:(fun j ->
       if j = k then Hardcaml.Bits.of_int ~width:8 v else Hardcaml.Bits.select w ((8 * j) + 7) (8 * j)))
;;

(** ENGINE.md, Packet mode: the core's view for tests (the RTL does not have these yet). *)
let pkt_busy t = Option.is_some t.host_req || Option.is_some t.host_inflight

let pkt_rdata t = t.pkt_rdata
let pkt_cnt t l = t.pkt_p.(l)
let spec_locs t = t.spec_locs

let reverse8 v =
  let r = ref 0 in
  for k = 0 to 7 do
    if bit v k then r := !r lor (1 lsl (7 - k))
  done;
  !r
;;

(** ENGINE.md, Data table, rule 2: the store address of the table's byte [ptr]. *)
let table_address (i : inputs) ptr =
  let size = 1 lsl max 4 (min 11 i.tbl_size) in
  (i.tbl_base * 16) lor (ptr % size)
;;

let clock_sel t c = t.clocks.(if c = 3 then 2 else c)

(** V1: the longest delta a trace entry holds. *)
let trace_gap_max = (1 lsl 24) - 1

(** One operation of a compute record (F2.1, F2.2), on the values of its sources. *)
module Compute = struct
  type op =
    { code : int
    ; with_carry : bool
    ; dest : int
    ; a : int
    ; b : int
    ; constant : int option
    ; clock_high : bool (** clock 0 as a source: its high byte *)
    ; set_flags : bool
    ; last : bool
    }

  type result =
    { value : int
    ; z : bool
    ; c : bool
    ; n : bool
    }

  let operations = 7
  let field record hi lo = Hardcaml.Bits.to_int (Hardcaml.Bits.select record hi lo)

  let op_of record k =
    let low = if k < 3 then 56 + (24 * k) else 128 + (24 * (k - 3)) in
    let f hi lo = field record (low + hi) (low + lo) in
    let use_constant = f 13 13 = 1 in
    { code = f 2 0
    ; with_carry = f 3 3 = 1
    ; dest = f 6 4
    ; a = f 9 7
    ; b = f 12 10
    ; constant = (if use_constant then Some (f 21 14) else None)
    ; clock_high = (not use_constant) && f 14 14 = 1
    ; set_flags = f 22 22 = 1
    ; last = f 23 23 = 1 || k = operations - 1
    }
  ;;

  (** condition, target if true, target if false *)
  let branch_of record = field record 226 224, 63 - field record 233 228, 63 - field record 239 234

  let reads_a op = op.code <> 6
  let reads_b op = op.code <> 7 && Option.is_none op.constant
  let writes op = op.code <> 2

  (** [c]: the carry flag before. The flags of the result are those the operation would set. *)
  let run op ~a ~b ~c =
    let carry_in = if c then 1 else 0 in
    let value, carry =
      match op.code with
      | 0 -> a + b, a + b > 255
      | 1 ->
        let d = a - b - if op.with_carry then carry_in else 0 in
        d, d < 0
      | 2 -> a - b, a < b
      | 3 -> a + b + carry_in, a + b + carry_in > 255
      | 4 -> a land b, c
      | 5 -> a lxor b, c
      | 6 -> b, c
      | _ -> (a / 2) + (if op.with_carry then 128 * carry_in else 0), a % 2 = 1
    in
    let value = value land 255 in
    { value; z = value = 0; c = carry; n = value >= 128 }
  ;;

  let holds condition ~z ~c ~n =
    match condition with
    | 0 -> true
    | 1 -> z
    | 2 -> not z
    | 3 -> c
    | 4 -> not c
    | 5 -> n
    | 6 -> not n
    | _ -> false
  ;;
end

(** The start and recover locations lie in the spec. *)
let locations_ok t (i : inputs) =
  i.start_loc < t.main_locs && i.recover_loc < t.main_locs && t.main_locs <= t.spec_locs
  && ((not i.dual)
      || (i.start_loc_b < t.main_b && i.recover_loc_b < t.main_b && t.base_b >= t.main_locs && t.base_b + t.main_b <= t.spec_locs))
;;

let start_accepted t (i : inputs) = i.start && t.image_valid && locations_ok t i && not (i.trace_en && i.cover_en)

(** Rule 12: a start takes effect in this turn, for context [me]. *)
let starts_now t (i : inputs) ~me = (me = 0 && (start_accepted t i || t.start_waits)) || (me = 1 && t.start_b)

(** Advance one clock cycle with inputs [i]. *)
let step t (i : inputs) =
  (* whose turn: A in the first clock with two contexts, then each in turn *)
  (match i.dual, t.two with
   | true, false ->
     t.parked <- Some (hold t);
     t.turn <- 0
   | true, true ->
     let other = Option.value_exn t.parked in
     t.parked <- Some (hold t);
     take t other;
     t.turn <- 1 - t.turn
   | false, _ -> t.turn <- 0);
  t.two <- i.dual;
  let me = t.turn in
  t.pout <- t.bank_out.(me);
  t.poe <- t.bank_oe.(me);
  t.halted_viol <- t.halted.(me);
  let owner part = (i.owners lsr part) land 1 in
  let owns part = (not i.dual) || owner part = me in
  (* F3.6: the uio pins it owns, and the logical pins that an output shows *)
  let my_pins =
    List.fold (List.range 0 4) ~init:(if not i.dual then 0xFF else if me = 1 then i.own else lnot i.own land 0xFF) ~f:(fun a k ->
      match output_of i k with true, c, p when c = me -> a lor (1 lsl p) | _ -> a)
  in
  let own_tx = owns 0 and own_rx = owns 1 and own_table = owns 4 and own_crc = owns 5 in
  let check = t.role = Role.check in
  (* rule 8: empty for a context that does not own it *)
  let tx_view = if own_tx then Queue.peek t.tx_fifo else None in
  let chip_idle = in_idle t in
  (* F3.2, F3.3: the pins as this context sees them, now and at its last turn, both through the present [alt] *)
  let alt = if me = 1 then i.alt_b else i.alt_a in
  let more = t.ui_s lor (t.wires lsl 5) in
  let seen = logical ~alt ~pins:t.pins_s ~more in
  let chg_now = seen lxor logical ~alt ~pins:t.pins_prev ~more:t.more_prev in
  let in_eval = match t.phase with Eval -> true | _ -> false in
  (* M1: kept changes count only in EVAL (ENGINE.md, Kept changes) *)
  let changed_all = t.changed lor chg_now lor (if in_eval then t.kept else 0) in
  let ovf = Hardcaml.Bits.to_bool (Hardcaml.Bits.bit t.beats.(0) Compact.ovf_bit) in
  let entry_now = match t.phase with Fetch b -> b = Layout.entry - 1 | _ -> false in
  (* late overflow: the two turns after the entry action evaluate edges 0 and 1 only, while the overflow
     record arrives; [t.late] = the word that lands this turn + 1, 0 when the record is complete *)
  let late = in_eval && t.late > 0 in
  let edge_valid k (e : int Edge.t) = e.valid = 1 && not (late && k >= 2) in
  let tx_empty = Queue.is_empty t.tx_fifo in
  let rx_full = Queue.length t.rx_fifo = fifo_depth in
  let lane_flags_now = Array.map t.lanes ~f:Lane_model.flags in
  (* V3 (ENGINE.md, Byte compares): the masked bits of rx_sr equal those of [v] *)
  let same_as v = List.for_all (List.init 8 ~f:Fn.id) ~f:(fun k -> (not (bit i.match_mask k)) || Bool.equal (bit t.rx_sr k) (bit v k)) in
  let flag f =
    match f with
    | 7 when i.match8 -> same_as i.match_addr
    | 15 when i.match8 -> same_as i.match_b
    | 13 when i.match8 -> same_as (0xFF - t.prev_rx)
    | 0 -> true
    | 1 -> t.cnt = 0
    | 2 -> bit t.tx_sr 0
    | 3 -> bit t.rx_sr 0
    | 4 -> Option.is_none tx_view
    | 5 -> own_rx && rx_full
    | 6 -> if i.par_run then t.par else Int.popcount (t.rx_sr land 0xFF) % 2 = 1
    | 7 -> (t.rx_sr lsr 1) land 0x7F = i.match_addr land 0x7F
    (* R7: flag 14 reads the byte CRC unit's check while it is on *)
    | 14 when i.crc_cfg land 3 <> 0 -> own_crc && t.crc_good
    | f ->
      (* lane (f - 8) / 4: done, crc_ok, sync_hit, error *)
      let l = (f - 8) / 4 in
      l < num_lanes && owns (2 + l) && List.nth_exn lane_flags_now.(l) ((f - 8) % 4)
  in
  let stress = t.role = Role.stress in
  (* ENGINE.md: a pin change is judged against the clocks as they were when it was
     seen. The earliest latched change on the edge's change pins sets the age, counted
     in prescaler ticks (the clocks' increments since the change; R1, 2026-12-06) *)
  let tick_age (e : int Edge.t) =
    List.init 8 ~f:(fun p -> if bit t.changed p && bit e.chg_mask p then t.tages.(p) else 0)
    |> List.fold ~init:0 ~f:max
  in
  let clock_seen (e : int Edge.t) =
    let c = clock_sel t e.clk in
    if c = 0xFFFF then c else max 0 (c - tick_age e)
  in
  let multi_eff = t.multi lor (t.changed land chg_now) in
  let relevant =
    Array.foldi t.edges ~init:t.hdr.watch ~f:(fun k acc e -> if edge_valid k e then acc lor e.chg_mask else acc)
  in
  let amb_pins = multi_eff land relevant in
  let amb_now = in_eval && (not late) && amb_pins <> 0 in
  let fires (e : int Edge.t) =
    let c = clock_seen e in
    e.valid = 1
    && (seen lxor e.pin_val) land e.pin_mask = 0
    && (e.chg_mask = 0 || changed_all land e.chg_mask <> 0)
    && c >= e.lo
    && c <= e.hi
    && (if e.flag = 0 && e.flag_inv = 1
        then t.tx_last (* R3: flag 0 inverted reads tx_last *)
        else Bool.( <> ) (flag e.flag) (e.flag_inv = 1))
    && ((not stress)
        || e.hi = 0xFFFF
        ||
        match (if me = 1 then i.stress_mode_b else i.stress_mode) with
        | 0 -> true
        | 1 -> c = e.lo
        | 2 -> c = e.hi
        | _ ->
          (* rule 2c: B draws from other bits *)
          let draw = if me = 1 then (t.lfsr lsr 12) lxor (t.lfsr lsr 4) else t.lfsr in
          draw land 0xF = 0 || c = e.hi)
  in
  let winner =
    (* ENGINE.md, Pins: a relevant pin that changed more than once before EVAL is
       ambiguous; edges waiting on it cannot fire, and unless the policy is continue
       no edge fires *)
    if in_eval
    then
      Array.findi t.edges ~f:(fun k e ->
        edge_valid k e
        && ((not late)
            || (amb_pins = 0
                && t.changed land t.hdr.watch land lnot e.chg_mask = 0
                && (e.chg_mask = 0 || e.target <> t.cur_loc)))
        && fires e && e.chg_mask land multi_eff = 0 && ((not amb_now) || t.hdr.policy = Policy.continue))
      |> Option.map ~f:fst
    else None
  in
  let any_fire = Option.is_some winner in
  let w = Option.value winner ~default:3 in
  let we = t.edges.(w) in
  let h = t.hdr in
  let timeout_now =
    in_eval
    && (not late)
    && (not any_fire)
    && h.inv_en = 1
    && clock_sel t h.inv_clk > h.inv_hi
    && not t.to_logged
  in
  let unexp_now = in_eval && (not late) && (not any_fire) && changed_all land h.watch <> 0 in
  (* one entry per cycle: AMBIGUOUS (kind 0) wins over UNEXPECTED and TIMEOUT *)
  let viol_now = timeout_now || unexp_now || amb_now in
  let viol_kind_now = if amb_now then 0 else (b2i timeout_now lsl 1) lor b2i unexp_now in
  (* the action of this cycle *)
  let act_en = entry_now || any_fire in
  let drive = t.role = Role.drive || stress in
  let a_mask, a_val, a_oe, a_rst, a_tx_op, a_cnt_op, a_rx_op, a_tx_pin =
    if entry_now
    then h.drive_mask, h.out_val, h.out_oe, h.clk_reset, h.tx_op, h.cnt_op, 0, None
    else
      ( we.drive_mask
      , we.out_val
      , we.out_oe
      , we.clk_reset
      , we.tx_op
      , we.cnt_op
      , we.rx_op
      , if we.tx_pin_en = 1 then Some we.tx_pin else None )
  in
  (* ENGINE.md, Data table, operations: only on an edge, and only with the table on *)
  let table_op =
    if not (any_fire && i.tbl_en)
    then `None
    else if we.rx_op = Rx_op.push
    then if we.rx_pin >= 4 then `Store else `None
    else if we.rx_op = Rx_op.none && we.tx_pin_en = 0
    then (
      match we.rx_pin % 4, we.tx_op with
      | 1, _ -> `Home
      | 2, _ -> `Addr
      | 3, (1 | 2) -> `Load
      | _ -> `None)
    else `None
  in
  let table_load = match table_op with `Load -> true | _ -> false in
  let table_store = match table_op with `Store -> true | _ -> false in
  let is_load = act_en && (a_tx_op = Tx_op.load || a_tx_op = Tx_op.load_rev) in
  (* rule 9: what this turn uses without owning it; the number is the part's *)
  let lane_command = if any_fire && we.tx_pin_en = 0 then we.tx_pin else 0 in
  let not_owned =
    if not i.dual
    then None
    else (
      let sent = match a_tx_pin with Some k -> ((1 lsl (if we.rx_op <> Rx_op.none then 1 else 1 lsl (we.rx_pin land 3))) - 1) lsl k | None -> 0 in
      let commands l = lane_command <> 0 && (lane_command - 1) / 4 = l && lane_command <> Lane_cmd.reset in
      let home_or_addr_shift = (match table_op with `Home | `Addr -> true | _ -> false) && we.tx_op = Tx_op.shift in
      List.find_map
        [ act_en && drive && (a_mask lor sent) land 0xFF land lnot my_pins <> 0, 0
        ; is_load && (not table_load) && not own_tx, 1
        ; act_en && a_rx_op = Rx_op.push && (not table_store) && ((entry_now || we.rx_pin land 1 = 0) || t.rx_n > 0) && (not own_rx) && not check, 2
        ; commands 0 && not (owns 2) || (lane_command = Lane_cmd.reset && not (owns 2 || owns 3)), 3
        ; commands 1 && not (owns 3), 4
        ; (match table_op with `None -> false | _ -> not (own_table || home_or_addr_shift)), 5
        ]
        ~f:(fun (b, k) -> if b then Some ((8 * me) + k) else None))
  in
  let table_op = if own_table then table_op else `None in
  (* ---- compute records (F2): the operation of this turn, on the state as it is now; a [start] in this turn wins (F2.14) ---- *)
  let computing =
    match t.phase with
    | Compute k when not (starts_now t i ~me) ->
      let record = Hardcaml.Bits.concat_lsb (Array.to_list t.beats) in
      let op = Compute.op_of record k in
      let source s =
        match s with
        | 4 -> t.rx_sr
        | 5 -> if i.tbl_en && own_table then Option.value t.table.ahead ~default:0xFF else 0xFF
        | 6 -> t.cnt
        | 7 -> if op.clock_high then t.clocks.(0) / 256 else t.clocks.(0) land 0xFF
        | r -> t.regs.(r)
      in
      let r = Compute.run op ~a:(source op.a) ~b:(match op.constant with Some k -> k | None -> source op.b) ~c:t.c in
      let z, c, n = if op.set_flags then r.z, r.c, r.n else t.z, t.c, t.n in
      let condition, yes, no = Compute.branch_of record in
      let truth = Compute.holds condition ~z ~c ~n in
      Some (op, r.value, (z, c, n), if op.last then Some (truth, if truth then yes else no) else None)
    | _ -> None
  in
  let comp_reads_table =
    match computing with
    | Some (op, _, _, _) -> i.tbl_en && ((Compute.reads_a op && op.a = 5) || (Compute.reads_b op && op.b = 5))
    | None -> false
  in
  let comp_dest = match computing with Some (op, v, _, _) when Compute.writes op -> Some (op.dest, v) | _ -> None in
  let comp_pointer = match comp_dest with Some (6, v) when i.tbl_en -> Some v | _ -> None in
  let branch = match computing with Some (_, _, _, b) -> b | None -> None in
  let not_owned = if i.dual && (comp_reads_table || Option.is_some comp_pointer) && not own_table then Some ((8 * me) + 5) else not_owned in
  let comp_reads_table = comp_reads_table && own_table in
  let comp_pointer = if own_table then comp_pointer else None in
  (* ---- compute next state ---- *)
  (* R8 (2026-12-08): an edge with no RX op takes its send_bit / shift width from rx_pin
     bits 1:0 (1, 2, 4 or 8 pins); the RX group from CSR rx_group *)
  let width_of code = match code land 3 with 0 -> 1 | 1 -> 2 | 2 -> 4 | _ -> 8 in
  let tx_w = if entry_now || we.rx_op <> Rx_op.none then 1 else width_of we.rx_pin in
  (* G2 (2026-12-11): the edge's rx_pin picks a map entry {width code, base}; a width
     code 0 on rx_group's base takes rx_group's width (the R8 rule) *)
  let m = List.nth_exn i.rx_map we.rx_pin in
  let rx_base = m land 7 in
  let rx_w =
    if m lsr 3 land 3 <> 0 then width_of (m lsr 3)
    else if rx_base = i.rx_group land 7 then width_of (i.rx_group lsr 3)
    else 1
  in
  let a_mask = a_mask land my_pins in
  let n_pout, n_poe =
    if act_en && drive
    then (
      let p = t.pout land lnot a_mask lor (a_val land a_mask) in
      let o = t.poe land lnot a_mask lor (a_oe land a_mask) in
      match a_tx_pin with
      | None -> p, o
      | Some k ->
        (* R8: pins k .. k + w - 1 (not past pin 7) take tx_sr[w - 1 .. 0] *)
        let m = ((1 lsl tx_w) - 1) lsl k land 0xFF land my_pins in
        let v = (t.tx_sr lsl k) land m in
        p land lnot m lor v, o lor m)
    else t.pout, t.poe
  in
  let tx_pop = is_load && (not table_load) && own_tx in
  let loaded =
    if table_load
    then if own_table then Option.value t.table.ahead ~default:0xFF else 0xFF
    else Option.value tx_view ~default:0xFF land 0xFF
  in
  let n_tx_last =
    if table_load then false
    else if is_load then Option.value_map tx_view ~default:false ~f:(fun v -> v lsr 8 = 1) else t.tx_last
  in
  let n_tx_sr =
    if not act_en
    then t.tx_sr
    else (
      match a_tx_op with
      | 0 -> t.tx_sr
      | 1 -> loaded
      | 2 -> reverse8 loaded
      | _ -> ((0xFF lsl (8 - tx_w)) lor (t.tx_sr lsr tx_w)) land 0xFF)
  in
  let rx_pins = if i.rx_inv then lnot seen land 0xFF else seen in
  let rx_g = (rx_pins lsr rx_base) land ((1 lsl rx_w) - 1) in
  let n_rx_sr =
    if not act_en
    then t.rx_sr
    else (
      match a_rx_op with
      | 1 -> ((rx_g lsl (8 - rx_w)) lor (t.rx_sr lsr rx_w)) land 0xFF
      | 2 -> ((t.rx_sr lsl rx_w) lor rx_g) land 0xFF
      | _ -> t.rx_sr)
  in
  (* R2 (2026-12-06): a push with rx_pin bit 0 set is a partial push: the bits shifted
     in since the last push, as if zeros were shifted in until the byte was complete;
     nothing when there are none *)
  let partial = act_en && a_rx_op = Rx_op.push && (not entry_now) && (not table_store) && we.rx_pin land 1 = 1 in
  let aligned =
    let k = 8 - t.rx_n in
    if t.rx_msb then (t.rx_sr lsl k) land 0xFF else t.rx_sr lsr k
  in
  let rx_byte_pushed = act_en && a_rx_op = Rx_op.push && (not table_store) && ((not partial) || t.rx_n > 0) in
  let rx_push = rx_byte_pushed && own_rx in
  (* R5: a push with rx_pin bit 1 commits (with or without a byte) *)
  let rx_commit_act =
    act_en && a_rx_op = Rx_op.push && (not entry_now) && (not table_store) && we.rx_pin land 2 <> 0
  in
  let n_rx_n, n_rx_msb =
    if not act_en
    then t.rx_n, t.rx_msb
    else (
      match a_rx_op with
      | 1 -> Int.min 8 (t.rx_n + rx_w), false
      | 2 -> Int.min 8 (t.rx_n + rx_w), true
      | 3 -> 0, t.rx_msb
      | _ -> t.rx_n, t.rx_msb)
  in
  let n_cnt =
    if not act_en
    then t.cnt
    else (
      match a_cnt_op with
      | 0 -> t.cnt
      (* R6 (2026-12-08): op 2 loads cnt_a (reset 7), op 3 cnt_b (reset 8); with
         cnt_updown op 2 increments instead *)
      | 1 -> (t.cnt - 1) land 0xFF
      | 2 -> if i.cnt_updown then (t.cnt + 1) land 0xFF else i.cnt_a
      | _ -> i.cnt_b)
  in
  (* prescaler of the record in the record registers *)
  let tick =
    match h.prescale with
    | 0 -> true
    | 1 -> t.pre land 7 = 7
    | 2 -> t.pre land 63 = 63
    | _ -> t.pre = 511
  in
  (* R1b (2026-12-06): a clock that an edge resets reads that edge's tick age, so it
     counts from the change the edge waited on (0 for an edge without a change, and for
     an entry action) *)
  let rst_val = if any_fire then tick_age we else 0 in
  (* ENGINE.md, Prescaler, pre_entry: the new header reaches the record registers at the
     end of FETCH beat 1. If it has a prescaler, the clocks
     reset on the way in forget what they counted at the old rate *)
  let pre_entry_now =
    i.pre_entry
    &&
    match t.phase with Fetch 2 -> h.prescale <> 0 | _ -> false
  in
  let n_clocks =
    Array.mapi t.clocks ~f:(fun k c ->
      if act_en && bit a_rst k then rst_val
      else if bit t.ent_rst k && pre_entry_now then b2i tick
      else if c = 0xFFFF || not tick then c else c + 1)
  in
  (* ENGINE.md, Host access rules: a refused access sets host_err, first cause kept *)
  let running = not chip_idle in
  let lane_active l = l < num_lanes && Lane_model.active t.lanes.(l) in
  (* ENGINE.md, Packet mode: the spec region is locations 0 .. spec_locs - 1 *)
  let spec_end = 32 * t.spec_locs in
  let locs_ok = locations_ok t i in
  let start_go = start_accepted t i in
  (* rule 12: A starts in its next turn, B in the clock after; [start_ok] is this context's start, [start_chip] A's *)
  let start_chip = me = 0 && (start_go || t.start_waits) in
  let start_ok = start_chip || (me = 1 && t.start_b) in
  t.start_waits <- start_go && me = 1;
  t.start_b <- start_chip && i.dual;
  (* rules 14 and 15 *)
  let stop_now = i.stop || (i.dual && t.stop_q) in
  t.stop_q <- i.stop;
  let halted_last = i.dual && t.halt_q in
  let stop_me = stop_now || (halted_last && i.halt_both) in
  let pkt_busy_now = pkt_busy t in
  let pkt_refused =
    i.pkt_req && (pkt_busy_now || (i.pkt_we && i.pkt_addr land 0xFFF < spec_end))
  in
  let err_cause =
    if (i.rec_we || i.spec_locs_we || i.main_locs_we || i.base_b_we || i.main_b_we || i.tbl_we || i.two_we) && running
    then 1
    else if ((i.cov_we || i.cov_re) && running)
            || (i.cov_we && (Option.is_some t.s1 || Option.is_some t.s2 || Option.is_some t.cov_waiting))
            || ((i.cov_we || i.cov_re) && Option.is_some t.tr_stage)
    then 2 (* also a write while the coverage pipeline drains after stop, or any access while the last
              trace entry is written *)
    else if (bit i.lane_we 0 && lane_active 0) || (bit i.lane_we 1 && lane_active 1)
    then 3
    else if i.start && not (t.image_valid && locs_ok && not (i.trace_en && i.cover_en))
    then 4 (* start refused: image not checked, or a start / recover location outside the spec *)
    else if t.sweeping && (i.rec_we || i.cov_we || i.cov_re || i.pkt_req)
    then 5 (* busy: the image check sweep owns the store *)
    else if i.tx_push && i.rx_to_tx
    then 6 (* the bridge owns the TX FIFO *)
    else if pkt_refused
    then 7 (* packet access: one already pending, or a write inside the spec region *)
    else 0
  in
  if i.err_clear
  then (
    t.host_err <- false;
    t.host_err_cause <- 0)
  else if err_cause <> 0 && not t.host_err
  then (
    t.host_err <- true;
    t.host_err_cause <- err_cause);
  if i.err_clear then t.tx_collision <- false;
  (* bit lanes: the winning edge's tx_pin field is the command when tx_pin_en = 0 *)
  let cmd l = if owns (2 + l) then lane_command else 0 in
  let tx_head = Option.map (Queue.peek t.tx_fifo) ~f:(fun v -> v land 0xFF) in
  (* rule 8: a lane whose owner does not own its FIFO finds it empty, or its bytes go nowhere *)
  let lane_has part l = (not i.dual) || owner part = owner (2 + l) in
  let lane_dest = if i.rx_to_tx then 0 else 1 in
  (* packet mode: per lane, a TX lane reads its next byte into its head register, an RX
     lane's byte waits in its write register (ENGINE.md, Packet mode) *)
  let lane_cfg l = if l = 0 then i.lane0 else i.lane1 in
  let pkt l = if l = 0 then i.pkt0 else i.pkt1 in
  let pkt_tx l = (pkt l).en && (lane_cfg l).dir = 0 in
  let pkt_rx l = (pkt l).en && (lane_cfg l).dir = 1 in
  let pkt_addr l = (pkt l).start + t.pkt_p.(l) in
  let pkt_room l = t.pkt_p.(l) < (pkt l).len && pkt_addr l <= 0xFFF && pkt_addr l >= spec_end in
  let lane_cmds =
    Array.init num_lanes ~f:(fun l : Lane_model.cmd ->
      { go = cmd l = Lane_cmd.go l
      ; end_ = cmd l = Lane_cmd.end_ l
      ; crc = cmd l = Lane_cmd.crc l
      ; reset =
          cmd l = Lane_cmd.reset || stop_now
          (* rule 15a: this clock is the other context's, so the one that halted is [1 - me] *)
          || (halted_last && (i.halt_both || owner (2 + l) = 1 - me))
      })
  in
  (* store requests, from the state at the start of the cycle *)
  let tx_req =
    Array.init num_lanes ~f:(fun l ->
      pkt_tx l
      && t.pkt_on.(l)
      && Lane_model.active t.lanes.(l)
      && Option.is_none t.pkt_head.(l)
      && Option.is_none t.pkt_inflight.(l)
      && pkt_room l)
  in
  let lane_req =
    Array.init num_lanes ~f:(fun l ->
      tx_req.(l) || (pkt_rx l && Option.is_some t.pkt_wreg.(l)))
  in
  let lane_steps =
    Array.mapi t.lanes ~f:(fun l lane ->
      let cfg = lane_cfg l in
      let samp = bit t.strobes cfg.samp_dly in
      if pkt_tx l
      then
        Lane_model.step
          ~pkt_ready:(Option.is_some t.pkt_head.(l) || not (pkt_room l))
          lane cfg lane_cmds.(l) ~pins_s:t.lane_s.(l) ~pins_q:t.lane_q.(l) ~pins_h:t.pins_h ~tx_head:t.pkt_head.(l)
      else Lane_model.step ~samp lane cfg lane_cmds.(l) ~pins_s:t.lane_s.(l) ~pins_q:t.lane_q.(l) ~pins_h:t.pins_h ~tx_head:(if lane_has 0 l then tx_head else None))
  in
  (* V2: the strobes move on; GO of a lane that samples by them, reset or stop drops them *)
  (let now = b2i (Array.exists lane_steps ~f:(fun s -> s.Lane_model.strobe)) in
   let drop l =
     let k = lane_cmds.(l) in
     k.reset || (k.go && (lane_cfg l).dir = 1 && (lane_cfg l).samp_lane = 1)
   in
   t.strobes <- (if drop 0 || drop 1 then 0 else ((t.strobes lsl 1) lor now) land 0xFF));
  let lane_pop =
    Array.existsi lane_steps ~f:(fun l s -> s.Lane_model.pop && not (pkt_tx l))
  in
  let lane_push l =
    if l < num_lanes && (not (pkt_rx l)) && lane_has lane_dest l then lane_steps.(l).Lane_model.push else None
  in
  let not_owned_lane l =
    let s = lane_steps.(l) in
    let who = 8 * owner (2 + l) in
    if (not (lane_has 0 l)) && s.Lane_model.under && not (pkt_tx l)
    then Some (who + 1)
    else if (not (lane_has lane_dest l)) && Option.is_some s.Lane_model.push && not (pkt_rx l)
    then Some (who + 2)
    else None
  in
  if i.err_clear
  then t.own_err <- None
  else if Option.is_none t.own_err
  then t.own_err <- Option.first_some not_owned (Option.first_some (not_owned_lane 0) (not_owned_lane 1));
  (* coverage *)
  (* V1: no coverage in a traced run, nor in the cycle of a start that begins one *)
  let cov_fire = (any_fire || Option.is_some branch) && i.cover_en && (not t.tr_on) && not (start_chip && i.trace_en) in
  (* the record that holds word [b] of the location, or edge b: the context's base, then its main records, then the overflow *)
  let base = if me = 1 then t.base_b else 0 and main = if me = 1 then t.main_b else t.main_locs in
  let record_of k = (base + t.cur_loc + if k >= 2 then main else 0) land 127 in
  (* F2.11: a compute branch counts as edge 0 (true) or 1 (false) of its record, with clock 0 as it is now *)
  let taken_now = match branch with Some (truth, _) -> Some (if truth then 0 else 1) | None -> winner in
  let cov_edge = Option.value taken_now ~default:w in
  let cov_addr_now = (record_of cov_edge lsl 1) lor (cov_edge land 1) in
  let off_now = min 4095 (if Option.is_some branch then t.clocks.(0) else clock_seen we) in
  let merge_now, drop_now =
    match t.s1 with
    | Some (a, _) when cov_fire && a = cov_addr_now -> true, false
    | s1 ->
      (* rule 21: an update that finds the memory busy, or another one waiting, waits if the place is free *)
      let must_wait = cov_fire && (Option.is_some s1 || Option.is_some t.cov_waiting) in
      let room = Option.is_none t.cov_waiting || Option.is_none s1 in
      false, must_wait && not (i.cov_wait && room)
  in
  let fresh = if cov_fire && (not merge_now) && not drop_now then Some (cov_addr_now, off_now) else None in
  let n_s1, n_waiting =
    match t.s1, t.cov_waiting with
    | None, None -> fresh, None
    | None, (Some _ as w) -> w, fresh
    | Some _, None -> None, fresh
    | Some _, (Some _ as w) -> None, w
  in
  let n_s2 =
    Option.map t.s1 ~f:(fun (a, off) ->
      if merge_now then a, 2, min off off_now, max off off_now else a, 1, off, off)
  in
  (* SRAM accesses this cycle (single port each) *)
  let fetch_rd =
    match t.phase with
    | Fetch b when b < 2 || ((ovf || Layout.padded) && b < 4) -> Some b (* padded: version 3's four reads *)
    (* F1.10: an edge that leaves the location gives the port back, the word is not needed *)
    | Eval when late && t.late = 3 && not (any_fire && we.target <> t.cur_loc) -> Some 3
    | _ -> None
  in
  let host_cov_we =
    i.cov_we && chip_idle && Option.is_none t.s2 && Option.is_none t.s1 && Option.is_none t.cov_waiting && Option.is_none t.tr_stage
    && not t.sweeping
  in
  let n_rec_rdata =
    ref
      (match fetch_rd with
       | Some b -> t.rec_mem.((record_of b lsl 1) lor (b land 1))
       | None -> t.rec_rdata)
  in
  (* this cycle's sweep state: t.sweeping changes below, in the sweep's first and last cycle *)
  let sweeping_now = t.sweeping in
  let store_we = i.rec_we && chip_idle && not t.sweeping in
  let write_byte a b = t.rec_mem.(a lsr 4) <- set_byte t.rec_mem.(a lsr 4) (a land 15) b in
  if store_we then write_byte i.rec_waddr i.rec_wdata;
  (* the store port: the engine (FETCH, the sweep, a record write), then lane 0, lane 1,
     then the host; one access per cycle *)
  let engine_port = Option.is_some fetch_rd || t.sweeping || store_we in
  (* a byte write is done in its grant cycle and leaves the word last read alone *)
  let wreg_written = Array.create ~len:num_lanes false in
  let host_written = ref false in
  let table_written = ref false in
  let table_read = ref None in
  let grant =
    if engine_port
    then `None
    else if lane_req.(0)
    then `Lane 0
    else if num_lanes > 1 && lane_req.(1)
    then `Lane 1
    else if Option.is_some t.table.waiting
    then `Table_write
    else if t.table.want
    then `Table_read
    else if Option.is_some t.host_req
    then `Host
    else `None
  in
  let n_inflight = Array.create ~len:num_lanes None in
  let n_host_inflight = ref None in
  (match grant with
   | `Lane l when tx_req.(l) ->
     let a = pkt_addr l in
     n_rec_rdata := t.rec_mem.(a lsr 4);
     n_inflight.(l) <- Some (a land 15);
     t.pkt_p.(l) <- t.pkt_p.(l) + 1
   | `Lane l ->
     Option.iter t.pkt_wreg.(l) ~f:(fun (a, b) -> write_byte a b);
     wreg_written.(l) <- true
   | `Table_write ->
     Option.iter t.table.waiting ~f:(fun (a, b) -> write_byte a b);
     table_written := true
   | `Table_read ->
     let a = table_address i t.table.ptr in
     n_rec_rdata := t.rec_mem.(a lsr 4);
     table_read := Some (a land 15)
   | `Host ->
     (match t.host_req with
      | Some (true, a, b) ->
        write_byte a b;
        host_written := true
      | Some (false, a, _) ->
        n_rec_rdata := t.rec_mem.(a lsr 4);
        n_host_inflight := Some (a land 15);
        t.host_req <- None
      | None -> ())
   | `None -> ());
  (* ENGINE.md, Image validation: a sweep over the whole store (256 words, 16 bytes
     each, little-endian) computes CRC-32; only a match sets image_valid *)
  let verify_go = i.verify && chip_idle && not t.sweeping in
  (* a spec_locs write is taken while Idle (also during the sweep, which it aborts) *)
  let spec_we = (i.spec_locs_we || i.main_locs_we || i.base_b_we || i.main_b_we) && chip_idle in
  let sweep_abort = t.sweeping && (i.start || i.rec_we || i.crc_expect_we || spec_we) in
  if store_we || i.crc_expect_we || spec_we then t.image_valid <- false;
  if verify_go
  then (
    t.sweeping <- true;
    t.sw_cnt <- 0;
    t.image_valid <- false)
  else if t.sweeping
  then (
    if t.sw_cnt = spec_end
    then (
      t.sweeping <- false;
      t.image_valid <- store_crc32 ~words:(2 * t.spec_locs) t.rec_mem = i.crc_expect);
    if sweep_abort
    then (
      t.sweeping <- false;
      t.image_valid <- false);
    t.sw_cnt <- t.sw_cnt + 1);
  let cov_read_addr =
    match t.s1 with
    | Some (a, _) -> a
    | None -> i.cov_addr
  in
  let n_cov_rdata =
    if Option.is_some t.s2 || host_cov_we || Option.is_some t.tr_stage
    then t.cov_rdata
    else t.cov_mem.(cov_read_addr)
  in
  (match t.s2 with
   | Some (a, n, mn, mx) ->
     let old = t.cov_rdata in
     let oc = (old lsr 24) land 0xFF
     and omin = (old lsr 12) land 0xFFF
     and omax = old land 0xFFF in
     let word =
       if oc = 0
       then (n lsl 24) lor (mn lsl 12) lor mx
       else (min 255 (oc + n) lsl 24) lor (min omin mn lsl 12) lor max omax mx
     in
     t.cov_mem.(a) <- word
   | None -> if host_cov_we then t.cov_mem.(i.cov_addr) <- i.cov_wdata);
  (* ---- trace (ENGINE.md, Trace) ---- *)
  Option.iter t.tr_stage ~f:(fun (a, w) -> t.cov_mem.(a) <- w);
  t.tr_stage <- None;
  let trace_lost = ref false in
  if running && t.tr_on
  then (
    let first = t.tr_first in
    let change = (not first) && (t.pins_s lxor t.pins_q) land i.trace_mask <> 0 in
    let marker = (not first) && t.tr_gap = trace_gap_max in
    if first || change || marker
    then (
      if t.tr_n >= 256 && not i.trace_wrap
      then trace_lost := change
      else (
        t.tr_stage <- Some (t.tr_n % 256, ((if first then 0 else t.tr_gap) lsl 8) lor t.pins_s);
        t.tr_n <- t.tr_n + 1);
      t.tr_gap <- 1)
    else t.tr_gap <- t.tr_gap + 1;
    t.tr_first <- false);
  (* ---- FIFOs ---- *)
  let push q v ovf =
    if Queue.length q < fifo_depth
    then (
      Queue.enqueue q v;
      false)
    else ovf
  in
  let tx_pop_now = (tx_pop || lane_pop) && not tx_empty in
  (* the engine and a lane take the same head byte; one pop, and it is flagged *)
  if tx_pop && lane_pop && not i.err_clear then t.tx_collision <- true;
  if i.err_clear
  then t.tx_underrun <- false
  else if (tx_pop && tx_empty) || Array.exists lane_steps ~f:(fun s -> s.Lane_model.under)
  then t.tx_underrun <- true;
  let rx_pop_now = i.rx_pop && t.rx_rc > 0 in
  let vlog_pop_now = i.vlog_pop && not (Queue.is_empty t.vlog_fifo) in
  let tx_full_now = Queue.length t.tx_fifo = fifo_depth in
  let rx_full_now = rx_full in
  let vlog_full_now = Queue.length t.vlog_fifo = vlog_depth in
  let watched_age =
    List.init 8 ~f:(fun p -> if bit t.changed p && bit h.watch p then t.ages.(p) else 0)
    |> List.fold ~init:0 ~f:max
  in
  (* AMBIGUOUS is timed at the second change on the lowest ambiguous pin (seen now if
     it is not latched yet) *)
  let amb_age =
    match List.find (List.init 8 ~f:Fn.id) ~f:(fun p -> bit amb_pins p) with
    | Some p -> if bit t.multi p then t.ages2.(p) else 0
    | None -> 0
  in
  let age = if amb_now then amb_age else if unexp_now then watched_age else 0 in
  let log_ts = (t.timestamp - if i.dual then 2 * age else age) land 0xFFFF_FFFF in
  let log_ts = if i.dual then (log_ts land 0x7FFF_FFFF) lor (me lsl 31) else log_ts in
  let vlog_word =
    (log_ts lsl 16) lor (t.cur_loc lsl 10) lor (viol_kind_now lsl 8) lor seen
  in
  if tx_pop_now then ignore (Queue.dequeue_exn t.tx_fifo : int);
  if i.tx_push && (not i.rx_to_tx) && not tx_full_now
  then Queue.enqueue t.tx_fifo (i.tx_data lor if i.tx_mark then 0x100 else 0);
  if rx_pop_now then ignore (Queue.dequeue_exn t.rx_fifo : int);
  (* RX FIFO: lane 0, then lane 1, then the engine; a push that loses waits in its
     one-entry buffer, a push into a full buffer is dropped *)
  (* the engine's push enters one cycle late, whatever stop or start do this cycle *)
  let news = [| lane_push 1; t.rx_stage |] in
  let stage_c = t.rx_stage_c in
  t.rx_stage <- (if rx_push then Some (if partial then aligned else t.rx_sr) else None);
  t.rx_stage_c <- rx_commit_act && own_rx;
  let reqs = Array.mapi news ~f:(fun s n -> if Option.is_some t.rx_wait.(s) then t.rx_wait.(s) else n) in
  let accepted =
    match lane_push 0 with
    | Some b -> Some (b, -1)
    | None ->
      (match reqs.(0), reqs.(1) with
       | Some b, _ -> Some (b, 0)
       | None, Some b -> Some (b, 1)
       | None, None -> None)
  in
  (* R5: the commit of the engine's slot: a byte's commit applies when the byte enters;
     a commit with no byte applies at once, or with the waiting byte *)
  let eng_won = match accepted with Some (_, w) -> w = 1 | None -> false in
  let commit_now =
    match t.rx_wait.(1), news.(1) with
    | None, Some _ -> eng_won && stage_c
    | None, None -> stage_c
    | Some _, sv -> eng_won && (t.rx_wait_c || (stage_c && Option.is_none sv))
  in
  t.rx_wait_c
  <- (match t.rx_wait.(1), news.(1) with
      | None, Some _ -> (not eng_won) && stage_c
      | None, None -> false
      | Some _, Some _ -> if eng_won then stage_c else t.rx_wait_c || stage_c
      | Some _, None -> if eng_won then false else t.rx_wait_c || stage_c);
  let buf_drop = ref false in
  (* drop events per source: RX lane 0, RX lane 1, RX engine, violation log, coverage *)
  let drop_ev = Array.create ~len:5 false in
  Array.iteri news ~f:(fun s n ->
    let won = match accepted with Some (_, w) -> w = s | None -> false in
    match t.rx_wait.(s), n, won with
    | Some _, Some nb, true -> t.rx_wait.(s) <- Some nb
    | Some _, None, true -> t.rx_wait.(s) <- None
    | None, Some nb, false -> t.rx_wait.(s) <- Some nb
    | Some _, Some _, false ->
      buf_drop := true;
      drop_ev.(s + 1) <- true
    | _ -> ());
  (* bridge (rx_to_tx): a lane's byte goes into the TX FIFO instead *)
  let bridged = i.rx_to_tx && match accepted with Some (_, w) -> w < 1 | None -> false in
  let dest_full = if bridged then tx_full_now else rx_full_now in
  Option.iter accepted ~f:(fun (_, w) -> if dest_full then drop_ev.(w + 1) <- true);
  Array.iteri lane_steps ~f:(fun l s -> if s.Lane_model.lost then drop_ev.(l) <- true);
  (* packet RX: a byte goes into the write register (free, or written this cycle) at the
     next byte of the region; else it is dropped and counted. A push in a GO cycle takes
     the old pointer (GO's reset to 0 comes after) *)
  let pkt_drop = ref false in
  for l = 0 to num_lanes - 1 do
    if pkt_rx l && wreg_written.(l) then t.pkt_wreg.(l) <- None;
    match lane_steps.(l).Lane_model.push with
    | Some b when pkt_rx l ->
      if Option.is_none t.pkt_wreg.(l) && pkt_room l
      then (
        t.pkt_wreg.(l) <- Some (pkt_addr l, b);
        t.pkt_p.(l) <- t.pkt_p.(l) + 1)
      else (
        drop_ev.(l) <- true;
        pkt_drop := true)
    | _ -> ()
  done;
  let vlog_push = Option.is_some t.vlog_stage in
  drop_ev.(3) <- vlog_push && vlog_full_now;
  drop_ev.(4) <- drop_now || !trace_lost;
  Array.iteri drop_ev ~f:(fun k ev ->
    if i.drop_clear then t.drops.(k) <- 0 else if ev then t.drops.(k) <- min 255 (t.drops.(k) + 1));
  let rx_push = Option.is_some accepted in
  (* R5: in the cycle a violation entry is written, the uncommitted RX bytes go, this
     cycle's RX push and the engine's waiting byte with them *)
  let rewind = vlog_push && i.rx_commit && t.viol_rx in
  let rewind_crc = vlog_push && i.rx_commit && t.viol_crc in
  t.viol_rx <- own_rx;
  t.viol_crc <- own_crc;
  if rx_pop_now then t.rx_rc <- t.rx_rc - 1;
  Option.iter accepted ~f:(fun (b, _) ->
    if (not dest_full) && not (rewind && not bridged)
    then Queue.enqueue (if bridged then t.tx_fifo else t.rx_fifo) b);
  if rewind
  then (
    let keep = List.take (Queue.to_list t.rx_fifo) t.rx_rc in
    Queue.clear t.rx_fifo;
    List.iter keep ~f:(Queue.enqueue t.rx_fifo);
    t.rx_wait.(1) <- None;
    t.rx_wait_c <- false)
  else if commit_now || not i.rx_commit
  then t.rx_rc <- Queue.length t.rx_fifo;
  (* R7: the byte CRC unit takes the staged byte of last cycle's push (src 0) or load
     (src 1); a commit, a rewind or an init edge then marks it fresh *)
  let mode = i.crc_cfg land 3 in
  let crc_init = if mode = 2 then 0xFFFF else 0 in
  let crc_in = if i.crc_cfg land 4 = 0 then t.crc_rx_stage else t.crc_tx_stage in
  let crc_commit = t.crc_commit in
  t.crc_tx_stage <- (if is_load && own_crc then Some loaded else None);
  t.crc_rx_stage <- (if rx_byte_pushed && own_crc then Some (if partial then aligned else t.rx_sr) else None);
  t.crc_commit <- rx_commit_act && own_crc;
  if mode = 0
  then (
    t.crc <- 0;
    t.crc_good <- false;
    t.crc_fresh <- false)
  else (
    Option.iter crc_in ~f:(fun b ->
      let c0 = if t.crc_fresh then crc_init else t.crc in
      let c =
        match mode with
        | 1 ->
          let c = ref ((c0 lxor b) land 0xFF) in
          for _ = 1 to 8 do
            c := (if !c land 0x80 <> 0 then (!c lsl 1) lxor 0x07 else !c lsl 1) land 0xFF
          done;
          !c
        | 2 ->
          let c = ref (c0 lxor b) in
          for _ = 1 to 8 do
            c := if !c land 1 <> 0 then (!c lsr 1) lxor 0xA001 else !c lsr 1
          done;
          !c
        | _ -> (c0 + b) land 0xFF
      in
      t.crc_good <- (if mode = 3 then c0 land 0xFF = b else c = 0);
      t.crc <- c;
      t.crc_fresh <- false);
    let init_edge = own_crc && act_en && (not entry_now) && a_rx_op = Rx_op.none && we.rx_pin land 4 <> 0 in
    if crc_commit || rewind_crc || init_edge then t.crc_fresh <- true);
  if vlog_pop_now then ignore (Queue.dequeue_exn t.vlog_fifo : int);
  (* the staged entry is always written, whatever stop or start do this cycle *)
  Option.iter t.vlog_stage ~f:(fun w ->
    if not vlog_full_now then Queue.enqueue t.vlog_fifo w);
  t.vlog_stage <- (if viol_now then Some vlog_word else None);
  ignore push;
  if (rx_push && dest_full) || !buf_drop || !pkt_drop then t.rx_ovf <- true;
  if vlog_push && vlog_full_now then t.vlog_ovf <- true;
  if drop_now || !trace_lost then t.cov_ovr <- true;
  (* ---- registers ---- *)
  let fb = (t.lfsr lsr 15) lxor (t.lfsr lsr 13) lxor (t.lfsr lsr 12) lxor (t.lfsr lsr 10) in
  t.lfsr <- ((t.lfsr lsl 1) land 0xFFFF) lor (fb land 1);
  Array.blit ~src:n_clocks ~src_pos:0 ~dst:t.clocks ~dst_pos:0 ~len:3;
  if act_en then t.to_logged <- false;
  t.pout <- n_pout;
  t.poe <- n_poe;
  t.tx_sr <- n_tx_sr;
  (* running parity: every bit an edge shifts in; a crc_init edge or a committing push
     (and a start, below) restarts it *)
  if any_fire
  then (
    match we.rx_op with
    | 1 | 2 -> if Int.popcount rx_g % 2 = 1 then t.par <- not t.par
    | 3 -> if rx_commit_act then t.par <- false
    | _ -> if we.rx_pin land 4 <> 0 then t.par <- false);
  if in_eval then t.ent_rst <- (if any_fire then we.clk_reset else 0);
  (* ENGINE.md, Execution digest: last cycle's event goes in now *)
  Option.iter t.dig_ev ~f:(fun w ->
    t.digest <- t.digest lxor (w lsl 12);
    for _ = 1 to 20 do
      let top = bit t.digest 31 in
      t.digest <- (t.digest lsl 1) land 0xFFFF_FFFF;
      if top then t.digest <- t.digest lxor 0x0040_0007
    done);
  t.dig_ev
  <- (if Option.is_some taken_now || viol_now
      then
        Some
          ((b2i (Option.is_some taken_now) lsl 19)
           lor (b2i viol_now lsl 18)
           lor (viol_kind_now lsl 16)
           lor (Option.value taken_now ~default:0 lsl 14)
           lor (t.cur_loc lsl 8)
           lor seen)
      else None);
  let t_rx_sr = t.rx_sr in
  let table_byte_ready = Option.is_some t.table.ahead in
  if rx_byte_pushed then t.prev_rx <- (if partial then aligned else t.rx_sr);
  t.rx_sr <- n_rx_sr;
  t.tx_last <- n_tx_last;
  t.rx_n <- n_rx_n;
  t.rx_msb <- n_rx_msb;
  t.cnt <- n_cnt;
  if entry_now && h.irq_on_entry = 1 then t.irq_flag <- true;
  if i.irq_ack then t.irq_flag <- false;
  t.s1 <- n_s1;
  t.cov_waiting <- n_waiting;
  t.s2 <- n_s2;
  let arrived = if i.dual then t.rec_rdata_q else t.rec_rdata in
  let latch () =
    for p = 0 to 7 do
      if bit chg_now p && not (bit t.changed p)
      then t.ages.(p) <- 1
      else if bit t.changed p && t.ages.(p) < age_max
      then t.ages.(p) <- t.ages.(p) + 1
    done;
    (* tick ages: a new change starts at this cycle's tick, a latched one adds it *)
    for p = 0 to 7 do
      if bit chg_now p && not (bit t.changed p)
      then t.tages.(p) <- (if tick then 1 else 0)
      else if bit t.changed p && t.tages.(p) < age_max && tick
      then t.tages.(p) <- t.tages.(p) + 1;
      (* pre_entry: at the switch to the new rate, every latched change starts over *)
      if pre_entry_now && (bit chg_now p || bit t.changed p)
      then t.tages.(p) <- (if tick then 1 else 0)
    done;
    for p = 0 to 7 do
      if bit chg_now p && bit t.changed p && not (bit t.multi p)
      then t.ages2.(p) <- 1
      else if bit t.multi p && t.ages2.(p) < age_max
      then t.ages2.(p) <- t.ages2.(p) + 1
    done;
    t.multi <- t.multi lor (t.changed land chg_now);
    t.changed <- changed_all
  in
  (match t.phase with
   | Idle -> t.kept <- 0
   | Fetch b ->
     t.kept <- 0;
     if b >= 1 && (b < 3 || ovf) then t.beats.(b - 1) <- arrived;
     latch ();
     if entry_now then t.late <- (if ovf && not Layout.padded then 3 else 0);
     let compute = h.policy = Policy.compute in
     if entry_now && compute then t.late <- 0;
     t.phase <- (if not entry_now then Fetch (b + 1) else if compute then Compute 0 else Eval);
     if b >= 1 then decode_now t
   | Compute k ->
     (* F2.6: pin changes latch and age as in FETCH *)
     latch ();
     (match branch with
      | Some (_, target) ->
        t.cur_loc <- target;
        t.phase <- Fetch 0
      | None -> t.phase <- Compute (k + 1))
   | Eval ->
     (* M1: every change visible this cycle (latched in FETCH, new or kept) that the
        taken edge did not use *)
     t.kept
     <- (if i.keep_chg
         then changed_all land lnot h.watch land lnot (if any_fire then we.chg_mask else 0) land 0xFF
         else 0);
     if late
     then (
       t.beats.(t.late - 1) <- arrived;
       decode_now t;
       latch ();
       t.late <- (if t.late = 3 then 4 else 0))
     else (
       t.changed <- 0;
       t.multi <- 0;
       Array.fill t.ages ~pos:0 ~len:8 0;
       Array.fill t.tages ~pos:0 ~len:8 0);
     if any_fire
     then (
       if we.target <> t.cur_loc
       then (
         t.cur_loc <- we.target;
         t.changed <- 0;
         t.multi <- 0;
         t.phase <- Fetch 0))
     else (
       (* a TIMEOUT that lost to AMBIGUOUS is deferred *)
       if timeout_now && not amb_now then t.to_logged <- true;
       if viol_now
       then (
         match h.policy with
         | 1 -> ()
         | 2 ->
           t.cur_loc <- t.recover_lat;
           t.phase <- Fetch 0
         | _ ->
           t.phase <- Idle;
           t.halted_viol <- true)));
  Option.iter computing ~f:(fun (_, _, (z, c, n), _) ->
    t.z <- z;
    t.c <- c;
    t.n <- n);
  (match comp_dest with
   | Some (d, v) when d < 4 -> t.regs.(d) <- v
   | Some (4, v) -> t.tx_sr <- v
   | Some (5, v) -> t.cnt <- v
   | _ -> () (* the pointer and the wires: below *));
  t.halt_q <- in_eval && viol_now && (not any_fire) && (h.policy = Policy.halt || h.policy = 3);
  if stop_me
  then (
    t.phase <- Idle;
    t.poe <- 0);
  t.pre <- (t.pre + 1) land 511;
  if start_ok
  then (
    t.phase <- Fetch 0;
    t.cur_loc <- (if me = 1 then i.start_loc_b else i.start_loc);
    t.recover_lat <- (if me = 1 then i.recover_loc_b else i.recover_loc);
    t.role <- (if me = 1 then i.role_b else i.role);
    t.pout <- 0;
    t.poe <- 0;
    t.changed <- 0;
    t.multi <- 0;
    t.halted_viol <- false;
    if start_chip
    then (
      t.irq_flag <- false;
      t.rx_ovf <- false;
      t.vlog_ovf <- false;
      t.cov_ovr <- false;
      t.tr_on <- i.trace_en;
      t.tr_first <- true;
      t.tr_n <- 0);
    Array.fill t.clocks ~pos:0 ~len:3 0;
    if own_crc
    then (
      t.crc <- (if i.crc_cfg land 3 = 2 then 0xFFFF else 0);
      t.crc_good <- false;
      t.crc_fresh <- false);
    t.regs <- Array.create ~len:4 0;
    t.z <- false;
    t.c <- false;
    t.n <- false;
    t.par <- false;
    t.prev_rx <- 0;
    t.digest <- 0;
    t.dig_ev <- None;
    t.ent_rst <- 7;
    t.pre <- 0);
  t.taken <- Option.is_some taken_now;
  t.taken_edge <- Option.value taken_now ~default:3;
  t.viol <- viol_now;
  t.viol_kind <- viol_kind_now;
  (* packet mode, end of cycle: a read granted last cycle lands in its register; GO
     restarts a lane's pointer and empties its head (an in-flight read is discarded);
     END, the reset command and stop end a TX lane's reads. A host request taken this
     cycle competes from the next *)
  for l = 0 to num_lanes - 1 do
    Option.iter t.pkt_inflight.(l) ~f:(fun k -> t.pkt_head.(l) <- Some (byte_of t.rec_rdata k));
    t.pkt_inflight.(l) <- n_inflight.(l);
    if pkt_tx l && lane_steps.(l).Lane_model.pop then t.pkt_head.(l) <- None;
    let k = lane_cmds.(l) in
    if k.go
    then (
      t.pkt_p.(l) <- 0;
      t.pkt_on.(l) <- true;
      t.pkt_head.(l) <- None;
      t.pkt_inflight.(l) <- None);
    if k.end_ || k.reset
    then (
      t.pkt_on.(l) <- false;
      t.pkt_head.(l) <- None;
      t.pkt_inflight.(l) <- None)
  done;
  Option.iter t.host_inflight ~f:(fun k -> t.pkt_rdata <- byte_of t.rec_rdata k);
  t.host_inflight <- !n_host_inflight;
  if !host_written then t.host_req <- None;
  if i.pkt_req && (not pkt_refused) && not sweeping_now
  then t.host_req <- Some (i.pkt_we, i.pkt_addr land 0xFFF, i.pkt_wdata land 0xFF);
  (* a spec_locs write discards a byte waiting in a lane's write register or the host's
     request register: its address was checked against the old spec region *)
  if spec_we
  then (
    if i.spec_locs_we then t.spec_locs <- (if i.spec_locs = 0 || i.spec_locs > 128 then 128 else i.spec_locs);
    let count = if i.main_locs = 0 || i.main_locs > 64 then 64 else i.main_locs in
    if i.main_locs_we then t.main_locs <- count;
    if i.base_b_we then t.base_b <- i.main_locs;
    if i.main_b_we then t.main_b <- count;
    Array.fill t.pkt_wreg ~pos:0 ~len:num_lanes None;
    t.host_req <- None);
  (* the data table (ENGINE.md, Data table), rule by rule *)
  (let b = t.table in
   (* 15: a read granted last cycle arrives; one granted now is on its way *)
   Option.iter b.coming ~f:(fun k -> b.ahead <- Some (byte_of t.rec_rdata k));
   b.coming <- !table_read;
   if Option.is_some !table_read then b.want <- false;
   if !table_written then b.waiting <- None;
   let count_lost () =
     b.late <- true;
     b.lost <- min 15 (b.lost + 1)
   in
   (* 16: every operation drops the byte read ahead and any read on its way, and asks again *)
   let moved_to p =
     b.ahead <- None;
     b.coming <- None;
     b.want <- true;
     b.ptr <- p % 2048
   in
   b.event <- Nothing;
   (match table_op with
    | `None -> ()
    | `Home ->
      b.event <- Home;
      moved_to 0
    | `Addr ->
      b.event <- Addr;
      moved_to ((b.ptr * 256) + t_rx_sr)
    | `Load ->
      b.event <- (if table_byte_ready then Load else Load_early);
      if not table_byte_ready then b.late <- true;
      moved_to (b.ptr + 1)
    | `Store ->
      let a = table_address i b.ptr in
      if i.tbl_ro
      then b.event <- Store_protected (* 12: no error *)
      else if a < spec_end
      then (
        b.event <- Store_refused;
        count_lost () (* 4 *))
      else if Option.is_some b.waiting
      then (
        b.event <- Store_busy;
        count_lost () (* 18 *))
      else (
        b.event <- Store;
        b.waiting <- Some (a, t_rx_sr));
      moved_to (b.ptr + 1));
   (* F2.9: a compute record's source is the byte at the pointer, which stays; its pointer writes are one operation for the port, asked for
      after the record's last operation *)
   if comp_reads_table && not table_byte_ready then b.late <- true;
   Option.iter comp_pointer ~f:(fun v ->
     b.event <- Addr;
     moved_to ((b.ptr * 256) + v);
     b.want <- false;
     b.moved <- true);
   if b.moved && Option.is_some branch && own_table
   then (
     b.want <- true;
     b.moved <- false);
   (* 6: no read outside a run; a waiting store stays *)
   if turn_idle t && own_table
   then (
     b.want <- false;
     b.coming <- None);
   if spec_we then b.waiting <- None;
   if start_ok && own_table
   then (
     b.ptr <- 0;
     b.ahead <- None;
     b.coming <- None;
     b.want <- i.tbl_en;
     b.moved <- false;
     b.late <- false;
     b.lost <- 0));
  t.bank_out.(me) <- t.pout;
  t.bank_oe.(me) <- t.poe;
  t.halted.(me) <- t.halted_viol;
  t.pins_prev <- t.pins_s;
  t.more_prev <- more;
  (* F3.7: a wire is written by the context that owns it; a clock with both contexts Idle clears them, and what a spec remembers of them *)
  (match comp_dest with
   | Some (7, v) ->
     let mine = if not i.dual then 7 else if me = 1 then i.wire_own else lnot i.wire_own land 7 in
     t.wires <- t.wires land lnot mine lor (v land mine)
   | _ -> ());
  if chip_idle
  then (
    t.wires <- 0;
    t.more_prev <- t.more_prev land 0x1F;
    t.parked <- Option.map t.parked ~f:(fun h -> { h with h_more_prev = h.h_more_prev land 0x1F }));
  (* a lane's own flop, behind the first flop of a chip pin or the wire (F3.7, F3.8) *)
  Array.iteri t.lane_s ~f:(fun l s ->
    t.lane_q.(l) <- s;
    let alt = if i.dual && owner (2 + l) = 1 then i.alt_b else i.alt_a in
    t.lane_s.(l) <- logical ~alt ~pins:t.sync1 ~more:(t.ui1 lor (more land 0xE0)));
  t.ui_s <- t.ui1;
  t.ui1 <- i.ui_in land 0x1F;
  t.rec_rdata_q <- t.rec_rdata;
  t.rec_rdata <- !n_rec_rdata;
  t.cov_rdata <- n_cov_rdata;
  t.pins_q <- t.pins_s;
  t.pins_s <- t.sync1;
  t.sync1 <- i.pins_in land 0xFF;
  t.pins_h <- t.hsync;
  t.hsync <- i.pins_hn land 0xFF;
  t.timestamp <- (t.timestamp + 1) land 0xFFFF_FFFF
;;
