`timescale 1ns/1ps
// M2 (batch 3, 2026-12-09): the wrapper's reset synchronizer, checked directly on
// project.v (the chip vectors start every run with idle cycles, so they cannot see it).
// Requirements (harden/src/project.v): clear rises as soon as rst_n falls, without a clock
// edge (asynchronous assert); after rst_n rises, clear stays high for exactly two rising
// clock edges (synchronous release); pins_hn reads 0 while clear is high. Planted bugs:
// run.sh's mutants (one flop, synchronous assert, clear from rst_n directly).
module tb_reset;
  reg clk = 0, rst_n = 1;
  reg [7:0] uio_in = 8'hA5;
  wire [7:0] uo_out, uio_out, uio_oe;
  integer errors = 0, k;
  tt_um_srujan0006_newarch dut (.ui_in(8'h01), .uo_out(uo_out), .uio_in(uio_in), .uio_out(uio_out),
    .uio_oe(uio_oe), .ena(1'b1), .clk(clk), .rst_n(rst_n));
  wire clear = dut.u_chip.clear;
  task tick; begin #4 clk = 1; #5 clk = 0; #1; end endtask
  task check(input c, input [255:0] what); begin
    if (clear !== c) begin errors = errors + 1; $display("FAIL: %0s: clear %b", what, clear); end
  end endtask
  initial begin
    rst_n = 0; tick; tick; rst_n = 1; for (k = 0; k < 4; k = k + 1) tick;
    check(0, "settled after a first reset");
    // assert between clock edges: clear must follow at once
    #2 rst_n = 0; #0.5; check(1, "asynchronous assert (0.5 ns after rst_n falls, no clock edge)");
    #1.5; tick; tick;
    if (dut.pins_hn !== 8'h00) begin errors = errors + 1; $display("FAIL: pins_hn %h while in reset", dut.pins_hn); end
    // release 1 ns after a falling edge: clear stays high for two rising edges
    rst_n = 1; #1; check(1, "release: before the first rising edge");
    tick; check(1, "release: after one rising edge");
    tick; check(0, "release: after two rising edges");
    tick; check(0, "release: after three rising edges");
    if (errors == 0) $display("PASS: reset synchronizer"); else $display("FAIL: %0d errors", errors);
    $finish;
  end
endmodule
