// check.sh: every register bit as a box, so that its clock, reset, reset value and next value become outputs and its value an input.
module \$_DFF_PP0_ (input D, C, R, output Q); CUTREG _TECHMAP_REPLACE_ (.C(C), .R(R), .V(2'b00), .D(D), .Q(Q)); endmodule
module \$_DFF_PP1_ (input D, C, R, output Q); CUTREG _TECHMAP_REPLACE_ (.C(C), .R(R), .V(2'b01), .D(D), .Q(Q)); endmodule
module \$_DFF_P_ (input D, C, output Q); CUTREG _TECHMAP_REPLACE_ (.C(C), .R(1'b0), .V(2'b10), .D(D), .Q(Q)); endmodule
