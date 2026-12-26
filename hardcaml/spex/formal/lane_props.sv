// Formal properties of one bit lane (out/spex_lane.v), stated on the line it drives
// against ENGINE.md (Bit lanes), not against lane.ml. Every configuration, command
// sequence, TX FIFO byte and pin input is free, except as assumed below. The header skip
// and length field (skip, len_en, len_pos, len_max) are free on every TX lane (ENGINE.md:
// TX lanes ignore them), off on the RX lane of L2, and free on the RX lane of L5 / L6. So is
// crc_resid (CRC residual mode). Packet TX (pkt_tx, pkt_ready) is off on every lane here:
// it only changes when a TX lane leaves Armed (test_packet.ml, formal P13-P15 on the core).
// One group per
// run (prove_lanes.sh), each guarded by `ifdef L<n>`.
//   L1  stuffing: the line never shows more than stuff_len equal bits (mode 1, CAN) or
//       stuff_len ones (mode 2, USB) in a row
//   L3  the CRC field the lane sends is the CRC of the data bits it sent, computed here
//   L2  (lane_loop_props) TX -> RX loopback returns every byte, in order, with crc_ok
//   L5  (lane_len_props) RX header skip and length field: the pushes and Done match a
//       reference of ENGINE.md
//   L6  (lane_len_props) RX CRC residual mode: after each pushed byte crc_ok is the residual
//       compare of a reference CRC that leaves out the data bits below len_pos; crc_ok
//       changes at no other time; sync_hit stays 0
//   L7  (lane_manch_props) Manchester RX: the phase stays inside the bit
//   L8  (lane_clock_props) the clock output of a TX lane (V2): halves, pulses, idle level, MOSI
//   L9  (lane_align_props) align mode (V4): what a hunting lane may do, when hunting ends, END and GO.
//       L5, L6 and L7 also run with align free: their references look for the start pattern themselves

//   L10 (lane_flags_props) a flag that rises stays for at least 2 clocks unless a command comes (Two contexts, rule 19a), TX and RX

// The configuration a test drives into one lane.
`define LANE_CFG_PORTS \
    input clk_edge, input [2:0] clk_pin, input clk_pin_en, input [1:0] code, input crc_inv, \
    input [5:0] crc_width, input [2:0] data_pin, input [7:0] div_frac, input [15:0] div_int, \
    input [15:0] frame_bits, input [31:0] init, input lsb_first, input [31:0] poly, \
    input readback, input [1:0] stuff, input [2:0] stuff_len, input [15:0] sync, \
    input [15:0] sync_mask, input [5:0] skip, input len_en, input [5:0] len_pos, \
    input [3:0] len_max, input crc_resid, \
    input ck_en, input cpol, input cpha, input samp_lane, input [2:0] samp_dly, input align

// rxf_v = 1: the skip and length-field inputs reach the lane; 0: tied off
`define LANE_CFG_CONNECT(dir_v, edge_v, rb_v, rxf_v) \
    .cfg_dir(dir_v), .cfg_div_int(div_int), .cfg_div_frac(div_frac), .cfg_clk_pin_en(clk_pin_en), \
    .cfg_clk_pin(clk_pin), .cfg_clk_edge(edge_v), .cfg_code(code), .cfg_stuff(stuff), \
    .cfg_stuff_len(stuff_len), .cfg_poly(poly), .cfg_init(init), .cfg_crc_width(crc_width), \
    .cfg_crc_inv(crc_inv), .cfg_sync(sync), .cfg_sync_mask(sync_mask), .cfg_data_pin(data_pin), \
    .cfg_lsb_first(lsb_first), .cfg_readback(rb_v), .cfg_frame_bits(frame_bits), \
    .cfg_skip(rxf_v ? skip : 6'd0), .cfg_len_en(rxf_v ? len_en : 1'b0), \
    .cfg_len_pos(rxf_v ? len_pos : 6'd0), .cfg_len_max(rxf_v ? len_max : 4'd0), \
    .cfg_crc_resid(rxf_v ? crc_resid : 1'b0), \
    .cfg_ck_en(ck_en), .cfg_cpol(cpol), .cfg_cpha(cpha), .cfg_samp_lane(samp_lane), .cfg_samp_dly(samp_dly), .cfg_align(rxf_v ? align : 1'b0)

