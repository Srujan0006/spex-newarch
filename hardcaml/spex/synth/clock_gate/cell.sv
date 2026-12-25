// One register: the gate cell (the function of the library's Verilog model: a latch open while CLK is low, and an AND) in front of a plain register equals a register with a clock enable, for any data, enable and
// reset at any time (every net is free in each step; a clock edge is two steps with different clock values).
module cell_eq (input clk, rst, en, d, input dummy);
  reg a; wire q, g;
  always @(posedge clk or posedge rst) if (rst) a <= 0; else if (en) a <= d;
  sg13cmos5l_lgcp_1 cg (.CLK(clk), .GATE(en), .GCLK(g));
  reg b; always @(posedge g or posedge rst) if (rst) b <= 0; else b <= d;
  reg seen = 0;
  always @(*) if (rst) seen = 1;
  always @($global_clock) begin
    if (seen) same: assert (a == b);
    loaded: cover (seen && a && b);
  end
endmodule
module sg13cmos5l_lgcp_1 (output GCLK, input CLK, GATE);
  reg l; always @* if (!CLK) l = GATE;
  assign GCLK = CLK & l;
endmodule
