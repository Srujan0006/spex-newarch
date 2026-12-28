// Formal properties for spex_core (GUIDE step 12). The SRAM read data, the pins and
// every host input are free, so the proofs hold for every spec the location store
// could hold, every bus behaviour and every host access sequence.
module spex_props (
    input clock,
    input [31:0] host_cov_wdata, input host_cov_we, input [7:0] host_cov_addr,
    input [7:0] host_rec_wdata, input host_rec_we, input [11:0] host_rec_waddr,
    input host_cover_en, input host_irq_ack, input [31:0] ram_cov_rdata,
    input host_vlog_pop, input [7:0] host_open_drain, input [127:0] ram_rec_rdata,
    input [5:0] host_start_loc, input [5:0] host_recover_loc, input [1:0] host_role,
    input [7:0] host_match_addr, input host_match8, input [7:0] host_match_b, input [7:0] host_match_mask, input host_rx_pop, input [7:0] host_tx_data, input host_tx_mark,
    input host_tx_push, input [7:0] pins_in, input [7:0] pins_hn, input host_stop, input host_start,
    input host_cov_re, input [1:0] host_lane_we, input host_err_clear,
    input host_verify, input [31:0] host_crc_expect, input host_crc_expect_we,
    input [4:0] host_rx_wm, input [4:0] host_tx_wm, input host_tx_wm_en, input host_drop_clear,
    input host_rx_to_tx,
    input host_rx_commit, input host_cnt_updown, input [7:0] host_cnt_a, input [7:0] host_cnt_b,
    input [2:0] host_crc_cfg, input [4:0] host_rx_group, input [39:0] host_rx_map, input host_keep_chg,
    input host_rx_inv, input host_par_run, input host_pre_entry,
    input host_trace_en, input host_trace_wrap, input [7:0] host_trace_mask,  // V1
    input host_lane0_ck_en, input host_lane0_cpol, input host_lane0_cpha, input host_lane0_samp_lane, input [2:0] host_lane0_samp_dly, input host_lane0_align,  // V2, V4
    input host_lane1_ck_en, input host_lane1_cpol, input host_lane1_cpha, input host_lane1_samp_lane, input [2:0] host_lane1_samp_dly, input host_lane1_align, input [7:0] host_pin_src_hi,
    input [5:0] host_lane0_skip, input host_lane0_len_en, input [5:0] host_lane0_len_pos, input [3:0] host_lane0_len_max, input host_lane0_crc_resid,
    input [5:0] host_lane1_skip, input host_lane1_len_en, input [5:0] host_lane1_len_pos, input [3:0] host_lane1_len_max, input host_lane1_crc_resid,
    // bit lanes (new-arch): lane configurations and pin source select, all free
    input host_lane0_clk_edge, input [2:0] host_lane0_clk_pin, input host_lane0_clk_pin_en, input [1:0] host_lane0_code, input host_lane0_crc_inv, input [5:0] host_lane0_crc_width, input [2:0] host_lane0_data_pin, input host_lane0_dir, input [7:0] host_lane0_div_frac, input [15:0] host_lane0_div_int, input [15:0] host_lane0_frame_bits, input [31:0] host_lane0_init, input host_lane0_lsb_first, input [31:0] host_lane0_poly, input host_lane0_readback, input [1:0] host_lane0_stuff, input [2:0] host_lane0_stuff_len, input [15:0] host_lane0_sync, input [15:0] host_lane0_sync_mask, input host_lane1_clk_edge, input [2:0] host_lane1_clk_pin, input host_lane1_clk_pin_en, input [1:0] host_lane1_code, input host_lane1_crc_inv, input [5:0] host_lane1_crc_width, input [2:0] host_lane1_data_pin, input host_lane1_dir, input [7:0] host_lane1_div_frac, input [15:0] host_lane1_div_int, input [15:0] host_lane1_frame_bits, input [31:0] host_lane1_init, input host_lane1_lsb_first, input [31:0] host_lane1_poly, input host_lane1_readback, input [1:0] host_lane1_stuff, input [2:0] host_lane1_stuff_len, input [15:0] host_lane1_sync, input [15:0] host_lane1_sync_mask, input [23:0] host_pin_src,
    // packet mode (WO-3.1): region configurations, spec_locs and the host's packet port, all free
    input host_pkt0_en, input [11:0] host_pkt0_start, input [11:0] host_pkt0_len,
    input host_pkt1_en, input [11:0] host_pkt1_start, input [11:0] host_pkt1_len,
    input [7:0] host_spec_locs, input host_spec_locs_we,
    // version 4: main counts, B's base, stress modes
    input [6:0] host_main_locs, input host_main_locs_we, input host_base_b_we, input host_main_b_we, input [1:0] host_stress_mode, input [1:0] host_stress_mode_b,
    input host_pkt_req, input host_pkt_we, input [11:0] host_pkt_addr, input [7:0] host_pkt_wdata,
    input [7:0] host_alt_a, input [7:0] host_alt_b, input [15:0] host_out_sel, input [2:0] host_wire_own, input [4:0] ui_in,  // F3: free in every group
    input host_tbl_en, input host_tbl_ro, input [3:0] host_tbl_size, input [7:0] host_tbl_base, input host_tbl_we,  // the data table
`ifdef DUAL
    input host_halt_both, input host_cov_wait, input [1:0] host_role_b, input [5:0] host_start_loc_b, input [5:0] host_recover_loc_b,  // two contexts
    input [7:0] host_own, input [5:0] host_owners, input host_two_we,
`endif
    input [15:0] p24_free  // not a port of the core: P24's arbitrary constants
);
    // two contexts (version 3): all groups up to P40 are about one (off_equiv.sh: with dual = 0 the chip is the one before); P41 and
    // P43 to P49 set DUAL. P46 to P49 leave [dual] free, so they hold for one context too
`ifdef DUAL
 `ifdef DUAL_FREE
    wire host_dual = p24_free[15];
 `else
    wire host_dual = 1'b1;
 `endif
    reg dual_q; always @(posedge clock) dual_q <= host_dual;
    always @* if (!init) assume (host_dual == dual_q);
