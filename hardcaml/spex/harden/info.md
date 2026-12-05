<!---
Datasheet page for the Tiny Tapeout docs. Source: hardcaml/spex/harden/info.md; copied to docs/info.md by
hardcaml/spex/harden/sync_root.py. Edit the source, not the copy.
-->

## How it works

SPEX runs a protocol **spec**, not a program. A spec is a timed automaton: up to 64 locations, each with up to 4
guarded edges. A guard tests pin levels and pin changes, a window `lo <= c <= hi` on one of three 16-bit clocks,
and a data flag (TX bit, RX bit, a counter, FIFO state, a bit-lane flag). The edge's action sets or releases pins,
sends a bit, shifts bytes in or out of the FIFOs, resets clocks and gives commands to the bit lanes. The same
spec runs in four roles:

- **Drive**: play one side of the protocol (controller or target).
- **Check**: watch a bus without driving it and log every violation (unexpected pin change, timeout,
  ambiguous input) with a 32-bit cycle timestamp, the location and the pins.
- **Stress**: drive at the earliest point, the latest point or a random point of every timing window.
- **Cover** (with any role): per location and edge, a count and the minimum and maximum time taken.

Blocks:

- A location store (64 x 512 bits in two IHP 256x64 SRAM macros). Entering a location takes 5 cycles (FETCH),
  then all 4 guards are checked in parallel every cycle and the lowest true edge fires. An edge back to the same
  location costs no cycles.
- Two bit lanes for serial framing: fractional divider or clock pin, NRZ / NRZI / Manchester, CAN or USB bit
  stuffing, CRC up to 32 bits, a sync matcher, header skip and length field, TX readback (bit error, lost
  arbitration).
- 32-byte TX and RX FIFOs, an 8-entry violation log and a coverage store (an IHP 256x32 SRAM macro).
- A host SPI target (mode 0, SCK up to clk / 6) for everything: CSRs, the spec image (checked by CRC before
  `start` is accepted), FIFOs, log and coverage.

The protocols tested so far: UART TX and RX, SPI controller and target (modes 0 to 3), I2C controller and target
(clock stretching), 1-Wire, CAN 2.0A transmit and receive, a CAN to UART bridge, and USB low-speed transmit and
receive (NRZI, stuffing, CRC-16), and 10BASE-T transmit and receive (Manchester with a phase-tracking receiver,
802.3 frames with FCS, link pulses; tested with ARP and ping frames). A new protocol is a new spec loaded over SPI.

Known limit: the shortest pulse a spec can make is one location change, 5 clock cycles. 10BASE-T link pulses are
therefore 125 ns at 40 MHz, not the nominal 100 ns. That is inside the 0.6 to 2.0 bit times (60 to 200 ns) a
10BASE-T receiver must accept (IEEE 802.3 14.3.1.3.2 and Figure 14-12, as tested by the UNH-IOL 10BASE-T MAU test
suite, test 14.2.4), and stays inside it for clocks from 25 to 83 MHz. The pulse shape at the connector depends on
the board's transmit network.

Signed off in the 8x4 harden at 56.7 MHz at the slow corner (worst setup slack 3.17 ns at the 20.8 ns flow
clock, a register-to-register path). At the typical and fast corners the worst path reported is the `rst_n` input
into the falling-edge pin register, a half-cycle path, so 1/(20.8 ns - slack) is only a lower bound there: at least
63.0 MHz (typical) and 64.7 MHz (fast). The specs assume a 40 MHz clock.

Design-rule waiver (10BASE-T receive harden, 2026-12-05). One SRAM macro pin exceeds the macro library's own
capacitance limit after detailed routing. The flow's constraints set no capacitance limit of their own, so the limit
comes from the macro's library:

| Pin | Check | Value | Limit | Over | Corner |
|---|---|---|---|---|---|
| `u_cov/A_DOUT[18]` | max capacitance | 0.0642 pF | 0.064 pF | 0.3 % | typical and fast |

Sign-off prints this check to two decimals (0.06 against 0.06); the value above is OpenSTA on the signed-off netlist
and parasitics. It is safe because the pin drives two gates over 0.057 pF of wire, the overshoot is 0.0002 pF, the
slow corner (where the edge is slowest) has no violation, every path meets setup with at least 3.17 ns of slack at the
slow corner, and the gate-level replay of the hardened netlist passes. There are no slew violations.

## How to test

1. Give the chip a clock (40 MHz for the shipped specs) and release `rst_n`.
2. Over the host SPI (ui[0..2], uo[0]): write the spec image (a 16-byte header with a CRC, then 64 bytes per spec location, up to 64; the rest of the store is the packet area), wait for
   `image_valid`, set the role and the start location, and `start`.
3. Connect the device or bus under test to the protocol pins uio[0..7]. In Check the chip never drives them.
4. Read the violation log, the RX FIFO and the coverage over SPI. IRQ (uo[1]) goes high when the log is not
   empty, a FIFO crosses its watermark, the engine halted on a violation, or a flagged location is entered.

The frame format and register map are in `hardcaml/spex/src/host_spi.ml`, the location record in
`hardcaml/spex/src/layout.ml`, and the image file and load sequence in `hardcaml/spex/src/loader.ml`. The cocotb test in `test/` replays 122,345 cycles recorded from the Hardcaml
simulation through the chip's pins (spec loads, protocol runs, host traffic) and checks every output on every
cycle.

Debug nibble uo[7:4], chosen by CONFIG `dbg_sel`: 0 = current location bits 3:0; 1 = location bits 5:4 and the
taken edge; 2 = {edge taken, accepting, running, halted on violation}; 3 = {violation kind, RX overflow, coverage
overrun}. VIOL (uo[2]) pulses for one cycle per violation. ENTRY (uo[3]) is high while a location is fetched.

## External hardware

A host that talks SPI mode 0 (the demo board's RP2040), and the device or bus under test on uio[0..7]. Pins are
push-pull or open-drain per spec. For I2C and 1-Wire add pull-up resistors.
