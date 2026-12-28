(** Host SPI port: a mode-0 SPI target that drives the engine's [Host_in] ports.

    SCK, CS_n and MOSI pass through 2-flop synchronisers into the engine clock; SCK
    edges are detected there. MOSI is sampled on the detected rising edge, MISO changes
    on the detected falling edge. 3 engine clocks per SCK half period is the
    synchroniser's minimum, but MISO then has no margin in the worst phase: the host's
    limit is SCK <= clk / 8 (5 MHz at 40 MHz).

    Frame (CS_n low): command byte, 16-bit address (MSB first), then data bytes with
    auto-increment. Command: bit 7 = read, bits 2:0 = space. MISO sends STATUS during
    the command byte, 0 during the address, then read data.

    Spaces (byte addresses):
    - 0 CSRs. Write 0x00 CTRL {drop_clear, verify, err_clear, irq_ack, stop, start} pulses; read 0x00 STATUS.
      0x01 CONFIG {cnt_updown 7, rx_commit 6, dbg_sel 5:4, rx_to_tx 3, cover_en 2, role 1:0}, 0x02 START_LOC, 0x03 RECOVER_LOC,
      0x04 OPEN_DRAIN, 0x05 MATCH_ADDR (read/write), 0x0E CNT_A (reset 7), 0x0F CNT_B (reset 8)
      (read/write; R6: what cnt_op 2 / 3 load). Read only: 0x06 FLAGS, 0x07 CUR_LOC,
      0x08..0x0B TIMESTAMP (reading 0x08 latches bits 31:8 for 0x09..0x0B).
    - 1 location store, write only: address {loc 6, beat 2, byte 4}. Bytes are
      little-endian within a 128-bit beat; each byte is written by itself. Ignored while
      running (ENGINE.md), so stop the engine first.
    - 2 coverage: address {loc 6, edge 2, byte 2}, little-endian; writing byte 3 writes
      the word. Engine must be idle.
    - 3 violation log, read only: bytes 0..5 of the head entry, little-endian; reading
      byte 5 pops it and the address wraps to byte 0 of the next entry. 0 when empty.
    - 4 TX FIFO, write only: each data byte is pushed; with address bit 15 set it is
      marked as its frame's last (R3; write a frame's body at 0, its last byte at 0x8000).
    - 5 RX FIFO, read only: each data byte read pops the head (0 when empty).
    - 6 bit-lane configuration, write only: lane l at 32 l. Bytes 0-1 div_int, 2 div_frac,
      3 {crc_inv, readback, lsb_first, code 2, clk_edge, clk_pin_en, dir}, 4 {data_pin 3,
      clk_pin 3}, 5 {stuff_len 3, stuff 2}, 6 crc_width, 7 {len_en, crc_resid, skip 6}, 8-11 poly,
      12-15 init, 16-17 sync, 18-19 sync_mask, 20-21 frame_bits (all little-endian),
      22 len_pos, 23 len_max; packet mode (ENGINE.md, Packet mode): 24-25 pkt_start (12
      bits), 26-27 pkt_len (bits 11:0), byte 27 bit 7 pkt_en;
      28 {align, samp_dly 3, samp_lane, cpha, cpol, ck_en} (V2: ENGINE.md, Lane clock output; V4: Ethernet align mode).
    - 7 packet bytes, read/write, address = 12-bit store byte address. Each data byte
      written is one byte write (refused inside the spec region: host_err cause 7). A read
      returns a dummy 0 first, then the bytes from the address on: each byte is read from
      the store one byte ahead, so the port has a whole byte time to serve it.

    CSRs 0x13 (read) {image_valid, verify_busy, tx_collision, tx_underrun, 4'b0}; 0x14 (read) format version; 0x15
    (read) caps {lanes 4, edges per location 4}; 0x16 (read) record bits / 16; 0x17 (read)
    locations; 0x18..0x1B crc_expect (little-endian; any write clears image_valid); CTRL
    bit 4 = verify (ENGINE.md, Image validation).

    CSR 0x1C (read/write) WATERMARK {tx_wm_en, 0, 0, rx_wm 5}, 0x1D (read/write) TX_WM
    {0, 0, 0, tx_wm 5} (version 4: FIFOs 16 deep, 32 before); 0x1E (read/write) SPEC_LOCS
    (1..64, reset 64; a write while Idle clears image_valid, while running it is ignored,
    host_err cause 1); 0x1F (read/write) CRC_CFG {src 2, mode 1:0} (R7: the byte CRC unit; mode 0
    off, 1 CRC-8 0x07, 2 CRC-16/Modbus, 3 8-bit sum; src 0 engine RX pushes, 1 engine TX loads). CSRs 0x20..0x24 (read) drop counters: RX lane 0, RX
    lane 1, RX engine, violation log, coverage (saturating at 255). CTRL bit 5 clears them;
    CTRL bit 3 also clears tx_collision, tx_underrun and the tripwires. CSRs 0x25-0x26 / 0x27-0x28 (read) pkt_cnt of lane
    0 / 1, little-endian 12 bits. 0x29 (read) the bit counter (R6); 0x2A-0x2B (read) the byte
    CRC unit's register, little-endian (R7); 0x2D (read/write) CONFIG2 {match8 7, trace_wrap 6, trace_en 5, pre_entry 4, par_run 3, rx_inv 2, 1 reads 0 (was fetch_ahead), keep_chg 0} (M1: keep unused
    unwatched pin changes in EVAL); 0x2C (read/write) RX_GROUP {width 4:3 (1, 2, 4, 8
    pins), base 2:0} (R8: an RX shift of pin base takes the group); 0x30..0x37 (read/write)
    RX_MAP[r] {width 4:3, base 2:0}, reset {0, r} (G2: an RX shift of an edge with rx_pin r
    takes the group of entry r). 0x38..0x3B (read) the execution digest, little-endian (read
    it while Idle: its bytes are not latched together); 0x3C (read) {trace full 7, trace wrapped 6, 0, 0, tripwires 3:0}.
    V1, trace: 0x2E (read/write, reset 0xFF) the pin mask, 0x2F (read) entries written modulo 256, full and wrapped
    in 0x3C. V2: 0x3E (read/write) the fourth pin source bit of each pin. V3: CONFIG2 bit 7 match8, 0x3D
    (read/write) match_b, 0x3F (read/write, reset 0xFF) match_mask.

    Version 3, the data table (ENGINE.md, Data table): 0x48 (read/write) tbl_base, 0x49 (read/write) {tbl_en, tbl_ro, 0, 0, tbl_size 4},
    both written only while Idle (host_err cause 1), 0x4A (read) {tbl_late, 0, 0, 0, tbl_drops 4}. Since then every CSR access checks
    all 16 address bits: any other address reads 0 and ignores writes (before, only bits 5:0 counted).

    Version 3, two contexts (ENGINE.md, Two contexts): 0x50 (read/write) {dual 7, halt_both 6, cov_wait 5, 0, 0, 0, role of B 1:0}, 0x51
    (read/write) own, the pins of B, 0x52 (read/write) {0, 0, CRC, table, lane 1, lane 0, RX FIFO, TX FIFO}, 1 = B's: these three written only
    while Idle (host_err cause 1); 0x53 / 0x54 (read/write) start / recover location of B; 0x55 (read) B {running, halted_viol, accepting,
    in_entry, 0, 0, 0, 0}; 0x56 (read) location of B; 0x57 (read) {own_err, context, 0, 0, 0, part 3}, cleared by CTRL bit 3.

    Version 4, more pins and wires (ENGINE.md, More pins): 0x43 / 0x44 (read/write) alt_a / alt_b, 0x45 / 0x46 (read/write) out_sel, 4 bits for
    each of uo[4] to uo[7] {on, context, logical pin 2}, 0x47 (read/write) wire_own in bits 2:0, 1 = B's: all written only while Idle
    (host_err cause 1).

    CSRs 0x0C / 0x0D (read): lane 0 / 1 status {done, crc_ok, sync_hit, error, 0,
    kind: lost arbitration, bit error, stuff error}. 0x10..0x12 (read/write): pin source
    select, 3 bits per pin, pin 0 in bits 2:0 of 0x10 (little-endian 24 bits).

    STATUS = {running, halted_viol, irq, accepting, rx_avail, vlog_avail, tx_full,
    in_entry}. FLAGS = {rx_overflow, vlog_overflow, cov_overrun, tx_empty, host_err,
    host_err_cause 3}.

    Host access rules (ENGINE.md): a lane-CSR write while that lane is Armed or Run is
    dropped here and reported to the core ([lane_we]), which sets host_err; a coverage
    read while running returns 0 ([cov_re]). *)

