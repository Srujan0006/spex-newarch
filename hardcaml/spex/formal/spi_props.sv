// Formal properties of the host SPI port (src/host_spi.ml), on out/spex_host_spi.v alone
// (F-06, 2026-12-18). Run by formal/prove_spi.sh, one group per run (`ifdef S<n>).
//
// The reference below decodes each frame from the raw pins as the host_spi.ml header comment
// and ENGINE.md describe it: mode 0 (MOSI sampled on SCK rising), CS_n low starts a frame,
// a command byte {read 7, space 2:0}, a 16-bit address MSB first, then data bytes with
// auto-increment (violation log: byte 5 wraps to byte 0 of the next entry). The port passes
// CS_n, SCK and MOSI through 2-flop synchronisers and registers its strobes; the reference
// reads the pins through its own 2-cycle delay (dcs, dsck, dmosi), so a byte it completes in
// cycle t is the port's strobe in t + 1 (e1 below). The CSR space decodes all 16 address bits (version 3; until then bits 5:0).
// Everything else is free: the engine status inputs and the pins. S1-S4 need no timing rule
// on SCK; S5 (what the host samples on MISO) assumes the host rule of host_spi.ml and the
// datasheet: at least 4 engine cycles between any two SCK or CS_n changes (SCK <= clk / 8), mode 0.
// Not covered: the data a read returns (MISO is checked during the header only).
module spi_props (
    input clock, input cs_n, input sck, input mosi,
  input [7:0] st_pkt_rdata,
  input [7:0] st_rx_data,
  input [47:0] st_vlog_data,
  input [31:0] st_cov_rdata,
  input [15:0] st_crc,
  input [7:0] st_cnt,
  input [23:0] st_pkt_cnt,
  input [39:0] st_drops,
  input [7:0] st_trace_ptr,
  input st_trace_full,
  input st_trace_wrapped,
  input st_tx_underrun,
  input st_tbl_late,
  input [3:0] st_tbl_drops,
  input [31:0] st_digest,
  input [3:0] st_trip,
  input [6:0] st_spec_locs,
  input st_tx_collision,
  input st_verify_busy,
  input st_image_valid,
  input [15:0] st_lane_status,
  input [31:0] st_timestamp,
  input [5:0] st_cur_loc,
  input [2:0] st_host_err_cause,
  input st_host_err,
  input st_tx_empty,
  input st_cov_overrun,
  input st_vlog_overflow,
  input st_rx_overflow,
  input st_in_entry,
  input st_tx_full,
  input st_vlog_empty,
  input st_rx_empty,
  input st_accepting,
  input st_irq,
  input st_halted_viol,
  input st_running,
  input st_busy,  // either context runs (Two contexts, rule 11)
  input [1:0] st_lane_active,
  input st_pkt_busy,
  input st_taken,
  input [1:0] st_taken_edge,
  input st_viol,
  input [1:0] st_viol_kind
);
    reg init = 1'b1;
    always @(posedge clock) init <= 1'b0;
  wire host_start;
  wire host_stop;
  wire [1:0] host_role;
  wire [5:0] host_start_loc;
  wire [5:0] host_recover_loc;
  wire host_cover_en;
  wire [7:0] host_open_drain;
  wire [7:0] host_match_addr, host_match_b, host_match_mask; wire host_match8;  // V3
  wire host_irq_ack;
  wire host_rec_we;
  wire [11:0] host_rec_waddr;
  wire [7:0] host_rec_wdata;
  wire host_tx_push;
  wire [7:0] host_tx_data;
  wire host_tx_mark;
  wire host_rx_pop;
  wire host_vlog_pop;
  wire [7:0] host_cov_addr;
  wire host_cov_we;
  wire [31:0] host_cov_wdata;
  wire host_lane0_dir;
  wire [15:0] host_lane0_div_int;
  wire [7:0] host_lane0_div_frac;
  wire host_lane0_clk_pin_en;
  wire [2:0] host_lane0_clk_pin;
  wire host_lane0_clk_edge;
  wire [1:0] host_lane0_code;
  wire [1:0] host_lane0_stuff;
  wire [2:0] host_lane0_stuff_len;
  wire [31:0] host_lane0_poly;
  wire [31:0] host_lane0_init;
  wire [5:0] host_lane0_crc_width;
  wire host_lane0_crc_inv;
  wire [15:0] host_lane0_sync;
  wire [15:0] host_lane0_sync_mask;
  wire [2:0] host_lane0_data_pin;
  wire host_lane0_lsb_first;
  wire host_lane0_readback;
  wire [15:0] host_lane0_frame_bits;
  wire [5:0] host_lane0_skip;
  wire host_lane0_len_en;
  wire [5:0] host_lane0_len_pos;
  wire [3:0] host_lane0_len_max;
  wire host_lane0_crc_resid;
  wire host_lane0_ck_en, host_lane0_cpol, host_lane0_cpha, host_lane0_samp_lane;  // V2
  wire host_lane0_align;
  wire [2:0] host_lane0_samp_dly;
  wire host_lane1_dir;
  wire [15:0] host_lane1_div_int;
  wire [7:0] host_lane1_div_frac;
  wire host_lane1_clk_pin_en;
  wire [2:0] host_lane1_clk_pin;
  wire host_lane1_clk_edge;
  wire [1:0] host_lane1_code;
  wire [1:0] host_lane1_stuff;
  wire [2:0] host_lane1_stuff_len;
  wire [31:0] host_lane1_poly;
  wire [31:0] host_lane1_init;
  wire [5:0] host_lane1_crc_width;
  wire host_lane1_crc_inv;
  wire [15:0] host_lane1_sync;
  wire [15:0] host_lane1_sync_mask;
  wire [2:0] host_lane1_data_pin;
  wire host_lane1_lsb_first;
  wire host_lane1_readback;
  wire [15:0] host_lane1_frame_bits;
  wire [5:0] host_lane1_skip;
  wire host_lane1_len_en;
  wire [5:0] host_lane1_len_pos;
  wire [3:0] host_lane1_len_max;
  wire host_lane1_crc_resid;
  wire host_lane1_ck_en, host_lane1_cpol, host_lane1_cpha, host_lane1_samp_lane;  // V2
  wire host_lane1_align;
  wire [2:0] host_lane1_samp_dly;
  wire [23:0] host_pin_src;
  wire [7:0] host_pin_src_hi;
  wire host_cov_re;
  wire [1:0] host_lane_we;
  wire host_err_clear;
  wire host_verify;
  wire [31:0] host_crc_expect;
  wire host_crc_expect_we;
  wire [4:0] host_rx_wm;
  wire [4:0] host_tx_wm;
  wire host_tx_wm_en;
  wire host_drop_clear;
  wire host_rx_to_tx;
  wire host_rx_commit;
  wire host_cnt_updown;
  wire [7:0] host_cnt_a;
  wire [7:0] host_cnt_b;
  wire [2:0] host_crc_cfg;
  wire [4:0] host_rx_group;
  wire host_keep_chg;
  wire host_rx_inv, host_par_run, host_pre_entry;
  wire host_trace_en, host_trace_wrap;
  wire [7:0] host_trace_mask;
  wire [39:0] host_rx_map;
  integer m8;
  wire host_spec_locs_we;
  wire [6:0] host_spec_locs;
  wire host_tbl_en, host_tbl_ro, host_tbl_we; wire [3:0] host_tbl_size; wire [7:0] host_tbl_base;
  wire host_pkt0_en;
  wire [11:0] host_pkt0_start;
  wire [11:0] host_pkt0_len;
  wire host_pkt1_en;
  wire [11:0] host_pkt1_start;
  wire [11:0] host_pkt1_len;
  wire host_pkt_req;
  wire host_pkt_we;
  wire [11:0] host_pkt_addr;
  wire [7:0] host_pkt_wdata;
  wire miso;
  wire [1:0] dbg_sel;
    wire [7:0] host_alt_a, host_alt_b; wire [15:0] host_out_sel; wire [2:0] host_wire_own;  // F3
    wire host_dual, host_halt_both, host_cov_wait, host_two_we; wire [1:0] host_role_b; wire [7:0] host_own;
    wire [5:0] host_start_loc_b, host_recover_loc_b, host_owners;
    spex_host_spi dut (.st_busy(st_busy), .host_dual(host_dual), .host_halt_both(host_halt_both), .host_cov_wait(host_cov_wait), .host_role_b(host_role_b), .host_start_loc_b(host_start_loc_b), .host_recover_loc_b(host_recover_loc_b), .host_own(host_own), .host_owners(host_owners), .host_two_we(host_two_we), .host_alt_a(host_alt_a), .host_alt_b(host_alt_b), .host_out_sel(host_out_sel), .host_wire_own(host_wire_own), .host_tbl_en(host_tbl_en), .host_tbl_ro(host_tbl_ro), .host_tbl_size(host_tbl_size), .host_tbl_base(host_tbl_base), .host_tbl_we(host_tbl_we), .st_tbl_late(st_tbl_late), .st_tbl_drops(st_tbl_drops), .host_lane0_align(host_lane0_align), .host_lane1_align(host_lane1_align), .host_match8(host_match8), .host_match_b(host_match_b), .host_match_mask(host_match_mask), .clock(clock), .clear(init), .cs_n(cs_n), .sck(sck), .mosi(mosi), .st_pkt_rdata(st_pkt_rdata), .st_rx_data(st_rx_data), .st_vlog_data(st_vlog_data), .st_cov_rdata(st_cov_rdata), .st_crc(st_crc), .st_cnt(st_cnt), .st_pkt_cnt(st_pkt_cnt), .st_drops(st_drops), .st_spec_locs(st_spec_locs), .st_tx_collision(st_tx_collision), .st_verify_busy(st_verify_busy), .st_image_valid(st_image_valid), .st_lane_status(st_lane_status), .st_timestamp(st_timestamp), .st_cur_loc(st_cur_loc), .st_host_err_cause(st_host_err_cause), .st_host_err(st_host_err), .st_tx_empty(st_tx_empty), .st_cov_overrun(st_cov_overrun), .st_vlog_overflow(st_vlog_overflow), .st_rx_overflow(st_rx_overflow), .st_in_entry(st_in_entry), .st_tx_full(st_tx_full), .st_vlog_empty(st_vlog_empty), .st_rx_empty(st_rx_empty), .st_accepting(st_accepting), .st_irq(st_irq), .st_halted_viol(st_halted_viol), .st_running(st_running), .st_lane_active(st_lane_active), .st_pkt_busy(st_pkt_busy), .st_taken(st_taken), .st_taken_edge(st_taken_edge), .st_viol(st_viol), .st_viol_kind(st_viol_kind), .host_start(host_start), .host_stop(host_stop), .host_role(host_role), .host_start_loc(host_start_loc), .host_recover_loc(host_recover_loc), .host_cover_en(host_cover_en), .host_open_drain(host_open_drain), .host_match_addr(host_match_addr), .host_irq_ack(host_irq_ack), .host_rec_we(host_rec_we), .host_rec_waddr(host_rec_waddr), .host_rec_wdata(host_rec_wdata), .host_tx_push(host_tx_push), .host_tx_data(host_tx_data), .host_tx_mark(host_tx_mark), .host_rx_pop(host_rx_pop), .host_vlog_pop(host_vlog_pop), .host_cov_addr(host_cov_addr), .host_cov_we(host_cov_we), .host_cov_wdata(host_cov_wdata), .host_lane0_dir(host_lane0_dir), .host_lane0_div_int(host_lane0_div_int), .host_lane0_div_frac(host_lane0_div_frac), .host_lane0_clk_pin_en(host_lane0_clk_pin_en), .host_lane0_clk_pin(host_lane0_clk_pin), .host_lane0_clk_edge(host_lane0_clk_edge), .host_lane0_code(host_lane0_code), .host_lane0_stuff(host_lane0_stuff), .host_lane0_stuff_len(host_lane0_stuff_len), .host_lane0_poly(host_lane0_poly), .host_lane0_init(host_lane0_init), .host_lane0_crc_width(host_lane0_crc_width), .host_lane0_crc_inv(host_lane0_crc_inv), .host_lane0_sync(host_lane0_sync), .host_lane0_sync_mask(host_lane0_sync_mask), .host_lane0_data_pin(host_lane0_data_pin), .host_lane0_lsb_first(host_lane0_lsb_first), .host_lane0_readback(host_lane0_readback), .host_lane0_frame_bits(host_lane0_frame_bits), .host_lane0_skip(host_lane0_skip), .host_lane0_len_en(host_lane0_len_en), .host_lane0_len_pos(host_lane0_len_pos), .host_lane0_len_max(host_lane0_len_max), .host_lane0_crc_resid(host_lane0_crc_resid), .host_lane1_dir(host_lane1_dir), .host_lane1_div_int(host_lane1_div_int), .host_lane1_div_frac(host_lane1_div_frac), .host_lane1_clk_pin_en(host_lane1_clk_pin_en), .host_lane1_clk_pin(host_lane1_clk_pin), .host_lane1_clk_edge(host_lane1_clk_edge), .host_lane1_code(host_lane1_code), .host_lane1_stuff(host_lane1_stuff), .host_lane1_stuff_len(host_lane1_stuff_len), .host_lane1_poly(host_lane1_poly), .host_lane1_init(host_lane1_init), .host_lane1_crc_width(host_lane1_crc_width), .host_lane1_crc_inv(host_lane1_crc_inv), .host_lane1_sync(host_lane1_sync), .host_lane1_sync_mask(host_lane1_sync_mask), .host_lane1_data_pin(host_lane1_data_pin), .host_lane1_lsb_first(host_lane1_lsb_first), .host_lane1_readback(host_lane1_readback), .host_lane1_frame_bits(host_lane1_frame_bits), .host_lane1_skip(host_lane1_skip), .host_lane1_len_en(host_lane1_len_en), .host_lane1_len_pos(host_lane1_len_pos), .host_lane1_len_max(host_lane1_len_max), .host_lane1_crc_resid(host_lane1_crc_resid), .host_pin_src(host_pin_src), .host_pin_src_hi(host_pin_src_hi), .host_lane0_ck_en(host_lane0_ck_en), .host_lane0_cpol(host_lane0_cpol), .host_lane0_cpha(host_lane0_cpha), .host_lane0_samp_lane(host_lane0_samp_lane), .host_lane0_samp_dly(host_lane0_samp_dly), .host_lane1_ck_en(host_lane1_ck_en), .host_lane1_cpol(host_lane1_cpol), .host_lane1_cpha(host_lane1_cpha), .host_lane1_samp_lane(host_lane1_samp_lane), .host_lane1_samp_dly(host_lane1_samp_dly), .host_cov_re(host_cov_re), .host_lane_we(host_lane_we), .host_err_clear(host_err_clear), .host_verify(host_verify), .host_crc_expect(host_crc_expect), .host_crc_expect_we(host_crc_expect_we), .host_rx_wm(host_rx_wm), .host_tx_wm(host_tx_wm), .host_tx_wm_en(host_tx_wm_en), .host_drop_clear(host_drop_clear), .host_rx_to_tx(host_rx_to_tx), .host_rx_commit(host_rx_commit), .host_cnt_updown(host_cnt_updown), .host_cnt_a(host_cnt_a), .host_cnt_b(host_cnt_b), .host_crc_cfg(host_crc_cfg), .host_rx_group(host_rx_group), .host_keep_chg(host_keep_chg), .host_rx_inv(host_rx_inv), .host_par_run(host_par_run), .host_pre_entry(host_pre_entry), .host_trace_en(host_trace_en), .host_trace_wrap(host_trace_wrap), .host_trace_mask(host_trace_mask), .st_trace_ptr(st_trace_ptr), .st_trace_full(st_trace_full), .st_trace_wrapped(st_trace_wrapped), .host_rx_map(host_rx_map), .st_tx_underrun(st_tx_underrun), .st_digest(st_digest), .st_trip(st_trip), .host_spec_locs_we(host_spec_locs_we), .host_spec_locs(host_spec_locs), .host_pkt0_en(host_pkt0_en), .host_pkt0_start(host_pkt0_start), .host_pkt0_len(host_pkt0_len), .host_pkt1_en(host_pkt1_en), .host_pkt1_start(host_pkt1_start), .host_pkt1_len(host_pkt1_len), .host_pkt_req(host_pkt_req), .host_pkt_we(host_pkt_we), .host_pkt_addr(host_pkt_addr), .host_pkt_wdata(host_pkt_wdata), .miso(miso), .dbg_sel(dbg_sel));

    // ---- reference decoder, on the pins delayed by 2 cycles (reset: CS_n high, SCK low) ----
    reg dcs1 = 1'b1, dcs = 1'b1, dsck1 = 1'b0, dsck = 1'b0, dmosi1 = 1'b0, dmosi = 1'b0;
    always @(posedge clock) begin
        if (init) begin dcs1 <= 1'b1; dcs <= 1'b1; dsck1 <= 1'b0; dsck <= 1'b0; dmosi1 <= 1'b0; dmosi <= 1'b0; end
        else begin dcs1 <= cs_n; dcs <= dcs1; dsck1 <= sck; dsck <= dsck1; dmosi1 <= mosi; dmosi <= dmosi1; end
    end
    reg rcs = 1'b1, rsck = 1'b0;
    reg [2:0] rbit = 3'd0; reg [1:0] ridx = 2'd0; reg [7:0] rcmd = 8'd0; reg [15:0] raddr = 16'd0; reg [6:0] rsh = 7'd0;
    wire rrise = !dcs && dsck && !rsck;
    wire rcs_fall = rcs && !dcs;
    wire [7:0] rbyte = {rsh, dmosi};
    wire ev = rrise && rbit == 3'd7 && ridx == 2'd3;      // a data byte completes
    wire ev_wr = !rcmd[7]; wire [2:0] ev_sp = rcmd[2:0];
    always @(posedge clock) begin
        rcs <= init ? 1'b1 : dcs; rsck <= init ? 1'b0 : dsck;
        if (rrise) begin
            rbit <= rbit + 3'd1; rsh <= rbyte[6:0];
            if (rbit == 3'd7) begin
                if (ridx != 2'd3) ridx <= ridx + 2'd1;
                if (ridx == 2'd0) rcmd <= rbyte;
                if (ridx == 2'd1) raddr[15:8] <= rbyte;
                if (ridx == 2'd2) raddr[7:0] <= rbyte;
                if (ridx == 2'd3) raddr <= (ev_sp == 3'd3 && raddr[2:0] == 3'd5) ? {raddr[15:3], 3'd0} : raddr + 16'd1;
            end
        end
        if (rcs_fall) begin rbit <= 3'd0; ridx <= 2'd0; rcmd <= 8'd0; end
    end
    // the event, one cycle on (when the port's strobes show it)
    reg e3 = 0, w3 = 0; reg [2:0] s3 = 0; reg [15:0] a3 = 0; reg [7:0] d3 = 0;
    always @(posedge clock) begin e3 <= ev && !init; w3 <= ev_wr; s3 <= ev_sp; a3 <= raddr; d3 <= rbyte; end
    wire wr3 = e3 && w3, rd3 = e3 && !w3;
    wire csr3 = wr3 && s3 == 3'd0;
    function wr_csr(input [6:0] x); wr_csr = csr3 && a3 == {9'd0, x}; endfunction
    reg settled = 1'b0;
    always @(posedge clock) settled <= !init;

`ifdef S6
    // S6: a start is its own SPI command (3 header bytes and the data byte: 32 rising SCK edges, each 2 cycles or more), so at least 63 cycles pass
    // from a request to the packet port to the next start, and at least 48 from a start to the next request (a read asks after its header).
    // Both are exact: 64 and 49 have counterexamples. So no host request waits when a start comes (P34: granted within 21 cycles).
    reg [8:0] since_req = 9'd511, since_start = 9'd511;  // cycles since, 511 = 511 or more
    // S6_HALF: SCK's shortest half period in cycles (1 in the default run: any SCK the pins can carry; 4 = the allowed clk / 8)
    reg [2:0] held = 3'd7; reg ps6 = 1'b0;
    always @(posedge clock) begin ps6 <= sck; held <= init ? 3'd7 : sck != ps6 ? 3'd1 : held == 3'd7 ? 3'd7 : held + 3'd1; end
    always @* if (held < `S6_HALF) assume (sck == ps6);
    always @(posedge clock) begin
        since_req <= init ? 9'd511 : host_pkt_req ? 9'd1 : since_req == 9'd511 ? 9'd511 : since_req + 9'd1;
        since_start <= init ? 9'd511 : host_start ? 9'd1 : since_start == 9'd511 ? 9'd511 : since_start + 9'd1;
    end
`ifdef S6_SLOW
    // the counting argument for S6_HALF = 4: n rises of a command take 8 (n - 1) cycles or more, and no request or start of an earlier command is newer.
    // lr = cycles since the decoder's last rise; n = rises of this command so far (the 24 header bits, then the bit in the data byte)
    reg [3:0] lr = 4'd15;
    always @(posedge clock) lr <= init ? 4'd15 : rrise ? 4'd1 : lr == 4'd15 ? 4'd15 : lr + 4'd1;
    wire [5:0] n6 = ridx == 2'd3 ? 6'd24 + rbit : {1'b0, ridx, rbit};
    wire [8:0] least = n6 == 0 ? 9'd0 : ({3'd0, n6} - 9'd1) * 9'd8 + lr[3:0] - (lr > 4'd8 ? lr - 4'd8 : 4'd0);
    always @* if (settled && !init) begin
        if (ridx != 2'd3 || (rcmd[2:0] != 3'd7 && !(rbit == 0 && lr < 4'd3))) if (!host_pkt_req) assert (since_req >= least);
        if (ridx != 2'd3 || !(rcmd[2:0] == 3'd0 && !rcmd[7])) if (!host_start) assert (since_start >= least);
        if (rrise && n6 != 0) assert (lr >= 4'd8);
    end
`endif
    always @* if (settled) begin
        if (host_start) assert (!host_pkt_req && since_req >= `S6_MIN);
        if (host_pkt_req) assert (since_start >= `S6_MIN_REQ);
    end
`endif

`ifdef S1
    // S1: CTRL pulses, TX FIFO pushes and the CSR registers follow the decoded writes
    always @* if (settled) begin
        assert (host_start == (wr_csr(0) && d3[0]));
        assert (host_stop == (wr_csr(0) && d3[1]));
        assert (host_irq_ack == (wr_csr(0) && d3[2]));
        assert (host_err_clear == (wr_csr(0) && d3[3]));
        assert (host_verify == (wr_csr(0) && d3[4]));
        assert (host_drop_clear == (wr_csr(0) && d3[5]));
        assert (host_tx_push == (wr3 && s3 == 3'd4));
        if (host_tx_push) assert (host_tx_data == d3 && host_tx_mark == a3[15]);
        assert (host_crc_expect_we == (wr_csr(7'h18) || wr_csr(7'h19) || wr_csr(7'h1A) || wr_csr(7'h1B)));
        assert (host_spec_locs_we == wr_csr(7'h1E));
        if (host_spec_locs_we) assert (host_spec_locs == d3[6:0]);
    end
    always @(posedge clock) if (settled && !init) begin
        if (wr_csr(1)) assert ({host_cnt_updown, host_rx_commit, dbg_sel, host_rx_to_tx, host_cover_en, host_role} == d3);
        else assert ({host_cnt_updown, host_rx_commit, dbg_sel, host_rx_to_tx, host_cover_en, host_role} == $past({host_cnt_updown, host_rx_commit, dbg_sel, host_rx_to_tx, host_cover_en, host_role}));
        if (wr_csr(2)) assert (host_start_loc == d3[5:0]); else assert (host_start_loc == $past(host_start_loc));
        if (wr_csr(3)) assert (host_recover_loc == d3[5:0]); else assert (host_recover_loc == $past(host_recover_loc));
        if (wr_csr(4)) assert (host_open_drain == d3); else assert (host_open_drain == $past(host_open_drain));
        if (wr_csr(5)) assert (host_match_addr == d3); else assert (host_match_addr == $past(host_match_addr));
        if (wr_csr(7'h0E)) assert (host_cnt_a == d3); else assert (host_cnt_a == $past(host_cnt_a));
        if (wr_csr(7'h0F)) assert (host_cnt_b == d3); else assert (host_cnt_b == $past(host_cnt_b));
        if (wr_csr(7'h2D)) assert ({host_match8, host_trace_wrap, host_trace_en, host_pre_entry, host_par_run, host_rx_inv, host_keep_chg} == {d3[7:2], d3[0]});
        else assert ({host_match8, host_trace_wrap, host_trace_en, host_pre_entry, host_par_run, host_rx_inv, host_keep_chg} == $past({host_match8, host_trace_wrap, host_trace_en, host_pre_entry, host_par_run, host_rx_inv, host_keep_chg}));
        if (wr_csr(7'h3D)) assert (host_match_b == d3); else assert (host_match_b == $past(host_match_b));  // V3
        if (wr_csr(7'h3F)) assert (host_match_mask == d3); else assert (host_match_mask == $past(host_match_mask));
        if (wr_csr(7'h2E)) assert (host_trace_mask == d3); else assert (host_trace_mask == $past(host_trace_mask));
        for (m8 = 0; m8 < 8; m8 = m8 + 1)
            if (wr_csr(7'h30 + m8[6:0])) assert (host_rx_map[5*m8 +: 5] == d3[4:0]);
            else assert (host_rx_map[5*m8 +: 5] == $past(host_rx_map[5*m8 +: 5]));
        if (wr_csr(7'h2C)) assert (host_rx_group == d3[4:0]); else assert (host_rx_group == $past(host_rx_group));
        if (wr_csr(7'h1F)) assert (host_crc_cfg == d3[2:0]); else assert (host_crc_cfg == $past(host_crc_cfg));
        if (wr_csr(7'h10)) assert (host_pin_src[7:0] == d3); else assert (host_pin_src[7:0] == $past(host_pin_src[7:0]));
        if (wr_csr(7'h3E)) assert (host_pin_src_hi == d3); else assert (host_pin_src_hi == $past(host_pin_src_hi));  // V2
        if (wr_csr(7'h1A)) assert (host_crc_expect[23:16] == d3); else assert (host_crc_expect[23:16] == $past(host_crc_expect[23:16]));
    end
    // the reset values (host_spi.ml): CNT_A 7, CNT_B 8, the RX map 1:1, everything else 0
    always @(posedge clock) if (init == 1'b0 && settled == 1'b0)
        assert (host_cnt_a == 8'd7 && host_cnt_b == 8'd8 && host_start_loc == 6'd0
                && {host_trace_wrap, host_trace_en, host_pre_entry, host_par_run, host_rx_inv} == 5'd0 && host_trace_mask == 8'hFF && host_pin_src_hi == 8'd0
                && host_match8 == 1'b0 && host_match_b == 8'd0 && host_match_mask == 8'hFF  // V3
                && host_rx_map == {5'd7, 5'd6, 5'd5, 5'd4, 5'd3, 5'd2, 5'd1, 5'd0});
`endif

`ifdef S2
    // S2: a location store byte is written at its own address as it arrives (version 3); a coverage word, little-endian, at byte 3
    // to the address that byte carried
    reg [7:0] rlast = 0; reg [31:0] rcov = 0;
    always @(posedge clock) begin
        if (ev && ev_wr && ev_sp == 3'd1) rlast <= rbyte;
        if (ev && ev_wr && ev_sp == 3'd2) rcov <= {rbyte, rcov[31:8]};
    end
    always @* if (settled) begin
        assert (host_rec_we == (wr3 && s3 == 3'd1));
        if (host_rec_we) assert (host_rec_waddr == a3[11:0] && host_rec_wdata == rlast);
        assert (host_cov_we == (wr3 && s3 == 3'd2 && a3[1:0] == 2'd3));
        if (host_cov_we) assert (host_cov_addr == a3[9:2] && host_cov_wdata == rcov);
    end
`endif

`ifdef S3
    // S3: lane configuration: each data byte in space 6 is reported for its lane (lane_we, so
    // the core can flag a refused write); the byte lands unless that lane was active
    always @* if (settled) assert (host_lane_we == ((wr3 && s3 == 3'd6) ? (a3[5] ? 2'b10 : 2'b01) : 2'b00));
    always @(posedge clock) if (settled && !init) begin
        if (wr3 && s3 == 3'd6 && !a3[5] && a3[4:0] == 5'd0 && !$past(st_lane_active[0])) assert (host_lane0_div_int[7:0] == d3);
        else assert (host_lane0_div_int[7:0] == $past(host_lane0_div_int[7:0]));
        if (wr3 && s3 == 3'd6 && a3[5] && a3[4:0] == 5'd8 && !$past(st_lane_active[1])) assert (host_lane1_poly[7:0] == d3);
        else assert (host_lane1_poly[7:0] == $past(host_lane1_poly[7:0]));
        // V2 and V4: byte 28, the clock output, the sample points and align mode
        if (wr3 && s3 == 3'd6 && !a3[5] && a3[4:0] == 5'd28 && !$past(st_lane_active[0])) assert ({host_lane0_align, host_lane0_samp_dly, host_lane0_samp_lane, host_lane0_cpha, host_lane0_cpol, host_lane0_ck_en} == d3);
        else assert ({host_lane0_align, host_lane0_samp_dly, host_lane0_samp_lane, host_lane0_cpha, host_lane0_cpol, host_lane0_ck_en} == $past({host_lane0_align, host_lane0_samp_dly, host_lane0_samp_lane, host_lane0_cpha, host_lane0_cpol, host_lane0_ck_en}));
        if (wr3 && s3 == 3'd6 && a3[5] && a3[4:0] == 5'd28 && !$past(st_lane_active[1])) assert ({host_lane1_align, host_lane1_samp_dly, host_lane1_samp_lane, host_lane1_cpha, host_lane1_cpol, host_lane1_ck_en} == d3);
        else assert ({host_lane1_align, host_lane1_samp_dly, host_lane1_samp_lane, host_lane1_cpha, host_lane1_cpol, host_lane1_ck_en} == $past({host_lane1_align, host_lane1_samp_dly, host_lane1_samp_lane, host_lane1_cpha, host_lane1_cpol, host_lane1_ck_en}));
    end
`endif

`ifdef S4
    // S4: FIFO pops: RX on each data byte read from space 5, the violation log on byte 5 of
    // space 3, once the byte that carried the entry has been sent
    always @* if (settled) begin
        assert (host_rx_pop == (rd3 && s3 == 3'd5));
        assert (host_vlog_pop == (rd3 && s3 == 3'd3 && a3[2:0] == 3'd5));
    end
`endif

`ifdef S5
    // S5: MISO as the host samples it (at its own SCK rise) during the header: STATUS, as it was
    // when the port saw CS_n fall, MSB first in the command byte; 0 in the two address bytes.
    // Host rule (assumed): at least 4 cycles between any two SCK or CS_n changes; SCK low when CS_n changes.
    reg [2:0] quiet = 3'd7; reg pcs = 1'b1, psck = 1'b0;
    wire pin_chg = cs_n != pcs || sck != psck;
    always @(posedge clock) begin
        pcs <= cs_n; psck <= sck;
        quiet <= pin_chg ? 3'd1 : (quiet == 3'd7 ? 3'd7 : quiet + 3'd1);
    end
    always @* if (quiet < 3'd4) assume (!pin_chg);
    // mode 0: SCK idles low while CS_n changes, and the two never change in the same cycle
    always @* if (cs_n != pcs) assume (!sck && !psck);
    always @* if (init) assume (cs_n && !sck);
    // the raw-pin frame position (the decoder above runs 2 cycles behind)
    reg hcs = 1'b1, hsck = 1'b0; reg [2:0] hbit = 0; reg [1:0] hidx = 0;
    wire hrise = !cs_n && sck && !hsck;
    always @(posedge clock) begin
        hcs <= init ? 1'b1 : cs_n; hsck <= init ? 1'b0 : sck;
        if (hrise) begin hbit <= hbit + 3'd1; if (hbit == 3'd7 && hidx != 2'd3) hidx <= hidx + 2'd1; end
        if (hcs && !cs_n) begin hbit <= 3'd0; hidx <= 2'd0; end
    end
    // STATUS as the port loads it: in the cycle it sees CS_n fall (the delayed fall)
    wire [7:0] stat_now = {st_running, st_halted_viol, st_irq, st_accepting, !st_rx_empty, !st_vlog_empty, st_tx_full, st_in_entry};
    reg [7:0] rstat = 8'd0;
    always @(posedge clock) if (rcs_fall) rstat <= stat_now;
    always @* if (!init && hrise) begin
        if (hidx == 2'd0) assert (miso == rstat[3'd7 - hbit]);
        if (hidx == 2'd1 || hidx == 2'd2) assert (miso == 1'b0);
    end
`endif
`ifdef S7
    // S7 (version 3; ENGINE.md, Data table, rules 1 and 5): a write to a CSR address without a register changes no setting and gives no pulse, whatever the
    // upper address bits; the table's registers follow their own addresses, only while no context runs, and tell the core of each try
    wire [641:0] all = {host_tbl_en, host_tbl_ro, host_tbl_size, host_tbl_base, host_role, host_start_loc, host_recover_loc, host_cover_en, host_open_drain, host_match_addr, host_match_b, host_match_mask, host_match8, host_lane0_dir, host_lane0_div_int, host_lane0_div_frac, host_lane0_clk_pin_en, host_lane0_clk_pin, host_lane0_clk_edge, host_lane0_code, host_lane0_stuff, host_lane0_stuff_len, host_lane0_poly, host_lane0_init, host_lane0_crc_width, host_lane0_crc_inv, host_lane0_sync, host_lane0_sync_mask, host_lane0_data_pin, host_lane0_lsb_first, host_lane0_readback, host_lane0_frame_bits, host_lane0_skip, host_lane0_len_en, host_lane0_len_pos, host_lane0_len_max, host_lane0_crc_resid, host_lane0_ck_en, host_lane0_cpol, host_lane0_cpha, host_lane0_samp_lane, host_lane0_align, host_lane0_samp_dly, host_lane1_dir, host_lane1_div_int, host_lane1_div_frac, host_lane1_clk_pin_en, host_lane1_clk_pin, host_lane1_clk_edge, host_lane1_code, host_lane1_stuff, host_lane1_stuff_len, host_lane1_poly, host_lane1_init, host_lane1_crc_width, host_lane1_crc_inv, host_lane1_sync, host_lane1_sync_mask, host_lane1_data_pin, host_lane1_lsb_first, host_lane1_readback, host_lane1_frame_bits, host_lane1_skip, host_lane1_len_en, host_lane1_len_pos, host_lane1_len_max, host_lane1_crc_resid, host_lane1_ck_en, host_lane1_cpol, host_lane1_cpha, host_lane1_samp_lane, host_lane1_align, host_lane1_samp_dly, host_pin_src, host_pin_src_hi, host_crc_expect, host_rx_wm, host_tx_wm, host_tx_wm_en, host_rx_to_tx, host_rx_commit, host_cnt_updown, host_cnt_a, host_cnt_b, host_crc_cfg, host_rx_group, host_keep_chg, host_rx_inv, host_par_run, host_pre_entry, host_trace_en, host_trace_wrap, host_trace_mask, host_rx_map, host_pkt0_en, host_pkt0_start, host_pkt0_len, host_pkt1_en, host_pkt1_start, host_pkt1_len};
    always @* if (settled && csr3 && a3 >= 16'h004A)
        assert (!host_start && !host_stop && !host_irq_ack && !host_err_clear && !host_verify && !host_drop_clear && !host_tx_push && !host_crc_expect_we
                && !host_spec_locs_we && !host_rec_we && !host_cov_we && !host_rx_pop && !host_vlog_pop && host_lane_we == 2'd0 && !host_pkt_req && !host_cov_re && !host_tbl_we);
    always @(posedge clock) if (settled && !init) begin
        if (csr3 && (a3 >= 16'h004A || (a3 >= 16'h0040 && a3 < 16'h0048))) assert (all == $past(all));
        if (wr_csr(7'h48) && !$past(st_busy)) assert (host_tbl_base == d3); else assert (host_tbl_base == $past(host_tbl_base));
        if (wr_csr(7'h49) && !$past(st_busy)) assert ({host_tbl_en, host_tbl_ro, host_tbl_size} == {d3[7:6], d3[3:0]});
        else assert ({host_tbl_en, host_tbl_ro, host_tbl_size} == $past({host_tbl_en, host_tbl_ro, host_tbl_size}));
        // a write to a table register changes nothing else
        if (wr_csr(7'h48) || wr_csr(7'h49)) assert (all[627:0] == $past(all[627:0]));
    end
    always @* if (settled) assert (host_tbl_we == (wr_csr(7'h48) || wr_csr(7'h49)));
    always @(posedge clock) if (init == 1'b0 && settled == 1'b0) assert ({host_tbl_en, host_tbl_ro, host_tbl_size, host_tbl_base} == 14'd0);
`endif
`ifdef S8
    // S8 (version 3; ENGINE.md, Two contexts, rule 19): the registers of two contexts, 0x50 to 0x54. The mode, the pins' and the parts' owners change only by a
    // write to their own address while no context runs, and tell the core of each try; B's two locations follow their writes at any time, as A's do
    wire [4:0] mode = {host_dual, host_halt_both, host_cov_wait, host_role_b};
    wire [30:0] two = {mode, host_own, host_owners, host_start_loc_b, host_recover_loc_b};
    always @(posedge clock) if (settled && !init) begin
        if (wr_csr(7'h50) && !$past(st_busy)) assert (mode == {d3[7:5], d3[1:0]}); else assert (mode == $past(mode));
        if (wr_csr(7'h51) && !$past(st_busy)) assert (host_own == d3); else assert (host_own == $past(host_own));
        if (wr_csr(7'h52) && !$past(st_busy)) assert (host_owners == d3[5:0]); else assert (host_owners == $past(host_owners));
        if (wr_csr(7'h53)) assert (host_start_loc_b == d3[5:0]); else assert (host_start_loc_b == $past(host_start_loc_b));
        if (wr_csr(7'h54)) assert (host_recover_loc_b == d3[5:0]); else assert (host_recover_loc_b == $past(host_recover_loc_b));
    end
    always @* if (settled) assert (host_two_we == (wr_csr(7'h50) || wr_csr(7'h51) || wr_csr(7'h52) || (csr3 && a3 >= 16'h43 && a3 <= 16'h47)));
    always @(posedge clock) if (init == 1'b0 && settled == 1'b0) assert (two == 31'd0);
`endif
`ifdef S9
    // S9 (version 4; ENGINE.md, F3.1): the registers of other inputs, outputs and wires, 0x43 to 0x47, change only by a write to their own address while no
    // context runs, and are 0 after reset
    wire [34:0] more = {host_wire_own, host_out_sel, host_alt_b, host_alt_a};
    always @(posedge clock) if (settled && !init) begin
        if (wr_csr(7'h43) && !$past(st_busy)) assert (host_alt_a == d3); else assert (host_alt_a == $past(host_alt_a));
        if (wr_csr(7'h44) && !$past(st_busy)) assert (host_alt_b == d3); else assert (host_alt_b == $past(host_alt_b));
        if (wr_csr(7'h45) && !$past(st_busy)) assert (host_out_sel[7:0] == d3); else assert (host_out_sel[7:0] == $past(host_out_sel[7:0]));
        if (wr_csr(7'h46) && !$past(st_busy)) assert (host_out_sel[15:8] == d3); else assert (host_out_sel[15:8] == $past(host_out_sel[15:8]));
        if (wr_csr(7'h47) && !$past(st_busy)) assert (host_wire_own == d3[2:0]); else assert (host_wire_own == $past(host_wire_own));
    end
    always @(posedge clock) if (init == 1'b0 && settled == 1'b0) assert (more == 35'd0);
`endif
endmodule
