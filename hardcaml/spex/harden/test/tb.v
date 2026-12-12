`default_nettype none
`timescale 1ns / 1ps

// SPEX testbench for the Tiny Tapeout harness (cocotb drives it from test.py). Same wiring as the template's tb.v,
// with the SPEX top in place of tt_um_example, plus clear_srams: test.py calls it at the start of each recorded run
// in vectors_chip.txt, because the Hardcaml simulation that recorded the vectors starts every run with zeroed RAMs.
// The SRAM instance names (u_rec0, u_rec1, u_cov) are kept by the flow, so the paths hold in the gate-level netlist.
module tb ();

  initial begin
    $dumpfile("tb.fst");
    $dumpvars(0, tb);
    #1;
  end

  reg clk;
  reg rst_n;
  reg ena;
  reg [7:0] ui_in;
  reg [7:0] uio_in;
  wire [7:0] uo_out;
  wire [7:0] uio_out;
  wire [7:0] uio_oe;

  tt_um_srujan0006_newarch user_project (
      .ui_in  (ui_in),    // [0] HOST_CS_N, [1] HOST_SCK, [2] HOST_MOSI
      .uo_out (uo_out),   // [0] MISO, [1] IRQ, [2] VIOL, [3] ENTRY, [7:4] debug nibble
      .uio_in (uio_in),   // the 8 protocol pins
      .uio_out(uio_out),
      .uio_oe (uio_oe),
      .ena    (ena),
      .clk    (clk),
      .rst_n  (rst_n)
  );

  // test.py pulses clear_mem high for one step
  reg clear_mem = 0;
  integer k;
  always @(posedge clear_mem) begin
    for (k = 0; k < 512; k = k + 1) begin  // X1: 512-word macros
      user_project.u_rec0.i_SRAM_1P_behavioral_bm_bist.memory[k] = 0;
      user_project.u_rec1.i_SRAM_1P_behavioral_bm_bist.memory[k] = 0;
      user_project.u_cov.i_SRAM_1P_behavioral_bm_bist.memory[k] = 0;
    end
    user_project.u_rec0.i_SRAM_1P_behavioral_bm_bist.dr_r = 0;
    user_project.u_rec1.i_SRAM_1P_behavioral_bm_bist.dr_r = 0;
    user_project.u_cov.i_SRAM_1P_behavioral_bm_bist.dr_r = 0;
  end

endmodule
