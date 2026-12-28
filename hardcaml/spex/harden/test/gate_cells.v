// Models of the three library cells that src/spex_chip.v names itself (clock gates and buffers), for the RTL test, which has no PDK. The gate-level test
// uses the PDK's own. The clock gate is the function of the library's model: a latch open while CLK is low, and an AND.
module sg13cmos5l_lgcp_1 (output GCLK, input CLK, input GATE);
    reg l;
    always @* if (!CLK) l = GATE;
    assign GCLK = CLK & l;
endmodule
module sg13cmos5l_buf_4 (output X, input A); assign X = A; endmodule
module sg13cmos5l_buf_8 (output X, input A); assign X = A; endmodule
