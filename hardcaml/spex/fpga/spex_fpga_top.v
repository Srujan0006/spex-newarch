// SPDX-License-Identifier: Apache-2.0
// Board-independent FPGA top for SPEX: the Tiny Tapeout project (harden/src/project.v + spex_chip.v)
// unchanged, with sram_fpga.v in place of the IHP SRAM macros. Board-specific parts stay outside:
//   - clk: the engine clock. The specs assume 40 MHz (the chip is rated to 51.5 MHz at the slow corner);
//     derive it with the board's PLL in a board wrapper, or feed a 40 MHz oscillator directly.
//   - rst_n: active low (a button, or the host). The chip synchronises its release (2 cycles).
//   - host SPI (mode 0, SCK <= clk / 8): spi_cs_n, spi_sck, spi_mosi in, spi_miso out. Wire them to the
//     RP2040 or RP2350 (Pico; host/examples/board.py uses SPI0: SCK GP2, MOSI GP3, MISO GP4, CS GP5).
//   - pins[7:0]: the 8 protocol pins, bidirectional. A pin drives when the chip sets its output enable;
//     open-drain buses (I2C, 1-Wire, SMBus) need external pull-ups, as on the chip.
//   - irq, viol, entry, dbg[3:0]: status outputs (LEDs or a logic analyser).
// 3.3 V I/O. Every input that the chip samples has its own synchroniser inside the chip.
`default_nettype none

module spex_fpga_top (
    input  wire       clk,
    input  wire       rst_n,
    input  wire       spi_cs_n,
    input  wire       spi_sck,
    input  wire       spi_mosi,
    output wire       spi_miso,
    inout  wire [7:0] pins,
    output wire       irq,
    output wire       viol,
    output wire       entry,
    output wire [3:0] dbg
);
    wire [7:0] uo_out, uio_out, uio_oe;

    tt_um_srujan0006_newarch u_tt (
        .ui_in({5'b0, spi_mosi, spi_sck, spi_cs_n}), .uo_out(uo_out),
        .uio_in(pins), .uio_out(uio_out), .uio_oe(uio_oe),
        .ena(1'b1), .clk(clk), .rst_n(rst_n));

    genvar i;
    generate
        for (i = 0; i < 8; i = i + 1) begin : g_pin
            assign pins[i] = uio_oe[i] ? uio_out[i] : 1'bz;
        end
    endgenerate

    assign {dbg, entry, viol, irq, spi_miso} = uo_out;
endmodule