open! Base
open! Hardcaml
open Signal

module I = struct
  type 'a t =
    { clock : 'a
    ; clear : 'a
    ; cs_n : 'a
    ; sck : 'a
    ; mosi : 'a
    ; st : 'a Engine.Status.t [@rtlprefix "st_"]
    }
  [@@deriving hardcaml]
end

module O = struct
  type 'a t =
    { host : 'a Engine.Host_in.t [@rtlprefix "host_"]
    ; miso : 'a
    ; dbg_sel : 'a [@bits 2]
    }
  [@@deriving hardcaml]
end

module Space = struct
  let csr = 0
  let records = 1
  let coverage = 2
  let vlog = 3
  let tx = 4
  let rx = 5
  let lanes = 6
  let pkt = 7
end

(* bytes 0..23 the lane configuration, 24..27 its packet settings *)
let lane_bytes = 29

(** Record and CSR format of this chip; the host loader refuses an image built for
    another version (CSR 0x14). *)
let format_version = 5

(** The lane configuration from its CSR bytes (layout in the module comment). *)
let lane_cfg_of (b : Signal.t list) : Signal.t Layout.Lane_cfg.t =
  let b k = List.nth_exn b k in
  let le ks = concat_msb (List.rev_map ks ~f:b) in
  { dir = (b 3).:(0)
  ; div_int = le [ 0; 1 ]
  ; div_frac = b 2
  ; clk_pin_en = (b 3).:(1)
  ; clk_edge = (b 3).:(2)
  ; code = select (b 3) 4 3
  ; lsb_first = (b 3).:(5)
  ; readback = (b 3).:(6)
  ; crc_inv = (b 3).:(7)
  ; clk_pin = select (b 4) 2 0
  ; data_pin = select (b 4) 5 3
  ; stuff = select (b 5) 1 0
  ; stuff_len = select (b 5) 4 2
  ; crc_width = select (b 6) 5 0
  ; poly = le [ 8; 9; 10; 11 ]
  ; init = le [ 12; 13; 14; 15 ]
  ; sync = le [ 16; 17 ]
  ; sync_mask = le [ 18; 19 ]
  ; frame_bits = le [ 20; 21 ]
  ; skip = select (b 7) 5 0
  ; len_en = (b 7).:(7)
  ; len_pos = select (b 22) 5 0
  ; len_max = select (b 23) 3 0
  ; crc_resid = (b 7).:(6)
  ; ck_en = (b 28).:(0)
  ; cpol = (b 28).:(1)
  ; cpha = (b 28).:(2)
  ; samp_lane = (b 28).:(3)
  ; samp_dly = select (b 28) 6 4
  ; align = (b 28).:(7)
  }
