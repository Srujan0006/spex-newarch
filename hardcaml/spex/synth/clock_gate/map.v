// An enabled register of MIN bits or more becomes plain registers behind the library's clock gate (latch and AND). The library has one
// gate size, which drives at most 0.3 pF, so a register of more than MAX bits is split into equal parts, each with a gate of its own.
(* techmap_celltype = "$adffe" *)
module spex_cg_adffe (CLK, ARST, EN, D, Q);
  parameter WIDTH = 0; parameter CLK_POLARITY = 1; parameter EN_POLARITY = 1;
  parameter ARST_POLARITY = 1; parameter ARST_VALUE = 0;
  input CLK, ARST, EN; input [WIDTH-1:0] D; output [WIDTH-1:0] Q;
  wire _TECHMAP_FAIL_ = WIDTH < `MIN || !CLK_POLARITY;
  localparam N = (WIDTH + `MAX - 1) / `MAX, P = (WIDTH + N - 1) / N;  // parts, bits of a part
  genvar i;
  generate for (i = 0; i < N; i = i + 1) begin : part
    localparam LO = i * P, W = WIDTH - LO < P ? WIDTH - LO : P;
    localparam [W-1:0] RV = ARST_VALUE >> LO;
    wire g;
    sg13cmos5l_lgcp_1 cg (.CLK(CLK), .GATE(EN_POLARITY ? EN : ~EN), .GCLK(g));
    \$adff #(.WIDTH(W), .CLK_POLARITY(1), .ARST_POLARITY(ARST_POLARITY), .ARST_VALUE(RV))
      q (.CLK(g), .ARST(ARST), .D(D[LO +: W]), .Q(Q[LO +: W]));
  end endgenerate
endmodule
