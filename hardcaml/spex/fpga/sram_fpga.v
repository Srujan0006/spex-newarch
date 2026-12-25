// SPDX-License-Identifier: Apache-2.0
// FPGA stand-ins for the three IHP SRAM macros of harden/src/project.v, with the same module names and
// ports, so the FPGA build uses project.v and spex_chip.v unchanged. Same behaviour as the macro's model
// (test/RM_IHPSG13_1P_core_behavioral_bm_bist.v) for the way project.v drives it: one-cycle registered
// read when MEN and REN, write-through when MEN, WEN and REN, and the output holds between reads. The bit
// mask is the same for the 8 bits of a byte (one enable per byte here); the BIST port is tied to zero in project.v and ignored. Written in the
// form every FPGA tool infers as block RAM (one clock, one address, registered read with enable).
`default_nettype none

module spex_fpga_sram #(parameter W = 64) (
    input  wire         clk,
    input  wire         men, wen, ren,
    input  wire [7:0]   addr,
    input  wire [W-1:0] din, bm,
    output wire [W-1:0] dout
);
    // named as in the macro model (memory, dr_r, instance i_SRAM_1P_behavioral_bm_bist), so the chip
    // testbench's per-run clear of the RAMs reaches these too
    reg [W-1:0] memory [0:255];
    reg [W-1:0] dr_r;
    integer i;
    initial begin
        for (i = 0; i < 256; i = i + 1) memory[i] = {W{1'b0}};
        dr_r = {W{1'b0}};
    end
    always @(posedge clk)
        if (men) begin
            if (wen) for (i = 0; i < W / 8; i = i + 1) if (bm[8 * i]) memory[addr][8 * i +: 8] <= din[8 * i +: 8];
            if (ren) dr_r <= wen ? din : memory[addr];
        end
    assign dout = dr_r;
endmodule

module RM_IHPSG13_1P_256x64_c2_bm_bist (
    input  wire        A_CLK, A_MEN, A_WEN, A_REN,
    input  wire [7:0]  A_ADDR,
    input  wire [63:0] A_DIN,
    input  wire        A_DLY,
    output wire [63:0] A_DOUT,
    input  wire [63:0] A_BM,
    input  wire        A_BIST_CLK, A_BIST_EN, A_BIST_MEN, A_BIST_WEN, A_BIST_REN,
    input  wire [7:0]  A_BIST_ADDR,
    input  wire [63:0] A_BIST_DIN, A_BIST_BM
);
    spex_fpga_sram #(.W(64)) i_SRAM_1P_behavioral_bm_bist (.clk(A_CLK), .men(A_MEN), .wen(A_WEN), .ren(A_REN), .addr(A_ADDR),
                                .din(A_DIN), .bm(A_BM), .dout(A_DOUT));
    wire _unused = &{A_DLY, A_BIST_CLK, A_BIST_EN, A_BIST_MEN, A_BIST_WEN, A_BIST_REN, A_BIST_ADDR,
                     A_BIST_DIN, A_BIST_BM, 1'b0};
endmodule

module RM_IHPSG13_1P_256x32_c2_bm_bist (
    input  wire        A_CLK, A_MEN, A_WEN, A_REN,
    input  wire [7:0]  A_ADDR,
    input  wire [31:0] A_DIN,
    input  wire        A_DLY,
    output wire [31:0] A_DOUT,
    input  wire [31:0] A_BM,
    input  wire        A_BIST_CLK, A_BIST_EN, A_BIST_MEN, A_BIST_WEN, A_BIST_REN,
    input  wire [7:0]  A_BIST_ADDR,
    input  wire [31:0] A_BIST_DIN, A_BIST_BM
);
    spex_fpga_sram #(.W(32)) i_SRAM_1P_behavioral_bm_bist (.clk(A_CLK), .men(A_MEN), .wen(A_WEN), .ren(A_REN), .addr(A_ADDR),
                                .din(A_DIN), .bm(A_BM), .dout(A_DOUT));
    wire _unused = &{A_DLY, A_BIST_CLK, A_BIST_EN, A_BIST_MEN, A_BIST_WEN, A_BIST_REN, A_BIST_ADDR,
                     A_BIST_DIN, A_BIST_BM, 1'b0};
endmodule
