`timescale 1ns/1ps
module tb;
  reg clock = 0, clear = 0;
  reg [7:0] pins_in;
  reg [7:0] pins_hn;
  reg [4:0] ui_in;
  reg [0:0] host_start;
  reg [0:0] host_stop;
  reg [1:0] host_role;
  reg [5:0] host_start_loc;
  reg [5:0] host_recover_loc;
  reg [0:0] host_cover_en;
  reg [7:0] host_open_drain;
  reg [7:0] host_match_addr;
  reg [0:0] host_irq_ack;
  reg [0:0] host_rec_we;
  reg [11:0] host_rec_waddr;
  reg [7:0] host_rec_wdata;
  reg [0:0] host_tx_push;
  reg [7:0] host_tx_data;
  reg [0:0] host_tx_mark;
  reg [0:0] host_rx_pop;
  reg [0:0] host_vlog_pop;
  reg [7:0] host_cov_addr;
  reg [0:0] host_cov_we;
  reg [31:0] host_cov_wdata;
  reg [0:0] host_lane0_dir;
  reg [15:0] host_lane0_div_int;
  reg [7:0] host_lane0_div_frac;
  reg [0:0] host_lane0_clk_pin_en;
  reg [2:0] host_lane0_clk_pin;
  reg [0:0] host_lane0_clk_edge;
  reg [1:0] host_lane0_code;
  reg [1:0] host_lane0_stuff;
  reg [2:0] host_lane0_stuff_len;
  reg [31:0] host_lane0_poly;
  reg [31:0] host_lane0_init;
  reg [5:0] host_lane0_crc_width;
  reg [0:0] host_lane0_crc_inv;
  reg [15:0] host_lane0_sync;
  reg [15:0] host_lane0_sync_mask;
  reg [2:0] host_lane0_data_pin;
  reg [0:0] host_lane0_lsb_first;
  reg [0:0] host_lane0_readback;
  reg [15:0] host_lane0_frame_bits;
  reg [5:0] host_lane0_skip;
  reg [0:0] host_lane0_len_en;
  reg [5:0] host_lane0_len_pos;
  reg [3:0] host_lane0_len_max;
  reg [0:0] host_lane0_crc_resid;
  reg [0:0] host_lane0_ck_en;
  reg [0:0] host_lane0_cpol;
  reg [0:0] host_lane0_cpha;
  reg [0:0] host_lane0_samp_lane;
  reg [2:0] host_lane0_samp_dly;
  reg [0:0] host_lane0_align;
  reg [0:0] host_lane1_dir;
  reg [15:0] host_lane1_div_int;
  reg [7:0] host_lane1_div_frac;
  reg [0:0] host_lane1_clk_pin_en;
  reg [2:0] host_lane1_clk_pin;
  reg [0:0] host_lane1_clk_edge;
  reg [1:0] host_lane1_code;
  reg [1:0] host_lane1_stuff;
  reg [2:0] host_lane1_stuff_len;
  reg [31:0] host_lane1_poly;
  reg [31:0] host_lane1_init;
  reg [5:0] host_lane1_crc_width;
  reg [0:0] host_lane1_crc_inv;
  reg [15:0] host_lane1_sync;
  reg [15:0] host_lane1_sync_mask;
  reg [2:0] host_lane1_data_pin;
  reg [0:0] host_lane1_lsb_first;
  reg [0:0] host_lane1_readback;
  reg [15:0] host_lane1_frame_bits;
  reg [5:0] host_lane1_skip;
  reg [0:0] host_lane1_len_en;
  reg [5:0] host_lane1_len_pos;
  reg [3:0] host_lane1_len_max;
  reg [0:0] host_lane1_crc_resid;
  reg [0:0] host_lane1_ck_en;
  reg [0:0] host_lane1_cpol;
  reg [0:0] host_lane1_cpha;
  reg [0:0] host_lane1_samp_lane;
  reg [2:0] host_lane1_samp_dly;
  reg [0:0] host_lane1_align;
  reg [23:0] host_pin_src;
  reg [7:0] host_pin_src_hi;
  reg [0:0] host_cov_re;
  reg [1:0] host_lane_we;
  reg [0:0] host_err_clear;
  reg [0:0] host_verify;
  reg [31:0] host_crc_expect;
  reg [0:0] host_crc_expect_we;
  reg [4:0] host_rx_wm;
  reg [4:0] host_tx_wm;
  reg [0:0] host_tx_wm_en;
  reg [0:0] host_drop_clear;
  reg [0:0] host_rx_to_tx;
  reg [0:0] host_rx_commit;
  reg [0:0] host_cnt_updown;
  reg [7:0] host_cnt_a;
  reg [7:0] host_cnt_b;
  reg [2:0] host_crc_cfg;
  reg [4:0] host_rx_group;
  reg [39:0] host_rx_map;
  reg [0:0] host_keep_chg;
  reg [1:0] host_stress_mode;
  reg [1:0] host_stress_mode_b;
  reg [0:0] host_rx_inv;
  reg [0:0] host_par_run;
  reg [0:0] host_pre_entry;
  reg [0:0] host_trace_en;
  reg [0:0] host_trace_wrap;
  reg [7:0] host_trace_mask;
  reg [0:0] host_match8;
  reg [7:0] host_match_b;
  reg [7:0] host_match_mask;
  reg [0:0] host_spec_locs_we;
  reg [7:0] host_spec_locs;
  reg [0:0] host_main_locs_we;
  reg [6:0] host_main_locs;
  reg [0:0] host_base_b_we;
  reg [0:0] host_main_b_we;
  reg [0:0] host_pkt0_en;
  reg [11:0] host_pkt0_start;
  reg [11:0] host_pkt0_len;
  reg [0:0] host_pkt1_en;
  reg [11:0] host_pkt1_start;
  reg [11:0] host_pkt1_len;
  reg [0:0] host_pkt_req;
  reg [0:0] host_pkt_we;
  reg [11:0] host_pkt_addr;
  reg [7:0] host_pkt_wdata;
  reg [0:0] host_tbl_en;
  reg [0:0] host_tbl_ro;
  reg [3:0] host_tbl_size;
  reg [7:0] host_tbl_base;
  reg [0:0] host_tbl_we;
  reg [0:0] host_dual;
  reg [0:0] host_halt_both;
  reg [0:0] host_cov_wait;
  reg [1:0] host_role_b;
  reg [5:0] host_start_loc_b;
  reg [5:0] host_recover_loc_b;
  reg [7:0] host_own;
  reg [5:0] host_owners;
  reg [0:0] host_two_we;
  reg [7:0] host_alt_a;
  reg [7:0] host_alt_b;
  reg [15:0] host_out_sel;
  reg [2:0] host_wire_own;
  wire [7:0] pins_out;
  wire [7:0] pins_oe;
  wire [3:0] uo_on;
  wire [3:0] uo_val;
  wire [0:0] st_running;
  wire [0:0] st_in_entry;
  wire [5:0] st_cur_loc;
  wire [0:0] st_accepting;
  wire [0:0] st_taken;
  wire [1:0] st_taken_edge;
  wire [0:0] st_viol;
  wire [1:0] st_viol_kind;
  wire [31:0] st_timestamp;
  wire [0:0] st_tx_full;
  wire [0:0] st_tx_empty;
  wire [7:0] st_rx_data;
  wire [0:0] st_rx_empty;
  wire [47:0] st_vlog_data;
  wire [0:0] st_vlog_empty;
  wire [31:0] st_cov_rdata;
  wire [0:0] st_irq;
  wire [0:0] st_halted_viol;
  wire [0:0] st_rx_overflow;
  wire [0:0] st_vlog_overflow;
  wire [0:0] st_cov_overrun;
  wire [0:0] st_host_err;
  wire [2:0] st_host_err_cause;
  wire [1:0] st_lane_active;
  wire [0:0] st_image_valid;
  wire [0:0] st_verify_busy;
  wire [0:0] st_tx_collision;
  wire [0:0] st_tx_underrun;
  wire [31:0] st_digest;
  wire [3:0] st_trip;
  wire [39:0] st_drops;
  wire [15:0] st_lane_status;
  wire [0:0] st_pkt_busy;
  wire [7:0] st_pkt_rdata;
  wire [23:0] st_pkt_cnt;
  wire [7:0] st_cnt;
  wire [15:0] st_crc;
  wire [7:0] st_spec_locs;
  wire [6:0] st_main_locs;
  wire [6:0] st_base_b;
  wire [6:0] st_main_b;
  wire [7:0] st_trace_ptr;
  wire [0:0] st_trace_full;
  wire [0:0] st_trace_wrapped;
  wire [0:0] st_tbl_late;
  wire [3:0] st_tbl_drops;
  wire [0:0] st_busy;
  wire [0:0] st_running_b;
  wire [0:0] st_halted_viol_b;
  wire [0:0] st_accepting_b;
  wire [0:0] st_in_entry_b;
  wire [5:0] st_cur_loc_b;
  wire [0:0] st_own_err;
  wire [3:0] st_own_err_what;
  reg [7:0] exp_pins_out;
  reg [7:0] exp_pins_oe;
  reg [3:0] exp_uo_on;
  reg [3:0] exp_uo_val;
  reg [0:0] exp_st_running;
  reg [0:0] exp_st_in_entry;
  reg [5:0] exp_st_cur_loc;
  reg [0:0] exp_st_accepting;
  reg [0:0] exp_st_taken;
  reg [1:0] exp_st_taken_edge;
  reg [0:0] exp_st_viol;
  reg [1:0] exp_st_viol_kind;
  reg [31:0] exp_st_timestamp;
  reg [0:0] exp_st_tx_full;
  reg [0:0] exp_st_tx_empty;
  reg [7:0] exp_st_rx_data;
  reg [0:0] exp_st_rx_empty;
  reg [47:0] exp_st_vlog_data;
  reg [0:0] exp_st_vlog_empty;
  reg [31:0] exp_st_cov_rdata;
  reg [0:0] exp_st_irq;
  reg [0:0] exp_st_halted_viol;
  reg [0:0] exp_st_rx_overflow;
  reg [0:0] exp_st_vlog_overflow;
  reg [0:0] exp_st_cov_overrun;
  reg [0:0] exp_st_host_err;
  reg [2:0] exp_st_host_err_cause;
  reg [1:0] exp_st_lane_active;
  reg [0:0] exp_st_image_valid;
  reg [0:0] exp_st_verify_busy;
  reg [0:0] exp_st_tx_collision;
  reg [0:0] exp_st_tx_underrun;
  reg [31:0] exp_st_digest;
  reg [3:0] exp_st_trip;
  reg [39:0] exp_st_drops;
  reg [15:0] exp_st_lane_status;
  reg [0:0] exp_st_pkt_busy;
  reg [7:0] exp_st_pkt_rdata;
  reg [23:0] exp_st_pkt_cnt;
  reg [7:0] exp_st_cnt;
  reg [15:0] exp_st_crc;
  reg [7:0] exp_st_spec_locs;
  reg [6:0] exp_st_main_locs;
  reg [6:0] exp_st_base_b;
  reg [6:0] exp_st_main_b;
  reg [7:0] exp_st_trace_ptr;
  reg [0:0] exp_st_trace_full;
  reg [0:0] exp_st_trace_wrapped;
  reg [0:0] exp_st_tbl_late;
  reg [3:0] exp_st_tbl_drops;
  reg [0:0] exp_st_busy;
  reg [0:0] exp_st_running_b;
  reg [0:0] exp_st_halted_viol_b;
  reg [0:0] exp_st_accepting_b;
  reg [0:0] exp_st_in_entry_b;
  reg [5:0] exp_st_cur_loc_b;
  reg [0:0] exp_st_own_err;
  reg [3:0] exp_st_own_err_what;
  integer fd, r, flag, cyc, errors, k;
  spex_sim_top dut (.clock(clock), .clear(clear), .pins_in(pins_in), .pins_hn(pins_hn), .ui_in(ui_in), .host_start(host_start), .host_stop(host_stop), .host_role(host_role), .host_start_loc(host_start_loc), .host_recover_loc(host_recover_loc), .host_cover_en(host_cover_en), .host_open_drain(host_open_drain), .host_match_addr(host_match_addr), .host_irq_ack(host_irq_ack), .host_rec_we(host_rec_we), .host_rec_waddr(host_rec_waddr), .host_rec_wdata(host_rec_wdata), .host_tx_push(host_tx_push), .host_tx_data(host_tx_data), .host_tx_mark(host_tx_mark), .host_rx_pop(host_rx_pop), .host_vlog_pop(host_vlog_pop), .host_cov_addr(host_cov_addr), .host_cov_we(host_cov_we), .host_cov_wdata(host_cov_wdata), .host_lane0_dir(host_lane0_dir), .host_lane0_div_int(host_lane0_div_int), .host_lane0_div_frac(host_lane0_div_frac), .host_lane0_clk_pin_en(host_lane0_clk_pin_en), .host_lane0_clk_pin(host_lane0_clk_pin), .host_lane0_clk_edge(host_lane0_clk_edge), .host_lane0_code(host_lane0_code), .host_lane0_stuff(host_lane0_stuff), .host_lane0_stuff_len(host_lane0_stuff_len), .host_lane0_poly(host_lane0_poly), .host_lane0_init(host_lane0_init), .host_lane0_crc_width(host_lane0_crc_width), .host_lane0_crc_inv(host_lane0_crc_inv), .host_lane0_sync(host_lane0_sync), .host_lane0_sync_mask(host_lane0_sync_mask), .host_lane0_data_pin(host_lane0_data_pin), .host_lane0_lsb_first(host_lane0_lsb_first), .host_lane0_readback(host_lane0_readback), .host_lane0_frame_bits(host_lane0_frame_bits), .host_lane0_skip(host_lane0_skip), .host_lane0_len_en(host_lane0_len_en), .host_lane0_len_pos(host_lane0_len_pos), .host_lane0_len_max(host_lane0_len_max), .host_lane0_crc_resid(host_lane0_crc_resid), .host_lane0_ck_en(host_lane0_ck_en), .host_lane0_cpol(host_lane0_cpol), .host_lane0_cpha(host_lane0_cpha), .host_lane0_samp_lane(host_lane0_samp_lane), .host_lane0_samp_dly(host_lane0_samp_dly), .host_lane0_align(host_lane0_align), .host_lane1_dir(host_lane1_dir), .host_lane1_div_int(host_lane1_div_int), .host_lane1_div_frac(host_lane1_div_frac), .host_lane1_clk_pin_en(host_lane1_clk_pin_en), .host_lane1_clk_pin(host_lane1_clk_pin), .host_lane1_clk_edge(host_lane1_clk_edge), .host_lane1_code(host_lane1_code), .host_lane1_stuff(host_lane1_stuff), .host_lane1_stuff_len(host_lane1_stuff_len), .host_lane1_poly(host_lane1_poly), .host_lane1_init(host_lane1_init), .host_lane1_crc_width(host_lane1_crc_width), .host_lane1_crc_inv(host_lane1_crc_inv), .host_lane1_sync(host_lane1_sync), .host_lane1_sync_mask(host_lane1_sync_mask), .host_lane1_data_pin(host_lane1_data_pin), .host_lane1_lsb_first(host_lane1_lsb_first), .host_lane1_readback(host_lane1_readback), .host_lane1_frame_bits(host_lane1_frame_bits), .host_lane1_skip(host_lane1_skip), .host_lane1_len_en(host_lane1_len_en), .host_lane1_len_pos(host_lane1_len_pos), .host_lane1_len_max(host_lane1_len_max), .host_lane1_crc_resid(host_lane1_crc_resid), .host_lane1_ck_en(host_lane1_ck_en), .host_lane1_cpol(host_lane1_cpol), .host_lane1_cpha(host_lane1_cpha), .host_lane1_samp_lane(host_lane1_samp_lane), .host_lane1_samp_dly(host_lane1_samp_dly), .host_lane1_align(host_lane1_align), .host_pin_src(host_pin_src), .host_pin_src_hi(host_pin_src_hi), .host_cov_re(host_cov_re), .host_lane_we(host_lane_we), .host_err_clear(host_err_clear), .host_verify(host_verify), .host_crc_expect(host_crc_expect), .host_crc_expect_we(host_crc_expect_we), .host_rx_wm(host_rx_wm), .host_tx_wm(host_tx_wm), .host_tx_wm_en(host_tx_wm_en), .host_drop_clear(host_drop_clear), .host_rx_to_tx(host_rx_to_tx), .host_rx_commit(host_rx_commit), .host_cnt_updown(host_cnt_updown), .host_cnt_a(host_cnt_a), .host_cnt_b(host_cnt_b), .host_crc_cfg(host_crc_cfg), .host_rx_group(host_rx_group), .host_rx_map(host_rx_map), .host_keep_chg(host_keep_chg), .host_stress_mode(host_stress_mode), .host_stress_mode_b(host_stress_mode_b), .host_rx_inv(host_rx_inv), .host_par_run(host_par_run), .host_pre_entry(host_pre_entry), .host_trace_en(host_trace_en), .host_trace_wrap(host_trace_wrap), .host_trace_mask(host_trace_mask), .host_match8(host_match8), .host_match_b(host_match_b), .host_match_mask(host_match_mask), .host_spec_locs_we(host_spec_locs_we), .host_spec_locs(host_spec_locs), .host_main_locs_we(host_main_locs_we), .host_main_locs(host_main_locs), .host_base_b_we(host_base_b_we), .host_main_b_we(host_main_b_we), .host_pkt0_en(host_pkt0_en), .host_pkt0_start(host_pkt0_start), .host_pkt0_len(host_pkt0_len), .host_pkt1_en(host_pkt1_en), .host_pkt1_start(host_pkt1_start), .host_pkt1_len(host_pkt1_len), .host_pkt_req(host_pkt_req), .host_pkt_we(host_pkt_we), .host_pkt_addr(host_pkt_addr), .host_pkt_wdata(host_pkt_wdata), .host_tbl_en(host_tbl_en), .host_tbl_ro(host_tbl_ro), .host_tbl_size(host_tbl_size), .host_tbl_base(host_tbl_base), .host_tbl_we(host_tbl_we), .host_dual(host_dual), .host_halt_both(host_halt_both), .host_cov_wait(host_cov_wait), .host_role_b(host_role_b), .host_start_loc_b(host_start_loc_b), .host_recover_loc_b(host_recover_loc_b), .host_own(host_own), .host_owners(host_owners), .host_two_we(host_two_we), .host_alt_a(host_alt_a), .host_alt_b(host_alt_b), .host_out_sel(host_out_sel), .host_wire_own(host_wire_own), .pins_out(pins_out), .pins_oe(pins_oe), .uo_on(uo_on), .uo_val(uo_val), .st_running(st_running), .st_in_entry(st_in_entry), .st_cur_loc(st_cur_loc), .st_accepting(st_accepting), .st_taken(st_taken), .st_taken_edge(st_taken_edge), .st_viol(st_viol), .st_viol_kind(st_viol_kind), .st_timestamp(st_timestamp), .st_tx_full(st_tx_full), .st_tx_empty(st_tx_empty), .st_rx_data(st_rx_data), .st_rx_empty(st_rx_empty), .st_vlog_data(st_vlog_data), .st_vlog_empty(st_vlog_empty), .st_cov_rdata(st_cov_rdata), .st_irq(st_irq), .st_halted_viol(st_halted_viol), .st_rx_overflow(st_rx_overflow), .st_vlog_overflow(st_vlog_overflow), .st_cov_overrun(st_cov_overrun), .st_host_err(st_host_err), .st_host_err_cause(st_host_err_cause), .st_lane_active(st_lane_active), .st_image_valid(st_image_valid), .st_verify_busy(st_verify_busy), .st_tx_collision(st_tx_collision), .st_tx_underrun(st_tx_underrun), .st_digest(st_digest), .st_trip(st_trip), .st_drops(st_drops), .st_lane_status(st_lane_status), .st_pkt_busy(st_pkt_busy), .st_pkt_rdata(st_pkt_rdata), .st_pkt_cnt(st_pkt_cnt), .st_cnt(st_cnt), .st_crc(st_crc), .st_spec_locs(st_spec_locs), .st_main_locs(st_main_locs), .st_base_b(st_base_b), .st_main_b(st_main_b), .st_trace_ptr(st_trace_ptr), .st_trace_full(st_trace_full), .st_trace_wrapped(st_trace_wrapped), .st_tbl_late(st_tbl_late), .st_tbl_drops(st_tbl_drops), .st_busy(st_busy), .st_running_b(st_running_b), .st_halted_viol_b(st_halted_viol_b), .st_accepting_b(st_accepting_b), .st_in_entry_b(st_in_entry_b), .st_cur_loc_b(st_cur_loc_b), .st_own_err(st_own_err), .st_own_err_what(st_own_err_what));
  task tick; begin #5 clock = 1; #5 clock = 0; end endtask
  initial begin
    errors = 0; cyc = 0;
    fd = $fopen("vectors.txt", "r");  // run from the output directory
    while (!$feof(fd)) begin
      r = $fscanf(fd, "%h", flag);
      if (r == 1) begin
        if (flag == 1) begin
          for (k = 0; k < 256; k = k + 1) dut._5023[k] = 0;
          for (k = 0; k < 256; k = k + 1) dut._8347[k] = 0;
          for (k = 0; k < 256; k = k + 1) dut._8339[k] = 0;
          for (k = 0; k < 256; k = k + 1) dut._8331[k] = 0;
          for (k = 0; k < 256; k = k + 1) dut._8323[k] = 0;
          for (k = 0; k < 256; k = k + 1) dut._8315[k] = 0;
          for (k = 0; k < 256; k = k + 1) dut._8307[k] = 0;
          for (k = 0; k < 256; k = k + 1) dut._8299[k] = 0;
          for (k = 0; k < 256; k = k + 1) dut._8291[k] = 0;
          for (k = 0; k < 256; k = k + 1) dut._8283[k] = 0;
          for (k = 0; k < 256; k = k + 1) dut._8275[k] = 0;
          for (k = 0; k < 256; k = k + 1) dut._8267[k] = 0;
          for (k = 0; k < 256; k = k + 1) dut._8259[k] = 0;
          for (k = 0; k < 256; k = k + 1) dut._8251[k] = 0;
          for (k = 0; k < 256; k = k + 1) dut._8243[k] = 0;
          for (k = 0; k < 256; k = k + 1) dut._8235[k] = 0;
          for (k = 0; k < 256; k = k + 1) dut._8217[k] = 0;
          clear = 1; tick; clear = 0;
        end
        r = $fscanf(fd, "%h", pins_in);
        r = $fscanf(fd, "%h", pins_hn);
        r = $fscanf(fd, "%h", ui_in);
        r = $fscanf(fd, "%h", host_start);
        r = $fscanf(fd, "%h", host_stop);
        r = $fscanf(fd, "%h", host_role);
        r = $fscanf(fd, "%h", host_start_loc);
        r = $fscanf(fd, "%h", host_recover_loc);
        r = $fscanf(fd, "%h", host_cover_en);
        r = $fscanf(fd, "%h", host_open_drain);
        r = $fscanf(fd, "%h", host_match_addr);
        r = $fscanf(fd, "%h", host_irq_ack);
        r = $fscanf(fd, "%h", host_rec_we);
        r = $fscanf(fd, "%h", host_rec_waddr);
        r = $fscanf(fd, "%h", host_rec_wdata);
        r = $fscanf(fd, "%h", host_tx_push);
        r = $fscanf(fd, "%h", host_tx_data);
        r = $fscanf(fd, "%h", host_tx_mark);
        r = $fscanf(fd, "%h", host_rx_pop);
        r = $fscanf(fd, "%h", host_vlog_pop);
        r = $fscanf(fd, "%h", host_cov_addr);
        r = $fscanf(fd, "%h", host_cov_we);
        r = $fscanf(fd, "%h", host_cov_wdata);
        r = $fscanf(fd, "%h", host_lane0_dir);
        r = $fscanf(fd, "%h", host_lane0_div_int);
        r = $fscanf(fd, "%h", host_lane0_div_frac);
        r = $fscanf(fd, "%h", host_lane0_clk_pin_en);
        r = $fscanf(fd, "%h", host_lane0_clk_pin);
        r = $fscanf(fd, "%h", host_lane0_clk_edge);
        r = $fscanf(fd, "%h", host_lane0_code);
        r = $fscanf(fd, "%h", host_lane0_stuff);
        r = $fscanf(fd, "%h", host_lane0_stuff_len);
        r = $fscanf(fd, "%h", host_lane0_poly);
        r = $fscanf(fd, "%h", host_lane0_init);
        r = $fscanf(fd, "%h", host_lane0_crc_width);
        r = $fscanf(fd, "%h", host_lane0_crc_inv);
        r = $fscanf(fd, "%h", host_lane0_sync);
        r = $fscanf(fd, "%h", host_lane0_sync_mask);
        r = $fscanf(fd, "%h", host_lane0_data_pin);
        r = $fscanf(fd, "%h", host_lane0_lsb_first);
        r = $fscanf(fd, "%h", host_lane0_readback);
        r = $fscanf(fd, "%h", host_lane0_frame_bits);
        r = $fscanf(fd, "%h", host_lane0_skip);
        r = $fscanf(fd, "%h", host_lane0_len_en);
        r = $fscanf(fd, "%h", host_lane0_len_pos);
        r = $fscanf(fd, "%h", host_lane0_len_max);
        r = $fscanf(fd, "%h", host_lane0_crc_resid);
        r = $fscanf(fd, "%h", host_lane0_ck_en);
        r = $fscanf(fd, "%h", host_lane0_cpol);
        r = $fscanf(fd, "%h", host_lane0_cpha);
        r = $fscanf(fd, "%h", host_lane0_samp_lane);
        r = $fscanf(fd, "%h", host_lane0_samp_dly);
        r = $fscanf(fd, "%h", host_lane0_align);
        r = $fscanf(fd, "%h", host_lane1_dir);
        r = $fscanf(fd, "%h", host_lane1_div_int);
        r = $fscanf(fd, "%h", host_lane1_div_frac);
        r = $fscanf(fd, "%h", host_lane1_clk_pin_en);
        r = $fscanf(fd, "%h", host_lane1_clk_pin);
        r = $fscanf(fd, "%h", host_lane1_clk_edge);
        r = $fscanf(fd, "%h", host_lane1_code);
        r = $fscanf(fd, "%h", host_lane1_stuff);
        r = $fscanf(fd, "%h", host_lane1_stuff_len);
        r = $fscanf(fd, "%h", host_lane1_poly);
        r = $fscanf(fd, "%h", host_lane1_init);
        r = $fscanf(fd, "%h", host_lane1_crc_width);
        r = $fscanf(fd, "%h", host_lane1_crc_inv);
        r = $fscanf(fd, "%h", host_lane1_sync);
        r = $fscanf(fd, "%h", host_lane1_sync_mask);
        r = $fscanf(fd, "%h", host_lane1_data_pin);
        r = $fscanf(fd, "%h", host_lane1_lsb_first);
        r = $fscanf(fd, "%h", host_lane1_readback);
        r = $fscanf(fd, "%h", host_lane1_frame_bits);
        r = $fscanf(fd, "%h", host_lane1_skip);
        r = $fscanf(fd, "%h", host_lane1_len_en);
        r = $fscanf(fd, "%h", host_lane1_len_pos);
        r = $fscanf(fd, "%h", host_lane1_len_max);
        r = $fscanf(fd, "%h", host_lane1_crc_resid);
        r = $fscanf(fd, "%h", host_lane1_ck_en);
        r = $fscanf(fd, "%h", host_lane1_cpol);
        r = $fscanf(fd, "%h", host_lane1_cpha);
        r = $fscanf(fd, "%h", host_lane1_samp_lane);
        r = $fscanf(fd, "%h", host_lane1_samp_dly);
        r = $fscanf(fd, "%h", host_lane1_align);
        r = $fscanf(fd, "%h", host_pin_src);
        r = $fscanf(fd, "%h", host_pin_src_hi);
        r = $fscanf(fd, "%h", host_cov_re);
        r = $fscanf(fd, "%h", host_lane_we);
        r = $fscanf(fd, "%h", host_err_clear);
        r = $fscanf(fd, "%h", host_verify);
        r = $fscanf(fd, "%h", host_crc_expect);
        r = $fscanf(fd, "%h", host_crc_expect_we);
        r = $fscanf(fd, "%h", host_rx_wm);
        r = $fscanf(fd, "%h", host_tx_wm);
        r = $fscanf(fd, "%h", host_tx_wm_en);
        r = $fscanf(fd, "%h", host_drop_clear);
        r = $fscanf(fd, "%h", host_rx_to_tx);
        r = $fscanf(fd, "%h", host_rx_commit);
        r = $fscanf(fd, "%h", host_cnt_updown);
        r = $fscanf(fd, "%h", host_cnt_a);
        r = $fscanf(fd, "%h", host_cnt_b);
        r = $fscanf(fd, "%h", host_crc_cfg);
        r = $fscanf(fd, "%h", host_rx_group);
        r = $fscanf(fd, "%h", host_rx_map);
        r = $fscanf(fd, "%h", host_keep_chg);
        r = $fscanf(fd, "%h", host_stress_mode);
        r = $fscanf(fd, "%h", host_stress_mode_b);
        r = $fscanf(fd, "%h", host_rx_inv);
        r = $fscanf(fd, "%h", host_par_run);
        r = $fscanf(fd, "%h", host_pre_entry);
        r = $fscanf(fd, "%h", host_trace_en);
        r = $fscanf(fd, "%h", host_trace_wrap);
        r = $fscanf(fd, "%h", host_trace_mask);
        r = $fscanf(fd, "%h", host_match8);
        r = $fscanf(fd, "%h", host_match_b);
        r = $fscanf(fd, "%h", host_match_mask);
        r = $fscanf(fd, "%h", host_spec_locs_we);
        r = $fscanf(fd, "%h", host_spec_locs);
        r = $fscanf(fd, "%h", host_main_locs_we);
        r = $fscanf(fd, "%h", host_main_locs);
        r = $fscanf(fd, "%h", host_base_b_we);
        r = $fscanf(fd, "%h", host_main_b_we);
        r = $fscanf(fd, "%h", host_pkt0_en);
        r = $fscanf(fd, "%h", host_pkt0_start);
        r = $fscanf(fd, "%h", host_pkt0_len);
        r = $fscanf(fd, "%h", host_pkt1_en);
        r = $fscanf(fd, "%h", host_pkt1_start);
        r = $fscanf(fd, "%h", host_pkt1_len);
        r = $fscanf(fd, "%h", host_pkt_req);
        r = $fscanf(fd, "%h", host_pkt_we);
        r = $fscanf(fd, "%h", host_pkt_addr);
        r = $fscanf(fd, "%h", host_pkt_wdata);
        r = $fscanf(fd, "%h", host_tbl_en);
        r = $fscanf(fd, "%h", host_tbl_ro);
        r = $fscanf(fd, "%h", host_tbl_size);
        r = $fscanf(fd, "%h", host_tbl_base);
        r = $fscanf(fd, "%h", host_tbl_we);
        r = $fscanf(fd, "%h", host_dual);
        r = $fscanf(fd, "%h", host_halt_both);
        r = $fscanf(fd, "%h", host_cov_wait);
        r = $fscanf(fd, "%h", host_role_b);
        r = $fscanf(fd, "%h", host_start_loc_b);
        r = $fscanf(fd, "%h", host_recover_loc_b);
        r = $fscanf(fd, "%h", host_own);
        r = $fscanf(fd, "%h", host_owners);
        r = $fscanf(fd, "%h", host_two_we);
        r = $fscanf(fd, "%h", host_alt_a);
        r = $fscanf(fd, "%h", host_alt_b);
        r = $fscanf(fd, "%h", host_out_sel);
        r = $fscanf(fd, "%h", host_wire_own);
        r = $fscanf(fd, "%h", exp_pins_out);
        r = $fscanf(fd, "%h", exp_pins_oe);
        r = $fscanf(fd, "%h", exp_uo_on);
        r = $fscanf(fd, "%h", exp_uo_val);
        r = $fscanf(fd, "%h", exp_st_running);
        r = $fscanf(fd, "%h", exp_st_in_entry);
        r = $fscanf(fd, "%h", exp_st_cur_loc);
        r = $fscanf(fd, "%h", exp_st_accepting);
        r = $fscanf(fd, "%h", exp_st_taken);
        r = $fscanf(fd, "%h", exp_st_taken_edge);
        r = $fscanf(fd, "%h", exp_st_viol);
        r = $fscanf(fd, "%h", exp_st_viol_kind);
        r = $fscanf(fd, "%h", exp_st_timestamp);
        r = $fscanf(fd, "%h", exp_st_tx_full);
        r = $fscanf(fd, "%h", exp_st_tx_empty);
        r = $fscanf(fd, "%h", exp_st_rx_data);
        r = $fscanf(fd, "%h", exp_st_rx_empty);
        r = $fscanf(fd, "%h", exp_st_vlog_data);
        r = $fscanf(fd, "%h", exp_st_vlog_empty);
        r = $fscanf(fd, "%h", exp_st_cov_rdata);
        r = $fscanf(fd, "%h", exp_st_irq);
        r = $fscanf(fd, "%h", exp_st_halted_viol);
        r = $fscanf(fd, "%h", exp_st_rx_overflow);
        r = $fscanf(fd, "%h", exp_st_vlog_overflow);
        r = $fscanf(fd, "%h", exp_st_cov_overrun);
        r = $fscanf(fd, "%h", exp_st_host_err);
        r = $fscanf(fd, "%h", exp_st_host_err_cause);
        r = $fscanf(fd, "%h", exp_st_lane_active);
        r = $fscanf(fd, "%h", exp_st_image_valid);
        r = $fscanf(fd, "%h", exp_st_verify_busy);
        r = $fscanf(fd, "%h", exp_st_tx_collision);
        r = $fscanf(fd, "%h", exp_st_tx_underrun);
        r = $fscanf(fd, "%h", exp_st_digest);
        r = $fscanf(fd, "%h", exp_st_trip);
        r = $fscanf(fd, "%h", exp_st_drops);
        r = $fscanf(fd, "%h", exp_st_lane_status);
        r = $fscanf(fd, "%h", exp_st_pkt_busy);
        r = $fscanf(fd, "%h", exp_st_pkt_rdata);
        r = $fscanf(fd, "%h", exp_st_pkt_cnt);
        r = $fscanf(fd, "%h", exp_st_cnt);
        r = $fscanf(fd, "%h", exp_st_crc);
        r = $fscanf(fd, "%h", exp_st_spec_locs);
        r = $fscanf(fd, "%h", exp_st_main_locs);
        r = $fscanf(fd, "%h", exp_st_base_b);
        r = $fscanf(fd, "%h", exp_st_main_b);
        r = $fscanf(fd, "%h", exp_st_trace_ptr);
        r = $fscanf(fd, "%h", exp_st_trace_full);
        r = $fscanf(fd, "%h", exp_st_trace_wrapped);
        r = $fscanf(fd, "%h", exp_st_tbl_late);
        r = $fscanf(fd, "%h", exp_st_tbl_drops);
        r = $fscanf(fd, "%h", exp_st_busy);
        r = $fscanf(fd, "%h", exp_st_running_b);
        r = $fscanf(fd, "%h", exp_st_halted_viol_b);
        r = $fscanf(fd, "%h", exp_st_accepting_b);
        r = $fscanf(fd, "%h", exp_st_in_entry_b);
        r = $fscanf(fd, "%h", exp_st_cur_loc_b);
        r = $fscanf(fd, "%h", exp_st_own_err);
        r = $fscanf(fd, "%h", exp_st_own_err_what);
        tick; cyc = cyc + 1;
        if (pins_out !== exp_pins_out) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: pins_out = %h, expected %h", cyc, pins_out, exp_pins_out); end
        if (pins_oe !== exp_pins_oe) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: pins_oe = %h, expected %h", cyc, pins_oe, exp_pins_oe); end
        if (uo_on !== exp_uo_on) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: uo_on = %h, expected %h", cyc, uo_on, exp_uo_on); end
        if (uo_val !== exp_uo_val) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: uo_val = %h, expected %h", cyc, uo_val, exp_uo_val); end
        if (st_running !== exp_st_running) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_running = %h, expected %h", cyc, st_running, exp_st_running); end
        if (st_in_entry !== exp_st_in_entry) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_in_entry = %h, expected %h", cyc, st_in_entry, exp_st_in_entry); end
        if (st_cur_loc !== exp_st_cur_loc) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_cur_loc = %h, expected %h", cyc, st_cur_loc, exp_st_cur_loc); end
        if (st_accepting !== exp_st_accepting) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_accepting = %h, expected %h", cyc, st_accepting, exp_st_accepting); end
        if (st_taken !== exp_st_taken) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_taken = %h, expected %h", cyc, st_taken, exp_st_taken); end
        if (st_taken_edge !== exp_st_taken_edge) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_taken_edge = %h, expected %h", cyc, st_taken_edge, exp_st_taken_edge); end
        if (st_viol !== exp_st_viol) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_viol = %h, expected %h", cyc, st_viol, exp_st_viol); end
        if (st_viol_kind !== exp_st_viol_kind) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_viol_kind = %h, expected %h", cyc, st_viol_kind, exp_st_viol_kind); end
        if (st_timestamp !== exp_st_timestamp) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_timestamp = %h, expected %h", cyc, st_timestamp, exp_st_timestamp); end
        if (st_tx_full !== exp_st_tx_full) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_tx_full = %h, expected %h", cyc, st_tx_full, exp_st_tx_full); end
        if (st_tx_empty !== exp_st_tx_empty) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_tx_empty = %h, expected %h", cyc, st_tx_empty, exp_st_tx_empty); end
        if (st_rx_data !== exp_st_rx_data) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_rx_data = %h, expected %h", cyc, st_rx_data, exp_st_rx_data); end
        if (st_rx_empty !== exp_st_rx_empty) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_rx_empty = %h, expected %h", cyc, st_rx_empty, exp_st_rx_empty); end
        if (st_vlog_data !== exp_st_vlog_data) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_vlog_data = %h, expected %h", cyc, st_vlog_data, exp_st_vlog_data); end
        if (st_vlog_empty !== exp_st_vlog_empty) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_vlog_empty = %h, expected %h", cyc, st_vlog_empty, exp_st_vlog_empty); end
        if (st_cov_rdata !== exp_st_cov_rdata) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_cov_rdata = %h, expected %h", cyc, st_cov_rdata, exp_st_cov_rdata); end
        if (st_irq !== exp_st_irq) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_irq = %h, expected %h", cyc, st_irq, exp_st_irq); end
        if (st_halted_viol !== exp_st_halted_viol) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_halted_viol = %h, expected %h", cyc, st_halted_viol, exp_st_halted_viol); end
        if (st_rx_overflow !== exp_st_rx_overflow) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_rx_overflow = %h, expected %h", cyc, st_rx_overflow, exp_st_rx_overflow); end
        if (st_vlog_overflow !== exp_st_vlog_overflow) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_vlog_overflow = %h, expected %h", cyc, st_vlog_overflow, exp_st_vlog_overflow); end
        if (st_cov_overrun !== exp_st_cov_overrun) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_cov_overrun = %h, expected %h", cyc, st_cov_overrun, exp_st_cov_overrun); end
        if (st_host_err !== exp_st_host_err) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_host_err = %h, expected %h", cyc, st_host_err, exp_st_host_err); end
        if (st_host_err_cause !== exp_st_host_err_cause) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_host_err_cause = %h, expected %h", cyc, st_host_err_cause, exp_st_host_err_cause); end
        if (st_lane_active !== exp_st_lane_active) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_lane_active = %h, expected %h", cyc, st_lane_active, exp_st_lane_active); end
        if (st_image_valid !== exp_st_image_valid) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_image_valid = %h, expected %h", cyc, st_image_valid, exp_st_image_valid); end
        if (st_verify_busy !== exp_st_verify_busy) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_verify_busy = %h, expected %h", cyc, st_verify_busy, exp_st_verify_busy); end
        if (st_tx_collision !== exp_st_tx_collision) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_tx_collision = %h, expected %h", cyc, st_tx_collision, exp_st_tx_collision); end
        if (st_tx_underrun !== exp_st_tx_underrun) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_tx_underrun = %h, expected %h", cyc, st_tx_underrun, exp_st_tx_underrun); end
        if (st_digest !== exp_st_digest) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_digest = %h, expected %h", cyc, st_digest, exp_st_digest); end
        if (st_trip !== exp_st_trip) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_trip = %h, expected %h", cyc, st_trip, exp_st_trip); end
        if (st_drops !== exp_st_drops) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_drops = %h, expected %h", cyc, st_drops, exp_st_drops); end
        if (st_lane_status !== exp_st_lane_status) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_lane_status = %h, expected %h", cyc, st_lane_status, exp_st_lane_status); end
        if (st_pkt_busy !== exp_st_pkt_busy) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_pkt_busy = %h, expected %h", cyc, st_pkt_busy, exp_st_pkt_busy); end
        if (st_pkt_rdata !== exp_st_pkt_rdata) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_pkt_rdata = %h, expected %h", cyc, st_pkt_rdata, exp_st_pkt_rdata); end
        if (st_pkt_cnt !== exp_st_pkt_cnt) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_pkt_cnt = %h, expected %h", cyc, st_pkt_cnt, exp_st_pkt_cnt); end
        if (st_cnt !== exp_st_cnt) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_cnt = %h, expected %h", cyc, st_cnt, exp_st_cnt); end
        if (st_crc !== exp_st_crc) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_crc = %h, expected %h", cyc, st_crc, exp_st_crc); end
        if (st_spec_locs !== exp_st_spec_locs) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_spec_locs = %h, expected %h", cyc, st_spec_locs, exp_st_spec_locs); end
        if (st_main_locs !== exp_st_main_locs) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_main_locs = %h, expected %h", cyc, st_main_locs, exp_st_main_locs); end
        if (st_base_b !== exp_st_base_b) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_base_b = %h, expected %h", cyc, st_base_b, exp_st_base_b); end
        if (st_main_b !== exp_st_main_b) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_main_b = %h, expected %h", cyc, st_main_b, exp_st_main_b); end
        if (st_trace_ptr !== exp_st_trace_ptr) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_trace_ptr = %h, expected %h", cyc, st_trace_ptr, exp_st_trace_ptr); end
        if (st_trace_full !== exp_st_trace_full) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_trace_full = %h, expected %h", cyc, st_trace_full, exp_st_trace_full); end
        if (st_trace_wrapped !== exp_st_trace_wrapped) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_trace_wrapped = %h, expected %h", cyc, st_trace_wrapped, exp_st_trace_wrapped); end
        if (st_tbl_late !== exp_st_tbl_late) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_tbl_late = %h, expected %h", cyc, st_tbl_late, exp_st_tbl_late); end
        if (st_tbl_drops !== exp_st_tbl_drops) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_tbl_drops = %h, expected %h", cyc, st_tbl_drops, exp_st_tbl_drops); end
        if (st_busy !== exp_st_busy) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_busy = %h, expected %h", cyc, st_busy, exp_st_busy); end
        if (st_running_b !== exp_st_running_b) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_running_b = %h, expected %h", cyc, st_running_b, exp_st_running_b); end
        if (st_halted_viol_b !== exp_st_halted_viol_b) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_halted_viol_b = %h, expected %h", cyc, st_halted_viol_b, exp_st_halted_viol_b); end
        if (st_accepting_b !== exp_st_accepting_b) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_accepting_b = %h, expected %h", cyc, st_accepting_b, exp_st_accepting_b); end
        if (st_in_entry_b !== exp_st_in_entry_b) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_in_entry_b = %h, expected %h", cyc, st_in_entry_b, exp_st_in_entry_b); end
        if (st_cur_loc_b !== exp_st_cur_loc_b) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_cur_loc_b = %h, expected %h", cyc, st_cur_loc_b, exp_st_cur_loc_b); end
        if (st_own_err !== exp_st_own_err) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_own_err = %h, expected %h", cyc, st_own_err, exp_st_own_err); end
        if (st_own_err_what !== exp_st_own_err_what) begin errors = errors + 1; if (errors < 10) $display("cycle %0d: st_own_err_what = %h, expected %h", cyc, st_own_err_what, exp_st_own_err_what); end
      end
    end
    if (errors == 0) $display("PASS: generated Verilog matches Hardcaml on %0d cycles", cyc);
    else $display("FAIL: %0d mismatches", errors);
    $finish;
  end
endmodule
