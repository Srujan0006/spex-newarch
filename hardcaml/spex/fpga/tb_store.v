// SPDX-License-Identifier: Apache-2.0
// The store port's cycles on one memory macro (ENGINE.md, One-cycle byte writes, rules 1 and 6): a read followed directly by a
// byte write to the same or another word, the output held through the write, then a read directly after the write. Run by
// fpga/check.sh on the IHP model and on fpga/sram_fpga.v. +ren=1 drives the read enable high in the write cycle, +mask=1 sets every
// mask bit: both are planted faults that this bench must report.
`timescale 1ns/1ps
module tb_store;
    reg clk = 0, wen = 0, ren = 0; reg [7:0] addr = 0; reg [63:0] din = 0, bm = 0; wire [63:0] dout;
    RM_IHPSG13_1P_256x64_c2_bm_bist u (.A_CLK(clk), .A_MEN(wen | ren), .A_WEN(wen), .A_REN(ren), .A_ADDR(addr), .A_DIN(din), .A_DLY(1'b1),
        .A_DOUT(dout), .A_BM(bm), .A_BIST_CLK(1'b0), .A_BIST_EN(1'b0), .A_BIST_MEN(1'b0), .A_BIST_WEN(1'b0), .A_BIST_REN(1'b0),
        .A_BIST_ADDR(8'd0), .A_BIST_DIN(64'd0), .A_BIST_BM(64'd0));
    reg [63:0] shadow [0:255]; reg [63:0] was;
    integer k, seed = 7, bad_hold = 0, bad_data = 0, fren = 0, fmask = 0; reg [7:0] a, b, d; reg [2:0] n;
    task cycle; begin #5 clk = 1; #5 clk = 0; #1; end endtask
    task rd(input [7:0] x); begin wen = 0; ren = 1; addr = x; din = {2{$random(seed)}}; bm = 0; cycle; ren = 0; end endtask
    task wr(input [7:0] x, input [2:0] i, input [7:0] v); begin
        wen = 1; ren = fren != 0; addr = x; din = {8{v}}; bm = fmask != 0 ? {64{1'b1}} : 64'hFF << (8 * i); cycle; wen = 0; ren = 0;
        shadow[x][8 * i +: 8] = v; end endtask
    initial begin
        if (!$value$plusargs("ren=%d", fren)) fren = 0;
        if (!$value$plusargs("mask=%d", fmask)) fmask = 0;
        #1;
        for (k = 0; k < 256 * 8; k = k + 1) begin shadow[k / 8][8 * (k % 8) +: 8] = 0; wr(k / 8, k % 8, $random(seed)); end
        for (k = 0; k < 4000; k = k + 1) begin
            a = $random(seed); b = k[0] ? a : $random(seed); n = k[3:1]; d = $random(seed);
            rd(a); was = shadow[a];
            if (dout !== was) bad_data = bad_data + 1;
            wr(b, n, d);                                  // the very next cycle
            if (dout !== was) bad_hold = bad_hold + 1;    // rule 6: the word read stays
            if (k[4]) begin wr(b, n + 3'd1, ~d); if (dout !== was) bad_hold = bad_hold + 1; end
            rd(b);                                        // and the very next one
            if (dout !== shadow[b]) bad_data = bad_data + 1;
        end
        if (bad_hold == 0 && bad_data == 0) $display("PASS store port: 4000 read-write-read sequences");
        else $display("FAIL store port: output not held %0d times, wrong data %0d times", bad_hold, bad_data);
        $finish;
    end
endmodule