;;

(** A lane's packet settings from its CSR bytes 24..27 (ENGINE.md, Packet mode). *)
let pkt_cfg_of (b : Signal.t list) : Signal.t Engine.Pkt_cfg.t =
  let b k = List.nth_exn b k in
  { en = (b 27).:(7)
  ; start = concat_msb [ select (b 25) 3 0; b 24 ]
  ; len = concat_msb [ select (b 27) 3 0; b 26 ]
  }
;;

let status_byte (st : Signal.t Engine.Status.t) =
  concat_msb
    [ st.running
    ; st.halted_viol
    ; st.irq
    ; st.accepting
    ; ~:(st.rx_empty)
    ; ~:(st.vlog_empty)
    ; st.tx_full
    ; st.in_entry
    ]
;;

(** Byte [k] (little-endian) of [v], selected by [sel]. *)
let byte_of v sel =
  let n = (width v + 7) / 8 in
  mux sel (List.init n ~f:(fun k -> select (uresize v (8 * n)) ((8 * k) + 7) (8 * k)))
;;

let create (_ : Scope.t) (i : _ I.t) : _ O.t =
  let spec = Reg_spec.create ~clock:i.clock ~reset:i.clear () in
  let spec1 = Reg_spec.override spec ~reset_to:vdd in
  let st = i.st in
  (* ---- synchronisers and edge detect ---- *)
  let cs_n = reg spec1 (reg spec1 i.cs_n) in
  let sck = reg spec (reg spec i.sck) in
  let mosi = reg spec (reg spec i.mosi) in
  let sck_q = reg spec sck in
  let cs_q = reg spec1 cs_n in
  let active = ~:cs_n in
  let rise = active &: sck &: ~:sck_q in
  let fall = active &: ~:sck &: sck_q in
  let cs_fall = cs_q &: ~:cs_n in
  let open Always in
  let rv w = Variable.reg spec ~width:w in
  let bitn = rv 3 in
  let in_sr = rv 7 in
  let byte_idx = rv 2 in
  let cmd = rv 8 in
  let addr = rv 16 in
  let out_sr = rv 8 in
  (* CSRs *)
  let config = rv 8 in
  let start_loc = rv 6 in
  let recover_loc = rv 6 in
  let open_drain = rv 8 in
  let match_addr = rv 8 in
  let ts_snap = rv 24 in
  let pin_src = List.init 3 ~f:(fun _ -> rv 8) in
  let pin_src_hi = rv 8 in
  let crc_expect = List.init 4 ~f:(fun _ -> rv 8) in
  let crc_we_p = rv 1 in
  let verify_p = rv 1 in
  let drop_clear_p = rv 1 in
  let wm = rv 6 in (* {tx_wm_en, rx_wm 5} *)
  let wm_tx = rv 5 in
  (* R6, R7, R8 (2026-12-08): counter load values (reset 7 and 8), the byte CRC unit's
     configuration, the RX pin group *)
  let cnt_a = Variable.reg (Reg_spec.override spec ~reset_to:(of_int ~width:8 7)) ~width:8 in
  let cnt_b = Variable.reg (Reg_spec.override spec ~reset_to:(of_int ~width:8 8)) ~width:8 in
  let crc_cfg = rv 3 in
  let rx_group = rv 5 in
  (* G2 (2026-12-11): the RX map, reset entry r = {0, r} *)
  let rx_map =
    List.init 8 ~f:(fun r -> Variable.reg (Reg_spec.override spec ~reset_to:(of_int ~width:5 r)) ~width:5)
  in
  let config2 = rv 8 in
  let match_b = rv 8 in
  let match_mask = Variable.reg (Reg_spec.override spec ~reset_to:(ones 8)) ~width:8 in
  let trace_mask = Variable.reg (Reg_spec.override spec ~reset_to:(ones 8)) ~width:8 in
  let lane_regs = List.init 2 ~f:(fun _ -> List.init lane_bytes ~f:(fun _ -> rv 8)) in
  (* host-side strobes and data, one cycle after the byte that causes them *)
  let start_p = rv 1 in
  let stop_p = rv 1 in
  let ack_p = rv 1 in
  let err_clear_p = rv 1 in
  let lane_we_p = rv 2 in
  let rec_we_p = rv 1 in
  let rec_waddr = rv 12 in
  let rec_w = rv 8 in
  let cov_we_p = rv 1 in
  let cov_waddr = rv 8 in
  let cov_w = rv 32 in
  let tx_push_p = rv 1 in
  let tx_data = rv 8 in
  let tx_mark = rv 1 in
  let rx_pop_p = rv 1 in
  let vlog_pop_p = rv 1 in
  let spec_locs_r = rv 8 in
  let spec_we_p = rv 1 in
  let main_we_p = rv 1 in
  let base_b_we_p = rv 1 in
  let main_b_we_p = rv 1 in
  let stress_mode = rv 2 in
  (* packet space: one request per byte; a read is requested a byte ahead (pf), so the
     first data byte of a read is a dummy 0 *)
  let pkt_req_p = rv 1 in
  let pkt_we_p = rv 1 in
  let pkt_addr_r = rv 12 in
  let pkt_wdata_r = rv 8 in
  let tbl_base = rv 8 in
  let tbl_ctl = rv 6 in (* {tbl_en, tbl_ro, tbl_size 4} *)
  let tbl_we_p = rv 1 in
  let two = rv 7 in (* {dual, halt_both, cov_wait, stress_mode_b 2, role_b 2} *)
  let own = rv 8 in
  let owners = rv 6 in
  let alt_a = rv 8 in
  let alt_b = rv 8 in
  let out_lo = rv 8 in
  let out_hi = rv 8 in
  let wire_own = rv 3 in
  let start_loc_b = rv 6 in
  let recover_loc_b = rv 6 in
  let two_we_p = rv 1 in
  let pf = rv 12 in
  let pkt_first = rv 1 in
  let byte = concat_msb [ in_sr.value; mosi ] in
  let byte_done = rise &: (bitn.value ==:. 7) in
  let is_read = cmd.value.:(7) in
  let space = select cmd.value 2 0 in
  let in_data = byte_idx.value ==:. 3 in
  let sp k = space ==:. k in
  let a = addr.value in
  let next_addr =
    mux2
      (sp Space.vlog &: (select a 2 0 ==:. 5))
      (concat_msb [ select a 15 3; zero 3 ])
      (a +:. 1)
  in
  (* the byte MISO sends next, loaded on the falling edge after a byte completes *)
  let csr_rd =
    mux
      (select a 3 0)
      [ status_byte st
      ; config.value
      ; concat_msb [ stress_mode.value; start_loc.value ]
      ; uresize recover_loc.value 8
      ; open_drain.value
      ; match_addr.value
      ; concat_msb
          [ st.rx_overflow; st.vlog_overflow; st.cov_overrun; st.tx_empty; st.host_err; st.host_err_cause ]
      ; uresize st.cur_loc 8
      ; select st.timestamp 7 0
      ; select ts_snap.value 7 0
      ; select ts_snap.value 15 8
      ; select ts_snap.value 23 16
      ; select st.lane_status 7 0
      ; select st.lane_status 15 8
      ; cnt_a.value
      ; cnt_b.value
      ]
  in
  let csr_rd =
    mux2
      a.:(4)
      (mux
         (select a 3 0)
         (List.map pin_src ~f:(fun r -> r.value)
          @ [ concat_msb [ st.image_valid; st.verify_busy; st.tx_collision; st.tx_underrun; zero 4 ]
            ; of_int ~width:8 format_version
            ; of_int ~width:8 ((Engine.num_lanes lsl 4) lor Layout.num_edges)
            ; of_int ~width:8 (Layout.record_bits / 16)
            ; of_int ~width:8 Layout.num_locs
            ]
          @ List.map crc_expect ~f:(fun r -> r.value)
          @ [ concat_msb [ wm.value.:(5); zero 2; select wm.value 4 0 ]
            ; uresize wm_tx.value 8
            ; st.spec_locs
            ; uresize crc_cfg.value 8
            ]))
      csr_rd
  in
  let csr_rd =
    mux2
      a.:(5)
      (mux
         (select a 3 0)
         (List.init 5 ~f:(fun k -> select st.drops ((8 * k) + 7) (8 * k))
          @ [ select st.pkt_cnt 7 0
            ; uresize (select st.pkt_cnt 11 8) 8
            ; select st.pkt_cnt 19 12
            ; uresize (select st.pkt_cnt 23 20) 8
            ; st.cnt
            ; select st.crc 7 0
            ; select st.crc 15 8
            ; uresize rx_group.value 8
            ; config2.value
            ; trace_mask.value
            ; st.trace_ptr
            ]))
      csr_rd
  in
  (* G2: 0x30..0x37 the RX map; 0x38..0x3B the digest, 0x3C the tripwires and trace flags, 0x3D-0x3F V3 and V2 *)
  let csr_rd =
    mux2
      (a.:(5) &: a.:(4))
      (mux2
         a.:(3)
         (mux
            (select a 2 0)
            (List.init 4 ~f:(fun k -> select st.digest ((8 * k) + 7) (8 * k))
             @ [ concat_msb [ st.trace_full; st.trace_wrapped; zero 2; st.trip ]; match_b.value; pin_src_hi.value; match_mask.value ]))
         (mux (select a 2 0) (List.map rx_map ~f:(fun r -> uresize r.value 8))))
      csr_rd
  in
  (* every CSR access checks all 16 address bits (ENGINE.md, Data table, rule 5) *)
  let a_low = select a 15 6 ==:. 0 in
  let a_is k = a ==:. k in
  let csr_rd =
    mux2 a_low csr_rd
      (mux2 (select a 15 2 ==:. 0x40 lsr 2) (mux (select a 1 0) (List.map [ st.main_locs; st.base_b; st.main_b ] ~f:(fun x -> uresize x 8) @ [ alt_a.value ]))
      (mux2 (select a 15 2 ==:. 0x44 lsr 2) (mux (select a 1 0) [ alt_b.value; out_lo.value; out_hi.value; uresize wire_own.value 8 ])
      (mux2 (a_is 0x48) tbl_base.value
         (mux2 (a_is 0x49) (concat_msb [ select tbl_ctl.value 5 4; zero 2; select tbl_ctl.value 3 0 ])
            (mux2 (a_is 0x4A) (concat_msb [ st.tbl_late; zero 3; st.tbl_drops ])
               (mux2
                  (select a 15 3 ==:. 0x50 lsr 3)
                  (mux
                     (select a 2 0)
                     [ concat_msb [ select two.value 6 4; zero 1; select two.value 3 0 ]
                     ; own.value
                     ; uresize owners.value 8
                     ; uresize start_loc_b.value 8
                     ; uresize recover_loc_b.value 8
                     ; concat_msb [ st.running_b; st.halted_viol_b; st.accepting_b; st.in_entry_b; zero 4 ]
                     ; uresize st.cur_loc_b 8
                     ; concat_msb [ st.own_err; st.own_err_what.:(3); zero 3; select st.own_err_what 2 0 ]
                     ])
                  (zero 8)))))))
  in
  let data_rd =
    mux
      space
      [ csr_rd
      ; zero 8
      ; byte_of st.cov_rdata (select a 1 0)
      ; mux2 st.vlog_empty (zero 8) (byte_of st.vlog_data (select a 2 0))
      ; zero 8
      ; mux2 st.rx_empty (zero 8) st.rx_data
      ; zero 8
      ; mux2 pkt_first.value (zero 8) st.pkt_rdata
      ]
  in
  let next_out = mux2 (in_data &: is_read) data_rd (zero 8) in
  let wr_data = byte_done &: in_data &: ~:is_read in
  let rd_data = byte_done &: in_data &: is_read in
  let wr_csr = wr_data &: sp Space.csr in
  let wr_low = wr_csr &: a_low in
  compile
    [ start_p <--. 0
    ; stop_p <--. 0
    ; ack_p <--. 0
    ; err_clear_p <--. 0
    ; crc_we_p <--. 0
    ; verify_p <--. 0
    ; drop_clear_p <--. 0
    ; lane_we_p <--. 0
    ; rec_we_p <--. 0
    ; cov_we_p <--. 0
    ; tx_push_p <--. 0
    ; rx_pop_p <--. 0
    ; vlog_pop_p <--. 0
    ; spec_we_p <--. 0
    ; main_we_p <--. 0
    ; base_b_we_p <--. 0
    ; main_b_we_p <--. 0
    ; pkt_req_p <--. 0
    ; tbl_we_p <--. 0
    ; two_we_p <--. 0
    ; (* receive *)
      when_ rise [ bitn <-- bitn.value +:. 1; in_sr <-- select byte 6 0 ]
    ; when_
        byte_done
        [ when_ (byte_idx.value <>:. 3) [ byte_idx <-- byte_idx.value +:. 1 ]
        ; when_ (byte_idx.value ==:. 0) [ cmd <-- byte ]
        ; when_ (byte_idx.value ==:. 1) [ addr <-- concat_msb [ byte; select a 7 0 ] ]
        ; when_ (byte_idx.value ==:. 2) [ addr <-- concat_msb [ select a 15 8; byte ] ]
        ; when_ in_data [ addr <-- next_addr ]
        ]
    ; (* writes *)
      when_
        (wr_low &: ~:(a.:(5)) &: a.:(4))
        [ when_ (select a 3 0 ==:. 12) [ wm <-- concat_msb [ byte.:(7); select byte 4 0 ] ]
        ; when_ (select a 3 0 ==:. 13) [ wm_tx <-- select byte 4 0 ]
        ; when_ (select a 3 0 ==:. 14) [ spec_locs_r <-- byte; spec_we_p <--. 1 ]
        ; when_ (select a 3 0 ==:. 15) [ crc_cfg <-- select byte 2 0 ]
        ; proc (List.mapi pin_src ~f:(fun k r -> when_ (select a 3 0 ==:. k) [ r <-- byte ]))
        ; proc
            (List.mapi crc_expect ~f:(fun k r ->
               when_ (select a 3 0 ==:. 8 + k) [ r <-- byte; crc_we_p <--. 1 ]))
        ]
    ; when_
        (wr_low &: a.:(5) &: ~:(a.:(4)) &: (select a 3 0 ==:. 12))
        [ rx_group <-- select byte 4 0 ]
    ; when_
        (wr_low &: a.:(5) &: a.:(4) &: ~:(a.:(3)))
        [ proc (List.mapi rx_map ~f:(fun k r -> when_ (select a 2 0 ==:. k) [ r <-- select byte 4 0 ])) ]
    ; when_
        (wr_low &: a.:(5) &: ~:(a.:(4)) &: (select a 3 0 ==:. 13))
        [ config2 <-- (byte &: of_int ~width:8 0xFD) ]
    ; when_
        (wr_low &: a.:(5) &: ~:(a.:(4)) &: (select a 3 0 ==:. 14))
        [ trace_mask <-- byte ]
    ; when_ (wr_low &: (select a 5 0 ==:. 0x3E)) [ pin_src_hi <-- byte ]
    ; when_ (wr_low &: (select a 5 0 ==:. 0x3D)) [ match_b <-- byte ]
    ; when_ (wr_low &: (select a 5 0 ==:. 0x3F)) [ match_mask <-- byte ]
    ; proc (List.mapi [ main_we_p; base_b_we_p; main_b_we_p ] ~f:(fun k p -> when_ (wr_csr &: a_is (0x40 + k)) [ spec_locs_r <-- byte; p <--. 1 ]))
    ; when_ (wr_csr &: (a_is 0x48 |: a_is 0x49)) [ tbl_we_p <--. 1 ]
    ; when_ (wr_csr &: a_is 0x48 &: ~:(st.busy)) [ tbl_base <-- byte ]
    ; when_ (wr_csr &: a_is 0x49 &: ~:(st.busy)) [ tbl_ctl <-- concat_msb [ select byte 7 6; select byte 3 0 ] ]
    ; when_ (wr_csr &: (a_is 0x50 |: a_is 0x51 |: a_is 0x52)) [ two_we_p <--. 1 ]
    ; when_ (wr_csr &: a_is 0x50 &: ~:(st.busy)) [ two <-- concat_msb [ select byte 7 5; select byte 3 0 ] ]
    ; when_ (wr_csr &: a_is 0x51 &: ~:(st.busy)) [ own <-- byte ]
    ; when_ (wr_csr &: a_is 0x52 &: ~:(st.busy)) [ owners <-- select byte 5 0 ]
    ; when_ (wr_csr &: (a_is 0x43 |: (select a 15 2 ==:. 0x44 lsr 2))) [ two_we_p <--. 1 ]
    ; proc
        (List.mapi [ alt_a; alt_b; out_lo; out_hi ] ~f:(fun k r -> when_ (wr_csr &: a_is (0x43 + k) &: ~:(st.busy)) [ r <-- byte ]))
    ; when_ (wr_csr &: a_is 0x47 &: ~:(st.busy)) [ wire_own <-- select byte 2 0 ]
    ; when_ (wr_csr &: a_is 0x53) [ start_loc_b <-- select byte 5 0 ]
    ; when_ (wr_csr &: a_is 0x54) [ recover_loc_b <-- select byte 5 0 ]
    ; when_
        (wr_data &: sp Space.lanes)
        [ proc
            (List.concat_mapi lane_regs ~f:(fun l regs ->
               (* refused while the lane is Armed or Run (ENGINE.md, Host access rules) *)
               when_ (a.:(5) ==:. l) [ lane_we_p <-- of_int ~width:2 (1 lsl l) ]
               :: List.mapi regs ~f:(fun k r ->
                    when_
                      ((a.:(5) ==:. l) &: (select a 4 0 ==:. k) &: ~:(st.lane_active.:(l)))
                      [ r <-- byte ])))
        ]
    ; when_
        (wr_low &: ~:(a.:(5)) &: ~:(a.:(4)))
        [ switch
            (select a 3 0)
            [ ( of_int ~width:4 0
              , [ start_p <-- byte.:(0)
                ; stop_p <-- byte.:(1)
                ; ack_p <-- byte.:(2)
                ; err_clear_p <-- byte.:(3)
                ; verify_p <-- byte.:(4)
                ; drop_clear_p <-- byte.:(5)
                ] )
            ; of_int ~width:4 1, [ config <-- byte ]
            ; of_int ~width:4 2, [ start_loc <-- select byte 5 0; stress_mode <-- select byte 7 6 ]
            ; of_int ~width:4 3, [ recover_loc <-- select byte 5 0 ]
            ; of_int ~width:4 4, [ open_drain <-- byte ]
            ; of_int ~width:4 5, [ match_addr <-- byte ]
            ; of_int ~width:4 14, [ cnt_a <-- byte ]
            ; of_int ~width:4 15, [ cnt_b <-- byte ]
            ]
        ]
    ; when_
        (wr_data &: sp Space.records)
        [ rec_w <-- byte; rec_we_p <--. 1; rec_waddr <-- select a 11 0 ]
    ; when_
        (wr_data &: sp Space.coverage)
        [ cov_w <-- concat_msb [ byte; select cov_w.value 31 8 ]
        ; when_ (select a 1 0 ==:. 3) [ cov_we_p <--. 1; cov_waddr <-- select a 9 2 ]
        ]
    ; (* R3: address bit 15 marks the byte as its frame's last (the address auto-increments,
         so a burst from 0 never sets it) *)
      when_ (wr_data &: sp Space.tx) [ tx_push_p <--. 1; tx_data <-- byte; tx_mark <-- a.:(15) ]
    ; (* packet bytes: a write per data byte; reads requested one byte ahead *)
      when_
        (wr_data &: sp Space.pkt)
        [ pkt_req_p <--. 1; pkt_we_p <--. 1; pkt_addr_r <-- select a 11 0; pkt_wdata_r <-- byte ]
    ; when_
        (byte_done &: (byte_idx.value ==:. 2) &: is_read &: sp Space.pkt)
        [ (let a0 = concat_msb [ select a 11 8; byte ] in
           proc [ pkt_req_p <--. 1; pkt_we_p <--. 0; pkt_addr_r <-- a0; pf <-- a0 +:. 1 ])
        ; pkt_first <--. 1
        ]

    ; (* reads: a FIFO entry is popped once the byte that carried it is sent *)
      when_ (rd_data &: sp Space.rx) [ rx_pop_p <--. 1 ]
    ; when_ (rd_data &: sp Space.vlog &: (select a 2 0 ==:. 5)) [ vlog_pop_p <--. 1 ]
    ; (* transmit: STATUS from CS_n low, then a new byte after each completed byte *)
      when_
        fall
        [ if_
            (bitn.value ==:. 0)
            [ out_sr <-- next_out
            ; when_ in_data [ pkt_first <--. 0 ]
            ; (* the next packet read, once this byte is loaded: a whole byte to serve it *)
              when_
                (in_data &: is_read &: sp Space.pkt &: ~:(pkt_first.value))
                [ pkt_req_p <--. 1; pkt_we_p <--. 0; pkt_addr_r <-- pf.value; pf <-- pf.value +:. 1 ]
            ; when_
                (in_data &: is_read &: sp Space.csr &: a_is 8)
                [ ts_snap <-- select st.timestamp 31 8 ]
            ]
            [ out_sr <-- sll out_sr.value 1 ]
        ]
    ; when_
        cs_fall
        [ bitn <--. 0; byte_idx <--. 0; cmd <--. 0; out_sr <-- status_byte st ]
    ]
  ;
  let host : _ Engine.Host_in.t =
    { start = start_p.value
    ; stop = stop_p.value
    ; role = select config.value 1 0
    ; start_loc = start_loc.value
    ; recover_loc = recover_loc.value
    ; cover_en = config.value.:(2)
    ; open_drain = open_drain.value
    ; match_addr = match_addr.value
    ; irq_ack = ack_p.value
    ; rec_we = rec_we_p.value
    ; rec_waddr = rec_waddr.value
    ; rec_wdata = rec_w.value
    ; tx_push = tx_push_p.value
    ; tx_data = tx_data.value
    ; tx_mark = tx_mark.value
    ; rx_pop = rx_pop_p.value
    ; vlog_pop = vlog_pop_p.value
    ; cov_addr = mux2 cov_we_p.value cov_waddr.value (select a 9 2)
    ; cov_we = cov_we_p.value
    ; cov_wdata = cov_w.value
    ; lane0 = lane_cfg_of (List.map (List.nth_exn lane_regs 0) ~f:(fun r -> r.value))
    ; lane1 = lane_cfg_of (List.map (List.nth_exn lane_regs 1) ~f:(fun r -> r.value))
    ; pin_src = concat_msb (List.rev_map pin_src ~f:(fun r -> r.value))
    ; pin_src_hi = pin_src_hi.value
    ; cov_re = fall &: (bitn.value ==:. 0) &: in_data &: is_read &: sp Space.coverage
    ; lane_we = lane_we_p.value
    ; err_clear = err_clear_p.value
    ; verify = verify_p.value
    ; crc_expect = concat_msb (List.rev_map crc_expect ~f:(fun r -> r.value))
    ; crc_expect_we = crc_we_p.value
    ; rx_wm = select wm.value 4 0
    ; tx_wm = wm_tx.value
    ; tx_wm_en = wm.value.:(5)
    ; drop_clear = drop_clear_p.value
    ; rx_to_tx = config.value.:(3)
    ; rx_commit = config.value.:(6)
    ; cnt_updown = config.value.:(7)
    ; cnt_a = cnt_a.value
    ; cnt_b = cnt_b.value
    ; crc_cfg = crc_cfg.value
    ; rx_group = rx_group.value
    ; rx_map = concat_lsb (List.map rx_map ~f:(fun r -> r.value))
    ; keep_chg = config2.value.:(0)
    ; stress_mode = stress_mode.value
    ; stress_mode_b = select two.value 3 2
    ; rx_inv = config2.value.:(2)
    ; par_run = config2.value.:(3)
    ; pre_entry = config2.value.:(4)
    ; trace_en = config2.value.:(5)
    ; trace_wrap = config2.value.:(6)
    ; trace_mask = trace_mask.value
    ; match8 = config2.value.:(7)
    ; match_b = match_b.value
    ; match_mask = match_mask.value
    ; spec_locs_we = spec_we_p.value
    ; spec_locs = spec_locs_r.value
    ; main_locs_we = main_we_p.value
    ; base_b_we = base_b_we_p.value
    ; main_b_we = main_b_we_p.value
    ; main_locs = mux2 spec_locs_r.value.:(7) (zero 7) (select spec_locs_r.value 6 0)
    ; pkt0 = pkt_cfg_of (List.map (List.nth_exn lane_regs 0) ~f:(fun r -> r.value))
    ; pkt1 = pkt_cfg_of (List.map (List.nth_exn lane_regs 1) ~f:(fun r -> r.value))
    ; pkt_req = pkt_req_p.value
    ; pkt_we = pkt_we_p.value
    ; pkt_addr = pkt_addr_r.value
    ; pkt_wdata = pkt_wdata_r.value
    ; tbl_en = tbl_ctl.value.:(5)
    ; tbl_ro = tbl_ctl.value.:(4)
    ; tbl_size = select tbl_ctl.value 3 0
    ; tbl_base = tbl_base.value
    ; tbl_we = tbl_we_p.value
    ; dual = two.value.:(6)
    ; halt_both = two.value.:(5)
    ; cov_wait = two.value.:(4)
    ; role_b = select two.value 1 0
    ; start_loc_b = start_loc_b.value
    ; recover_loc_b = recover_loc_b.value
    ; own = own.value
    ; owners = owners.value
    ; two_we = two_we_p.value
    ; alt_a = alt_a.value
    ; alt_b = alt_b.value
    ; out_sel = concat_msb [ out_hi.value; out_lo.value ]
    ; wire_own = wire_own.value
    }
  in
  { host; miso = active &: out_sr.value.:(7); dbg_sel = select config.value 5 4 }
;;
