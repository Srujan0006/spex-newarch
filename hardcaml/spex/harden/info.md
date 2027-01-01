<!---
Datasheet page for the Tiny Tapeout docs. Source: hardcaml/spex/harden/info.md; copied to docs/info.md by
hardcaml/spex/harden/sync_root.py. Edit the source, not the copy.
-->

## How it works

SPEX runs a protocol **spec**, not a program. A spec is a timed automaton: up to 64 locations, each with up to 4
guarded edges. A guard tests pin levels and pin changes, a window `lo <= c <= hi` on one of three 16-bit clocks
(which count every 1, 8, 64 or 512 cycles, chosen per location),
and a data flag (TX bit, RX bit, the parity of the RX shift register, a counter, FIFO state, a bit-lane flag, a
byte CRC check). The edge's action sets or releases pins, sends a bit or a 2-, 4- or 8-pin group, shifts bits or
pin groups in or out of the FIFOs, counts up or down, resets clocks and gives commands to the bit lanes. With
CONFIG2 (CSR 0x2D) bit 0 set, a pin change that no edge used stays visible until an edge uses it or the spec leaves
the location, so an edge can wait on a change and a flag that turns true later (a bit lane's `done`). The same spec runs in four roles:

- **Drive**: play one side of the protocol (controller or target).
- **Check**: watch a bus without driving it and log every violation (unexpected pin change, timeout,
  ambiguous input) with a 32-bit cycle timestamp, the location and the pins.
- **Stress**: drive at the earliest point, the latest point or a random point of every timing window.
- **Cover** (with any role): per location and edge, a count and the minimum and maximum time taken.
  An update takes two cycles. If a different edge fires in between, its update is dropped, the coverage overrun flag is set and a
  drop counter (CSR 0x24) goes up; counts are then lower bounds. `start` clears the flag, only drop-clear clears the counter.

Blocks:

- A location store (128 records of 32 bytes in two IHP 256x64 SRAM macros; a location with more than two edges takes two records). Entering a
  location takes 3 cycles, 5 for its third and fourth edge (see Speed below),
  then all guards are checked in parallel every cycle and the lowest true edge fires. An edge back to the same
  location costs no cycles.
- Two bit lanes for serial framing: fractional divider or clock pin, NRZ / NRZI / Manchester, CAN or USB bit
  stuffing, CRC up to 32 bits, a sync matcher, header skip and length field, TX readback (bit error, lost
  arbitration).
- 16-byte TX and RX FIFOs, a 4-entry violation log and a coverage store (an IHP 256x32 SRAM macro). With frame
  commit on, the host sees received bytes only once the spec commits the frame, and a violation drops a half
  frame. A byte CRC unit (CRC-8 as in SMBus PEC, CRC-16/Modbus, or an 8-bit sum) checks the bytes the engine
  frames.
- A host SPI target (mode 0, SCK up to clk / 8) for everything: CSRs, the spec image (checked by CRC before
  `start` is accepted), FIFOs, log and coverage.

The protocols tested so far: UART TX and RX (8N1, and 8E1/8O1 with the parity bit sent and checked in silicon), SPI controller and target (modes 0 to 3), I2C controller and target
(clock stretching), 1-Wire, CAN 2.0A transmit and receive, a CAN to UART bridge, and USB low-speed transmit and
receive (NRZI, stuffing, CRC-16), and 10BASE-T transmit and receive (Manchester with a phase-tracking receiver,
802.3 frames with FCS, link pulses; tested with ARP and ping frames), JTAG host and monitor, SWD host (read, write, ACK and parity)
and monitor, PS/2 device and host, LIN commander and monitor, WS2812 LED data, DMX512 transmit and receive,
NEC infrared transmit (demodulated or on a 38 kHz carrier) and receive, Wiegand reader and panel, MDIO station and
monitor (Clause 22), I2S controller-transmitter and receiver, SENT (SAE J2716) transmitter and timing monitor, and
HDLC transmit and receive on a bit lane (zero insertion, X.25 FCS).

Also expressed and tested, each as a driver and a checker: quad SPI, SD and SDIO, LPC, RMII, I3C (SDR private writes),
MIL-STD-1553B, MicroWire, Joybus, UNI/O, ISO 7816-3 (T=0), a 1-Wire device, PS/2 host-to-device, ARINC 429,
EM4100 RFID, DHT22, quadrature and STEP/DIR, SMBus with PEC, HDMI-CEC, Modbus RTU, HD44780 displays, hobby-servo PPM, MIDI,
KNX TP1, SSI encoders, DALI, DShot, SDI-12 (a monitor and a recorder), RC-5 infrared, SpaceWire (character level),
SAE J1850 VPW, USB Power Delivery (300 kbit/s BMC on the CC wire) and the GPIB (IEEE 488.1) byte handshake. A new
protocol is a new spec loaded over SPI.

### Lane plus engine: two unrelated signals at once

Two independent specs need two contexts (below), and each then runs at half the clock. A spec that must keep the full clock can use a bit lane
instead: the lane receives a serial line on its own while the engine sends something else, if the spec has one spare edge in every location to arm
the lane for the next byte. `with_uart_rx` in `src/protocols.ml` adds that edge to a spec.

Tested in simulation: the engine sends hobby-servo PPM on one pin while a lane receives UART on another. The
PPM line is the same in every cycle with and without UART traffic, and no byte is lost at 115,200 baud with the
bytes back to back (40 MHz). With this spec 363,636 baud still worked in all 29 phases tried, the fastest rate tested: the lane must
be armed again within half a stop bit. A low stop bit is not
reported.

### 10BASE-T Ethernet

SPEX sends and receives 10BASE-T frames with no extra digital logic; a cable needs analog parts (External hardware). It has been simulated only, not measured on a chip or
connected to a network. It needs a 40 MHz clock.

- **Transmit** (`eth10_tx`): preamble, start delimiter, frame, FCS and end-of-frame pulse on a bit lane, then link
  pulses every 16 ms. Frames come from the packet store, so a full 1518-byte frame goes out without the host
  having to keep up.
- **Receive** (`eth10_rx`): the lane recovers the clock and stores the raw frame in the packet store. The host library
  (`deframe` in `host/spex_eth.py`) finds the start delimiter, aligns the bytes and checks the FCS.
- `host/spex_eth.py` does both from Python, and `host/examples/ethernet.py` sends an ARP request. Tested against an independent
  802.3 encoder and decoder with ARP, ping and 1518-byte frames.

The pins are logic level: a line driver and a transformer are needed for a cable.

10BASE-T link pulses are 100 ns at 40 MHz, the nominal width, set in single clock cycles by a timed edge. A
10BASE-T receiver must accept 0.6 to 2.0 bit times (IEEE 802.3 14.3.1.3.2 and Figure 14-12, as tested by the UNH-IOL
10BASE-T MAU test suite, test 14.2.4). The pulse shape at the connector depends on the board's transmit network.

### Speed

An interval that ends in another location takes 4 cycles or more, so a spec that needs a new location per clock edge is limited by it. The fastest setting at
which each spec works against its protocol's device, at 40 MHz, from RTL simulation (`test/test_speed_table.ml`):

| Protocol | Fastest setting | Rate |
|---|---|---|
| UART TX | 4 cycles per bit | 10.00 Mbit/s |
| UART RX | 8 cycles per bit | 5.00 Mbit/s |
| I2C controller | quarter bit of 4 cycles | 2.50 MHz |
| SPI controller (`spi_controller`) | half period of 4 cycles | 5.00 MHz |
| JTAG host | half period of 4 cycles | 5.00 MHz |
| SWD host | half period of 4 cycles | 5.00 MHz |

**A receiver on a fast external clock (packet mode).** If the spec ends a frame early (the END command), the last, partial byte can be lost
in one case: lane 1, clocked by a pin at 2 chip cycles per bit (20 MHz at a 40 MHz chip clock). The chip then sets `rx_overflow` and counts one in the
lane's drop counter, so the loss is never silent; whole bytes are kept. At 3 cycles per bit or more, on lane 0, and with the lane's own divider (4
cycles or more) nothing is lost. The compiler warns below 3 cycles per bit when the clock's speed is given in the host options (`pkt_rx_clock`); it
cannot know the speed of a clock it is not told about. Exhaustive search of the port's states, not a measurement.

### Options

CONFIG2 (CSR 0x2D) holds six options, all off at reset. The host libraries set bits 2 to 4 with `set_options` and the trace
with `set_trace`.

| Bit | Name | What it does |
|---|---|---|
| 0 | `keep_chg` | an unused pin change stays visible until an edge uses it |
| 1 | - | reads 0 (was `fetch_ahead` until version 3) |
| 2 | `rx_inv` | inverts the bits the engine shifts in |
| 3 | `par_run` | the parity flag covers every bit since the last `crc_init` or frame commit, not only the 8 in the shift register |
| 4 | `pre_entry` | clocks reset on entry start at the new location's clock rate. Without it they can be up to 2 counts ahead |
| 5 | `trace_en` | version 2: record pin changes, see below |
| 6 | `trace_wrap` | version 2: a full trace keeps the newest 256 entries instead of the first 256 |

Edges can also receive on different pin groups in one spec: each edge picks one of eight entries of the RX map (CSRs 0x30 to
0x37).

### Checks that run on the chip

- **Digest** (CSRs 0x38 to 0x3B): a 32-bit value updated on every edge and every violation, from the edge taken, the
  location, the violation kind and the pins. `start` clears it. Two runs with the same bus timing give the same value, so a host
  can compare a chip with the simulation in one read. Read it after the engine has stopped.
- **Tripwires** (CSR 0x3C, bits 3:0): four flags that must stay 0: the Check role drove a pin, an open-drain pin was driven high,
  the engine reached an illegal state, a FIFO count left its range. Formal proofs show that the design never sets them, so a 1 on a real
  chip means a fault.
- **TX underrun** (CSR 0x13 bit 4): the engine or a lane asked for a byte and the TX FIFO was empty.

CTRL bit 3 clears the tripwires and the underrun flag.

### Capture a bus and write its spec

The `capture` image watches all eight pins and logs each change with its cycle. On a PC, `bin/learn.exe` turns the capture into a
**checker**, which flags any later change or timing the capture did not show, and a **player**, which drives the same signals
back. The checker remembers only the last few pin patterns, so it does not learn how long a frame is or what the bits mean. The
host must read the log at least as fast as the pins change; if it falls behind, the capture is refused.

**Trace mode (version 2).** With `trace_en` set at `start`, the chip writes every pin change of the run into the coverage store:
up to 256 entries of `{cycles since the last entry, levels of all 8 pins}`, at any speed up to a change in every cycle. The first
entry always holds the levels at the start. `trace_mask` (CSR 0x2E) picks the pins that count. Read `trace_ptr` (CSR 0x2F) and the
full and wrapped flags (CSR 0x3C, bits 7 and 6; its bits 3:0 are the tripwires) after the engine has stopped, then the entries from space 2. Changes lost to a full store are
counted in CSR 0x24. Trace and coverage share the store, so a `start` with both on is refused. `host/capture.py` does all this
in `record_trace`.

### Data table: devices that answer without a host (version 3)

Up to 2,048 bytes of the store, above the spec, can hold a table that the spec reads and writes itself. So an I2C EEPROM, an I2C sensor, an SPI flash or a
1-Wire temperature sensor answers from the chip alone after `start`.

| CSR | Access | Content |
|---|---|---|
| 0x48 | read/write | `tbl_base`: the first byte / 16, a multiple of the size |
| 0x49 | read/write | bit 7 `tbl_en`, bit 6 `tbl_ro` (the spec's writes change nothing), bits 3:0 the size as a power of two (4 to 11) |
| 0x4A | read | bit 7 `tbl_late` (a read came too early, or a write was dropped or refused), bits 3:0 how many writes were lost (stops at 15) |

- Set 0x48 and 0x49 only while the engine is stopped. While it runs a write changes nothing and sets `host_err`, cause 1.
- The host may change table bytes during a run through space 7. The byte the spec has already read ahead is not read again, so **the old byte may be sent
  once** after the write. A value of two or more bytes is changed one byte at a time, so a device may send **half of the old value and half of the new
  one**. A spec that must not do this needs its own protection, for example two copies and an index byte.
- Since version 3 the CSR space checks all 16 address bits: an address from 0x40 up without a register reads 0 and ignores writes. Before, only the low six
  bits counted.
- Image files have format version 5. Older loaders refuse them. The host library refuses a start with more packet lanes than the spec's
  table reads allow.

Speeds in simulation at 40 MHz: SPI flash read 2.00 MHz, fast read 4.00 MHz, I2C 400 kHz.

### Two contexts: two specs at once (version 3)

One chip can run two specs, A and B, on the same or on different pins: a controller and a checker for its bus, or an I2C controller and a UART receiver.
They take turns, clock by clock: A, B, A, B. Set `dual` = 1 for it. `dual` is 0 after reset, and then the chip behaves as with one context.

**Full speed is only for one spec with `dual` = 0.** With `dual` = 1 each spec runs at half the clock (20 MHz and steps of 50 ns at 40 MHz), **also when the other one
has halted or has nothing to do**. An image says whether it was compiled for one context or two, and the host library refuses to load it in the other mode.

| CSR | Access | Content |
|---|---|---|
| 0x50 | read/write, stopped | bit 7 `dual`, bit 6 `halt_both`, bit 5 `cov_wait`, bits 1:0 the role of B |
| 0x51 | read/write, stopped | the pins of B (1 = B's) |
| 0x52 | read/write, stopped | the parts of B: bit 0 TX FIFO, 1 RX FIFO, 2 lane 0, 3 lane 1, 4 data table, 5 byte CRC |
| 0x53, 0x54 | read/write | start and recover location of B |
| 0x55, 0x56 | read | B: running, halted, accepting, fetching (bits 7:4); its location. STATUS and CUR_LOC show A |
| 0x57 | read | bit 7: a spec used something it does not own; bit 6 which (1 = B); bits 2:0 what: 0 pin, 1 TX FIFO, 2 RX FIFO, 3 and 4 lanes, 5 table. CTRL bit 3 clears it |

- **Ownership.** Every pin and part has one owner. A spec cannot change the other's pin or use its part. Trying it in Drive or Stress sets CSR 0x57. In the Check role a pin action does nothing, as always, and is no error.
  **So a controller spec in Check is no checker:** it goes on by its own timers and does not notice that a pin never moved. Use a spec that listens, such as those in `src/checkers.ml`; the compiler, the loader and the host
  library warn about the others.
- **Packet start.** With `dual` = 1 the first bit of a packet from a lane can leave up to 8 clocks (200 ns, lane 0) or 10 clocks (250 ns, lane 1) later than with a free memory, when the other context changes location just
  then. The bits after it keep their distance. For an exact start use the TX FIFO.
- **Short pulses.** A context looks at the pins every second clock. It is sure to see a pulse **longer than 2 clocks (50 ns at 40 MHz)**; with one context 1 clock is enough. A pulse of 1 to 2 clocks is seen by at
  least one context, and **the other can miss it**. So "B logged nothing" means "nothing longer than 50 ns". The bit lanes look at every clock.
- **Start and stop.** One `start` starts both, and one `stop` stops both. A `start` is refused (`host_err`, cause 4) if any of the four locations, B's too, is outside the spec.
- **Halt.** A violation that halts one context does not stop the other, unless `halt_both` is set. The halted context's pins keep their last level, as with one context, and **its bit lanes
  are reset**: a lane that was sending stops in the middle of its bit and its output goes to 1, the idle level. IRQ tells the host. The TX FIFO keeps its bytes, and coverage updates on their way are still written.
- **Outputs.** VIOL is for both contexts and IRQ for the chip. **ENTRY and the current location in the debug nibble follow A only.** The log is shared; the location says whose entry it is.
- **Coverage.** Both contexts share one memory, and an update needs it for two clocks. With `cov_wait` = 1 one update can wait, so nothing is lost unless a context takes two edges in two of its turns in a row. The host library
  turns it on whenever `dual` = 1. Every report starts with the number of updates that were lost.

In simulation at 40 MHz, with `cov_wait` = 1, no update was lost in: I2C controller (385 kHz) and checker, SPI controller (2.5 MHz) and checker, I2C EEPROM and checker, I2C sensor and checker (outside controller at 400 kHz), and
I2C controller and UART line (115200 baud). In all of them the second spec listens to the pins.

### More pins, and wires between the specs (version 4)

Each spec has 8 logical pins. After reset they are `uio[0..7]`, and `uo[4..7]` is the debug nibble. Settings, written while the chip is idle, change that:

- **Inputs:** logical pins 0 to 4 can read `ui[3..7]` instead, each pin by itself. The input moves, the output stays: one logical pin can receive on `ui[3]` and send on `uio[0]`, which gives a full-duplex UART on one pin number.
- **Outputs:** each of `uo[4..7]` can show logical pin 0 to 3 of either spec, behind the same pin source (engine or lane). So an SPI controller can work on `uo[4..6]` and `ui[6]` while the other spec has `uio`.
- **Wires:** three bits that one spec sets with a compute record and either spec reads as logical pins 5 to 7. A spec sees the other one's change 1 clock after it. Example: a spec that hears its I2C address and tells the other to send.

What to know:

- An output `uo` is never released: it is 1 before the first drive, after a stop and where the spec releases the pin. So it is no open-drain pin, and the host library refuses that.
- **The chip cannot read `uo` back.** A checker sees `uo[4..7]` only if the board has a wire from it to an input. A spec that reads its own output pin needs that wire too.
- A spec that owns `uio[p]` drives it as well as the output that shows logical pin p.
- **A halted spec's wires keep their level** while the other one runs, like a line left on a board. A spec that waits for a wire should have a limit on the wait. The wires go to 0 when both specs are idle.
- The violation log shows the 8 logical pins as the spec saw them. **Trace mode records `uio` only**, not `ui`, `uo` or the wires.
- Both specs share one pin source per logical pin number. The falling-edge input sampler (10BASE-T) works on `uio` only.

### SPI controller with a clock from a lane (version 2)

A sending lane can make the clock next to its data, and the other lane can take its sample points from it. The engine then only
moves CS, so SCK can be a quarter of the chip's clock: 10 MHz at 40 MHz, both directions at once, all four SPI modes.

- Lane byte 28 (space 6): `ck_en` bit 0, `cpol` bit 1, `cpha` bit 2 for the sender; `samp_lane` bit 3 and `samp_dly` bits 6:4 for the
  receiver, which samples `samp_dly` + 1 cycles after the middle of each bit.
- `pin_src_hi` (CSR 0x3E) is a fourth source bit for each pin: source 8 is lane 0's clock, 9 is lane 1's; 10 to 15 read as the engine.
- The divider is 4 or more; an odd divider or a fraction only makes the second half of a bit longer. The clock is at its idle level whenever
  no bit is sent. A CRC the spec asks for late pauses the clock.
- No sample delay fits every device. At divider 4 a setting works for four whole cycles of MISO delay (pads and device): `samp_dly` 2 for 0 to
  2 cycles, 3 for 0 to 3, 4 for 1 to 4.
- The host's own SPI port is slower than a 10 MHz bus, so a transfer over 16 bytes at that speed uses packet mode. The image `spi_lane` and
  `host/spex_spi.py` do that, up to 1,887 bytes with CS low.
- The spec must drive SCK before CS falls, and wait for the receiving lane's `done` before CS rises.
- RTL simulation only, with a software target that answers on whole cycles. Not tried on hardware.

### Byte compares (version 2)

With `match8` (CSR 0x2D bit 7) an edge can wait for a whole received byte. Set the values while the engine is stopped.

| Flag | True when the receive register equals | Register |
|---|---|---|
| 7 | value A | `match_addr`, CSR 0x05, all 8 bits |
| 15 | value B | `match_b`, CSR 0x3D |
| 13 | the inverse of the last byte the spec pushed | |

- `match_mask` (CSR 0x3F, reset 0xFF): only the bits that are 1 are compared, in all three. Mask 0 makes all three true.
- Flags 13 and 15 are lane 1's `crc_ok` and `error` when `match8` is 0, so a spec cannot use both. The compiler refuses that.
- An edge that shifts a bit in does not see that bit in its own guard.
- `host/spex_host.py`: `set_match(True, a=..., b=..., mask=...)`.

Three specs use it. The SDI-12 monitor needs 9 locations instead of 14 and ends at LF; a response without LF, such as a binary packet, is a
TIMEOUT there. The SDI-12 recorder ends a response at LF, not 1.66 ms later. The NEC receiver refuses a frame whose inverse bytes are wrong,
for two more locations. RTL simulation only, not tried on hardware.

### Ethernet receive on the chip (version 2)

The image `eth10_rx_v2` finds the start delimiter, aligns the bytes and checks the FCS on the chip. The packet store then holds the frame
from destination to FCS, and `pkt_cnt` is its length. `AlignReceiver` in `host/spex_eth.py` drives it.

- Two lanes take turns, each with its own 1,536-byte region, so two 1,518-byte frames can come in 9.6 us apart. A third is lost if
  the host has not read the first by then.
- Only frames with a good FCS are reported: one byte in the RX FIFO, and IRQ. Bad ones are counted in the bit counter (CSR 0x29, wraps at 256).
- After reading a frame, push any byte into the TX FIFO to give its region back.
- Up to 45 bits of the preamble may be missing. `eth10_rx` can lose a frame if even half a bit is.

The setting is `align`, bit 7 of lane configuration byte 28. The lane then waits until the last 16 bits match `sync` under `sync_mask`; the next
bit is the first data bit. With `crc_resid` as well, `crc_ok` checks a CRC-32. RTL simulation only, not tried on hardware.

### What some protocol specs leave out

Three specs written in the second held-out round check less than their whole standard. The host does the rest.

| Spec | Checked on chip | Not checked | Why |
|---|---|---|---|
| MIDI monitor | 8N1 framing at 31,250 baud, running status, real-time bytes inside messages, data with no running status, a status byte that cuts a message | data bytes after a system common message (F1 to F7), for example a data byte after F6 (tune request) | the state tree keeps the message class, not the low 3 bits that give a system common message's length |
| KNX TP1 transmitter and monitor | pulse width and position, even parity, 13-bit character spacing, 50-bit idle before a telegram | bus collisions (CSMA/CA: a sender's 1 overwritten by another's 0) and the acknowledge character after a telegram | the transmitter reads the bus only for parity; telegram meaning, the check octet and the acknowledge are left to the host |
| SSI master and monitor | clock half periods, data stable while the clock is low, the monoflop time, retransmission | Gray code: the word is returned as sent | converting Gray to binary is one line on the host, and encoders differ in which code they send |

### Clock per protocol

The default clock is 40 MHz (`info.yaml`), and the chip is signed off for it (below). Do not run it faster.
Cycle counts in a spec or a lane divider are tied to the clock: at another clock they must be computed again.
Rates from RTL simulation or from the divider arithmetic; none measured on a chip.

| Protocol | Clock | Cycles per bit | Rate error |
|---|---|---|---|
| UART, 115,200 baud | 40 MHz | 347 | +0.06 % |
| SPI controller, mode 0, 2.5 MHz | 40 MHz | 16 (8 per half period) | 0 % |
| SPI target, 1 MHz | 40 MHz | 40 | set by the controller |
| I2C, 400 kHz (nominal; SCL period not measured) | 40 MHz | 100 (4 quarters of 25) | not measured |
| CAN, 2 Mbit/s | 40 MHz | 20 | 0 % |
| USB low speed, 1.5 Mbit/s | 40 MHz | 26.67 on average (lane divider 26 + 171/256, EOP `bit` 27); cells are 26 or 27 | -0.005 % |
| JTAG host, 3.33 MHz | 40 MHz | 12 (6 per half period) | 0 % |
| 10BASE-T, 10 Mbit/s | 40 MHz | 4 | 0 % |

### SPI controller: clock rate and MISO delay

`spi_controller_mode` covers modes 0 to 3. `hp` is the SCK half period in cycles, 3 or more, and SCK = 40 MHz / (2 `hp`).
MISO may change up to `hp` - 3 cycles after the SCK edge that makes the device drive it. RTL simulation with a software
target that changes MISO on whole cycles; pad and board delays come out of the same budget. Not tried on hardware.

| `hp` | SCK | Largest MISO delay |
|---|---|---|
| 3 | 6.67 MHz | 0 cycles (no margin) |
| 4 | 5.00 MHz | 1 cycle, 25 ns |
| 5 | 4.00 MHz | 2 cycles, 50 ns |
| 6 | 3.33 MHz | 3 cycles, 75 ns |
| 8 | 2.50 MHz | 5 cycles, 125 ns |
| 12 | 1.67 MHz | 9 cycles, 225 ns |
| 20 | 1.00 MHz | 17 cycles, 425 ns |

Between bytes SCK pauses: 28 cycles from the last edge of a byte to the first of the next at `hp` 20, and 16 cycles at
`hp` 8, with the next byte already in the TX FIFO. A stuck SCK is not detected. The older `spi_controller` (mode 0 only) uses
one location per SCK edge.

### Ready-made images

`hardcaml/spex/examples/images/` holds one built image per main protocol and rate (UART, SPI, I2C, CAN, USB low speed,
JTAG, SWD and the monitors), with an index of pins and SHA-256 sums. No OCaml is needed to use one:
`spex_setup.load(chip, name, image)` from `host/spex_setup.py` loads it, sets the open-drain mask, pin source, bit
lanes and counters, and starts it. A bit-lane receiver arms as soon as it starts: for `can_rx_500k`, load with
`run=False`, set the frame length, then start. Tested in RTL simulation only.

`hardcaml/spex/examples/` has one example per protocol (UART, SPI, I2C, CAN, USB low speed, JTAG, SWD, 10BASE-T),
each with its wiring and limits.

### Timing

The chip is signed off at 25 ns (40 MHz), the clock that the specs assume. Results of the official build at that clock, gds run 52670356499:

| Corner | Worst setup slack | Worst hold slack |
|---|---|---|
| slow (1.08 V, 125 C) | 3.483 ns | 0.584 ns |
| typical (1.20 V, 25 C) | 7.426 ns | 0.264 ns |
| fast (1.32 V, -40 C) | 7.401 ns | 0.051 ns |

Worst hold slack is 0.051 ns, at the fast corner. Setup and hold include 0.25 ns of clock uncertainty and a 5 % derate. Wire delays use the PDK's
single extraction rule deck; it has no separate minimum and maximum decks.

The host SPI port samples SCK through a two-flop synchroniser and changes MISO a few clocks after the falling edge, so
SCK must stay at or below clk / 8 (5 MHz at 40 MHz): at clk / 6 a mode-0 host's sampling edge leaves no margin for the
output path in the worst phase.

The sign-off has no setup, hold, slew or capacitance violations at any corner, and needs no timing exception and no design-rule waiver.

## How to test

1. Give the chip a clock (40 MHz for the shipped specs) and release `rst_n`. Reset goes through a two-flop
   synchronizer: it takes effect as soon as `rst_n` falls, and the chip leaves reset two clock cycles after `rst_n` rises.
2. Over the host SPI (ui[0..2], uo[0]): write the spec image (records of 32 bytes, at most 128: one per spec location, one more for a location with more than two edges; the host library checks the file and its CRC; the rest of the store is the packet area), wait for
   `image_valid`, set the role and the start location, and `start`. Push TX bytes into space 4; write a frame's last byte at
   address 0x8000 (address bit 15) to mark the end of the frame.
3. Connect the device or bus under test to the protocol pins uio[0..7] (and `ui[3..7]`, `uo[4..7]` if you set them). In Check the chip never drives uio.
4. Read the violation log, the RX FIFO and the coverage over SPI. IRQ (uo[1]) goes high when the log is not
   empty, a FIFO crosses its watermark, the engine halted on a violation, or a flagged location is entered.

The frame format and register map are in `hardcaml/spex/src/host_spi.ml`, the location record in
`hardcaml/spex/src/layout.ml`, and the image file and load sequence in `hardcaml/spex/src/loader.ml`. The cocotb test in `test/` replays 194,231 cycles recorded from the Hardcaml
simulation through the chip's pins (spec loads, protocol runs, host traffic) and checks every output on every
cycle.

Debug nibble uo[7:4] (each bit unless it is set to show a protocol pin), chosen by CONFIG `dbg_sel`: 0 = current location bits 3:0; 1 = location bits 5:4 and the
taken edge; 2 = {edge taken, accepting, running, halted on violation}; 3 = {violation kind, RX overflow, coverage
overrun}. VIOL (uo[2]) pulses for one cycle per violation. ENTRY (uo[3]) is high while a location is fetched (with two contexts: by A).

## External hardware

**No circuit here has been tested on hardware.** Pin numbers and clock facts are from the Tiny Tapeout firmware and the
competition page, read 2026-12-22; resistor values are the usual ones for each bus.

**Host.** Anything that talks SPI mode 0.

| Host | Setup file | Pins |
|---|---|---|
| RP2350 (Tiny Tapeout demo board) | `host/examples/board_tt.py` | wired on the board: CS GP17, SCK GP18, MOSI GP19, MISO GP33 (software SPI: GP33 is not a hardware SPI input), protocol pins GP25 to GP32 |
| RP2040 or RP2350 (Pico), with SPEX on an FPGA | `host/examples/board.py` | SCK GP2, MOSI GP3, MISO GP4, CS GP5 |

**Clock.** Run the RP2350 at 80 MHz and divide by 2 for 40 MHz with a 50 % duty cycle; the board's firmware picks this by itself for
40 MHz. Do not use 120 MHz / 3: its high phase is 8.3 ns, and the chip, which uses both clock edges, is signed off with 12.5 ns.
Do not use the 60 MHz that the board can also make: the chip is signed off for 40 MHz. The one board Tiny Tapeout measured was 92 ppm
fast, and others will differ.

**Power.** A deselected design is powered down and loses its state. After every selection: reset, load the image again and let the
host library verify it.

**Protocol pins.** Eight, uio[0..7], and by setting five more inputs (`ui[3..7]`) and four more outputs (`uo[4..7]`), 3.3 V logic on the demo board, push-pull or open-drain by a host setting. Tiny Tapeout estimates 10 ns
for a round trip through the pads and the project mux; take it out of the SPI table's MISO delay.
The board's firmware can leave pull-downs on in the RP2350, which work against a bus pull-up; `board_tt.py` turns them off.

| Bus | What to add |
|---|---|
| UART, SPI, JTAG | nothing at 3.3 V; a level shifter for other voltages |
| I2C, 1-Wire | a pull-up to 3.3 V on each line: 2.2 to 4.7 kOhm for I2C, 4.7 kOhm for 1-Wire |
| SWD | a pull-down on SWCLK and a pull-up on SWDIO. The chip releases both pins for a moment when a spec restarts, and with a pull-up SWCLK would rise and clock the target |
| CAN | see below |
| USB low speed | see below |
| 10BASE-T | a line driver, a receiver and a transformer; never connect the pins to a cable. 802.3 asks for +/-100 ppm: use an oscillator, not the demo board's clock |

**CAN.** The CAN specs send and listen on one open-drain pin: the transmitter reads back each bit it sends to find errors and lost
arbitration, and samples the ACK there. A transceiver has separate TXD and RXD. Do not tie both to the pin: when another
node sends a dominant bit, RXD pulls the pin low, TXD follows, the transceiver drives the bus dominant itself, and RXD never
rises again.
What fits the specs is a short bus without transceivers: one wire with a pull-up to 3.3 V, the chip's pin and each other
controller's RXD on the wire, and each other controller's TXD through a Schottky diode with its cathode at TXD.

For a transceiver there is one spec with separate TXD and RXD, in `draw/can_node2.ml`: a CAN 2.0A node that sends with arbitration,
receives and acknowledges. **It was tested in simulation only**; no transceiver or CAN controller was ever connected. Against a node written from
the Bosch specification it sends and receives at 250, 500 and 1000 kbit/s, there with up to 425 ns from TXD to RXD (ISO 11898-2 allows 255). At
500 kbit/s it was right for every length from 0 to 8 bytes, in 96 of 96 random pairs of frames that started together, and with the other
clock 0.6 % off; each of 125 single wrong bits lost the frame and was logged. It does not do error, overload, remote or extended frames, and the host must send a lost
frame again. It is not among the ready images: build it from the source.

**USB low speed.** The pins are ordinary logic outputs, not USB drivers: edge rate, output impedance and crossover are not controlled.
A bench link needs a series resistor in each line (22 to 33 Ohm) and, for a device, 1.5 kOhm from D- to 3.3 V. `usb_ls_tx` drives both lines all
the time, also when idle, so never connect it to a USB host or hub that drives them too.