`else
    wire host_dual = 1'b0, host_halt_both = 1'b0, host_cov_wait = 1'b0, host_two_we = 1'b0;
    wire [1:0] host_role_b = 2'd0; wire [5:0] host_start_loc_b = 6'd0, host_recover_loc_b = 6'd0, host_owners = 6'd0; wire [7:0] host_own = 8'd0;
`endif
    wire [3:0] uo_on, uo_val;
    wire st_busy, st_running_b, st_halted_viol_b, st_accepting_b, st_in_entry_b, st_own_err; wire [5:0] st_cur_loc_b; wire [3:0] st_own_err_what;
    wire f_slot, f_stop_me;  // whose turn it is (0 = A); this context stops now
    wire f_cov_fire, f_cov_drop, f_wt_v, f_s1_v, f_s2_v, f_s2_two; wire [7:0] f_cov_addr, f_s1_addr, f_s2_addr; wire [25:0] f_wt_d;
    wire \f_cov_fire.i ; wire [7:0] \f_cov_addr.i ;  // the old values where P46 to P49 cut them
    reg init = 1'b1;
    always @(posedge clock) init <= 1'b0;
    wire clear = init;

    wire [7:0] pins_out, pins_oe;
    wire st_running, st_in_entry, st_accepting, st_taken, st_viol, st_tx_full, st_tx_empty;
    wire [7:0] st_cnt; wire [15:0] st_crc;
    wire st_rx_empty, st_vlog_empty, st_irq, st_halted_viol, st_rx_overflow, st_vlog_overflow, st_cov_overrun;
    wire [5:0] st_cur_loc; wire [1:0] st_taken_edge, st_viol_kind; wire [31:0] st_timestamp;
    wire [7:0] st_rx_data; wire [47:0] st_vlog_data; wire [31:0] st_cov_rdata;
    wire [7:0] ram_rec_addr, ram_cov_addr; wire ram_rec_re, ram_rec_we, ram_cov_re, ram_cov_we;
    wire [127:0] ram_rec_wdata; wire [15:0] ram_rec_bm; wire [31:0] ram_cov_wdata;
    wire [15:0] st_lane_status;
    wire st_tx_collision; wire [39:0] st_drops; wire st_tx_underrun; wire [31:0] st_digest; wire [3:0] st_trip;
    wire [7:0] st_trace_ptr; wire st_trace_full, st_trace_wrapped, f_tw_v, f_tr_on, f_tr_first; wire [23:0] f_tr_gap;  // V1
    wire t_refuse = host_trace_en && host_cover_en;  // V1: such a start is refused
    wire f_pre_fix; wire [2:0] f_ent_rst; wire [3:0] f_trip_now;
    wire st_host_err; wire [2:0] st_host_err_cause; wire [1:0] st_lane_active;
    wire st_pkt_busy; wire [7:0] st_pkt_rdata; wire [23:0] st_pkt_cnt; wire [7:0] st_spec_locs; wire [6:0] st_main_locs, st_base_b, st_main_b;
    wire [511:0] f_rec;  // the active record (P24)
    wire f_late, f_late_leaves;  // version 4: the two EVAL cycles in which edges 2 and 3 are not there yet; an edge leaves the location in one
    // compute records (version 4, F2): the unit's state, and what a record's own bits say, read here from F2.1's table
    wire f_in_compute, f_cmp_run, f_cmp_fire, f_cmp_no, f_cmp_z, f_cmp_c, f_cmp_n, f_cmp_z1, f_cmp_c1, f_cmp_n1, f_cmp_ptr, f_cmp_ask, f_cmp_tbl, f_tb_moved;
    wire \f_cmp_ptr.i , \f_cmp_ask.i , \f_cmp_tbl.i ;  // the old values where P40 and P41 cut them
    wire [7:0] f_cmp_a, f_cmp_b, f_cmp_res, f_cmp_r0, f_cmp_r1, f_cmp_r2, f_cmp_r3, f_cmp_o0, f_cmp_o1, f_cmp_o2, f_cmp_o3; wire [23:0] f_cmp_op;
    wire [3:0] f_age0, f_age1, f_age2, f_age3, f_age4, f_age5, f_age6, f_age7;  // cycles since a pin's first change (P56)
    wire g_is_c = f_rec[50:49] == 2'd3;
    wire [6:0] g_lasts = {f_rec[223], f_rec[199], f_rec[175], f_rec[151], f_rec[127], f_rec[103], f_rec[79]};
    wire [2:0] g_nops = g_lasts[0] ? 3'd1 : g_lasts[1] ? 3'd2 : g_lasts[2] ? 3'd3 : g_lasts[3] ? 3'd4 : g_lasts[4] ? 3'd5 : g_lasts[5] ? 3'd6 : 3'd7;
    wire [2:0] g_cond = f_rec[226:224];
    wire g_true = g_cond == 3'd0 || (g_cond == 3'd1 && f_cmp_z1) || (g_cond == 3'd2 && !f_cmp_z1) || (g_cond == 3'd3 && f_cmp_c1) || (g_cond == 3'd4 && !f_cmp_c1)
                || (g_cond == 3'd5 && f_cmp_n1) || (g_cond == 3'd6 && !f_cmp_n1);
    wire [5:0] g_goto = g_true ? ~f_rec[233:228] : ~f_rec[239:234];
    wire g_cbr = f_in_compute && f_beat == g_nops - 3'd1 && !f_start_ok;  // the record's last operation: it branches
    wire f_loading = f_in_fetch || f_late, g_waiting = f_loading || f_in_compute;  // the store is being read; pin changes wait to be judged
    // an accepted start, one context (F1.4)
    wire g_ok = host_start && f_image_valid && {1'b0, host_start_loc} < st_main_locs && {1'b0, host_recover_loc} < st_main_locs
                && {1'b0, st_main_locs} <= st_spec_locs && !t_refuse;
    wire f_fetch_rd, f_spec_we; wire [2:0] f_beat;  // a FETCH read cycle and its beat (P13)
    wire f_pkt_g0, f_pkt_g1, f_pkt_gh;   // store port grants: lane 0, lane 1, host
    wire f_pkt_tx_req0, f_pkt_tx_req1, f_pkt_wv0, f_pkt_wv1; wire [11:0] f_pkt_wa0, f_pkt_wa1;
    wire f_pkt_wr0, f_pkt_wr1, f_pkt_host_v;  // a lane's byte write; a waiting host request
    wire f_pkt_acc0, f_pkt_acc1, f_pkt_push0, f_pkt_push1, f_pkt_drop0, f_pkt_drop1;
    wire [7:0] f_pkt_pd0, f_pkt_pd1, f_pkt_wd0, f_pkt_wd1;
    // the old values of the signals prove.sh cuts in P14/P15 (and P34: the engine's read)
    wire \f_fetch_rd.i ;
    wire \f_store_we.i ;
    wire \f_pkt_push0.i , \f_pkt_push1.i , \f_pkt_tx_req0.i , \f_pkt_tx_req1.i ; wire [7:0] \f_pkt_pd0.i , \f_pkt_pd1.i ; wire [12:0] f_pkt_addr0, f_pkt_addr1;
    // the data table (version 3)
    wire st_tbl_late; wire [3:0] st_tbl_drops;
    wire f_tb_home, f_tb_addr, f_tb_load, f_tb_store, f_tb_acc, f_tb_lost, f_tb_wr, f_tb_rd, f_tb_ok, f_tb_rv, f_tb_infl, f_tb_wv, f_start_ok;
    wire \f_tb_home.i , \f_tb_addr.i , \f_tb_load.i , \f_tb_store.i , \f_start_ok.i ;  // the old values where P40 cuts them
    wire [10:0] f_tb_ptr; wire [7:0] f_tb_q, f_tb_w; wire [11:0] f_tb_wa, f_tb_addr_now;
    // the address of the table's current byte, from ENGINE.md, Data table, rule 2: base x 16 | (pointer mod size), sizes 16 to 2,048
    wire [3:0] tz = host_tbl_size < 4'd4 ? 4'd4 : host_tbl_size > 4'd11 ? 4'd11 : host_tbl_size;
    wire [11:0] t_mask = (12'd1 << tz) - 12'd1;
    wire [11:0] t_now = {host_tbl_base, 4'd0} | ({1'b0, f_tb_ptr} & t_mask);
    wire f_viol_now, f_host_cov_we; wire [1:0] f_policy;
    wire st_image_valid, st_verify_busy, f_image_valid, f_sweeping, f_sw_last, f_sw_match, f_store_we;
    wire [12:0] f_sw_cnt, \f_sw_cnt.i ;  // the cut, free sweep counter outside P10/P11 (prove.sh)
    wire f_lane0_out, f_lane1_out;  // lane outputs at the pin stage: free inputs in L4 (prove.sh)
    wire f_lane0_ck, f_lane1_ck;    // V2: the lanes' clocks there, free in L4 too
    wire [7:0] f_strobes; wire f_strobe0, f_strobe1, f_samp0, f_samp1; wire [2:0] f_lane_cmd;  // V2 (P32)
    wire [7:0] f_pout, f_poe;
    wire f_rx_push, f_eng_push;  // RX FIFO push; engine rx_op push (P12)
    wire [3:0] f_adjage0, f_adjage1, f_adjage2, f_adjage3;  // each edge's registered tick age (P18 lemma)
    wire [3:0] f_tage0, f_tage1, f_tage2, f_tage3, f_tage4, f_tage5, f_tage6, f_tage7;  // tick ages (P17, P18)
    wire [15:0] f_clk0; wire f_tick, f_act_en, f_entry_now; wire [7:0] f_changed; wire [2:0] f_a_rst;
    wire f_match_a, f_flag13, f_flag15; wire [7:0] f_prev_rx;  // V3 (P33)
    wire f_flag6; wire [7:0] f_rx_sr;  // data flag 6 at the guards' flag mux input; rx_sr (P16)
    wire f_recover_jump = f_in_eval && fires == 4'd0 && f_viol_now && f_policy == 2'd2;

    // internal signals, made ports of spex_core by `expose` in prove.sh
    wire f_fire0, f_fire1, f_fire2, f_fire3, f_in_eval, f_in_fetch, f_unexp_now;
    wire [1:0] f_winner;
    wire [7:0] f_changed_all, f_chg_now, f_watch;
    wire f_amb_now, f_valid0, f_valid1, f_valid2, f_valid3;
    wire [7:0] f_multi_eff, f_relevant, f_chgmask0, f_chgmask1, f_chgmask2, f_chgmask3;

    `ifdef PORT_ABS
    // registers: `expose -cut` gives the free value the name f_x.i and leaves f_x as the register's own output. Here f_x must be the free one
    wire f_pkt_wv0_own, f_pkt_wv1_own, f_tb_rv_own, f_tb_wv_own, f_pkt_host_v_own, f_sweeping_own;
    spex_core dut (.*, .f_pkt_wv0(f_pkt_wv0_own), .\f_pkt_wv0.i (f_pkt_wv0), .f_pkt_wv1(f_pkt_wv1_own), .\f_pkt_wv1.i (f_pkt_wv1), .f_tb_rv(f_tb_rv_own), .\f_tb_rv.i (f_tb_rv), .f_tb_wv(f_tb_wv_own), .\f_tb_wv.i (f_tb_wv), .f_pkt_host_v(f_pkt_host_v_own), .\f_pkt_host_v.i (f_pkt_host_v), .f_sweeping(f_sweeping_own), .\f_sweeping.i (f_sweeping));
`elsif P52
    // the timestamp is a free input here, so that its bit 31 (reached after 2^31 cycles) can be 1; P53 proves what is assumed of the two registers
    wire [31:0] ts52; wire [26:0] hm52, ts_hi_m1_n; wire [31:0] ts_reg;
    always @* assume (hm52 == ~(ts52[31:5] - 27'd1));
    spex_core dut (.*, .\ts_reg.i (ts52), .\ts_hi_m1_n.i (hm52));
`else
    spex_core dut (.*);
`endif

    // P1: the winning edge is the lowest-index edge whose guard is true.
    wire [3:0] fires = {f_fire3, f_fire2, f_fire1, f_fire0};
    wire [1:0] lowest = f_fire0 ? 2'd0 : f_fire1 ? 2'd1 : f_fire2 ? 2'd2 : 2'd3;
`ifdef P1
    always @* if (!init && f_in_eval && fires != 4'd0) begin
        assert (f_winner == lowest);  // A1
        assert (fires[f_winner]);     // A2
    end
    // ... and it is the edge the status port reports the next cycle.
    always @(posedge clock) if (!init && !$past(init) && $past(f_in_eval && fires != 4'd0)) begin
        assert (st_taken);            // A3
        assert (st_taken_edge == $past(lowest));  // A4
    end

`endif
    // P3: the first change and its time are kept. A change seen while fetching is
    // still in changed_all on the first EVAL cycle, and in EVAL a change on a watched
    // pin either fires an edge or is logged as a violation.
    reg [7:0] pend = 8'd0;
    always @(posedge clock) begin
        // a host start or stop restarts the engine and drops pending changes
        if (init || !(f_in_fetch || f_in_compute || f_in_eval) || host_start || host_stop) pend <= 8'd0;
        else if (f_in_eval && (!f_late || f_late_leaves)) pend <= 8'd0;
        else pend <= pend | f_chg_now;
    end
`ifdef P3
    always @* if (!init && f_in_eval) begin
        assert (((pend | f_chg_now) & ~f_changed_all) == 8'd0);  // A5
        if ((f_changed_all & f_watch) != 8'd0 && !f_late) assert (fires != 4'd0 || f_unexp_now);  // A6
        assert (!(f_late && f_viol_now));  // V6, late cycles, rule 2: nothing is judged before the record is complete
    end

`endif
    // P50 (version 4; V6 rules, late cycles 1, 3 and 4): while edges 2 and 3 are being read, a change on a watched pin seen in an earlier cycle is not
    // hidden: an edge that fires then waits on it itself. With P3 (what is pending is still there when the record is complete, and is then
    // judged) no change on a watched pin is lost. A self-loop that waits on a change waits for the whole record, edges 2 and 3 never fire
    // before it is there, and the late cycles are the two after the entry of a location with an overflow record
`ifdef P50
    wire [7:0] w50 = f_winner == 2'd0 ? f_chgmask0 : f_winner == 2'd1 ? f_chgmask1 : f_winner == 2'd2 ? f_chgmask2 : f_chgmask3;
    wire [5:0] t50 = f_winner[0] ? ~f_rec[255:250] : ~f_rec[155:150];
    always @* if (!init && f_late && fires != 4'd0) begin
        assert ((pend & f_watch & ~w50) == 8'd0);
        assert (fires[3:2] == 2'd0);
        if (w50 != 8'd0) assert (t50 != st_cur_loc);
        assert (f_late_leaves == (t50 != st_cur_loc));
    end
    reg [2:0] age50 = 3'd7; always @(posedge clock) age50 <= init ? 3'd7 : f_in_fetch ? 3'd0 : age50 == 3'd7 ? 3'd7 : age50 + 3'd1;
    always @* if (!init) assert (f_late == (f_in_eval && f_rec[55] && age50 < 3'd2));
`endif
    // P7: an ambiguous input history cannot silently select a change-triggered edge.
    // The relevant mask is computed here from the edges, not taken from the design.
    wire [7:0] rel = f_watch | (f_valid0 ? f_chgmask0 : 8'd0) | (f_valid1 ? f_chgmask1 : 8'd0)
                   | (f_valid2 ? f_chgmask2 : 8'd0) | (f_valid3 ? f_chgmask3 : 8'd0);
    wire [7:0] amb = f_multi_eff & rel;
    wire amb_eval = f_in_eval && !f_late && amb != 8'd0;  // in the late cycles it waits for the whole record
`ifdef P7
    always @* if (!init && f_in_eval && amb != 8'd0) begin
        assert (!(f_fire0 && (f_chgmask0 & amb) != 8'd0));  // A7a: no edge waiting on it fires
        assert (!(f_fire1 && (f_chgmask1 & amb) != 8'd0));
        assert (!(f_fire2 && (f_chgmask2 & amb) != 8'd0));
        assert (!(f_fire3 && (f_chgmask3 & amb) != 8'd0));
    end
    // A7d: with an ambiguity no edge at all fires, but for the policy continue, and in the late cycles not even then (2026-12-28: A7a alone lets a design
    // pass in which the edges that do not wait on the pin still fire)
    always @* if (!init && f_in_eval && amb != 8'd0 && (f_late || f_policy != 2'd1)) assert (fires == 4'd0);
    always @(posedge clock) if (!init && !$past(init) && $past(amb_eval)) begin
        assert (st_viol && st_viol_kind == 2'd0);  // A7b: an AMBIGUOUS entry is pushed
    end
`endif
    reg amb_seen = 1'b0;  // an AMBIGUOUS since the last FETCH
    always @(posedge clock) begin
        if (init || f_in_fetch || !(f_in_eval)) amb_seen <= 1'b0;
        else if (amb_eval) amb_seen <= 1'b1;
    end
`ifdef P7
    always @* if (!init && amb_eval) assert (!amb_seen);  // A7c: at most one per fetch
`endif

    // P8: while running, the host's record writes never reach the store and nothing
    // writes inside the spec region (word addresses below 2 x spec_locs, which counts records; packet writes go
    // above it), the host never reaches the coverage SRAM's write enable, and a coverage
    // read returns 0.
`ifdef P8
    always @* if (!init && st_running) begin
        assert (!f_store_we);                       // A8a: no record write while running
        if (ram_rec_we) assert ({1'b0, ram_rec_addr} >= {st_spec_locs, 1'b0});  // A8d
        assert (!f_host_cov_we);                    // A8b
        if (host_cov_re) assert (st_cov_rdata == 32'd0);  // A8c
    end

`endif
    // P9: a recover jump goes to the recover_loc latched at the last start.
    reg [5:0] rec_lat = 6'd0;
    // only an accepted start latches: a start is refused while the image is invalid
    always @(posedge clock) if (g_ok) rec_lat <= host_recover_loc;
`ifdef P9
    always @(posedge clock) if (!init && !$past(init) && $past(f_recover_jump) && !$past(host_start) && !$past(host_stop))
        assert (st_cur_loc == $past(rec_lat));     // A9

`endif
    // P10: the engine never leaves IDLE while image_valid = 0.
`ifdef P10
    always @(posedge clock) if (!init && !$past(init) && !$past(st_running) && st_running)
        assert ($past(st_image_valid));            // A10
`endif
    // P11: image_valid rises only on the cycle a complete sweep ends with a CRC match,
    // and falls on any accepted store write.
`ifdef P11
    // sweep length counted here, not taken from the design's sw_last: a complete sweep
    // reads the spec region's 32 x spec_locs bytes, so it ends on the cycle after
    reg [12:0] sc = 13'd0;
    always @(posedge clock) sc <= (init || !f_sweeping) ? 13'd0 : sc + 13'd1;
    always @(posedge clock) if (!init && !$past(init)) begin
        if (st_image_valid && !$past(st_image_valid))
            assert ($past(f_sweeping && sc == {st_spec_locs, 5'd0} && f_sw_match));  // A11a
        if (f_sweeping) assert (sc == f_sw_cnt);  // A11c, a lemma that makes A11a inductive
        if ($past(f_store_we)) assert (!st_image_valid);              // A11b
    end

`endif
`ifdef CHECK_ROLE
    // P2: in Check role the engine never drives a pin. Every start is a Check start.
    // pins_oe never changes. pins_out is the pin value: with a bit lane as a pin's
    // source (new-arch) it follows the lane, which runs in Check role too (CAN RX), so
    // it is stable only while every pin's source is the engine; it is never enabled.
    always @* assume (host_role == 2'd1);
    always @(posedge clock) if (!init && !$past(init)) begin
        assume (host_open_drain == $past(host_open_drain));
        assert (pins_oe == $past(pins_oe));
        if ({host_pin_src_hi, host_pin_src} == 32'd0 && $past({host_pin_src_hi, host_pin_src}) == 32'd0) assert (pins_out == $past(pins_out));
    end
`endif

    // P5: FIFO flags are consistent.
`ifdef P5
    always @* if (!init) begin
        assert (!(st_tx_full && st_tx_empty));
    end

`endif
    // P4: at most one TIMEOUT per location visit. A visit ends with a taken edge or
    // a new fetch (entry); a TIMEOUT before the next one is a second TIMEOUT.
    reg armed = 1'b1;
    always @(posedge clock) begin
        if (init) armed <= 1'b1;
        else if (st_taken || st_in_entry || !st_running) armed <= 1'b1;
        else if (st_viol && st_viol_kind[1]) armed <= 1'b0;
    end
`ifdef P4
    always @(posedge clock) if (!init) begin
        if (st_viol && st_viol_kind[1] && st_running && !st_taken && !st_in_entry) assert (armed);
    end

`endif
    // P6: the timestamp counts every cycle.
    // P52 (F1.8): a log entry's timestamp is the cycle of the violation less the age of the change, over all 32 bits with one context; with two, bit 31 is
    // the context and bits 30:0 are the time. An entry that finds the log empty is at its head two cycles later.
`ifdef P52
    reg [31:0] t52a, t52b; reg v52a = 1'b0, v52b = 1'b0, c52a, c52b, e52 = 1'b0;
    always @(posedge clock) begin
        t52a <= ts52; t52b <= t52a; c52a <= f_slot; c52b <= c52a;
        v52a <= !init && f_viol_now; v52b <= !init && v52a && st_vlog_empty;
    end
    wire [31:0] d52 = t52b - st_vlog_data[47:16];
    always @* if (!init && v52b) begin
        if (!host_dual) assert (!st_vlog_empty && d52 <= 32'd15);
        if (host_dual) assert (!st_vlog_empty && st_vlog_data[47] == c52b && d52[30:0] <= 31'd30);
    end
`endif
`ifdef P53
    wire [26:0] ts_hi_m1_n; wire [31:0] ts_reg;
    always @* if (!init) assert (ts_hi_m1_n == ~(ts_reg[31:5] - 27'd1) && st_timestamp == ts_reg);
`endif
`ifdef P6
    always @(posedge clock) if (!init && !$past(init)) assert (st_timestamp == $past(st_timestamp) + 32'd1);
`endif
`ifdef SANITY
    always @* if (!init) assert (st_timestamp != 32'd5);  // must FAIL: shows the flow sees the asserts
`endif
    // L4: a lane drives only the pins whose source select names it. prove.sh frees both lane
    // outputs, so they take any value; each pin must then equal the ENGINE.md Pins table
    // entry, which reads only the selected lane (or none), whatever the other lane does.
`ifdef L4
    genvar p;
    for (p = 0; p < 8; p = p + 1) begin : l4
        wire [2:0] src = host_pin_src[3*p +: 3];
        wire e = f_pout[p];
        // the fourth source bit: 8 and 9 are the lanes' clocks, 10 to 15 read as the engine
        wire v = host_pin_src_hi[p] ? (src == 3'd0 ? f_lane0_ck : src == 3'd1 ? f_lane1_ck : e)
               : src == 3'd0 ? e
               : src == 3'd1 ? f_lane0_out : src == 3'd2 ? !f_lane0_out
               : src == 3'd3 ? (f_lane0_out & e) : src == 3'd4 ? (!f_lane0_out & e)
               : src == 3'd5 ? f_lane1_out : src == 3'd6 ? !f_lane1_out : (f_lane1_out & e);
        always @* if (!init) begin
            assert (pins_out[p] == (v & !host_open_drain[p]));
            assert (pins_oe[p] == (f_poe[p] & !(host_open_drain[p] & v)));
        end
    end
`endif
    // P32 (V2; ENGINE.md, Lane clock output): the sample pulse of lane l comes D = 1 + samp_dly cycles after
    // a strobe of either lane and at no other time, unless a drop (stop, a lane reset, a GO to an RX lane
    // with samp_lane) came in the strobe's cycle or after it, up to the cycle before. L5 (lane_props.sv)
    // shows that an RX lane with samp_lane takes one bit at each pulse
`ifdef P32
    wire p32_go0 = f_lane_cmd == 3'd1, p32_go1 = f_lane_cmd == 3'd5;
    wire p32_drop = host_stop || f_lane_cmd == 3'd4 || (p32_go0 && host_lane0_dir && host_lane0_samp_lane)
                    || (p32_go1 && host_lane1_dir && host_lane1_samp_lane);
    reg [7:0] p32_s = 8'd0, p32_d = 8'd0;  // bit k: k + 1 cycles ago
    always @(posedge clock) begin
        p32_s <= {p32_s[6:0], (f_strobe0 || f_strobe1) && !init};
        p32_d <= {p32_d[6:0], p32_drop && !init};
    end
    function p32_want(input [2:0] dly); p32_want = p32_s[dly] && (p32_d & (8'hFF >> (3'd7 - dly))) == 8'd0; endfunction
    always @* if (!init) begin
        assert (f_samp0 == p32_want(host_lane0_samp_dly));
        assert (f_samp1 == p32_want(host_lane1_samp_dly));
    end
`endif
    // P12: with rx_to_tx (bridge) set, lane RX bytes never reach the RX FIFO: from the
    // cycle the bit is set, the RX FIFO takes at most one push more than the engine made
    // (an engine byte already waiting in its buffer). f_eng_push is the engine's push as the
    // arbitration sees it (one cycle after the action since WO-1.2).
`ifdef P12
    reg [2:0] p12_d = 3'd0;  // RX FIFO pushes minus engine pushes, saturating
    always @(posedge clock)
        if (init || !host_rx_to_tx) p12_d <= 3'd0;
        else if (f_rx_push && !f_eng_push && p12_d != 3'd7) p12_d <= p12_d + 3'd1;
        else if (!f_rx_push && f_eng_push && p12_d != 3'd0) p12_d <= p12_d - 3'd1;
    always @(posedge clock) if (!init && $past(host_rx_to_tx) && host_rx_to_tx) assert (p12_d <= 3'd1);
`endif
    // P17 (R1, 2026-12-06): a latched pin change's tick age is the clock-0 increments since
    // it was seen: clock 0 minus the tick age is clock 0 when the change was seen (a ghost
    // snapshot), while the change is latched, clock 0 was not reset and is not saturated.
    // P18 (R1b): a clock-0 reset by the winning edge (not an entry action) leaves clock 0
    // at the largest tick age among the latched changes on that edge's change pins.
    // With pre_entry (CSR 0x2D bit 4) the count restarts where the new rate starts
    // (f_pre_fix), so P17 speaks of the cycles after it; P28 states the restart itself.
    wire [3:0] tage [0:7];
    assign tage[0] = f_tage0; assign tage[1] = f_tage1; assign tage[2] = f_tage2; assign tage[3] = f_tage3;
    assign tage[4] = f_tage4; assign tage[5] = f_tage5; assign tage[6] = f_tage6; assign tage[7] = f_tage7;
`ifdef P17
    genvar gp;
    // P17_0 to P17_7: a pin each, since the ages have 4 bits (version 4): all eight at once are undecided at 900 s; one takes seconds by k-induction
    generate for (gp = `P17_PIN; gp <= `P17_PIN; gp = gp + 1) begin : p17
        reg [15:0] snap; reg ok;
        always @(posedge clock)
            if (clear || (f_act_en && f_a_rst[0]) || f_clk0 == 16'hFFFF || (f_in_eval && !f_late) || f_pre_fix) ok <= 1'b0;
            else if (g_waiting && f_chg_now[gp] && !f_changed[gp]) begin snap <= f_clk0; ok <= 1'b1; end
        // an age stops at 15 (F2.7); the compiler keeps every load below that
        always @* if (!init && ok && f_changed[gp] && f_clk0 != 16'hFFFF && (f_in_fetch || f_in_compute || f_in_eval)) begin
            if (tage[gp] != 4'd15) assert ({1'b0, f_clk0} == {1'b0, snap} + tage[gp]); else assert ({1'b0, f_clk0} >= {1'b0, snap} + 17'd15);
        end
    end endgenerate
`endif
`ifdef P18
    wire [7:0] wmask = f_winner == 2'd0 ? f_chgmask0 : f_winner == 2'd1 ? f_chgmask1 : f_winner == 2'd2 ? f_chgmask2 : f_chgmask3;
    reg [3:0] wage; integer q;
    always @* begin
        wage = 4'd0;
        for (q = 0; q < 8; q = q + 1) if (wmask[q] && f_changed[q] && tage[q] > wage) wage = tage[q];
    end
    reg p18_was; reg [3:0] p18_age;
    always @(posedge clock) begin
        // a host start in the same cycle resets the clocks to 0 instead (it overrides)
        p18_was <= !clear && !host_start && f_in_eval && f_act_en && !f_entry_now && f_a_rst[0];
        p18_age <= wage;
    end
    always @* if (!init && p18_was) assert (f_clk0 == {12'd0, p18_age});
    // lemma: in EVAL each edge's registered age is the largest tick age among the latched
    // changes on its change pins (it strengthens the induction for P18; not in FETCH,
    // where the edge registers still hold the old record's change masks)
    function [3:0] emax(input [7:0] m);
        integer r; begin emax = 4'd0;
        for (r = 0; r < 8; r = r + 1) if (m[r] && f_changed[r] && tage[r] > emax) emax = tage[r]; end
    endfunction
    always @* if (!init && f_in_eval) begin
        assert (f_adjage0 == emax(f_chgmask0)); assert (f_adjage1 == emax(f_chgmask1));
        if (!f_late) begin assert (f_adjage2 == emax(f_chgmask2)); assert (f_adjage3 == emax(f_chgmask3)); end
    end
`endif
    // P19 (R2, 2026-12-06; R8 2026-12-08): rx_n counts the bits shifted into rx_sr since the last push
    // (saturating at 8) and rx_msb is the last shift's direction (ghost copies); a
    // partial push stages the bits shifted in since the last push, aligned as if zeros
    // were shifted in until the byte was complete, and stages nothing when there are none.
    wire [3:0] f_rx_n; wire f_rx_msb, f_partial; wire [7:0] f_eng_d; wire [1:0] f_a_rx_op;
`ifdef P19
    reg [3:0] g_n; reg g_msb;
    // R8 / G2: a shift's width comes from the RX map entry of the edge's rx_pin; a width
    // code 0 on rx_group's base takes rx_group's width.
    wire [4:0] g_me = host_rx_map >> (5 * f_w_rx_pin);
    wire [1:0] g_code = (g_me[4:3] != 2'd0) ? g_me[4:3] : (g_me[2:0] == host_rx_group[2:0]) ? host_rx_group[4:3] : 2'd0;
    wire [4:0] g_w = 5'd1 << g_code;
    wire [4:0] g_sum = {1'b0, g_n} + g_w;
    always @(posedge clock)
        if (clear) begin g_n <= 4'd0; g_msb <= 1'b0; end
        else if (f_act_en) case (f_a_rx_op)
            2'd1: begin g_msb <= 1'b0; g_n <= g_sum > 5'd8 ? 4'd8 : g_sum[3:0]; end
            2'd2: begin g_msb <= 1'b1; g_n <= g_sum > 5'd8 ? 4'd8 : g_sum[3:0]; end
            2'd3: g_n <= 4'd0;
            default: ;
        endcase
    always @* if (!init) assert (f_rx_n == g_n && (g_n == 4'd0 || f_rx_msb == g_msb));
    reg was_partial, was_empty; reg [7:0] want;
    wire [3:0] k = 4'd8 - g_n;
    always @(posedge clock) begin
        was_partial <= !clear && f_act_en && f_a_rx_op == 2'd3 && f_partial && !f_tb_store;  // a table store pushes nothing
        was_empty <= g_n == 4'd0;
        want <= g_msb ? (f_rx_sr << k) : (f_rx_sr >> k);
    end
    always @* if (!init && was_partial) assert (was_empty ? !f_eng_push : (f_eng_push && f_eng_d == want));
`endif
    // P20 (R3, 2026-12-06): tx_last changes only on an engine load (TX op 1 or 2), which
    // takes the head entry's frame-end mark, or 0 from an empty TX FIFO.
    wire f_tx_last, f_tx_head_mark, f_tx_empty; wire [1:0] f_a_tx_op;
    wire \f_tx_head_mark.i , \f_tx_empty.i ;  // the FIFO's own values, where P20 cuts them (prove.sh)
    // P21 (R5, 2026-12-08; ENGINE.md, RX frame commit): the committed count rc never exceeds
    // the fill level; the host's empty is rc = 0; without rx_commit rc follows the fill
    // level; after a violation's rewind nothing uncommitted is left and the engine's wait
    // buffer is empty.
    wire [4:0] f_rx_rc, f_rx_used; wire f_eng_wait;
`ifdef P21
    // the rewind cycle is the log-write cycle, the one after f_viol_now
    reg p21_ok = 1'b0, was_off = 1'b0, was_rewind = 1'b0, v1 = 1'b0;
    always @(posedge clock) begin
        p21_ok <= !init; was_off <= !host_rx_commit;
        v1 <= f_viol_now && !init; was_rewind <= v1 && host_rx_commit;
    end
    always @* if (!init && p21_ok) begin
        assert (f_rx_rc <= f_rx_used && f_rx_used <= 5'd16);
        assert (st_rx_empty == (f_rx_rc == 5'd0));
        if (was_off || was_rewind) assert (f_rx_rc == f_rx_used);
        if (was_rewind) assert (!f_eng_wait);
    end
`endif
    // P22 (R8, 2026-12-08; ENGINE.md, Actions): an action in the Drive or Stress role
    // changes only the pins in drive_mask and in its send group, pins tx_pin .. tx_pin +
    // w - 1 (w = 1, 2, 4, 8 from rx_pin[1:0] when the edge has no RX op; not past pin 7),
    // and each group pin takes tx_sr's bit (pin tx_pin + i: bit i) and is enabled.
    wire [7:0] f_a_mask, f_tx_sr; wire f_a_tx_en, f_drive; wire [2:0] f_w_tx_pin, f_w_rx_pin; wire [1:0] f_w_rx_op;
    // P23 (M1, 2026-12-09; ENGINE.md, Kept changes): kept is empty unless the last cycle was
    // EVAL with keep_chg; it never holds a watched pin; a kept bit comes from a change
    // visible in that cycle (new, latched or kept); and an unwatched change visible in an
    // EVAL cycle with keep_chg is kept unless the winning edge used it (never dropped).
    wire [7:0] f_kept;
`ifdef P23
    reg p23_ok = 1'b0, k_on = 1'b0; reg [7:0] k_all = 8'd0, k_watch = 8'd0, k_used = 8'd0;
    wire [7:0] used_now = (fires == 4'd0) ? 8'd0 :
        (f_winner == 2'd0) ? f_chgmask0 : (f_winner == 2'd1) ? f_chgmask1 :
        (f_winner == 2'd2) ? f_chgmask2 : f_chgmask3;
    always @(posedge clock) begin
        p23_ok <= !init; k_on <= f_in_eval && host_keep_chg;
        k_all <= f_changed_all; k_watch <= f_watch; k_used <= f_in_eval ? used_now : 8'd0;
    end
    always @* if (!init && p23_ok) begin
        if (!k_on) assert (f_kept == 8'd0);
        assert ((f_kept & k_watch) == 8'd0 || !k_on);
        assert ((f_kept & ~k_all) == 8'd0);
        if (k_on) assert (f_kept == (k_all & ~k_watch & ~k_used));
    end
`endif
    // P26 (G2, 2026-12-11; ENGINE.md, Actions, RX group per edge): after an action's RX
    // shift, rx_sr holds the group of the edge's map entry (base, width; a width code 0 on
    // rx_group's base takes rx_group's width): op 1 (g << (8 - w)) | (rx_sr >> w), op 2
    // (rx_sr << w) | g, with g = pins base .. base + w - 1 (0 past pin 7),
    // the pins inverted with rx_inv (CSR 0x2D bit 2). The group wires also serve P16.
    wire [7:0] f_pins_s, f_pins_c;  // the logical pins of this turn's context (F3.2), and uio
    wire [2:0] f_wires; wire f_chip_idle; wire [7:0] f_alt;
    wire [4:0] p26_m = host_rx_map >> (5 * f_w_rx_pin);
    wire [1:0] p26_c = (p26_m[4:3] != 2'd0) ? p26_m[4:3] : (p26_m[2:0] == host_rx_group[2:0]) ? host_rx_group[4:3] : 2'd0;
    wire [3:0] p26_w = 4'd1 << p26_c;
    wire [7:0] p26_g = ((f_pins_s ^ {8{host_rx_inv}}) >> p26_m[2:0]) & ((9'd1 << p26_w) - 9'd1);
`ifdef P26
    wire [7:0] p26_want = (f_a_rx_op == 2'd1) ? ((p26_g << (4'd8 - p26_w)) | (f_rx_sr >> p26_w)) : ((f_rx_sr << p26_w) | p26_g);
    reg p26_chk = 1'b0; reg [7:0] p26_q;
    always @(posedge clock) begin
        p26_chk <= !init && f_act_en && !f_entry_now && (f_a_rx_op == 2'd1 || f_a_rx_op == 2'd2) && !host_stop && !host_start;
        p26_q <= p26_want;
    end
    always @* if (!init && p26_chk) assert (f_rx_sr == p26_q);
`endif
`ifdef P22
    wire [1:0] p22_code = (f_w_rx_op == 2'd0) ? f_w_rx_pin[1:0] : 2'd0;
    wire [7:0] p22_w = p22_code == 2'd0 ? 8'h01 : p22_code == 2'd1 ? 8'h03 : p22_code == 2'd2 ? 8'h0F : 8'hFF;
    wire [7:0] p22_g = f_a_tx_en ? (p22_w << f_w_tx_pin) : 8'h00;
    wire [7:0] p22_v = f_tx_sr << f_w_tx_pin;
    reg p22_chk = 1'b0; reg [7:0] p22_keep, p22_gq, p22_vq, p22_pout, p22_poe;
    always @(posedge clock) begin
        p22_chk <= !init && f_act_en && f_drive && !host_stop && !host_start;
        p22_keep <= ~(f_a_mask | p22_g); p22_gq <= p22_g; p22_vq <= p22_v;
        p22_pout <= f_pout; p22_poe <= f_poe;
    end
    always @* if (!init && p22_chk) begin
        assert (((f_pout ^ p22_pout) & p22_keep) == 8'd0 && ((f_poe ^ p22_poe) & p22_keep) == 8'd0);
        assert ((f_pout & p22_gq) == (p22_vq & p22_gq) && (f_poe & p22_gq) == p22_gq);
    end
`endif
`ifdef P20
    reg was_load, was_mark, was_empty, was_last, p20_ok;
    always @(posedge clock) begin
        p20_ok <= !clear;
        was_load <= f_act_en && (f_a_tx_op == 2'd1 || f_a_tx_op == 2'd2);
        was_mark <= f_tx_head_mark && !f_tb_load;  // a table load has no mark (P37 shows when f_tb_load is one)
        was_empty <= f_tx_empty; was_last <= f_tx_last;
    end
    always @* if (!init && p20_ok) assert (f_tx_last == (was_load ? (!was_empty && was_mark) : was_last));
`endif
    // P16: data flag 6 is the parity of rx_sr (2026-12-05; it was lfsr[0]); with par_run
    // (CSR 0x2D bit 3, 2026-12-18) the parity of every bit shifted in since the last accepted
    // start, crc_init edge or committing push, whatever par_run was meanwhile (a ghost bit).
`ifdef P16
    reg g_par = 1'b0;
    wire g_shift = f_act_en && !f_entry_now && (f_a_rx_op == 2'd1 || f_a_rx_op == 2'd2);
    wire g_parclr = f_act_en && !f_entry_now && ((f_w_rx_op == 2'd0 && f_w_rx_pin[2]) || (f_w_rx_op == 2'd3 && f_w_rx_pin[1] && !f_tb_store));
    wire g_start = g_ok;
    always @(posedge clock)
        if (init || g_start || g_parclr) g_par <= 1'b0;
        else if (g_shift) g_par <= g_par ^ (^p26_g);
    always @* if (!init) assert (f_flag6 == (host_par_run ? g_par : ^f_rx_sr));
`endif
    // P13 (packet mode (a)): in a FETCH read cycle the store port does the engine's read:
    // a read, no write, at the current location's beat, whatever the lanes and host ask.
`ifdef P13
    always @* if (!init && f_fetch_rd) begin
        assert (ram_rec_re && !ram_rec_we);
        // words 0 and 1 of the main record, then of the overflow record, `main_locs` records on (F1.1)
        assert (ram_rec_addr == {{1'b0, st_cur_loc} + (f_beat[1] ? st_main_locs : 7'd0), f_beat[0]});
    end
`endif
    // P24 (2026-12-11; without fetch-ahead since version 3; 256-bit records since version 4): the record the engine evaluates is the store's. One
    // store bit, at any address and position, is modelled (a ghost that follows writes); the read data returns it in the cycle after a read of its word
    // and is free otherwise. In every EVAL cycle the record registers hold that bit if it is in the location's main record, and once the late
    // cycles are over also if it is in its overflow record (inside the spec region).
`ifdef P24
    reg [7:0] ga; reg [6:0] gi; reg gd; reg g_rd;
    always @(posedge clock) begin
        // arbitrary constants, taken from free inputs in the first cycle (a register that only
        // holds itself is turned into x by yosys and made this proof vacuous)
        if (init) {ga, gi, gd} <= p24_free;
        else if (ram_rec_we && ram_rec_addr == ga && ram_rec_bm[gi[6:3]]) gd <= ram_rec_wdata[gi];
        g_rd <= ram_rec_re && !ram_rec_we && ram_rec_addr == ga;
    end
    always @* if (!init && g_rd) assume (ram_rec_rdata[gi] == gd);
    // P8, proved on its own: while running nothing writes inside the spec region
    always @* if (!init && st_running && ram_rec_we) assume ({1'b0, ram_rec_addr} >= {st_spec_locs, 1'b0});
    wire here = {1'b0, ga} < {st_spec_locs, 1'b0};
    genvar g4;
    for (g4 = 0; g4 < 4; g4 = g4 + 1) begin : w24
        wire at = here && ga == {{1'b0, st_cur_loc} + (g4 >= 2 ? st_main_locs : 7'd0), g4 % 2 == 1} && (g4 < 2 || f_rec[55]);
        always @* if (!init && at) begin
            if (f_in_eval && (g4 < 2 || !f_late)) assert (f_rec[128 * g4 + gi] == gd);
            if (f_in_compute && g4 < 2) assert (f_rec[128 * g4 + gi] == gd);  // the operations and the branch too
            // lemmas for the induction: what the counter says has been read is there
            if (f_loading && g4 + 1 < f_beat && (g4 < 2 || f_beat >= 3'd3)) assert (f_rec[128 * g4 + gi] == gd);
            if (f_loading && g4 + 1 == f_beat && !(f_in_fetch && g4 >= 2)) assert (g_rd);
        end
    end
    always @* if (!init) begin
        if (f_in_fetch) assert (f_beat <= 3'd2);
        if (f_in_eval) assert (f_beat >= 3'd3 && f_beat <= 3'd5);
        assert (f_late == (f_in_eval && f_rec[55] && f_beat < 3'd5));
    end
`endif
    // P14 / P15 (packet mode (b), (c)), per RX lane. The props snapshot, at the cycle a lane
    // byte is accepted into its write register, the byte, its address and the region
    // configuration then in force (spec_locs, pkt_start, pkt_len, all free inputs that may
    // change at any time). In the cycle of the lane's write the store writes the word at that
    // address, with the mask bit of that byte alone and the accepted byte in its place. The address lies at or
    // above the spec region and inside [pkt_start, pkt_start + pkt_len) as at acceptance.
    // P15: accepted bytes minus written bytes equals the write register's valid bit: each
    // pushed byte is written once or counted as a drop, never duplicated, in push order.
`ifdef P14
 `define PKT_FORMAL
`endif
`ifdef P15
 `define PKT_FORMAL
`endif
`ifdef PKT_FORMAL
    genvar q;
    for (q = 0; q < 2; q = q + 1) begin : pk
        wire acc  = q ? f_pkt_acc1 : f_pkt_acc0;
        wire push = q ? f_pkt_push1 : f_pkt_push0;
        wire drop = q ? f_pkt_drop1 : f_pkt_drop0;
        wire wv   = q ? f_pkt_wv1 : f_pkt_wv0;
        wire wr   = q ? f_pkt_wr1 : f_pkt_wr0;
        wire [12:0] addr = q ? f_pkt_addr1 : f_pkt_addr0;
        wire [7:0] pd = q ? f_pkt_pd1 : f_pkt_pd0;
        wire [11:0] wa = q ? f_pkt_wa1 : f_pkt_wa0;
        wire [7:0] wd = q ? f_pkt_wd1 : f_pkt_wd0;
        wire [11:0] start = q ? host_pkt1_start : host_pkt0_start;
        wire [11:0] len = q ? host_pkt1_len : host_pkt0_len;
        wire txr = q ? f_pkt_tx_req1 : f_pkt_tx_req0;
        wire en = q ? host_pkt1_en : host_pkt0_en;
        wire dir = q ? host_lane1_dir : host_lane0_dir;
        always @* assume (!txr || (en && !dir));  // tx_req needs a packet TX lane (cut in prove.sh)
        reg [12:0] s_addr, s_end, s_start, s_len; reg [7:0] s_d;
        always @(posedge clock) if (acc) begin
            s_addr <= addr; s_d <= pd; s_end <= {st_spec_locs, 5'd0}; s_start <= start; s_len <= len;
        end
 `ifdef P14
        always @* if (!init && wr) begin
            assert (ram_rec_we && ram_rec_addr == s_addr[11:4] && ram_rec_bm == (16'd1 << s_addr[3:0]));
            assert (ram_rec_wdata[8 * s_addr[3:0] +: 8] == s_d);
            assert (!s_addr[12] && s_addr >= s_end && s_addr >= s_start && s_addr - s_start < s_len);
        end
        // lemmas (inductive strengthening): a full write register holds the snapshot
        always @* if (!init && wr) assert (wv);
        always @* if (!init && wv) begin
            assert (wa == s_addr[11:0] && wd == s_d);
            assert (!s_addr[12] && s_addr >= s_end && s_addr >= s_start && s_addr - s_start < s_len);
        end
 `endif
 `ifdef P15
        reg [1:0] d = 2'd0;  // accepted minus written, saturating
        always @(posedge clock)
            if (init || f_spec_we) d <= 2'd0;  // a spec_locs write discards a waiting byte
            else if (acc && !wr && d != 2'd3) d <= d + 2'd1;
            else if (!acc && wr && d != 2'd0) d <= d - 2'd1;
        always @* if (!init) begin
            assert (d == {1'b0, wv});
            assert (!(push && !acc && !drop));   // a pushed byte is accepted or dropped
            assert (!(acc && drop));
            // rule 10: taken exactly if it is in the region and the register is empty or written in this cycle
            assert (acc == (push && (!wv || wr) && st_pkt_cnt[12*q +: 12] < len && !addr[12] && addr >= {st_spec_locs, 5'd0}));
        end
        // a dropped byte sets rx_overflow and raises the lane's drop counter by one (it saturates at 255; the host may clear it)
        always @(posedge clock) if (!init && !$past(init) && $past(drop)) begin
            if (!$past(host_drop_clear)) assert (st_drops[8*q +: 8] == ($past(st_drops[8*q +: 8]) == 8'd255 ? 8'd255 : $past(st_drops[8*q +: 8]) + 8'd1));
            if (!$past(host_start)) assert (st_rx_overflow);
        end
 `endif
    end
`endif
    // P35 (version 3; ENGINE.md, One-cycle byte writes, rules 1 and 6): the read enable is low in every write cycle and the
    // write enable in every read cycle; a write sets one mask bit and has its byte on all 16 places.
`ifdef P35
    always @* if (!init) begin
        assert (!(ram_rec_re && ram_rec_we));
        if (ram_rec_we) assert (ram_rec_bm != 16'd0 && (ram_rec_bm & (ram_rec_bm - 16'd1)) == 16'd0);
        if (ram_rec_we) assert (ram_rec_wdata == {16{ram_rec_wdata[7:0]}});
    end
`endif
    // P36 (version 3; version 4: F1.5, F1.10): the engine reads as the contexts of P34, P40 and P41 do. FETCH beats 0 and 1 read, beat 2 only for a location
    // with an overflow record; its second word is read in the first EVAL cycle, but not if an edge leaves the location then. Beat k is followed by
    // k + 1, beat 2 by EVAL; only a start or stop breaks that. So after at most 4 reads in a row comes a cycle without one, and a FETCH that no
    // start began comes after an EVAL cycle without a read. A compute record's operations read nothing (F2.3): to the port they are such EVAL cycles.
`ifdef P36
    // "an edge leaves" from the record's own bits (F1.1: a target is stored as 63 - location), not the RTL's f_late_leaves: a bug in that wire must fail here
    wire [5:0] t36_0 = 6'd63 - f_rec[155:150], t36_1 = 6'd63 - f_rec[255:250];
    wire leaves36 = f_fire0 ? t36_0 != st_cur_loc : f_fire1 && t36_1 != st_cur_loc;
    always @* if (!init) begin
        if (f_in_fetch) assert (f_beat <= 3'd2 && f_fetch_rd == (f_beat < 3'd2 || f_rec[55]));
        if (!f_loading) assert (!f_fetch_rd);
    end
    always @(posedge clock) if (!init && !$past(init)) begin
        if (f_late) assert (f_fetch_rd == ($past(f_in_fetch) && !leaves36));
        if (!$past(host_start) && !$past(host_stop)) begin
            if ($past(f_in_fetch) && $past(f_beat) < 3'd2) assert (f_in_fetch && f_beat == $past(f_beat) + 3'd1);
            if ($past(f_in_fetch) && $past(f_beat) == 3'd2) assert (g_is_c ? f_in_compute : (f_in_eval && f_late == f_rec[55]));
            if (!$past(f_in_fetch) && f_in_fetch) assert (($past(f_in_eval) || $past(f_in_compute)) && !$past(f_fetch_rd) && f_beat == 3'd0);
        end
    end
`endif
    // P34 (version 3; rules 7 and 8): the longest wait at the store port. The engine's read is cut to a free input that follows
    // (version 4: the pattern P36 shows of the RTL: 2 or 4 reads, the 4th only if no edge leaves in the first EVAL cycle)
    // P34_CTX contexts taking turns, each with at most P34_RST restarts (P34_CTX = 0: reads in every other cycle at most, without end). The lanes'
    // pushes and TX read requests are free, but a lane asks at most once in P34_C + 1 cycles, or (P34_TWO) also once more, 2 cycles or
    // more after that. No image check, record write or spec_locs write (Idle only); the lane configuration stands still.
    // P34_SEL: 0 lane 0, 1 lane 1, 2 and 3 all (2 by k-induction, prove.sh).
    // Every waiting request is granted at the latest in its cycle P34_L0 (lane 0), P34_L1 (lane 1), P34_LH (host).
    // P51 (version 4): what can wait at the store port, one step at a time: a lane's byte or a table request waits only if it was asked for in the
    // cycle before, or waited then and was not granted. Proved on the core as P51. PORT_ABS: the limits (P34, P40, P41) then take the waiting
    // bits as free inputs that obey exactly this, so their models need nothing of the core but the port's order.
`ifdef PORT_ABS
  `define PORT_C assume
  `define PORT_ON
`endif
`ifdef P51
  `define PORT_C assert
  `define PORT_ON
`endif
`ifdef PORT_ON
    reg [3:0] pw = 4'd0; reg [3:0] pcfg; wire [3:0] pcfg_now = {host_pkt0_en, host_pkt1_en, host_lane0_dir, host_lane1_dir};
    always @(posedge clock) pcfg <= pcfg_now;
    reg toff = 1'b1; always @(posedge clock) toff <= init || (toff && !host_tbl_en);
    always @* assume (host_tbl_en || !(f_tb_home || f_tb_addr || f_tb_load || f_tb_store || f_cmp_ask));  // P37
    // as in the limits: the lane settings stay, and only an RX lane pushes a byte, only a TX lane asks for one
    always @* assume ((init || pcfg == pcfg_now) && (!f_pkt_push0 || (host_pkt0_en && host_lane0_dir)) && (!f_pkt_push1 || (host_pkt1_en && host_lane1_dir))
                      && (!f_pkt_tx_req0 || (host_pkt0_en && !host_lane0_dir)) && (!f_pkt_tx_req1 || (host_pkt1_en && !host_lane1_dir)));
    always @(posedge clock) begin
        pw <= init ? 4'd0 : {f_tb_store || (f_tb_wv && !f_tb_wr), f_tb_home || f_tb_addr || f_tb_load || f_tb_store || f_cmp_ask || f_start_ok || (f_tb_rv && !f_tb_rd),
                             f_pkt_push1 || (f_pkt_wv1 && !f_pkt_g1), f_pkt_push0 || (f_pkt_wv0 && !f_pkt_g0)};
    end
    always @* if (!init) begin
        `PORT_C (!f_pkt_wv0 || pw[0]); `PORT_C (!f_pkt_wv1 || pw[1]); `PORT_C (!f_tb_rv || pw[2]); `PORT_C (!f_tb_wv || pw[3]);
        `PORT_C (!f_pkt_wv0 || (host_pkt0_en && host_lane0_dir)); `PORT_C (!f_pkt_wv1 || (host_pkt1_en && host_lane1_dir));
        `PORT_C (toff == 1'b0 || (!f_tb_rv && !f_tb_wv));   // a table that was never on asks for nothing
        `PORT_C (host_rec_we || !f_store_we);
        // and the order: reads of the engine, lane 0, lane 1, the table's write, its read, the host
        `PORT_C (!f_pkt_g0 || !f_fetch_rd); `PORT_C (!f_pkt_g1 || !(f_fetch_rd || f_pkt_g0));
    end
`endif
`ifdef P34
    reg [2:0] ph0, ph1; reg [1:0] bud; reg turn, was_rd;
    wire [2:0] pn = turn ? ph1 : ph0;   // 0, 1 FETCH, read; 2 last FETCH cycle, reads with overflow; 3 first EVAL; 5 the same with overflow, reads if it stays; 4, 6 later EVAL; 7 idle
    wire rs = p24_free[0] && bud[turn], go = p24_free[1], halt = p24_free[2], ov = p24_free[11];
    wire [2:0] px = rs ? 3'd0 : halt ? 3'd7 : pn < 3'd2 ? pn + 3'd1 : pn == 3'd2 ? (ov ? 3'd5 : 3'd3) : pn == 3'd7 ? 3'd7 : go ? 3'd0 : 3'd4;
    wire rd = (`P34_CTX == 0) ? p24_free[3] && !was_rd : pn < 3'd2 || (pn == 3'd2 && ov) || (pn == 3'd5 && !go);
    always @* assume (f_fetch_rd== rd);
    always @(posedge clock) begin
        was_rd <= !init && rd;
        if (init) begin ph0 <= p24_free[6:4]; ph1 <= p24_free[9:7]; turn <= p24_free[10] && `P34_CTX == 2; bud <= {2{`P34_RST == 1}}; end
        else begin
            if (turn) ph1 <= px; else ph0 <= px;
            if (rs) bud[turn] <= 1'b0;
            turn <= (`P34_CTX == 2) && !turn;
        end
    end
    // spec_locs is written once, in the first cycle after reset: with its reset value, 64, no lane byte has room and no RX write is ever asked for
    // (found with P40, 2026-12-25: until then only TX reads were checked here)
    reg boot = 1'b1; always @(posedge clock) boot <= init;
    always @* assume (!host_verify && !host_rec_we && (!host_spec_locs_we || boot) && !f_sweeping);
    always @* assume (!host_tbl_en);  // the table is off here; the limits with it are P40's
    always @* if (!init) assert (!f_tb_rv && !f_tb_wv);  // lemma for the k-induction: then it asks for nothing
    always @* if (!init && `P34_RST == 0) assert (bud == 2'd0);  // lemma
    wire [3:0] cfg = {host_pkt0_en, host_pkt1_en, host_lane0_dir, host_lane1_dir};
    reg [3:0] cfg_q; always @(posedge clock) cfg_q <= cfg;
    always @* if (!init) assume (cfg == cfg_q);
    genvar w;
    for (w = 0; w < 2; w = w + 1) begin : wt
        wire txr = w ? f_pkt_tx_req1: f_pkt_tx_req0;
        wire psh = w ? f_pkt_push1: f_pkt_push0;
        wire wv = w ? f_pkt_wv1 : f_pkt_wv0;
        wire gnt = w ? f_pkt_g1 : f_pkt_g0;
        wire en = w ? host_pkt1_en : host_pkt0_en;
        wire dir = w ? host_lane1_dir : host_lane0_dir;
        reg txw; always @(posedge clock) txw <= !init && txr && !gnt;      // a TX read still waiting
        wire ask = (en && dir) ? psh : (txr && !txw);                      // a new request
        reg [4:0] c; reg two;                                              // cycles until a new byte; one more request left
        always @* begin
            assume (!txr || (en && !dir));
            assume (!psh || (en && dir));   // a TX lane pushes no byte (lane.ml, is_rx)
            if (txw) assume (txr);
            if (ask) assume (!boot && (c == 5'd0 || (`P34_TWO && two && c < 5'd`P34_C)));
        end
        always @(posedge clock)
            if (init) begin c <= 5'd0; two <= 1'b0; end
            else if (ask) begin c <= 5'd`P34_C; two <= c == 5'd0; end
            else if (c != 5'd0) c <= c - 5'd1;
        wire up = (en && dir && wv) || txr;
        reg [5:0] n; always @(posedge clock) n <= (init || !up || gnt) ? 6'd0 : n + 6'd1;
        // lemmas for the k-induction: a waiting byte is an RX lane's; the counter to the next byte runs from the request on
`ifndef PORT_ABS
        always @* if (!init && wv) assert (en && dir);
`endif
`ifndef PORT_ABS
        always @* if (!init && up && !(txr && !txw)) assert ({2'd0, c} + {1'b0, n} >= 7'd`P34_C);
`endif
        // a wait above the limit without restarts has used one
`ifndef PORT_ABS
        always @* if (!init && up && !gnt && `P34_CTX == 2 && bud == 2'b11) assert (n < (w ? (`P34_TWO ? 6'd18 : 6'd9) : 6'd8));
`endif
        always @* if (!init && up && !gnt && (`P34_SEL == 3 || `P34_SEL == w)) assert (n < (w ? 6'd`P34_L1 : 6'd`P34_L0) - 6'd1);
    end
    reg [6:0] nh; always @(posedge clock) nh <= (init || !f_pkt_host_v || f_pkt_gh) ? 7'd0 : nh + 7'd1;
    always @* if (!init && f_pkt_host_v && !f_pkt_gh && `P34_SEL >= 2) assert (nh < 7'd`P34_LH - 7'd1);
`endif
    // P37 (version 3; ENGINE.md, Data table, rules 7 to 16): what an edge asks of the table, read from the winning edge's fields; the
    // pointer; the byte a load takes: tbl_q when the read ahead has arrived, else 0xFF with tbl_late; with the table off nothing happens.
`ifdef P37
    wire t_edge = f_act_en && !f_entry_now && host_tbl_en;
    wire t_none = t_edge && f_w_rx_op == 2'd0 && !f_a_tx_en;
    wire t_ld = f_a_tx_op == 2'd1 || f_a_tx_op == 2'd2;
    wire w_home = t_none && f_w_rx_pin[1:0] == 2'd1, w_addr = t_none && f_w_rx_pin[1:0] == 2'd2, w_load = t_none && f_w_rx_pin[1:0] == 2'd3 && t_ld;
    wire w_store = t_edge && f_w_rx_op == 2'd3 && f_w_rx_pin[2];
    // F2.9: an operation of a compute record moves the pointer like addr; the byte is asked for once, after the record's last operation
    wire g_crun = f_in_compute && !f_start_ok && host_tbl_en;
    wire w_cptr = g_crun && f_cmp_op[2:0] != 3'd2 && f_cmp_op[6:4] == 3'd6;
    wire w_ctbl = g_crun && ((f_cmp_op[9:7] == 3'd5 && f_cmp_op[2:0] != 3'd6) || (f_cmp_op[12:10] == 3'd5 && !f_cmp_op[13] && f_cmp_op[2:0] != 3'd7));
    reg moved = 1'b0; always @(posedge clock) moved <= !init && !f_start_ok && (w_cptr || moved) && !g_cbr;
    reg still_q = 1'b0, en_w; wire still = still_q && en_w == host_tbl_en; always @(posedge clock) begin en_w <= host_tbl_en; still_q <= !init && (f_start_ok || still); end  // on or off since the last start
    reg cp_q = 1'b0, ca_q = 1'b0, ct_q = 1'b0;
    reg [10:0] pq; reg pv = 1'b0, lv = 1'b0, lb = 1'b0, off = 1'b0; reg [7:0] lq;
    integer t7;
    always @(posedge clock) begin
        pv <= !init; off <= !host_tbl_en;
        pq <= f_start_ok || w_home ? 11'd0 : w_addr ? {f_tb_ptr[2:0], f_rx_sr} : w_load || w_store ? f_tb_ptr + 11'd1 : w_cptr ? {f_tb_ptr[2:0], f_cmp_res} : f_tb_ptr;
        lv <= !init && w_load && !f_start_ok; lb <= !f_tb_ok;
        for (t7 = 0; t7 < 8; t7 = t7 + 1) lq[t7] <= !f_tb_ok || f_tb_q[f_a_tx_op == 2'd2 ? 7 - t7 : t7];
    end
    always @* if (!init) begin
        assert (f_cmp_ptr == w_cptr && f_cmp_tbl == w_ctbl && f_cmp_ask == (g_cbr && (w_cptr || moved)));
        if (still && moved) assert (host_tbl_en);
        if (still && f_cmp_ask) assert (host_tbl_en);   // the setting changes only while no context runs (S7): then a table that is off is never asked (P34 uses it)
        if (f_in_compute && f_cmp_op[9:7] == 3'd5 && !f_tb_ok) assert (f_cmp_a == 8'hFF);
        if (f_in_compute && f_cmp_op[9:7] == 3'd5 && f_tb_ok) assert (f_cmp_a == f_tb_q);
        assert (f_tb_home == w_home && f_tb_addr == w_addr && f_tb_load == w_load && f_tb_store == w_store);
        assert (f_tb_addr_now == t_now);
    end
    always @* if (!init && pv) begin
        assert (f_tb_ptr == pq);
        if (lv) assert (f_tx_sr == lq);
        if (lv && lb) assert (st_tbl_late);
    end
    // every operation and every start drops the byte held and asks again; only a start with the table on asks at all
    reg op_q = 1'b0, st_q = 1'b0, en_q = 1'b0, end_q = 1'b0;  // last cycle: an operation, a start, the table on, a stop
    always @(posedge clock) begin
        op_q <= !init && (w_home || w_addr || w_load || w_store); cp_q <= !init && w_cptr; ca_q <= !init && g_cbr && (w_cptr || moved); ct_q <= !init && w_ctbl && !f_tb_ok; st_q <= !init && f_start_ok; en_q <= host_tbl_en; end_q <= host_stop;
    end
    always @* if (!init && pv) begin
        if (op_q || st_q || cp_q) assert (!f_tb_ok && !f_tb_infl);
        if (f_in_compute && moved) assert (!f_tb_ok && !f_tb_infl && !f_tb_rv);   // no read before the last operation
        if (ca_q && !end_q) assert (f_tb_rv);
        if (f_in_compute || f_in_fetch) assert (f_tb_moved == moved);  // lemma
        if (ct_q && !st_q) assert (st_tbl_late);
        if (st_q) assert (f_tb_rv == en_q && !st_tbl_late && st_tbl_drops == 4'd0);
        if (op_q && !st_q && !end_q) assert (f_tb_rv);
        if (!st_running) assert (!f_tb_rv && !f_tb_infl);  // rule 6: Idle has no table read
    end
`endif
    // P38 (rules 2, 4, 12, 18, 20, 21): a store is taken exactly if the table is not read only, its address is at or above the spec region's end, and no
    // write waits (or the waiting one is written now). A taken byte is written once, at its own address, which is the address of rule 2 in the
    // cycle of the store; nothing else is written for the table, so never below the spec region. Any other store with tbl_ro = 0
    // changes no byte, is counted once and sets tbl_late.
`ifdef P38
    reg d8 = 1'b0; reg [11:0] s8_a; reg [7:0] s8_d;
    wire room = {1'b0, t_now} >= {st_spec_locs, 5'd0};
    wire take = f_tb_store && !host_tbl_ro && room && (!d8 || f_tb_wr);
    wire lose = f_tb_store && !host_tbl_ro && !take;
    always @(posedge clock) begin
        if (init || f_spec_we) d8 <= 1'b0;  // a spec_locs write (Idle only) discards a waiting byte
        else if (take) d8 <= 1'b1;
        else if (f_tb_wr) d8 <= 1'b0;
        if (take) begin s8_a <= t_now; s8_d <= f_rx_sr; end
    end
    always @* if (!init) begin
        assert (f_tb_acc == take && f_tb_lost == lose && f_tb_wv == d8);
        if (f_tb_wr) begin
            assert (d8 && ram_rec_we && ram_rec_addr == s8_a[11:4] && ram_rec_bm == (16'd1 << s8_a[3:0]) && ram_rec_wdata[8 * s8_a[3:0] +: 8] == s8_d);
            assert ({1'b0, s8_a} >= {st_spec_locs, 5'd0});
        end
        // rules 20 and 21: the table is granted only when neither the engine nor a lane asks (so P34's limits for the lanes hold with it too), the host
        // only when the table does not ask either
        if (f_tb_wr || f_tb_rd) assert (!f_fetch_rd && !(f_pkt_wv0 && host_pkt0_en && host_lane0_dir) && !(f_pkt_wv1 && host_pkt1_en && host_lane1_dir) && !f_pkt_tx_req0 && !f_pkt_tx_req1);
        if (f_pkt_gh) assert (!f_tb_wv && !f_tb_rv);
        // a store port write belongs to the table, a lane, the host or the loader
        if (ram_rec_we && !f_pkt_wr0 && !f_pkt_wr1 && !f_pkt_gh && !f_store_we) assert (f_tb_wr);
        if (d8) assert (f_tb_wa == s8_a && f_tb_w == s8_d && {1'b0, s8_a} >= {st_spec_locs, 5'd0});  // lemma
    end
    reg v8 = 1'b0, l8 = 1'b0, s8 = 1'b0, e8 = 1'b0, late8 = 1'b0; reg [3:0] n8;
    always @(posedge clock) begin
        v8 <= !init; l8 <= lose; s8 <= f_start_ok; e8 <= (f_tb_load || f_cmp_tbl) && !f_tb_ok; late8 <= st_tbl_late; n8 <= st_tbl_drops;
    end
    always @* if (!init && v8) begin
        assert (st_tbl_drops == (s8 ? 4'd0 : l8 && n8 != 4'd15 ? n8 + 4'd1 : n8));
        assert (st_tbl_late == (!s8 && (l8 || e8 || late8)));
    end
`endif
    // P39 (rule 19, and rules 16 and 17): one byte of the store, at any address A, is modelled. gl is its value in the order in which the writes were
    // made: a store of the spec counts from its own cycle, any other write from the cycle it reaches the SRAM; a store that still waits is
    // written after those. A load with a byte (tbl_ok) at address A gives gl, unless some other writer changed the byte after the read ahead was granted
    // (stale, until the next table operation or start). So after an accepted store to A every later load from A gives that byte until A is written again.
`ifdef P39
    reg [11:0] A; reg [7:0] m, gl; reg mine = 1'b0, stale = 1'b0, rdA = 1'b0; reg [7:0] mq;
    wire at_a = ram_rec_addr == A[11:4];
    wire [7:0] wbyte = ram_rec_wdata[8 * A[3:0] +: 8];
    wire wrA = ram_rec_we && at_a && ram_rec_bm[A[3:0]];
    wire other = wrA && !f_tb_wr;
    wire t_op = f_tb_home || f_tb_addr || f_tb_load || f_tb_store;
    wire put = f_tb_acc && t_now == A;
    always @(posedge clock) begin
        if (init) begin A <= p24_free[11:0]; m <= host_rec_wdata; gl <= host_rec_wdata; end  // free values; both the same
        else begin
            if (wrA) m <= wbyte;
            if (put) gl <= f_rx_sr;
            else if (other && !mine) gl <= wbyte;
            else if (f_spec_we && mine) gl <= wrA ? wbyte : m;  // the waiting store is discarded (Idle only)
        end
        mine <= !init && !f_spec_we && (put || (mine && !f_tb_wr));
        stale <= !init && !t_op && !f_cmp_ask && !f_start_ok && (stale || (other && !f_tb_rv));
        rdA <= !init && ram_rec_re && !ram_rec_we && at_a; mq <= m;
    end
    always @* if (!init && rdA) assume (ram_rec_rdata[8 * A[3:0] +: 8] == mq);
    // the settings stand still while the engine runs: the host port refuses to change them (S7)
    reg [13:0] set_q; reg run_q = 1'b0;
    wire [13:0] set = {host_tbl_en, host_tbl_ro, host_tbl_size, host_tbl_base};
    always @(posedge clock) begin set_q <= set; run_q <= !init && (st_running || f_start_ok); end
    always @* if (!init && run_q) assume (set == set_q);
    reg ld = 1'b0, lr; reg [7:0] lw;
    integer t9;
    always @(posedge clock) begin
        ld <= !init && f_tb_load && f_tb_ok && t_now == A && !stale && !f_start_ok; lr <= f_a_tx_op == 2'd2;
        for (t9 = 0; t9 < 8; t9 = t9 + 1) lw[t9] <= gl[f_a_tx_op == 2'd2 ? 7 - t9 : t9];
    end
    always @* if (!init && ld) assert (f_tx_sr == lw);
    // lemmas
    always @* if (!init) begin
        assert (f_tb_addr_now == t_now);
        assert (mine == (f_tb_wv && f_tb_wa == A));
        assert (gl == (mine ? f_tb_w : m));
        if (st_running && f_tb_infl) assert (!f_tb_rv && !mine);
        if (st_running && f_tb_infl && t_now == A) assert (rdA && (stale || mq == gl));
        if (st_running && f_tb_ok && t_now == A && !stale) assert (f_tb_q == gl && !f_tb_rv);
        if (st_running && f_tb_ok) assert (!f_tb_rv && !mine);
        if (st_running && f_tb_moved) assert (f_in_compute && !f_tb_ok && !f_tb_infl && !f_tb_rv);  // moved by an operation, not asked for yet
        if (!st_running && !f_start_ok) assert (!f_tb_load);
        if (f_tb_load) assert (st_running);
    end
`endif
    // P40 (rules 20 to 23): P34 with the table on: the longest wait of its read, of a store's write, of the read after a store and of the host, one
    // context, P40_N lanes in packet mode. The table's operations are cut to free inputs, in EVAL cycles only, at least P40_D cycles
    // after home, addr or load and P40_DS after a store or a start (rule 23). P40_RST = 1: one start may come at any time, also between.
`ifdef P40
    reg [2:0] pn; reg bud; reg ran;
    wire rs = p24_free[0] && bud, go = p24_free[1], ov = p24_free[11];  // the states of P34
    always @* assume (f_fetch_rd == (pn < 3'd2 || (pn == 3'd2 && ov) || (pn == 3'd5 && !go)) && f_start_ok == (rs && !init));
    always @(posedge clock)
        if (init) begin pn <= p24_free[6:4]; bud <= `P40_RST; end
        else begin pn <= rs ? 3'd0 : pn < 3'd2 ? pn + 3'd1 : pn == 3'd2 ? (ov ? 3'd5 : 3'd3) : pn == 3'd7 ? 3'd7 : go ? 3'd0 : 3'd4; if (rs) bud <= 1'b0; end
    // spec_locs is written once, in the first cycle after reset (with its reset value, 64, every store is refused)
    reg boot = 1'b1; always @(posedge clock) boot <= init;
    always @* assume (!host_verify && !host_rec_we && (!host_spec_locs_we || boot) && !f_sweeping && host_tbl_en);
    wire t_op = f_tb_home || f_tb_addr || f_tb_load || f_tb_store || f_cmp_ask;
    always @* assume (!(t_op && (boot || rs)) && (!t_op || (pn >= 3'd3 && pn != 3'd7)) && f_tb_home + f_tb_addr + f_tb_load + f_tb_store + f_cmp_ask <= 3'd1);
    // a compute record (F2.9): pointer writes, at the operations' distance from what came before; then nothing but its own request for the byte, which
    // counts as the operation. An operation that uses the byte keeps the distance too. Its cycles read nothing, like an EVAL cycle (P36)
    reg cm = 1'b0; always @(posedge clock) cm <= !init && !rs && (f_cmp_ptr || cm) && !f_cmp_ask;
    always @* assume ((!f_cmp_ask || f_cmp_ptr || cm) && (!cm || !(f_tb_home || f_tb_addr || f_tb_load || f_tb_store || f_cmp_tbl))
                      && (!(f_cmp_ptr || f_cmp_tbl) || (!boot && !rs && pn >= 3'd3 && pn != 3'd7 && !(f_tb_home || f_tb_addr || f_tb_load || f_tb_store))));
    // Idle after a stop or a halting violation: no operation until a start
    reg idle = 1'b0;
    always @(posedge clock) idle <= !init && !rs &&
`ifdef PORT_ABS
            1'b0 && (idle ||
`else
            (idle ||
`endif
            host_stop || (f_in_eval && fires == 4'd0 && f_viol_now && f_policy != 2'd1 && f_policy != 2'd2));
    always @* if (idle) assume (!t_op && !f_cmp_ptr && !f_cmp_tbl);
    reg [5:0] gap; reg after_st = 1'b0, from_rs = 1'b0;  // cycles until the next operation is allowed; the last one was a store
    always @* if (gap != 6'd0) assume (!t_op && !f_cmp_ptr && !f_cmp_tbl);
    always @(posedge clock) begin
        gap <= init ? 6'd0 : rs ? 6'd`P40_DR - 6'd1 : f_tb_store ? 6'd`P40_DS - 6'd1 : t_op ? 6'd`P40_D - 6'd1 : gap == 6'd0 ? 6'd0 : gap - 6'd1;
        if (init) from_rs <= 1'b0; else if (t_op || rs) from_rs <= rs;
        if (init) after_st <= 1'b0; else if (t_op || rs) after_st <= f_tb_store || (rs && f_tb_wv && !f_tb_wr);
    end
    wire [3:0] cfg = {host_pkt0_en, host_pkt1_en, host_lane0_dir, host_lane1_dir};
    reg [3:0] cfg_q; always @(posedge clock) cfg_q <= cfg;
    always @* if (!init) assume (cfg == cfg_q);
    always @* assume (host_pkt0_en + host_pkt1_en <= 2'd`P40_N);
    genvar w;
    for (w = 0; w < 2; w = w + 1) begin : wt
        wire txr = w ? f_pkt_tx_req1: f_pkt_tx_req0;
        wire psh = w ? f_pkt_push1: f_pkt_push0;
        wire wv = w ? f_pkt_wv1 : f_pkt_wv0;
        wire gnt = w ? f_pkt_g1 : f_pkt_g0;
        wire en = w ? host_pkt1_en : host_pkt0_en;
        wire dir = w ? host_lane1_dir : host_lane0_dir;
        reg txw; always @(posedge clock) txw <= !init && txr && !gnt;
        wire ask = (en && dir) ? psh : (txr && !txw);
        reg [4:0] c; reg two;
        always @* begin
            assume (!txr || (en && !dir));
            assume (!psh || (en && dir));
            if (txw) assume (txr);
            if (ask) assume (!boot && (c == 5'd0 || (`P40_TWO && two && c < 5'd`P40_C)));
        end
        always @(posedge clock)
            if (init) begin c <= 5'd0; two <= 1'b0; end
            else if (ask) begin c <= 5'd`P40_C; two <= c == 5'd0; end
            else if (c != 5'd0) c <= c - 5'd1;
        wire up = (en && dir && wv) || txr;
        // lemmas for the k-induction, as in P34: a waiting byte is an RX lane's; the counter to the next byte runs from the request on; the
        // lanes' own limits (P34e0, P34e1 without, P34i0, P34i1 with second requests: the table does not change them)
        reg [5:0] n; always @(posedge clock) n <= (init || !up || gnt) ? 6'd0 : n + 6'd1;
`ifndef PORT_ABS
        always @* if (!init && wv) assert (en && dir);
`endif
`ifndef PORT_ABS
        always @* if (!init && up && !(txr && !txw)) assert ({2'd0, c} + {1'b0, n} >= 7'd`P40_C);
`endif
`ifndef PORT_ABS
        always @* if (!init && up && !gnt) assert (n < (w ? 6'd`P40_L1 : 6'd`P40_L0) - 6'd1);
`endif
    end
    reg nl = 1'b1; always @(posedge clock) if (init) nl <= 1'b1; else if (t_op || rs) nl <= 1'b0;  // the first operation of all has no history
    // n: cycles the request has waited before this one
    reg [6:0] nr, nw, nh;
    always @(posedge clock) begin
        nr <= init || !f_tb_rv || f_tb_rd || t_op || rs ? 7'd0 : nr + 7'd1;
        nw <= init || !f_tb_wv || f_tb_wr ? 7'd0 : nw + 7'd1;
        nh <= init || !f_pkt_host_v || f_pkt_gh ? 7'd0 : nh + 7'd1;
    end
    always @* if (!init) begin
        if (`P40_SEL == 0 && f_tb_rv && !f_tb_rd && !after_st && !from_rs) assert (nr < 7'd`P40_LR - 7'd1);
        if (`P40_SEL == 1 && f_tb_wv && !f_tb_wr) assert (nw < 7'd`P40_LW - 7'd1);
        if (`P40_SEL == 2 && f_tb_rv && !f_tb_rd && (after_st || from_rs)) assert (nr < (from_rs ? 7'd`P40_LX : 7'd`P40_LS) - 7'd1);
        if (`P40_SEL == 3 && f_pkt_host_v && !f_pkt_gh) assert (nh < 7'd`P40_LH - 7'd1);
        if (`P40_SEL == 4) assert (!f_tb_lost || !(({1'b0, t_now} >= {st_spec_locs, 5'd0})));  // rule 23: no store finds another waiting
        if (`P40_SEL == 5 && (f_tb_load || f_cmp_tbl)) assert (f_tb_ok || nl);                                    // and no load comes too early
    end
    always @* if (!init && !`P40_RST) assert (!bud);  // lemma
`ifdef P40_KIND
    // lemmas for the k-induction: a request that waits is younger than the last operation, and all limits at once
    always @* if (!init) begin
        if (f_tb_wv) assert (after_st && {1'b0, gap} + nw >= 7'd`P40_DS - 7'd1);
        if (f_tb_rv) assert ({1'b0, gap} + nr >= 7'd`P40_D - 7'd1);
        if (f_tb_wv && !f_tb_wr) assert (nw < 7'd`P40_LW - 7'd1);
        if (f_tb_rv && !f_tb_rd) assert (nr < (from_rs ? 7'd`P40_LX : after_st ? 7'd`P40_LS : 7'd`P40_LR) - 7'd1);
        if (f_tb_ok || f_tb_infl) assert (!f_tb_rv);
        if (cm) assert (!f_tb_ok && !f_tb_infl && !f_tb_rv);  // F2.9: an operation has moved the pointer and the byte is not asked for yet
        if (!nl && !idle && !cm && !f_tb_ok && !f_tb_infl) assert (f_tb_rv);
    end
`endif
`endif
    // P25 (F-12, 2026-12-18; ENGINE.md, Coverage): coverage accounting. A fire with cover_en
    // starts an update; one in the next cycle (S1 busy) with the same edge is merged into it, with a
    // different edge it is dropped: cov_overrun is set and drop counter 4 (drops[39:32]) counts it,
    // saturating at 255. Stated at the SRAM port, cov_overrun and the drop counter, with a shadow
    // of the two stages written here from ENGINE.md:
    //   A25a: every update writes its edge's word two cycles after the fire, its count the old
    //         count + 1 (+ 2 when merged), saturating at 255; the engine writes no other word
    //   A25b: a drop sets cov_overrun (unless an accepted start in the same cycle clears it, as every
    //         start clears the overflow flags) and counts once in drop counter 4
    //   A25c: drop counter 4 changes only by a drop or a host clear; cov_overrun rises only on a drop
    //   A25d: an accepted host start (valid image, locations inside spec_locs) clears cov_overrun; drop_clear clears drop counter 4 (also against a drop
    //         in the same cycle); neither clears the other
    // Two fires in consecutive cycles are in the same location (a fire that leaves goes to FETCH),
    // so the edge number decides merge or drop; PDR checks this through A25a's address.
`ifdef P25
    // V1: no coverage in a traced run, nor in the cycle of the start that turns trace on; a change lost
    // to a full trace counts as a drop
    wire sok = g_ok;
    wire [1:0] cw = f_in_compute ? {1'b0, !g_true} : f_winner;  // F2.11: a compute record counts its branch, 0 true, 1 false
    wire cfire = (f_fire0 | f_fire1 | f_fire2 | f_fire3 | g_cbr) & host_cover_en & !f_tr_on & !(sok & host_trace_en);
    reg [7:0] p25_uio = 8'd0;  // the trace sees uio, not the logical pins (F3.2)
    always @(posedge clock) p25_uio <= init ? 8'd0 : f_pins_c;
    wire tlost = f_tr_on && st_running && !f_tr_first && ((f_pins_c ^ p25_uio) & host_trace_mask) != 8'd0 && st_trace_full && !host_trace_wrap;
    reg q1v = 1'b0, q2v = 1'b0, q2two = 1'b0; reg [1:0] q1w = 2'd0, q2w = 2'd0; reg [7:0] q1a = 8'd0, q2a = 8'd0;
    reg d_was = 1'b0, clr_was = 1'b0, st_was = 1'b0;
    wire drop = (cfire & q1v & (cw != q1w)) | tlost;
    always @(posedge clock) begin
        q1v <= cfire & !q1v; q1w <= cw;
        // F1.7: edges 0 and 1 count at the main record, 2 and 3 at the overflow record
        q1a <= {{1'b0, st_cur_loc} + (cw[1] ? st_main_locs : 7'd0), cw[0]}; q2a <= q1a;
        q2v <= q1v; q2w <= q1w; q2two <= cfire & q1v & (cw == q1w);
        d_was <= !init && drop; clr_was <= host_drop_clear; st_was <= sok;
    end
    wire [8:0] want = {1'b0, ram_cov_rdata[31:24]} + (q2two ? 9'd2 : 9'd1);
    always @* if (!init) begin
        if (q2v) begin
            assert (ram_cov_we && ram_cov_addr == q2a);                               // A25a
            assert (ram_cov_wdata[31:24] == (want[8] ? 8'hFF : want[7:0]));           // A25a
        end
        assert (!(f_tw_v && q2v));                  // V1: the two never want the port together
        if (ram_cov_we && !q2v && !f_tw_v) assert (f_host_cov_we);                                 // A25a
    end
    always @(posedge clock) if (!init && !$past(init)) begin
        if (d_was && !st_was) assert (st_cov_overrun);                                             // A25b
        if (!clr_was) begin
            if (d_was) assert (st_drops[39:32] == ($past(st_drops[39:32]) == 8'hFF ? 8'hFF : $past(st_drops[39:32]) + 8'd1));
            else assert (st_drops[39:32] == $past(st_drops[39:32]));                    // A25c
        end
        if (st_cov_overrun && !$past(st_cov_overrun)) assert (d_was);                   // A25c
        if (st_was) assert (!st_cov_overrun);                                           // A25d
        if (clr_was) assert (st_drops[39:32] == 8'd0);                                  // A25d
        if (!st_was && !d_was) assert (st_cov_overrun == $past(st_cov_overrun));         // A25d
    end
`endif
    // P33 (V3; ENGINE.md, Byte compares): flags 7, 15 and 13 at the guards' flag mux: with match8 the masked
    // compares of rx_sr with match_addr, match_b and the inverse of the last pushed byte; without it the 7-bit
    // address compare and lane 1's error and crc_ok. The pushed byte is the one P19 checks, a cycle later (f_eng_d),
    // whatever the RX FIFO does with it; an accepted start clears it
`ifdef P33
    reg [7:0] p33_g = 8'd0; reg p33_st = 1'b0;
    wire [7:0] p33_prev = p33_st ? 8'd0 : f_eng_push ? f_eng_d : p33_g;
    always @(posedge clock) begin
        p33_g <= init ? 8'd0 : p33_prev;
        p33_st <= init || g_ok;
    end
    function p33_eq(input [7:0] v); p33_eq = (f_rx_sr | ~host_match_mask) == (v | ~host_match_mask); endfunction
    always @* if (!init) begin
        assert (f_prev_rx == p33_prev);
        assert (f_match_a == (host_match8 ? p33_eq(host_match_addr) : f_rx_sr[7:1] == host_match_addr[6:0]));
        assert (f_flag15 == (host_match8 ? p33_eq(host_match_b) : st_lane_status[12]));
        assert (f_flag13 == (host_match8 ? p33_eq(~p33_prev) : st_lane_status[14]));
    end
`endif
    // P27 (2026-12-18; ENGINE.md, Tripwires): the tripwires never set: the Check role drives no
    // pin, an open-drain pin is never driven high, the phase and beat stay legal, and the FIFO
    // counts stay in range, for every spec, bus and host. On silicon a set flag is a fault.
`ifdef P27
    always @* if (!init) assert (f_trip_now == 4'd0 && st_trip == 4'd0);
`endif
    // P28 (2026-12-18; ENGINE.md, Prescaler, pre_entry): when FETCH starts to count at a /N
    // record's rate, a clock the entering edge (or the start) reset holds 0, or 1 if that cycle
    // ticked, and so does the tick age of every change latched by then.
`ifdef P28
    reg pf_q = 1'b0; reg [2:0] er_q; reg [7:0] ch_q;
    always @(posedge clock) begin
        pf_q <= !init && f_pre_fix && !(f_act_en && f_a_rst != 3'd0) && !host_start && !host_stop;
        er_q <= f_ent_rst; ch_q <= f_chg_now | f_changed;
    end
    integer t8;
    always @* if (!init && pf_q) begin
        if (er_q[0]) assert (f_clk0 <= 16'd1);
        for (t8 = 0; t8 < 8; t8 = t8 + 1) if (ch_q[t8] && f_changed[t8]) assert (tage[t8] <= 4'd1);
    end
`endif
    // P29 (2026-12-18; ENGINE.md, TX underrun): the flag rises only on an engine load from an
    // empty TX FIFO or a lane's load without a byte, and only err_clear clears it.
`ifdef P29
    reg u_was = 1'b0, e_was = 1'b0, ec_was = 1'b0;
    always @(posedge clock) begin
        u_was <= !init && f_act_en && (f_a_tx_op == 2'd1 || f_a_tx_op == 2'd2) && f_tx_empty && !f_tb_load;
        e_was <= st_tx_underrun; ec_was <= host_err_clear;
    end
    always @* if (!init) begin
        if (ec_was) assert (!st_tx_underrun);
        else if (u_was || e_was) assert (st_tx_underrun);
    end
`endif
    // P30 (V1, 2026-12-22; ENGINE.md, Trace): the reference counts running cycles (g_t), the cycle of the
    // last entry (g_last) and, separately, the changes and markers. A marker or change is found from
    // cycle numbers, where the design has a gap counter.
    //   A30a: a trace write puts {cycles since the last entry, the levels of the deciding cycle} at entry
    //         number mod 256, one cycle after it was due, and there is no other trace write
    //   A30b: until the store is full, entries = 1 + changes + markers
    //   A30c: the deltas written plus the open gap = the running cycles since the first entry (no loss)
    //   A30d: trace_ptr, full and wrapped are the entry count
    //   A30e: in a traced run drop counter 4 counts each change lost to a full store, nothing else (not a
    //         marker), and such a loss sets cov_overrun
`ifdef P30
    reg g_on = 1'b0, g_any = 1'b0, g_lossy = 1'b0, w_v = 1'b0, w_old = 1'b0;
    reg [31:0] g_t = 32'd0, g_last = 32'd0, g_sum = 32'd0;
    reg [8:0] g_n = 9'd0, n_base = 9'd0, n_chg = 9'd0, n_mark = 9'd0;  // g_n stops at 257
    reg [7:0] g_ptr = 8'd0, w_addr = 8'd0, w_pins = 8'd0, p_prev = 8'd0; reg [23:0] w_delta = 24'd0;
    wire live = g_on && st_running;
    wire [31:0] since = g_t - g_last;
    wire g_base = live && !g_any;
    wire g_chg = live && g_any && ((f_pins_c ^ p_prev) & host_trace_mask) != 8'd0;  // uio, not the logical pins (F3.2)
    wire g_mark = live && g_any && !g_chg && since == 32'h00FFFFFF;
    wire g_due = g_base || g_chg || g_mark;
    reg l_on = 1'b0, l_loss = 1'b0, l_clr = 1'b0; reg [7:0] l_d = 8'd0;
    always @(posedge clock) begin
        l_on <= !init && g_on; l_loss <= !init && g_chg && g_n >= 9'd256 && !host_trace_wrap;
        l_clr <= host_drop_clear; l_d <= st_drops[39:32];
    end
    wire g_wr = g_due && (g_n < 9'd256 || host_trace_wrap);
    always @(posedge clock) begin
        p_prev <= init ? 8'd0 : f_pins_c;
        w_v <= !init && g_wr; w_old <= g_ok; w_addr <= g_ptr; w_pins <= f_pins_c;
        w_delta <= g_base ? 24'd0 : since[23:0];
        if (init || g_ok) begin
            g_on <= !init && host_trace_en; g_any <= 1'b0; g_lossy <= 1'b0; g_t <= 32'd0; g_last <= 32'd0; g_sum <= 32'd0;
            g_n <= 9'd0; g_ptr <= 8'd0; n_base <= 9'd0; n_chg <= 9'd0; n_mark <= 9'd0;
        end else begin
            if (w_v && !w_old) g_sum <= g_sum + {8'd0, ram_cov_wdata[31:8]};
            if (live) begin g_t <= g_t + 32'd1; g_any <= 1'b1; end
            if (g_due) g_last <= g_t;
            if (g_due && !g_wr) g_lossy <= 1'b1;
            if (g_wr) begin g_ptr <= g_ptr + 8'd1; if (g_n != 9'd257) g_n <= g_n + 9'd1; end
            if (g_due && g_n < 9'd256) begin
                n_base <= n_base + g_base; n_chg <= n_chg + g_chg; n_mark <= n_mark + g_mark;
            end
        end
    end
    always @* if (!init) begin
        assert (f_tw_v == w_v);                                                          // A30a
        if (w_v) assert (ram_cov_we && ram_cov_addr == w_addr && ram_cov_wdata == {w_delta, w_pins});
        if (g_n <= 9'd256) assert (g_n == n_base + n_chg + n_mark && n_base == (g_n != 9'd0));  // A30b
        if (g_on && g_any && !g_lossy)
            assert (g_sum + (w_v && !w_old ? {8'd0, ram_cov_wdata[31:8]} : 32'd0) + {8'd0, f_tr_gap} == g_t);  // A30c
        assert (st_trace_ptr == g_ptr && st_trace_full == (g_n >= 9'd256) && st_trace_wrapped == (g_n == 9'd257));  // A30d
        if (l_on && !l_clr) assert (st_drops[39:32] == (l_loss && l_d != 8'hFF ? l_d + 8'd1 : l_d));  // A30e
        if (l_loss && !w_old) assert (st_cov_overrun);
        // lemmas
        assert (f_tr_on == g_on);
        if (g_on) assert (f_tr_first == !g_any);
        if (g_on && g_any) assert ({8'd0, f_tr_gap} == since && f_tr_gap != 24'd0 && g_n != 9'd0);
        if (!g_any) assert (g_n == 9'd0 && g_t == 32'd0);
        if (g_n <= 9'd256) assert (g_ptr == g_n[7:0]);
        assert (g_n <= 9'd257);
        if (g_lossy) assert (g_n >= 9'd256);
    end
`endif
    // P57 (F3.5, F3.6): uo[4 + k] changes only through the turns of the context its code names, while the settings stand still and the pin follows the
    // engine (a lane's changes are its owner's); with one context a code that names B shows 1, and an output that is off shows nothing
`ifdef P57
    reg [15:0] sel_q; reg [31:0] src_q; reg slot_q;
    always @(posedge clock) begin sel_q <= host_out_sel; src_q <= {host_pin_src_hi, host_pin_src}; slot_q <= f_slot; end
    always @* if (!init) assume (host_out_sel == sel_q && {host_pin_src_hi, host_pin_src} == src_q);
    genvar k57;
    generate for (k57 = 0; k57 < 4; k57 = k57 + 1) begin : o57
        wire [3:0] code = host_out_sel[4*k57 +: 4]; wire [1:0] p = code[1:0];
        wire engine = !host_pin_src_hi[p] && host_pin_src[3*p +: 3] == 3'd0;
        always @* if (!init) begin
            assert (uo_on[k57] == code[3]);
            if (!code[3]) assert (!uo_val[k57]);
            if (code[3] && code[2] && !host_dual) assert (uo_val[k57]);
        end
        always @(posedge clock) if (!init && !$past(init) && engine && host_dual && code[3] && uo_val[k57] != $past(uo_val[k57])) assert (code[2] == slot_q);
    end endgenerate
`endif
    // P58 (F3.7): a wire changes only in its owner's turn, or to 0 after a clock in which both contexts were Idle; after such a clock all are 0
`ifdef P58
    reg [2:0] w58, wown58; reg idle58, slot58;
    always @(posedge clock) begin w58 <= f_wires; wown58 <= host_wire_own; idle58 <= f_chip_idle; slot58 <= f_slot; end
    always @* if (!init) assume (host_wire_own == wown58);
    reg v58 = 1'b0; always @(posedge clock) v58 <= !init;
    always @* if (!init && v58) begin
        if (idle58) assert (f_wires == 3'd0);
        else if (host_dual) assert (((f_wires ^ w58) & (host_wire_own ^ {3{slot58}})) == 3'd0);
    end
    always @* if (!init) assert (f_chip_idle == !st_busy);
`endif
    // P43 (two contexts, rule 6): what a pin shows changes only through the turns of the context that owns it
`ifdef P43
    reg [7:0] own_q; reg slot_q; always @(posedge clock) begin own_q <= host_own; slot_q <= f_slot; end
    always @* if (!init) assume (host_own == own_q);
    always @(posedge clock) if (!init && !$past(init)) begin
        assert ((((f_poe ^ $past(f_poe)) | (f_pout ^ $past(f_pout))) & (host_own ^ {8{slot_q}})) == 8'd0);
        assert (f_slot == !slot_q);  // rule 2: the turns always alternate
    end
`endif
    // P44 (rule 5): a context in Check never enables a pin of its own, whatever the other one does. P44a: A in Check, P44b: B
`ifdef P44
    reg [7:0] own_q; always @(posedge clock) own_q <= host_own;
    always @* if (!init) assume (host_own == own_q);
    always @* assume ((`P44 ? host_role_b : host_role) == 2'd1);
    always @* if (!init) assert ((pins_oe & (host_own ^ {8{!`P44}})) == 8'd0);
`endif
    // P45 (rules 12, 14, 15): after a stop has reached both turns nothing runs; a halt or a stop of one context alone does not move the other
`ifdef P45
    reg [1:0] since = 2'd0;  // clocks since the last stop, with no start
    always @(posedge clock) since <= init || !host_stop && since == 2'd0 ? 2'd0 : host_start ? 2'd0 : host_stop ? 2'd1 : since == 2'd3 ? 2'd3 : since + 2'd1;
    // the host's commands are single bytes on SPI at clk / 8 or slower, 64 clocks apart or more; here: no stop in the 3 clocks after a start
    // (a stop 2 clocks after a start would meet B's own start and lose)
    reg [2:0] started; always @(posedge clock) started <= init ? 3'd0 : {started[1:0], host_start};
    always @* if (started != 3'd0) assume (!host_stop);
    always @* if (!init && since == 2'd3 && !host_start) assert (!st_busy && !st_running && !st_running_b);
    always @* if (!init) assert (st_busy == (st_running || st_running_b));
`endif
    // P46 to P49 (rule 21, 22): the coverage waiting register. Edges and addresses are free (cut): at most one a clock
`ifdef COVW
    reg [7:0] k0; always @(posedge clock) if (init) k0 <= p24_free[7:0];
    wire upd2 = f_s2_v && f_s2_two;
    // updates written or on the way, all and those of the arbitrary address k0
    reg [3:0] n_all, n_k;
    wire hit = f_cov_fire && f_cov_addr == k0;
    always @(posedge clock) begin
        n_all <= init ? 4'd0 : n_all + f_cov_fire - f_cov_drop - (f_s2_v ? (f_s2_two ? 4'd2 : 4'd1) : 4'd0);
        n_k <= init ? 4'd0 : n_k + hit - (f_cov_drop && f_cov_addr == k0) - (f_s2_v && f_s2_addr == k0 ? (f_s2_two ? 4'd2 : 4'd1) : 4'd0);
    end
    reg fire1, fire2; always @(posedge clock) begin fire1 <= !init && f_cov_fire; fire2 <= !init && fire1; end
    always @* if (!init) begin
 `ifdef P46
        // every update that is not dropped is in S1, S2 or the waiting register, once and at its own address
        assert (!f_cov_drop || f_cov_fire);
        assert (n_all == f_s1_v + f_wt_v + (f_s2_v ? (f_s2_two ? 4'd2 : 4'd1) : 4'd0));
        assert (n_k == (f_s1_v && f_s1_addr == k0) + (f_wt_v && f_wt_d[25:18] == k0) + (f_s2_v && f_s2_addr == k0 ? (f_s2_two ? 4'd2 : 4'd1) : 4'd0));
 `endif
 `ifdef P47
        // cov_wait on and no context takes two edges in two turns in a row: nothing is lost
        assume (host_cov_wait && !(f_cov_fire && (host_dual ? fire2 : fire1)));
        assert (!f_cov_drop);
 `endif
 `ifdef P48
        // cov_wait off: nothing waits, and an update is dropped exactly where it was before
        assume (!host_cov_wait);
        assert (!f_wt_v && f_cov_drop == (f_cov_fire && f_s1_v && f_cov_addr != f_s1_addr));
 `endif
    end
 `ifdef P49
    // a lost update is counted (255 = 255 or more) and sets cov_overrun
    always @(posedge clock) if (!init && !$past(init)) begin
        if ($past(f_cov_drop && !host_drop_clear)) assert (st_drops[39:32] == ($past(st_drops[39:32]) == 8'hFF ? 8'hFF : $past(st_drops[39:32]) + 8'd1));
        if ($past(!f_cov_drop && !host_drop_clear) && !host_trace_en && !$past(host_trace_en) && !$past(f_tr_on)) assert (st_drops[39:32] == $past(st_drops[39:32]));
        if ($past(f_cov_drop) && !$past(f_start_ok)) assert (st_cov_overrun);
    end
 `endif
`endif
    // P41 (two contexts, rule 24): the data table at the compiler's distances, which count the owner's turns. As P40, but the reads of a FETCH
    // come from two contexts in turn, one start restarts both, and an operation comes only in the owner's turn
`ifdef P41
    reg [2:0] ph0, ph1; reg bud, rs1; wire own = host_owners[4], mine = f_slot == own;
    reg own_q; always @(posedge clock) own_q <= own; always @* if (!init) assume (own == own_q);
    wire [2:0] pn = f_slot ? ph1 : ph0;
    wire rs = p24_free[0] && bud && !f_slot, go = p24_free[1], ov = p24_free[11], st = (rs && !init) || rs1;
    wire [2:0] px = st ? 3'd0 : pn < 3'd2 ? pn + 3'd1 : pn == 3'd2 ? (ov ? 3'd5 : 3'd3) : pn == 3'd7 ? 3'd7 : go ? 3'd0 : 3'd4;
    always @* assume (f_fetch_rd == (pn < 3'd2 || (pn == 3'd2 && ov) || (pn == 3'd5 && !go)) && f_start_ok == st);
    always @(posedge clock) begin
        rs1 <= rs && !init;
        if (init) begin ph0 <= p24_free[6:4]; ph1 <= p24_free[9:7]; bud <= `P40_RST; end
        else begin if (f_slot) ph1 <= px; else ph0 <= px; if (rs) bud <= 1'b0; end
    end
    reg boot = 1'b1; always @(posedge clock) boot <= init;
    always @* assume (!host_verify && !host_rec_we && (!host_spec_locs_we || boot) && !f_sweeping && host_tbl_en);
    wire t_op = f_tb_home || f_tb_addr || f_tb_load || f_tb_store || f_cmp_ask, ost = st && mine;
    always @* assume (!(t_op && (boot || st || !mine)) && (!t_op || (pn >= 3'd3 && pn != 3'd7)) && f_tb_home + f_tb_addr + f_tb_load + f_tb_store + f_cmp_ask <= 3'd1);
    // a compute record (F2.9): pointer writes, at the operations' distance from what came before; then nothing but its own request for the byte, which
    // counts as the operation. An operation that uses the byte keeps the distance too. Its cycles read nothing, like an EVAL cycle (P36)
    reg cm = 1'b0; always @(posedge clock) cm <= !init && !ost && (f_cmp_ptr || cm) && !f_cmp_ask;
    always @* assume ((!f_cmp_ask || f_cmp_ptr || cm) && (!cm || !(f_tb_home || f_tb_addr || f_tb_load || f_tb_store || f_cmp_tbl))
                      && (!(f_cmp_ptr || f_cmp_tbl) || (!boot && !st && mine && pn >= 3'd3 && pn != 3'd7 && !(f_tb_home || f_tb_addr || f_tb_load || f_tb_store))));
    reg idle = 1'b0;
    always @(posedge clock) idle <= !init && !ost &&
`ifdef PORT_ABS
            1'b0 && (idle ||
`else
            (idle ||
`endif
            (mine && (f_stop_me || (f_in_eval && fires == 4'd0 && f_viol_now && f_policy != 2'd1 && f_policy != 2'd2))));
    always @* if (idle) assume (!t_op && !f_cmp_ptr && !f_cmp_tbl);
    reg [5:0] gap; always @* if (gap != 6'd0) assume (!t_op && !f_cmp_ptr && !f_cmp_tbl);
    always @(posedge clock)
        gap <= init ? 6'd0 : ost ? 6'd`P40_DR - 6'd1 : f_tb_store ? 6'd`P40_DS - 6'd1 : t_op ? 6'd`P40_D - 6'd1 : gap == 6'd0 ? 6'd0 : gap - 6'd1;
    wire [3:0] cfg = {host_pkt0_en, host_pkt1_en, host_lane0_dir, host_lane1_dir};
    reg [3:0] cfg_q; always @(posedge clock) cfg_q <= cfg;
    always @* if (!init) assume (cfg == cfg_q);
    always @* assume (host_pkt0_en + host_pkt1_en <= 2'd`P40_N);
    genvar w;
    for (w = 0; w < 2; w = w + 1) begin : wt
        wire txr = w ? f_pkt_tx_req1: f_pkt_tx_req0;
        wire psh = w ? f_pkt_push1: f_pkt_push0;
        wire gnt = w ? f_pkt_g1 : f_pkt_g0;
        wire en = w ? host_pkt1_en : host_pkt0_en;
        wire dir = w ? host_lane1_dir : host_lane0_dir;
        reg txw; always @(posedge clock) txw <= !init && txr && !gnt;
        wire ask = (en && dir) ? psh : (txr && !txw);
        reg [4:0] c; reg two;
        always @* begin
            assume (!txr || (en && !dir));
            assume (!psh || (en && dir));
            if (txw) assume (txr);
            if (ask) assume (!boot && (c == 5'd0 || (`P40_TWO && two && c <= 5'd`P41_C - 5'd1)));
        end
        always @(posedge clock)
            if (init) begin c <= 5'd0; two <= 1'b0; end
            else if (ask) begin c <= 5'd`P41_C; two <= c == 5'd0; end
            else if (c != 5'd0) c <= c - 5'd1;
    end
    reg nl = 1'b1; always @(posedge clock) if (init) nl <= 1'b1; else if (t_op || ost) nl <= 1'b0;
    reg [6:0] nh; always @(posedge clock) nh <= init || !f_pkt_host_v || f_pkt_gh ? 7'd0 : nh + 7'd1;
    always @* if (!init) begin
        if (`P40_SEL == 3 && f_pkt_host_v && !f_pkt_gh) assert (nh < 7'd`P40_LH - 7'd1);
        if (`P40_SEL == 4) assert (!f_tb_lost || !(({1'b0, t_now} >= {st_spec_locs, 5'd0})));
        if (`P40_SEL == 5 && (f_tb_load || f_cmp_tbl)) assert (f_tb_ok || nl);
    end
    // the waits themselves (rule 25), and with P41_KIND lemmas for the k-induction as in P40: a request that waits is younger than the last
    // operation, all limits at once, the lanes' own limits (P34i, P34j)
    reg after_st = 1'b0; always @(posedge clock) if (init) after_st <= 1'b0; else if (t_op || ost) after_st <= f_tb_store || (ost && f_tb_wv && !f_tb_wr);
    reg from_rs = 1'b0; always @(posedge clock) if (init) from_rs <= 1'b0; else if (t_op || ost) from_rs <= ost;
    reg [6:0] nr, nw;
    always @(posedge clock) begin
        nr <= init || !f_tb_rv || f_tb_rd || t_op || ost ? 7'd0 : nr + 7'd1;
        nw <= init || !f_tb_wv || f_tb_wr ? 7'd0 : nw + 7'd1;
    end
    always @* if (!init) begin
        if ((`P40_SEL == 0 || `P41_K) && f_tb_rv && !f_tb_rd) assert (nr < (from_rs ? 7'd`P40_LX : after_st ? 7'd`P40_LS : 7'd`P40_LR) - 7'd1);
        if ((`P40_SEL == 1 || `P41_K) && f_tb_wv && !f_tb_wr) assert (nw < 7'd`P40_LW - 7'd1);
        if (`P41_K) begin
            if (!`P40_RST) assert (!bud && !rs1);
            if (f_tb_wv) assert ({1'b0, gap} + nw >= 7'd`P40_DS - 7'd1 || after_st);
            if (f_tb_wv) assert (after_st);
            if (f_tb_rv) assert ({1'b0, gap} + nr >= 7'd`P40_D - 7'd1);
            if (f_tb_ok || f_tb_infl) assert (!f_tb_rv);
            if (cm) assert (!f_tb_ok && !f_tb_infl && !f_tb_rv);  // F2.9: an operation has moved the pointer and the byte is not asked for yet
            if (!nl && !idle && !cm && !f_tb_ok && !f_tb_infl) assert (f_tb_rv);
        end
    end
    for (w = 0; w < 2; w = w + 1) begin : wl
        wire wv = w ? f_pkt_wv1 : f_pkt_wv0;
        wire up = (wt[w].en && wt[w].dir && wv) || wt[w].txr;
        reg [5:0] n; always @(posedge clock) n <= (init || !up || wt[w].gnt) ? 6'd0 : n + 6'd1;
        always @* if (!init && `P41_K && wv) assert (wt[w].en && wt[w].dir);
        always @* if (!init && `P41_K && up && !(wt[w].txr && !wt[w].txw)) assert ({2'd0, wt[w].c} + {1'b0, n} >= 7'd`P41_C);
        always @* if (!init && `P41_K && up && !wt[w].gnt) assert (n < (w ? 6'd`P40_L1 : 6'd`P40_L0) - 6'd1);
    end
`endif
    // P54 (version 4; F2.3): a compute record takes n + 3 turns, whatever its bits are and whichever way it branches: the two reads, the entry action, one
    // operation a turn, and then the first read of the location that F2.1's branch names, for the flags after the last operation. n is found here from the
    // record's bits. So it always ends, after 10 turns at most. Only a start or a stop breaks it off. Either number of contexts, each context by itself.
`ifdef P54
    wire first54 = f_in_fetch && f_beat == 3'd0, brk54 = f_start_ok || f_stop_me;
    genvar g5;
    for (g5 = 0; g5 < 2; g5 = g5 + 1) begin : c54
        wire me = f_slot == g5;
        reg [4:0] t = 5'd31; reg op = 1'b0, en = 1'b0; reg [2:0] n; reg [5:0] to;  // turns since the first read; the last turn was an operation, the entry of a compute record
        wire [4:0] now = first54 ? 5'd0 : t == 5'd31 ? 5'd31 : t + 5'd1;
        wire [5:0] loc = f_slot ? st_cur_loc_b : st_cur_loc;
        always @(posedge clock)
            if (init) begin t <= 5'd31; op <= 1'b0; en <= 1'b0; end
            else if (me) begin
                t <= now; n <= g_nops; to <= g_goto;
                op <= !brk54 && f_in_compute; en <= !brk54 && f_in_fetch && f_beat == 3'd2 && g_is_c;
            end
        always @* if (!init && me) begin
            if (f_in_compute) assert (g_is_c && f_beat < g_nops && now == 5'd3 + f_beat && (op || en));
            if (f_in_fetch) assert (now == {2'd0, f_beat});
            if (en) assert (f_in_compute && f_beat == 3'd0);
            if (op) begin
                if (t == 5'd2 + n) assert (first54 && loc == to);  // turn n + 3 is the next location's first read
                else assert (f_in_compute && t < 5'd2 + n && n == g_nops);
            end
        end
    end
`endif
    // P55 (F2): one context's operation never changes the other's state. PAIRS55 (prove.sh, from the core's own names x_v and x_o) is every register that
    // exists once per context: in a turn of a compute record the other context's value, x_o, is what that context finds in its next turn, and nothing that
    // the two share is touched: no action (pins, FIFOs, lanes, CRC), and the table only by its owner
`ifdef P55
    `PAIRS55
    reg o55 = 1'b0; reg [`N55-1:0] x55; reg [36:0] t55; reg [7:0] a55, b55;
    wire [36:0] tnow55 = {f_tb_ptr, f_tb_w, f_tb_wa, f_tb_moved, st_tbl_drops, st_tbl_late};
    always @(posedge clock) begin
        o55 <= !init && host_dual && f_in_compute; x55 <= x_o; t55 <= tnow55; a55 <= f_pout; b55 <= f_poe;
    end
    reg own55, slot55, ok55, st55; always @(posedge clock) begin own55 <= host_owners[4]; slot55 <= f_slot; ok55 <= f_start_ok; st55 <= f_stop_me; end
    reg [7:0] pown55; always @(posedge clock) pown55 <= host_own;
    always @* if (!init) assume (host_owners[4] == own55 && host_own == pown55);  // the port changes them while Idle only (S7)
    always @* if (!init && o55) begin
        assert (x_v == x55);
        if (own55 != slot55) assert (tnow55 == t55);
    end
    always @* if (!init && f_in_compute) begin
        assert (!f_act_en && !f_tb_home && !f_tb_addr && !f_tb_load && !f_tb_store && !f_viol_now && f_lane_cmd == 3'd0);
        if (f_slot != host_owners[4] && host_dual) assert (!f_cmp_ptr && !f_cmp_ask && !f_cmp_tbl);
    end
    // and nothing comes later: what a turn leaves in r0 to r3, the flags and tx_sr is what this context finds in its next turn (the next clock, or the
    // second one with two contexts), and only its own start, operation or action changes it (2026-12-27: without this a write that is repeated in the
    // other context's turn was not seen)
    wire w55 = f_cmp_run && f_cmp_op[2:0] != 3'd2;
    wire [34:0] have55 = {f_cmp_r3, f_cmp_r2, f_cmp_r1, f_cmp_r0, f_cmp_z, f_cmp_c, f_cmp_n};
    wire [34:0] want55 = f_start_ok ? 35'd0
        : {w55 && f_cmp_op[6:4] == 3'd3 ? f_cmp_res : f_cmp_r3, w55 && f_cmp_op[6:4] == 3'd2 ? f_cmp_res : f_cmp_r2, w55 && f_cmp_op[6:4] == 3'd1 ? f_cmp_res : f_cmp_r1,
           w55 && f_cmp_op[6:4] == 3'd0 ? f_cmp_res : f_cmp_r0, f_cmp_run ? {f_cmp_z1, f_cmp_c1, f_cmp_n1} : {f_cmp_z, f_cmp_c, f_cmp_n}};
    wire [7:0] tx55 = w55 && f_cmp_op[6:4] == 3'd4 ? f_cmp_res : f_tx_sr;
    reg [34:0] h1, h2; reg [7:0] y1, y2; reg [1:0] n55 = 2'd0; reg d55, k1, k2;
    always @(posedge clock) begin h1 <= want55; h2 <= h1; y1 <= tx55; y2 <= y1; k1 <= !f_act_en; k2 <= k1; d55 <= host_dual; n55 <= init || (n55 != 2'd0 && d55 != host_dual) ? 2'd0 : n55 == 2'd2 ? 2'd2 : n55 + 2'd1; end
    always @* if (!init && d55 == host_dual) begin
        if (n55 != 2'd0 && !host_dual) begin assert (have55 == h1); if (k1) assert (f_tx_sr == y1); end
        if (n55 == 2'd2 && host_dual) begin assert (have55 == h2); if (k2) assert (f_tx_sr == y2); end
    end
    reg e55 = 1'b0; always @(posedge clock) e55 <= !init && f_in_compute;
    always @* if (!init && e55) begin
        assert (!f_eng_push);
        if (!st55 && !ok55) assert (f_pout == a55 && f_poe == b55);
    end
`endif
    // P56 (F2.6, F2.7): no pin change is lost between the last turn in which a location judges and the next one, whatever lies between, compute records
    // or not. The pin, any one, and the context are arbitrary; g56 is written here from the pin alone: the change is latched, its age is the turns since it
    // was seen (up to 15), and a second change makes it a double change. With P3 and P50: what is latched is judged.
`ifdef P56
    reg [2:0] p56; reg w56; reg seen56 = 1'b0, two56 = 1'b0; reg [5:0] g56;
    wire me56 = f_slot == w56;
    wire [31:0] ages56 = {f_age7, f_age6, f_age5, f_age4, f_age3, f_age2, f_age1, f_age0};
    always @(posedge clock) if (init) begin p56 <= p24_free[2:0]; w56 <= p24_free[3] && host_dual; end
    always @(posedge clock) if (init) begin seen56 <= 1'b0; two56 <= 1'b0; g56 <= 6'd0; end
        else if (me56) begin
            if (f_start_ok || f_stop_me || !g_waiting || f_late_leaves) begin seen56 <= 1'b0; two56 <= 1'b0; g56 <= 6'd0; end
            else begin
                seen56 <= seen56 || f_chg_now[p56];
                two56 <= two56 || (seen56 && f_chg_now[p56]);
                if (seen56 || f_chg_now[p56]) g56 <= g56 == 6'd63 ? 6'd63 : g56 + 6'd1;
            end
        end
    always @* if (!init && me56 && (f_in_fetch || f_in_compute || f_in_eval)) begin
        assert (f_changed[p56] == seen56);
        if (seen56) assert (ages56[4 * p56 +: 4] == (g56 > 6'd15 ? 4'd15 : g56[3:0]));
        assert (f_changed_all[p56] == (seen56 || f_chg_now[p56] || (f_in_eval && f_kept[p56])));  // kept: P23
        assert (f_multi_eff[p56] == (two56 || (seen56 && f_chg_now[p56])));
    end
`endif
endmodule