`define CFG_BUS {clk_edge, clk_pin, clk_pin_en, code, crc_inv, crc_width, data_pin, div_frac, \
    div_int, frame_bits, init, lsb_first, poly, readback, stuff, stuff_len, sync, sync_mask, \
    skip, len_en, len_pos, len_max, crc_resid, ck_en, cpol, cpha, samp_lane, samp_dly, align}

// ---------------------------------------------------------------------------------------
// One TX lane: L1, L3
module lane_tx_props (
    input clock, `LANE_CFG_PORTS,
    input go, input end_, input crc_cmd, input reset, input samp,
    input [7:0] sync1, input [7:0] tx_head, input tx_empty
);
    reg init0 = 1'b1, init1 = 1'b1;
    always @(posedge clock) begin init0 <= 1'b0; init1 <= init0; end
    // the chip's pin stage: sync1 (free) -> pins_s -> pins_q; the lane takes sync1 and
    // keeps private registers of its data and clock pins (review T1)
    reg [7:0] pins_s = 8'hFF, pins_q = 8'hFF;
    always @(posedge clock) begin pins_s <= sync1; pins_q <= pins_s; end

    wire out, pop, push, done_, crc_ok, sync_hit, error, active, lost, g_tx_bit, g_data_left;
    wire [7:0] push_data; wire [2:0] err_kind;
    wire [15:0] g_cnt; wire [31:0] g_crc; wire [2:0] g_run; wire g_last; wire [1:0] g_len;  // lemma only
    spex_lane dut (.clock(clock), .clear(init0), `LANE_CFG_CONNECT(1'b0, clk_edge, readback, 1'b1), .pkt_tx(1'b0), .pkt_ready(1'b0), .samp(samp),
        .go(go), .end_(end_), .crc_cmd(crc_cmd), .reset(reset), .sync1(sync1), .hsync(sync1),
        .tx_head(tx_head), .tx_empty(tx_empty), .out(out), .pop(pop), .push(push),
        .push_data(push_data), .done_(done_), .crc_ok(crc_ok), .sync_hit(sync_hit),
        .error(error), .err_kind(err_kind), .active(active), .lost(lost), .g_tx_bit(g_tx_bit),
        .g_data_left(g_data_left), .g_cnt(g_cnt), .g_crc(g_crc), .g_run(g_run), .g_last(g_last), .g_len_cap(g_len[1]), .g_len_known(g_len[0]));

    // The host writes the CSRs only while the lane is Idle (ENGINE.md), never in the cycle
    // of a GO; the divider is >= 4. The engine sends one command code per cycle; the stop
    // input may add a reset to any of them. No command in the first two cycles (clear).
    wire idle = !active && !done_;
    reg [$bits(`CFG_BUS)-1:0] cfg_q;
    always @(posedge clock) cfg_q <= `CFG_BUS;
    always @* if (!init0 && !(idle && !go)) assume (`CFG_BUS == cfg_q);
    always @* begin
        assume (clk_pin_en || div_int >= 16'd4);
        assume (stuff != 2'd3 && code != 2'd3 && (stuff == 2'd0 || stuff_len != 3'd0));
        assume ($onehot0({go, end_, crc_cmd}));
        if (init0 || init1) assume (!go && !end_ && !crc_cmd && !reset);
    end

    // The line: the cycle after g_tx_bit, `out` holds the slot's line level (ENGINE.md:
    // NRZ out = slot; NRZI out toggles on a 0; Manchester out = NOT slot first). A command
    // or a readback abort in that cycle ends the frame; GO restarts it.
    reg sent = 1'b0, out_before = 1'b1, go_q = 1'b0;
    always @(posedge clock) begin sent <= g_tx_bit; out_before <= out; go_q <= go; end
    wire bit_valid = sent && (active || done_) && !go_q && !init0;
    wire slot = code == 2'd0 ? out : code == 2'd1 ? (out == out_before) : !out;

    // stuffing run as ENGINE.md counts it (stuff bits included)
    reg [3:0] run = 4'd0; reg last = 1'b1;
    wire [3:0] run_n = stuff == 2'd2 ? (slot ? run + 4'd1 : 4'd0)
                     : (run != 4'd0 && slot == last) ? run + 4'd1 : 4'd1;
    wire is_stuff = stuff != 2'd0 && run == {1'b0, stuff_len};
    always @(posedge clock)
        if (go) begin run <= 4'd0; last <= 1'b1; end
        else if (bit_valid) begin run <= run_n > 4'd8 ? 4'd8 : run_n; last <= slot; end

`ifdef L1
    always @* if (bit_valid && stuff != 2'd0 && stuff_len != 3'd0) assert (run_n <= {1'b0, stuff_len});
`endif

`ifdef L3
    // reference CRC (ENGINE.md: fb = b xor crc[31], crc = (crc << 1) xor (fb ? poly : 0)),
    // over the destuffed data bits read off the line; the bits after them are the CRC field
    reg [31:0] ref_crc = 32'd0; reg [16:0] ndata = 17'd0;
    wire is_data = !is_stuff && ndata < {1'b0, frame_bits};
    wire fb = slot ^ ref_crc[31];
    always @(posedge clock)
        if (go) begin ref_crc <= init; ndata <= 17'd0; end
        else if (bit_valid && !is_stuff) begin
            if (is_data) begin ref_crc <= (ref_crc << 1) ^ (fb ? poly : 32'd0); ndata <= ndata + 17'd1; end
            else ref_crc <= ref_crc << 1;
        end
    always @* if (bit_valid && !is_stuff && !is_data) assert (slot == (ref_crc[31] ^ crc_inv));
`ifndef NO_LEMMAS
    // Helper lemmas (proved too, they are assertions): with the bit read this cycle, the
    // monitor's state equals the lane's (the lane took the bit a cycle earlier). They
    // only speed up PDR; L3 is the assertion above.
    wire [31:0] ref_nx = !(bit_valid && !is_stuff) ? ref_crc
                       : is_data ? (ref_crc << 1) ^ (fb ? poly : 32'd0) : ref_crc << 1;
    wire [16:0] nd_nx = bit_valid && is_data ? ndata + 17'd1 : ndata;
    always @* if (!init0 && (active || done_)) begin
        assert (ref_nx == g_crc);
        assert (nd_nx == {1'b0, g_cnt});
        assert ((bit_valid ? slot : last) == g_last);
        if (stuff != 2'd0) assert ((bit_valid ? run_n : run) == {1'b0, g_run});
    end
    always @* if (!init0 && (active || done_) && stuff != 2'd0) assert (g_run <= stuff_len);
    always @* if (!init0) assert (g_len == 2'b00);  // a TX lane never takes a length field
`endif  // NO_LEMMAS
`endif
endmodule

// ---------------------------------------------------------------------------------------
// L2: TX -> RX loopback. Two lanes with one configuration, clocked by one pin (clk_pin_en):
// TX sends on one edge, RX samples on the other (as SPI). The wire is ideal (the TX `out`
// is the RX `sync1`, so RX sees it a cycle later as `pins_s`); the rest of the chip's pin path is the host's SCK <= clk/6 rule,
// and the divider-timed loopback is covered by simulation (test_lane.ml).
module lane_loop_props (
    input clock, `LANE_CFG_PORTS,
    input go, input crc_cmd, input reset, input sck,
    input [7:0] pins_free, input [7:0] tx_head
);
    reg init0 = 1'b1, init1 = 1'b1;
    always @(posedge clock) begin init0 <= 1'b0; init1 <= init0; end

    wire t_out, t_pop, t_push, t_done, t_crc_ok, t_sync, t_err, t_active, t_lost, t_g, t_left;
    wire r_out, r_pop, r_push, r_done, r_crc_ok, r_sync, r_err, r_active, r_lost, r_g, r_left, r_gpush;
    wire [7:0] t_pd, r_pd; wire [2:0] t_kind, r_kind;
    // lane registers, for the helper lemmas only
    wire [15:0] t_cnt, r_cnt; wire [31:0] t_crc, r_crc; wire [2:0] t_run, r_run, t_bitpos, r_bitpos;
    wire [7:0] t_byte, r_byte; wire [5:0] t_cleft, r_cleft; wire [1:0] t_mode, r_mode;
    wire r_hunt, t_last, r_last, t_crc_bad, r_crc_bad, t_prev, r_prev; wire [1:0] t_len, r_len;
    // RX data pin = TX out; clock pin = sck; other pins free
    wire [7:0] sync1 = (pins_free & ~(8'd1 << data_pin) & ~(8'd1 << clk_pin))
                      | ({7'd0, t_out} << data_pin) | ({7'd0, sck} << clk_pin);
    reg [7:0] pins_s = 8'hFF, pins_q = 8'hFF;
    always @(posedge clock) begin pins_s <= sync1; pins_q <= pins_s; end

    spex_lane tx (.clock(clock), .clear(init0), `LANE_CFG_CONNECT(1'b0, clk_edge, 1'b0, 1'b1), .pkt_tx(1'b0), .pkt_ready(1'b0), .samp(1'b0),
        .go(go), .end_(1'b0), .crc_cmd(crc_cmd), .reset(reset), .sync1(sync1), .hsync(sync1),
        .tx_head(tx_head), .tx_empty(1'b0), .out(t_out), .pop(t_pop), .push(t_push),
        .push_data(t_pd), .done_(t_done), .crc_ok(t_crc_ok), .sync_hit(t_sync), .error(t_err),
        .err_kind(t_kind), .active(t_active), .lost(t_lost), .g_tx_bit(t_g), .g_data_left(t_left),
        .g_cnt(t_cnt), .g_crc(t_crc), .g_run(t_run), .g_last(t_last), .g_bitpos(t_bitpos),
        .g_byte(t_byte), .g_left(t_cleft), .g_crc_bad(t_crc_bad), .g_prev(t_prev), .g_mode(t_mode),
        .g_len_cap(t_len[1]), .g_len_known(t_len[0]));
    spex_lane rx (.clock(clock), .clear(init0), `LANE_CFG_CONNECT(1'b1, !clk_edge, 1'b0, 1'b0), .pkt_tx(1'b0), .pkt_ready(1'b0), .samp(1'b0),
        .go(go), .end_(1'b0), .crc_cmd(crc_cmd), .reset(reset), .sync1(sync1), .hsync(sync1),
        .tx_head(8'hFF), .tx_empty(1'b1), .out(r_out), .pop(r_pop), .push(r_push),
        .push_data(r_pd), .done_(r_done), .crc_ok(r_crc_ok), .sync_hit(r_sync), .error(r_err),
        .err_kind(r_kind), .active(r_active), .lost(r_lost), .g_tx_bit(r_g), .g_data_left(r_left), .g_rx_push(r_gpush),
        .g_cnt(r_cnt), .g_crc(r_crc), .g_run(r_run), .g_last(r_last), .g_bitpos(r_bitpos),
        .g_byte(r_byte), .g_left(r_cleft), .g_crc_bad(r_crc_bad), .g_hunt(r_hunt), .g_prev(r_prev), .g_mode(r_mode),
        .g_len_cap(r_len[1]), .g_len_known(r_len[0]));

    // One configuration for the whole run; clocked, not Manchester (whose mid-bit
    // transition needs the divider); clock and data on different pins. Both lanes get
    // the same commands; no END (it would push a partial byte); the TX FIFO never runs
    // dry. At GO the clock is at its idle level, so the first edge is a TX edge. The CRC
    // command comes while TX still has data bits to send ("armed during the frame",
    // ENGINE.md); one that comes later leaves a gap of idle bits before the CRC, which
    // the receiver cannot know about.
    reg [$bits(`CFG_BUS)-1:0] cfg_q;
    always @(posedge clock) cfg_q <= `CFG_BUS;
    always @* if (!init0) assume (`CFG_BUS == cfg_q);
    wire sck_idle = clk_edge;  // TX on the falling edge: idle high
    always @* begin
        assume (clk_pin_en && code != 2'd2 && clk_pin != data_pin && !samp_lane);
        assume ($onehot0({go, crc_cmd}));
        if (crc_cmd) assume (t_active && t_left);
        // An RX lane with an empty frame takes one sample after GO and, as ENGINE.md
        // counts it, that bit can make a stuff bit due only when stuff_len = 1; TX sends
        // none. Excluded: an empty frame with a stuff bit after every bit.
        assume (!(frame_bits == 16'd0 && stuff != 2'd0 && stuff_len == 3'd1));
        if (init0 || init1) assume (!go && !crc_cmd && !reset);
        if (go) assume (sck == sck_idle && pins_q[clk_pin] == sck_idle);
        // TX out reaches RX's data register one cycle later than the clock pin reaches
        // both lanes (out -> sync1 -> d), so a level of sck lasts at least 2 cycles: the
        // weakest form of the host's SCK <= clk/6 rule that covers it
        if (!init0 && sck != pins_s[clk_pin]) assume (pins_s[clk_pin] == pins_q[clk_pin]);
    end

`ifdef NARROW
    // mutant runs only (prove_lanes.sh, NARROW=1): one plain 8-bit NRZ frame, MSB first, clocked as fast as allowed.
    // Assumptions only remove behaviours, so a counterexample found here is one of the full property too
    always @* begin
        assume (code == 2'd0 && stuff == 2'd0 && crc_width == 6'd0 && frame_bits == 16'd8 && !lsb_first);
        assume (!clk_edge && clk_pin == 3'd1 && data_pin == 3'd0 && pins_free == 8'd0 && !reset && !crc_cmd);
        if (!init0 && t_active && pins_s[clk_pin] == pins_q[clk_pin]) assume (sck != pins_s[clk_pin]);
    end
`endif

    // every byte TX pops comes out of RX, in order, before the next pop
    reg inflight = 1'b0; reg [7:0] expect_b = 8'd0;
    always @(posedge clock)
        if (go || reset || init0) inflight <= 1'b0;
        else begin
            if (t_pop) begin inflight <= 1'b1; expect_b <= tx_head; end
            else if (r_gpush) inflight <= 1'b0;
        end
    // the lane pushes a completed byte (r_gpush, its last bit) one cycle later (ENGINE.md,
    // lane byte push stage), and delivers it even after a GO or reset in that cycle: B
    // compares it with inflight and expect_b as they were in the byte's cycle
    reg inflight_q = 1'b0; reg [7:0] expect_q = 8'd0;
    always @(posedge clock) begin inflight_q <= inflight && !init0; expect_q <= expect_b; end
    // after a CRC command (and before the next GO or reset), RX Done means the CRC matched
    reg want_ok = 1'b0;
    always @(posedge clock)
        if (go || reset || init0) want_ok <= 1'b0;
        else if (crc_cmd && crc_width != 6'd0) want_ok <= 1'b1;
`ifdef L2
`ifndef NO_LEMMAS
    // Helper lemmas (proved with the rest): RX holds the state TX had before the bit on
    // the wire (`pend`: sent, not yet sampled), or TX's state when no bit is pending.
    wire rx_edge = clk_edge ? (pins_s[clk_pin] && !pins_q[clk_pin]) : (!pins_s[clk_pin] && pins_q[clk_pin]);
    reg pend = 1'b0, in_frame = 1'b0;
    reg [15:0] s_cnt; reg [31:0] s_crc; reg [2:0] s_run, s_bitpos; reg [7:0] s_byte; reg [5:0] s_cleft;
    reg s_last, s_out;
    always @(posedge clock) begin
        if (reset || init0) in_frame <= 1'b0; else if (go) in_frame <= 1'b1;  // reset acts last
        if (go || reset || init0) pend <= 1'b0;
        else if (t_g) pend <= 1'b1;
        else if (rx_edge && r_active) pend <= 1'b0;
        if (t_g) begin
            s_cnt <= t_cnt; s_crc <= t_crc; s_run <= t_run; s_bitpos <= t_bitpos; s_byte <= t_byte;
            s_cleft <= t_cleft; s_last <= t_last; s_out <= t_out;
        end
        if (crc_cmd) s_cleft <= crc_width;  // both lanes take it at once
    end
    wire [15:0] T_cnt = pend ? s_cnt : t_cnt;     wire [31:0] T_crc = pend ? s_crc : t_crc;
    wire [2:0] T_run = pend ? s_run : t_run;      wire [2:0] T_bitpos = pend ? s_bitpos : t_bitpos;
    wire [7:0] T_byte = pend ? s_byte : t_byte;   wire [5:0] T_cleft = pend ? s_cleft : t_cleft;
    wire T_last = pend ? s_last : t_last;         wire T_line = pend ? s_out : t_out;
    // the k = T_bitpos bits of the current byte RX has: lsb_first r_byte[7:8-k] =
    // byte[k-1:0], else r_byte[k-1:0] = byte[7:8-k]
    wire [7:0] kmask = (8'd1 << T_bitpos) - 8'd1;
    wire byte_ok = lsb_first ? (((r_byte >> (4'd8 - T_bitpos)) & kmask) == (T_byte & kmask))
                             : ((r_byte & kmask) == ((T_byte >> (4'd8 - T_bitpos)) & kmask));
    always @* if (!init0 && in_frame) begin
        assert (r_cnt == T_cnt && r_crc == T_crc);
        // (an empty frame's one RX sample moves RX's stuffing count; both are Done then)
        if (!(t_mode == 2'd3 && r_mode == 2'd3)) assert (r_run == T_run && r_last == T_last);
        assert (r_bitpos == T_bitpos && r_cleft == T_cleft && !r_crc_bad && !r_hunt);
        if (code == 2'd1 && (t_mode == 2'd2 || pend)) assert (r_prev == T_line);
        if (r_mode == 2'd2 && !pend && r_cnt == frame_bits && r_cleft == 6'd0 && !(stuff != 2'd0 && r_run == stuff_len))
            assert (frame_bits == 16'd0 && r_prev && r_run == 3'd0 && r_last);  // only an empty frame
        if (T_bitpos != 3'd0) assert (byte_ok);
        assert (inflight == (r_bitpos != 3'd0 || t_bitpos != 3'd0));
        assert (t_mode[1] && r_mode[1]);  // Run or Done
        if (!pend && t_mode == 2'd2) assert (pins_q[clk_pin] == sck_idle);  // next edge: TX
        assert (t_cnt <= frame_bits && T_cnt <= frame_bits);
        if (pend) assert (t_cnt == s_cnt || t_cnt == s_cnt + 16'd1);
        if (t_cnt != frame_bits) assert (t_bitpos == t_cnt[2:0]);
        if (t_mode == 2'd3) assert (t_cnt == frame_bits && t_cleft == 6'd0 && !(stuff != 2'd0 && t_run == stuff_len));
        if (r_mode == 2'd3) assert (r_cnt == frame_bits && r_cleft == 6'd0 && !pend && !(stuff != 2'd0 && r_run == stuff_len));
        if (inflight) assert (expect_b == t_byte);
        if (want_ok) assert (crc_width != 6'd0 && (r_cleft != 6'd0 || (r_crc_ok && r_cnt == frame_bits)));
        if (!want_ok) assert (r_cleft == 6'd0 && t_cleft == 6'd0 && !r_crc_ok);
    end
    // the bit on the wire, decoded from the line, and what TX did to send it
    wire w_slot = code == 2'd1 ? (t_out == s_out) : t_out;
    wire w_stuff = stuff != 2'd0 && s_run == stuff_len;
    wire w_data = !w_stuff && s_cnt < frame_bits;
    wire [2:0] w_run = stuff == 2'd2 ? (w_slot ? s_run + 3'd1 : 3'd0)
                     : (s_run != 3'd0 && w_slot == s_last) ? s_run + 3'd1 : 3'd1;
    always @* if (!init0 && in_frame && pend) begin
        assert (pins_q[clk_pin] != sck_idle);  // the last clock edge was a TX edge
        assert (t_last == w_slot && t_run == w_run);
        if (!(w_data && s_bitpos == 3'd0)) assert (t_byte == s_byte);
        if (w_stuff) assert (t_cnt == s_cnt && t_bitpos == s_bitpos && t_crc == s_crc && t_cleft == s_cleft
                             && w_slot == (stuff == 2'd1 ? !s_last : 1'b0));
        else if (w_data) assert (t_cnt == s_cnt + 16'd1 && t_bitpos == s_bitpos + 3'd1 && t_cleft == s_cleft
                                 && w_slot == (lsb_first ? t_byte[s_bitpos] : t_byte[3'd7 - s_bitpos])
                                 && (s_bitpos == 3'd0 || t_byte == s_byte)
                                 && t_crc == ((s_crc << 1) ^ ((w_slot ^ s_crc[31]) ? poly : 32'd0)));
        else assert (t_cnt == s_cnt && t_bitpos == s_bitpos && t_crc == s_crc << 1
                     && t_cleft == s_cleft - 6'd1 && s_cleft != 6'd0 && w_slot == (s_crc[31] ^ crc_inv));
    end
    always @* if (!init0 && !in_frame) assert (t_mode == 2'd0 && r_mode == 2'd0 && !want_ok && !inflight && !r_err);
    always @* if (!init0) assert (t_len == 2'b00 && r_len == 2'b00);  // TX: never takes a field; RX: len_en tied off
`endif  // NO_LEMMAS
    always @* if (!init0) begin
        if (t_pop) assert (!inflight);                         // A: the previous byte arrived
        if (r_push) assert (inflight_q && r_pd == expect_q);   // B: the same byte, in order
        assert (!r_err);                                       // C: no stuff error on RX
        if (want_ok && r_done) assert (r_crc_ok);              // D: RX accepts the CRC TX sent
    end
`endif
endmodule

// ---------------------------------------------------------------------------------------
// L5: RX header skip and length field (ENGINE.md, Bit lanes: "Length field"). One RX lane
// clocked by a pin (clk_pin_en), NRZ or NRZI, stuffing off or either mode (NRZ without
// stuffing only until 2026-11-14, review F5): the reference decodes NRZI and drops stuff
// bits itself, from ENGINE.md, and a bad stuff bit ends its frame as it ends the lane's.
// Manchester and the divider are bit timing, which L2 covers. A reference written
// from ENGINE.md counts the data bits, takes the field (4 bits ending at index len_pos,
// first received is the MSB), forms limit = skip + 8 min(field, len_max) when shorter than
// frame_bits, and assembles bytes from data bit `skip` on. The lane's pushes must be the
// reference's, in the same cycle with the same byte, and Done must come only after all
// `limit` data bits. The host rule skip > len_pos (with len_en) is assumed; no END.
// L6 reuses L5's reference and lemmas, and (as lemmas) L5's assertions, except in the
// NO_LEMMAS mutant runs, where an L6 run checks the L6 assertions alone
`ifdef L5
`define L5_LEMMAS
`define L5_MAINS
`endif
`ifdef L6
`define L5_LEMMAS
`ifndef NO_LEMMAS
`define L5_MAINS
`endif
`endif
module lane_len_props (
    input clock, `LANE_CFG_PORTS,
    input go, input crc_cmd, input reset, input samp,
    input [7:0] sync1
);
    reg init0 = 1'b1, init1 = 1'b1;
    always @(posedge clock) begin init0 <= 1'b0; init1 <= init0; end
    reg [7:0] pins_s = 8'hFF, pins_q = 8'hFF;
    always @(posedge clock) begin pins_s <= sync1; pins_q <= pins_s; end

    wire out, pop, push, done_, crc_ok, sync_hit, error, active, lost, g_tx_bit, g_data_left;
    wire [7:0] push_data; wire [2:0] err_kind;
    wire [15:0] g_cnt; wire [2:0] g_bitpos; wire [7:0] g_byte, g_lim; wire [15:0] g_sr; wire [1:0] g_mode, g_len;
    wire [31:0] g_crc; wire g_resid_chk; wire [5:0] g_left; wire [2:0] g_run; wire g_last, g_prev, g_hunt;
    spex_lane dut (.clock(clock), .clear(init0), `LANE_CFG_CONNECT(1'b1, clk_edge, readback, 1'b1), .pkt_tx(1'b0), .pkt_ready(1'b0), .samp(samp),
        .go(go), .end_(1'b0), .crc_cmd(crc_cmd), .reset(reset), .sync1(sync1), .hsync(sync1),
        .tx_head(8'hFF), .tx_empty(1'b1), .out(out), .pop(pop), .push(push),
        .push_data(push_data), .done_(done_), .crc_ok(crc_ok), .sync_hit(sync_hit),
        .error(error), .err_kind(err_kind), .active(active), .lost(lost), .g_tx_bit(g_tx_bit),
        .g_data_left(g_data_left), .g_cnt(g_cnt), .g_bitpos(g_bitpos), .g_byte(g_byte),
        .g_mode(g_mode), .g_len_cap(g_len[1]), .g_len_known(g_len[0]), .g_lim(g_lim), .g_sr(g_sr),
        .g_crc(g_crc), .g_left(g_left)
`ifndef NO_LEMMAS
        , .g_resid_chk(g_resid_chk), .g_run(g_run), .g_last(g_last), .g_prev(g_prev), .g_hunt(g_hunt)  // lemma only (a mutant may leave the flop unread)
`endif
        );

`ifdef NARROW
    // mutant runs only (prove_lanes.sh, NARROW=1): CRC residual mode on one 16-bit NRZ frame with CRC-32's
    // polynomial, clocked every second cycle. As in lane_loop_props, a counterexample here is one of the full property
    always @* begin
        assume (code == 2'd0 && stuff == 2'd0 && crc_resid && !len_en && skip == 6'd0 && len_pos == 6'd0);
        // NARROW=2: align mode with polynomial 0, where the CRC register only shifts and [init] is free, so a search
        // finds a register value that a wrong compare accepts (2026-12-23)
        if (`NARROW == 2) assume (align && frame_bits == 16'd8 && poly == 32'd0 && sync_mask == 16'd1);
        else assume (!align && frame_bits == 16'd16 && poly == 32'h04C11DB7 && init == 32'hFFFFFFFF);
        assume (!clk_edge && clk_pin == 3'd1 && data_pin == 3'd0 && !reset && !crc_cmd && !samp_lane);
        if (!init0 && active) assume (sync1[1] != pins_s[1]);
    end
`endif

    // CRC residual mode ignores len_en (len_pos is then the CRC start)
    wire len_on = len_en && !crc_resid;

    // CSRs written only while the lane is Idle and not in a GO cycle; one command per cycle
    wire idle = !active && !done_;
    reg [$bits(`CFG_BUS)-1:0] cfg_q;
    always @(posedge clock) cfg_q <= `CFG_BUS;
    always @* if (!init0 && !(idle && !go)) assume (`CFG_BUS == cfg_q);
    always @* begin
        // NRZ or NRZI, either stuffing mode (review F5, 2026-11-14; NRZ without stuffing before)
        // the bits come with a pin's edges, or (V2) with the other lane's strobes, samp free
        assume ((clk_pin_en || samp_lane) && code != 2'd2 && code != 2'd3 && clk_pin != data_pin);
        assume (stuff != 2'd3 && (stuff == 2'd0 || stuff_len != 3'd0));
        if (len_on) assume (skip > len_pos);
        assume ($onehot0({go, crc_cmd}));
        if (init0 || init1) assume (!go && !crc_cmd && !reset);
    end

    // the line: a data bit is the data pin at a clock-pin edge (after the synchroniser)
    wire cs = pins_s[clk_pin], cq = pins_q[clk_pin];
    // two strobes are at least a clock period apart (L8; the divider is >= 4). Assumed here: never in two
    // cycles in a row, as for a pin's edges; the lane needs one cycle after the length field
    reg samp_q = 1'b0;
    always @(posedge clock) samp_q <= samp;
    always @* if (samp_q) assume (!samp);
    wire cedge = samp_lane ? samp : clk_edge ? (cq && !cs) : (cs && !cq);
    wire raw = pins_s[data_pin];

    // line decoding and destuffing, from ENGINE.md (RX at each sample point; GO sets
    // run = 0, last = 1, prev = 1): NRZI's bit is raw == prev; with stuffing on, after
    // stuff_len equal bits (mode 1) or ones (mode 2) the next bit is a stuff bit, not
    // counted, and one that is not the complement of last (mode 1) or 0 (mode 2) ends the
    // frame with a stuff error. The reference follows the line while the lane is in Run
    reg [2:0] rrun = 3'd0; reg rlast = 1'b1, rprev = 1'b1;
    wire d = (code == 2'd1) ? (raw == rprev) : raw;
    wire s_due = stuff != 2'd0 && rrun == stuff_len;
    wire s_bad = s_due && d != ((stuff == 2'd1) ? !rlast : 1'b0);
    wire [2:0] rrun_n = (stuff == 2'd2) ? (d ? rrun + 3'd1 : 3'd0)
                                         : ((rrun != 3'd0 && d == rlast) ? rrun + 3'd1 : 3'd1);

    // reference
    reg run_r = 1'b0;               // between GO and reset (or a stuff error)
    reg [15:0] k = 16'd0;           // data bits received
    reg [3:0] field = 4'd0; reg known = 1'b0;
    reg [2:0] nb = 3'd0; reg [7:0] rbyte = 8'd0;
    wire [3:0] n = field > len_max ? len_max : field;
    wire [15:0] L = {10'd0, skip} + {9'd0, n, 3'b000};
    wire [15:0] limit = (len_on && known && L < frame_bits) ? L : frame_bits;
    wire bit_r = run_r && active && cedge;
`ifdef REACH
    reg seen_stuff = 1'b0;
    always @(posedge clock) if (go) seen_stuff <= 1'b0; else if (bit_r && s_due && !s_bad) seen_stuff <= 1'b1;
`endif  // a bit read by the lane (stuff bits included)
    // V4 (ENGINE.md, Ethernet align mode): with align the bits are only looked at until the last 16 of
    // them match the pattern; the next one is data bit 0
    reg rh = 1'b0; reg [15:0] rsr = 16'd0;
    wire look = bit_r && !s_due;
    wire found = (({rsr[14:0], d} ^ sync) & sync_mask) == 16'd0;
    always @(posedge clock)
        if (go) begin rh <= align; rsr <= 16'd0; end
        else if (look) begin rsr <= {rsr[14:0], d}; if (found) rh <= 1'b0; end
    wire take = look && !rh && k < limit;
    wire in_bytes = k >= {10'd0, skip};
    wire [7:0] byte_n = lsb_first ? {d, rbyte[7:1]} : {rbyte[6:0], d};
    wire ref_push = take && in_bytes && nb == 3'd7;
    // the lane pushes the byte one cycle later (ENGINE.md, lane byte push stage), even
    // after a GO or reset in that cycle (V4: not after a GO with align)
    reg ref_push_q = 1'b0; reg [7:0] byte_q = 8'd0;
    always @(posedge clock) begin ref_push_q <= ref_push && !init0 && !(go && align); byte_q <= byte_n; end
    always @(posedge clock)
        if (reset) run_r <= 1'b0;  // reset (stop) after the cycle's command, as ENGINE.md
        else if (go) begin
            run_r <= 1'b1; k <= 16'd0; known <= 1'b0; nb <= 3'd0; rbyte <= 8'd0;
            rrun <= 3'd0; rlast <= 1'b1; rprev <= 1'b1;
        end else if (bit_r && s_bad) run_r <= 1'b0;
        else begin
          if (bit_r) begin
            if (code == 2'd1) rprev <= raw;
            if (stuff != 2'd0) begin rrun <= rrun_n; rlast <= d; end
          end
          if (take) begin
            k <= k + 16'd1;
            // the length field may reach back into the pattern (len_pos below 3): rsr has both
            if (len_on && k == {10'd0, len_pos}) begin field <= {rsr[2:0], d}; known <= 1'b1; end
            if (in_bytes) begin nb <= nb + 3'd1; rbyte <= byte_n; end
          end
        end

`ifdef L5_LEMMAS
`ifndef NO_LEMMAS
    // helper lemmas (assertions too): the lane's counters are the reference's
    always @* if (!init0) begin
        assert (run_r == (active || done_));
        if (active) assert (g_mode == 2'd2);
        if (run_r) assert (k <= limit);
        if (run_r) assert (nb == (in_bytes ? k[2:0] - skip[2:0] : 3'd0));  // bytes start at skip
        if (run_r) assert (known == (len_on && k > {10'd0, len_pos}));     // the field is taken once
    end
    always @* if (!init0 && (active || done_)) begin
        assert (g_cnt == k && g_bitpos == nb);
        if (nb != 3'd0) assert (lsb_first ? (g_byte >> (4'd8 - nb)) == (rbyte >> (4'd8 - nb))
                                          : (g_byte << (4'd8 - nb)) == (rbyte << (4'd8 - nb)));
        // the lane computes the length a cycle after the field (len_cap), the reference at once
        assert (g_len[0] == (len_on && known && L < frame_bits && !g_len[1]));
        if (g_len[1]) assert (len_on && known && k == {10'd0, len_pos} + 16'd1 && !g_len[0]);
        if (g_len[0]) assert (g_lim == L[7:0]);
        // during the data bits the lane's shift register holds the reference's last bits
        assert (g_sr == rsr && g_hunt == rh);
        if (rh) assert (align && k == 16'd0 && nb == 3'd0 && !done_ && !g_len[1]);
        assert (!error);
        // line decoding and stuffing state
        if (code == 2'd1) assert (g_prev == rprev);
        if (stuff != 2'd0) assert (g_run == rrun && g_last == rlast);
    end
`endif
`endif  // L5_LEMMAS (L5 and L6)
`ifdef L5_MAINS
    always @* if (!init0) begin
        assert (push == ref_push_q);                      // A: pushes when the reference does
        if (push) assert (push_data == byte_q);           // B: the same byte
        if (done_) assert (k == limit);                   // C: Done only after all data bits
`ifdef REACH
        // cover, not a property (2026-11-14): with -DREACH a BMC must fail this, showing a
        // push after a dropped stuff bit in NRZI is reachable (it fails at step 19)
        assert (!(push && seen_stuff && code == 2'd1));
`endif
    end
`endif

`ifdef L6
    // ENGINE.md (CRC residual): the host receives the CRC field as data (crc_width 0)
    always @* if (crc_resid) assume (crc_width == 6'd0);
    // reference CRC over the data bits taken, those below len_pos left out
    reg [31:0] ref_crc = 32'd0;
    wire crc_take = take && (!crc_resid || k >= {10'd0, len_pos});
    always @(posedge clock)
        if (go) ref_crc <= init;
        else if (crc_take) ref_crc <= (ref_crc << 1) ^ ((d ^ ref_crc[31]) ? poly : 32'd0);
    wire match = align ? ref_crc == 32'hC704DD7B : ((ref_crc[31:16] ^ sync) & sync_mask) == 16'd0;
    // chk: the cycle after a pushed byte (residual mode, no GO or reset with the push);
    // the lane's crc_ok shows that cycle's compare from the next cycle, unless GO or reset
    reg chk = 1'b0, chk_q = 1'b0, m_q = 1'b0, ok_q = 1'b0, clr_q = 1'b0;
    always @(posedge clock) begin
        chk <= ref_push && crc_resid && !go && !reset;
        chk_q <= chk && !go && !reset;
        m_q <= match;
        ok_q <= crc_ok;
        clr_q <= go || reset;
    end
`ifndef NO_LEMMAS
    always @* if (!init0 && run_r && crc_resid) begin
        assert (g_crc == ref_crc);
        assert (g_resid_chk == chk);
        assert (g_left == 6'd0);  // crc_width 0: no counted CRC bits
    end
    always @* if (!init0 && chk) assert (run_r && crc_resid);
`endif
    always @* if (!init0 && !init1) begin
        if (chk_q) assert (crc_ok == m_q);                                   // A: the compare
        if (run_r && crc_resid && !chk_q && !clr_q) assert (crc_ok == ok_q);  // B: only then
        if (run_r && crc_resid) assert (sync_hit == (align && !rh));         // C
    end
`endif
endmodule

// ---------------------------------------------------------------------------------------
// L7: the Manchester receive phase tracker never runs away (WO-3.3; ENGINE.md, phase
// tracker). One RX lane, Manchester, divider timing, any divider >= 4 and fraction, any
// data pin and any half-cycle sample (sync1 and hsync free), any command sequence. In Run
// and Done the phase stays inside the current bit: ph <= div_int + extra - 1. A
// correction that crossed the bit's last cycle would let ph count on for up to 65,536
// cycles with no bit start, sample point or last cycle.
module lane_manch_props (
    input clock, `LANE_CFG_PORTS,
    input go, input end_, input crc_cmd, input reset,
    input [7:0] sync1, input [7:0] hsync
);
    reg init0 = 1'b1;
    always @(posedge clock) init0 <= 1'b0;
    wire out, pop, push, done_, crc_ok, sync_hit, error, active, lost, g_tx_bit, g_data_left;
    wire [7:0] push_data; wire [2:0] err_kind;
    wire [15:0] g_ph; wire g_extra, g_hoff; wire [1:0] g_mode;
    spex_lane dut (.clock(clock), .clear(init0), `LANE_CFG_CONNECT(1'b1, clk_edge, 1'b0, 1'b1), .pkt_tx(1'b0), .pkt_ready(1'b0), .samp(1'b0),
        .go(go), .end_(end_), .crc_cmd(crc_cmd), .reset(reset), .sync1(sync1), .hsync(hsync),
        .tx_head(8'hFF), .tx_empty(1'b1), .out(out), .pop(pop), .push(push),
        .push_data(push_data), .done_(done_), .crc_ok(crc_ok), .sync_hit(sync_hit),
        .error(error), .err_kind(err_kind), .active(active), .lost(lost), .g_tx_bit(g_tx_bit),
        .g_data_left(g_data_left), .g_ph(g_ph), .g_extra(g_extra), .g_hoff(g_hoff), .g_mode(g_mode));

    // CSRs written only while the lane is Idle and not in a GO cycle; one command per cycle
    wire idle = !active && !done_;
    reg [$bits(`CFG_BUS)-1:0] cfg_q;
    always @(posedge clock) cfg_q <= `CFG_BUS;
    always @* if (!init0 && !(idle && !go)) assume (`CFG_BUS == cfg_q);
    always @* begin
        assume (code == 2'd2 && !clk_pin_en && div_int >= 16'd4 && !samp_lane);
        assume (go + end_ + crc_cmd + reset <= 1);
    end
`ifdef L7
    always @* if (!init0 && (g_mode == 2'd2 || g_mode == 2'd3))
        assert ({1'b0, g_ph} <= {1'b0, div_int} + g_extra - 17'd1);
`endif
endmodule

// ---------------------------------------------------------------------------------------
// L8: the clock output of a TX lane (V2; ENGINE.md, Lane clock output). Divider timing, any
// divider >= 4 and fraction, NRZ or NRZI, any stuffing and CRC, any commands, readback and
// packet start free. H = div_int >> 1; `a` is the clock with cpol taken out (1 = active).
//   A  a = 0 unless the lane is in Run
//   B  the sampling edge comes in the cycle after a strobe, and only there
//   C  one strobe, so one sampling edge, for every slot sent, before the next slot or Done
//   D  a clock level lasts at least H cycles, unless an abort is among them
//   E  the data output does not change for H cycles before and after a sampling edge
// An abort is GO, END, a lane reset or a readback error.
module lane_clock_props (
    input clock, `LANE_CFG_PORTS,
    input go, input end_, input crc_cmd, input reset, input samp, input pkt_tx, input pkt_ready,
    input [7:0] sync1, input [7:0] tx_head, input tx_empty
);
    reg init0 = 1'b1, init1 = 1'b1;
    always @(posedge clock) begin init0 <= 1'b0; init1 <= init0; end
    wire out, pop, push, done_, crc_ok, sync_hit, error, active, lost, g_tx_bit, g_data_left, ck, strobe;
    wire [7:0] push_data; wire [2:0] err_kind; wire [1:0] g_mode; wire [15:0] g_ph; wire g_ck_slot, g_extra;
    spex_lane dut (.clock(clock), .clear(init0), `LANE_CFG_CONNECT(1'b0, clk_edge, readback, 1'b1), .pkt_tx(pkt_tx), .pkt_ready(pkt_ready), .samp(samp),
        .go(go), .end_(end_), .crc_cmd(crc_cmd), .reset(reset), .sync1(sync1), .hsync(sync1),
        .tx_head(tx_head), .tx_empty(tx_empty), .out(out), .pop(pop), .push(push),
        .push_data(push_data), .done_(done_), .crc_ok(crc_ok), .sync_hit(sync_hit),
        .error(error), .err_kind(err_kind), .active(active), .lost(lost), .g_tx_bit(g_tx_bit),
        .g_data_left(g_data_left), .ck(ck), .strobe(strobe), .g_mode(g_mode), .g_ph(g_ph), .g_ck_slot(g_ck_slot), .g_extra(g_extra));

    wire idle = !active && !done_;
    reg [$bits(`CFG_BUS)-1:0] cfg_q;
    always @(posedge clock) cfg_q <= `CFG_BUS;
    always @* if (!init0 && !(idle && !go)) assume (`CFG_BUS == cfg_q);
    always @* begin
        assume (ck_en && !clk_pin_en && div_int >= 16'd4 && code[1] == 1'b0);
        assume ($onehot0({go, end_, crc_cmd}));
        if (init0 || init1) assume (!go && !end_ && !crc_cmd && !reset);
    end

    wire [16:0] H = {2'b00, div_int[15:1]};
    wire a = ck ^ cpol;
    reg a_q = 1'b0, out_q = 1'b1, strobe_q = 1'b0, cmd_q = 1'b0, run_q = 1'b0;
    always @(posedge clock) begin
        a_q <= a; out_q <= out; strobe_q <= strobe && !init0; cmd_q <= go || end_ || reset; run_q <= g_mode == 2'd2;
    end
    // the cycle after an abort: a command, or Run left other than for Done (a readback error)
    wire aborted = cmd_q || (run_q && idle);
    wire edge_a = a != a_q;
    wire edge_s = edge_a && a == !cpha;       // the sampling edge
    reg pend = 1'b0;                          // a slot was sent and has had no strobe yet
    always @(posedge clock)
        if (init0 || go || end_ || reset) pend <= 1'b0;
        else if (g_tx_bit) pend <= 1'b1;
        else if (strobe) pend <= 1'b0;
    // how long each has been as it is, this cycle included; an abort forgets the past
    localparam [16:0] MAX = 17'h1FFFF;
    reg [16:0] n_a = MAX, n_out = MAX, n_s = MAX;
    wire [16:0] c_a = aborted ? MAX : edge_a ? 17'd0 : n_a, c_out = aborted ? MAX : out != out_q ? 17'd0 : n_out;
    wire [16:0] c_s = aborted ? MAX : edge_s ? 17'd0 : n_s;
    always @(posedge clock) begin
        n_a <= c_a == MAX ? MAX : c_a + 17'd1;
        n_out <= c_out == MAX ? MAX : c_out + 17'd1;
        n_s <= c_s == MAX ? MAX : c_s + 17'd1;
    end
`ifdef L8
    always @* if (!init0 && !init1) begin
        if (g_mode != 2'd2) assert (!a);                                   // A
        if (!aborted) assert (edge_s == strobe_q);                         // B
        if (strobe) assert (pend);                                         // C
        if (g_tx_bit) assert (!pend);
        if (done_) assert (!pend);
        if (!aborted && edge_a) assert (n_a >= H);                         // D
        if (!aborted && edge_s) assert (c_out >= H);                       // E, before
        if (!aborted && out != out_q) assert (n_s >= H);                   // E, after
    end
`ifndef NO_LEMMAS
    // helper lemmas (assertions too): the ages above follow the lane's phase counter
    always @* if (!init0 && !init1) begin
        assert (g_mode == 2'd2 || !g_ck_slot);
        if (g_mode == 2'd2 || g_mode == 2'd3) assert ({1'b0, g_ph} < {1'b0, div_int} + g_extra);
        assert (pend == (g_ck_slot && g_ph != 16'd0 && {1'b0, g_ph} <= H));
        assert (a == (g_ck_slot && (pend ? cpha : !cpha)));
        if (g_mode == 2'd1) assert (g_ph == 16'd0 && (aborted || (n_a == MAX && n_out == MAX && n_s == MAX && out == out_q)));
        if (g_mode[1]) begin
            if (g_ph != 16'd0) begin
                assert (c_out >= {1'b0, g_ph} - 17'd1);
                assert ({1'b0, g_ph} <= H ? c_a >= {1'b0, g_ph} - 17'd1 : c_a >= {1'b0, g_ph} - H - 17'd1);
                assert ({1'b0, g_ph} <= H ? c_s >= H : c_s >= {1'b0, g_ph} - H - 17'd1);
            end else begin
                assert (c_a >= H - 17'd1 && c_s >= H - 17'd1);
            end
        end
    end
`endif
`endif
endmodule

// ---------------------------------------------------------------------------------------
// L9: align mode (V4; ENGINE.md, Ethernet align mode). One RX lane, any line code, stuffing and timing, any
// commands, pins free. (That the bits before the pattern are skipped and the bytes and the CRC start with the
// next one is in L5 and L6, against a reference that looks for the pattern itself.)
//   A  while hunting: nothing is pushed for a new byte, cnt, bitpos, byte and crc hold, the lane is not Done
//   B  hunting starts only with a GO, and ends only when the last 16 bits match the pattern; sync_hit says so
//   C  the half-bit correction is only ever armed while hunting; with align 0 both bits stay 0
//   D  END pushes no partial byte, and a GO drops the byte that completes in its own cycle
//   E  crc_ok changes only in the cycle after a byte is pushed, or by GO or reset (residual mode)
module lane_align_props (
    input clock, `LANE_CFG_PORTS,
    input go, input end_, input crc_cmd, input reset, input samp,
    input [7:0] sync1, input [7:0] hsync
);
    reg init0 = 1'b1, init1 = 1'b1;
    always @(posedge clock) begin init0 <= 1'b0; init1 <= init0; end
    wire out, pop, push, done_, crc_ok, sync_hit, error, active, lost, g_tx_bit, g_data_left, g_rx_push, g_hunt, g_slip, g_resid_chk;
    wire [7:0] push_data, g_byte; wire [2:0] err_kind, g_bitpos; wire [15:0] g_cnt, g_sr; wire [31:0] g_crc; wire [1:0] g_mode; wire [5:0] g_left;
    spex_lane dut (.clock(clock), .clear(init0), `LANE_CFG_CONNECT(1'b1, clk_edge, 1'b0, 1'b1), .pkt_tx(1'b0), .pkt_ready(1'b0), .samp(samp),
        .go(go), .end_(end_), .crc_cmd(crc_cmd), .reset(reset), .sync1(sync1), .hsync(hsync),
        .tx_head(8'hFF), .tx_empty(1'b1), .out(out), .pop(pop), .push(push),
        .push_data(push_data), .done_(done_), .crc_ok(crc_ok), .sync_hit(sync_hit),
        .error(error), .err_kind(err_kind), .active(active), .lost(lost), .g_tx_bit(g_tx_bit),
        .g_data_left(g_data_left), .g_rx_push(g_rx_push), .g_hunt(g_hunt), .g_slip(g_slip), .g_byte(g_byte),
        .g_bitpos(g_bitpos), .g_cnt(g_cnt), .g_sr(g_sr), .g_crc(g_crc), .g_mode(g_mode), .g_left(g_left)
`ifndef NO_LEMMAS
        , .g_resid_chk(g_resid_chk)  // lemma only
`endif
        );

    wire idle = !active && !done_;
    reg [$bits(`CFG_BUS)-1:0] cfg_q;
    always @(posedge clock) cfg_q <= `CFG_BUS;
    always @* if (!init0 && !(idle && !go)) assume (`CFG_BUS == cfg_q);
    always @* begin
        assume (clk_pin_en || samp_lane || div_int >= 16'd4);
        if (crc_resid) assume (crc_width == 6'd0);
        assume ($onehot0({go, end_, crc_cmd}));
        if (init0 || init1) assume (!go && !end_ && !crc_cmd && !reset);
    end
    reg go_q = 1'b0, end_q = 1'b0, rst_q = 1'b0, hunt_q = 1'b0, byte_q = 1'b0, on_q = 1'b0, ok_q = 1'b0, chk_q = 1'b0;
    reg [15:0] cnt_q; reg [2:0] bitpos_q; reg [7:0] b_q; reg [31:0] crc_q;
    always @(posedge clock) begin
        go_q <= go && !init0; end_q <= end_ && !init0; rst_q <= reset && !init0; hunt_q <= g_hunt; byte_q <= g_rx_push;
        on_q <= active || done_; ok_q <= crc_ok; chk_q <= push && !go && !reset;
        cnt_q <= g_cnt; bitpos_q <= g_bitpos; b_q <= g_byte; crc_q <= g_crc;
    end
    wire on = active || done_;
    wire matched = ((g_sr ^ sync) & sync_mask) == 16'd0;
`ifdef L9
`ifndef NO_LEMMAS
    always @* if (!init0 && on) begin
        assert (g_resid_chk == (byte_q && crc_resid && !go_q && !rst_q));
        if (g_resid_chk) assert (push);
        assert (!crc_resid || g_left == 6'd0);
    end
`endif
    always @* if (!init0 && !init1) begin
        if (on && g_hunt) assert (align && !g_rx_push && !done_);                                    // A
        if (on && on_q && hunt_q && !go_q && !rst_q)
            assert (g_cnt == cnt_q && g_bitpos == bitpos_q && g_byte == b_q && g_crc == crc_q);
        if (on && go_q) assert (g_hunt == align);                                                    // B
        if (on && on_q && !go_q) begin
            if (!hunt_q) assert (!g_hunt);
            if (hunt_q && !g_hunt) assert (matched && sync_hit);
        end
        if (on && align && crc_resid) assert (sync_hit == !g_hunt);
        if (on && g_slip) assert (g_hunt && align && code == 2'd2);                                  // C
        if (align && cfg_q[0]) begin                                                                 // D
            if (go_q) assert (!push);
            if (end_q) assert (push == byte_q);
        end
        if (on && crc_resid && !go_q && !rst_q && !chk_q) assert (crc_ok == ok_q);                    // E
    end
`endif
endmodule

// ---------------------------------------------------------------------------------------
// L10: one lane of either direction, everything free. A context looks at the flags every second clock (ENGINE.md, Two contexts, rule 19a)
`ifdef L10
module lane_flags_props (
    input clock, `LANE_CFG_PORTS, input dir, input pkt_tx, input pkt_ready,
    input go, input end_, input crc_cmd, input reset, input samp,
    input [7:0] sync1, input [7:0] tx_head, input tx_empty
);
    reg init0 = 1'b1, init1 = 1'b1;
    always @(posedge clock) begin init0 <= 1'b0; init1 <= init0; end
    wire done_, crc_ok, sync_hit, error, active;
    spex_lane dut (.clock(clock), .clear(init0), `LANE_CFG_CONNECT(dir, clk_edge, readback, 1'b1), .pkt_tx(pkt_tx), .pkt_ready(pkt_ready), .samp(samp),
        .go(go), .end_(end_), .crc_cmd(crc_cmd), .reset(reset), .sync1(sync1), .hsync(sync1), .tx_head(tx_head), .tx_empty(tx_empty),
        .done_(done_), .crc_ok(crc_ok), .sync_hit(sync_hit), .error(error), .active(active));
    reg [$bits(`CFG_BUS):0] cfg_q; always @(posedge clock) cfg_q <= {dir, `CFG_BUS};
    always @* if (!init0 && (active || done_ || go)) assume ({dir, `CFG_BUS} == cfg_q);  // the host writes the settings only while the lane is Idle
    always @* assume (clk_pin_en || div_int >= 16'd4);
    // the other lane's strobe comes once a bit, and a bit is 4 clocks or longer (the compiler's limit for the divider)
    reg [2:0] sq = 3'd0; always @(posedge clock) sq <= {sq[1:0], samp};
    always @* if (sq != 3'd0) assume (!samp);
    // a CRC of 1 bit (no protocol has one) gives a result per sample, and a Manchester line with 1-clock glitches can give two samples in a row
    always @* assume (crc_width != 6'd1);
    // crc_resid gives a new result for every byte, so there crc_ok can fall by itself: a byte later, not claimed here
    wire resid = crc_resid;
    wire cmd = go || end_ || crc_cmd || reset;
    wire [3:0] fl = {done_, crc_ok, sync_hit, error};
    reg [3:0] rose; reg [3:0] fl_q; reg cmd_q;
    always @(posedge clock) begin fl_q <= init0 ? 4'd0 : fl; rose <= init0 ? 4'd0 : fl & ~fl_q; cmd_q <= cmd || init0; end
    always @* if (!init0 && !init1 && !cmd_q) assert ((rose & ~fl & {1'b1, !resid, 2'b11}) == 4'd0);
endmodule
`endif
