// An enabled register of MIN bits or more becomes a plain register behind the library's clock gate (latch and AND).
(* techmap_celltype = "$adffe" *)
module spex_cg_adffe (CLK, ARST, EN, D, Q);
  parameter WIDTH = 0; parameter CLK_POLARITY = 1; parameter EN_POLARITY = 1;
  parameter ARST_POLARITY = 1; parameter ARST_VALUE = 0;
  input CLK, ARST, EN; input [WIDTH-1:0] D; output [WIDTH-1:0] Q;
  wire _TECHMAP_FAIL_ = WIDTH < `MIN || !CLK_POLARITY;
  wire g;
  sg13cmos5l_lgcp_1 cg (.CLK(CLK), .GATE(EN_POLARITY ? EN : ~EN), .GCLK(g));
  \$adff #(.WIDTH(WIDTH), .CLK_POLARITY(1), .ARST_POLARITY(ARST_POLARITY), .ARST_VALUE(ARST_VALUE))
    q (.CLK(g), .ARST(ARST), .D(D), .Q(Q));
endmodule
