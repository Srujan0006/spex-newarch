# SPEX: a chip that runs the specification

Srujan Harish

## 1. The problem and the idea

A chip that must learn new protocols after it is made usually gets a small processor. You write a program that toggles
the pins, count its cycles, and hope the timing matches the standard. If you want to *test* a device that speaks the protocol, you
write a second program, and then a third to measure its timing.

But a protocol standard is not a program. It says things like "after the clock falls, data must be stable within 300 ns" and "a 0 is
high for 250 to 550 ns". It is a set of states, clocks and time windows. Computer science has a name for that: a **timed
automaton**.

SPEX executes the timed automaton directly. You write down the states, what may happen in each, and when. The chip then plays one
side of the protocol, or watches a bus and reports whatever breaks the rules. The timing windows
are in the description, not hidden in instruction counts.

SPEX has **51 protocol families** (124 named specs) running in simulation, from UART, SPI and I2C to CAN, low-speed USB
and 10BASE-T Ethernet. One chip can run two specs at once, so it can check a bus while it takes part in it. It is an entry for Tiny Tapeout, 8x4 tiles on IHP SG13CMOS5L, designed in Hardcaml. The layout is finished and
passes the Tiny Tapeout checks. **No chip exists yet, and nothing here has run on hardware.**

## 2. The chip

![Block diagram: the host's SPI port loads a spec into SRAM; the engine runs one spec or two on its pins, with two bit lanes, FIFOs, a violation log and coverage counters](img/block.svg)

A spec is up to 64 **locations** (states). Each has up to four **edges**, and an edge has three parts:

- a **guard**: pin levels, pin changes, a time window on one of three clocks, a data flag such as "a byte is waiting";
- an **action**: drive or release pins, shift bits, reset clocks;
- a **target** location.

The engine sits in one location. Every cycle it tests the guards at once and takes the first true one. An edge back to the same
location costs no extra time; moving to a new one takes 3 cycles, because its record has to be read from SRAM, and 5 for a
location's third and fourth edge.

Four things were added after the first version of the chip:

- **Two contexts.** Two specs, A and B, take turns clock by clock. Each pin and part has one owner, and
  each spec runs at half the clock.
- **A data table.** Up to 2 kB of the store that the spec reads and writes itself, so the chip can act as an I2C EEPROM or an SPI flash with no host.
- **Compute records.** A location can do up to 7 operations on bytes (add, subtract, compare, and, xor, move, shift) and branch on the result:
  a checksum, or a length that comes from the data.
- **More pins and three wires.** A spec can use some of the chip's other inputs and outputs, and the two specs can signal each other in one clock.

Fast serial protocols need more than one decision every few cycles, so two **bit lanes** beside the engine handle bit timing, CRC,
bit stuffing and Manchester coding. The spec tells a lane when to start and reacts when it is done.

![The routed die, rendered from the final layout: three SRAMs, the logic between them, narrow strips kept free of cells, and the empty strip right of the placement fence](img/layout.png)

The layout meets timing at 40 MHz in all three corners, with no exceptions. The specs assume that clock, so one cycle is 25 ns.

## 3. One spec, start to finish

A UART line rests high. A byte is a low start bit, eight data bits and a high stop bit. As an automaton that is three
locations:

![UART transmitter as a timed automaton: idle, data and stop, with five edges](img/uart-automaton.svg)

This is the middle location, as it is written:

```ocaml
let data_loc ~pin ~n =
  loc "data"
    [ edge ~goto:"stop" (always |> at (n - 1) |> flag Flag.cnt_zero) (nop |> set pin true |> reset 0)
    ; edge ~goto:"data" (always |> at (n - 1))
        (nop |> send_bit pin |> tx Tx_op.shift |> cnt Cnt_op.dec |> reset 0)
    ]
```

Read it aloud: when a bit time has passed and no bits are left, raise the line for the stop bit; otherwise, when a bit time has
passed, send the next bit. The clock reads 0 in the first cycle after a reset, which is why the guard says `n - 1`. At 40 MHz and 115,200
baud, `n` is 347.

The compiler turns each location into a record of 32 bytes, or two if it has more than two edges. The host sends the records over SPI, the chip checks their CRC-32 and
refuses to start if it is wrong. To see it send `hello`, in simulation, from `hardcaml/spex`:

```bash
dune build host/bridge/bridge.exe && python3 host/spex_run.py run uart --sim
```

The [spec guide](SPEC_GUIDE.md) builds this spec step by step, and [eight examples](../hardcaml/spex/examples/) cover the main protocols.

## 4. Four roles

The engine runs a spec in one of four ways:

| Role | What the chip does |
|---|---|
| **Drive** | plays one side of the protocol |
| **Check** | watches without driving, and logs every violation with the cycle, the location and the pins |
| **Stress** | drives, but at the earliest, latest or a random legal moment, to find devices that only work at nominal timing |
| **Cover** | with any role: counts each edge and records the shortest and longest time it took |

Drive and Check normally use two specs, one that sends and one that listens, in the same language. With two contexts both run on one
chip at the same time: in simulation, a checker beside an I2C controller logs a late acknowledge, a clock pulse that is too short or data
that changes at the wrong time, exactly as a separately written monitor of the pads does.

Here is one simulated run of the checker for WS2812 LED data, where a bit's value is the width of its pulse. The test bench sends 32 bits
with varying but legal timing, except one: a 0 held high for 600 ns, when 550 is the most allowed.

![Top: the data line, with the one fault logged as UNEXPECTED 50 ns after it happened. Bottom: the pulse widths the chip measured, inside their legal windows](img/check-cover.svg)

The chip logs that one fault and nothing else, 50 ns after it happens: two cycles, which is the input synchroniser. The same run's coverage says how close
the *good* bits came to the limits. A tester that only says pass or fail cannot tell you that.

**Compared with PIO and PRU.** The usual answers to this problem are small processors: the PIO of Raspberry Pi's chips and TI's PRU.

| | PIO ([RP2040](https://datasheets.raspberrypi.com/rp2040/rp2040-datasheet.pdf), chapter 3) | PRU ([TI guide](https://www.ti.com/lit/pdf/sprace9)) | SPEX |
|---|---|---|---|
| Runs | programs; 32 instructions shared by 4 state machines | programs, on 32-bit cores | specs of up to 64 locations |
| Speed | 1 instruction a cycle, 133 to 200 MHz | 1 instruction a cycle, 200 MHz | up to 4 guards a cycle, 3 cycles to move on, 40 MHz |
| A time limit is | instructions and delays to count | instructions to count | a number in the edge |
| A signal outside it | needs code that looks for it | needs code that looks for it | is logged with cycle, place and pins |

Both are faster, both exist in silicon, and the PRU calculates far more. For only sending a fast signal they are the better choice. SPEX is for the question whether a
signal kept its limits. This compares documents; nothing was measured side by side.

**Debugging and reverse engineering.** When a device misbehaves, the log names the moment and the rule's place in the spec. For a bus nobody has described, trace mode records
256 pin changes with exact times, and a tool turns a recording into a checker and a player. In simulation the checker passed two good devices and flagged 4 of 5 planted faults. It learns
timing, not meaning, and it missed a frame that ended early.

## 5. Does it handle protocols it was not designed for?

This was tested four times. Each time the engine was frozen first and the protocols
were written afterwards. A limit found was written down, not fixed on the spot.

| Round | Who chose, who wrote | Protocols | Result |
|---|---|---|---|
| 1 | I chose; the AI session that had built the engine wrote them | 25, from DALI and SD cards to ARINC 429 and Modbus | all expressed as driver and checker, one 16 minutes over its 2-hour limit |
| 2 | a fresh AI session, sealed | SSI, RC servo PPM, KNX, MIDI | all four; 17 of 18 bus faults caught |
| 3 | a fresh AI session, sealed | SpaceWire, SAE J1850, USB Power Delivery, IEEE 488 (GPIB) | three at frame level, GPIB only in part; 33 of 40 bus faults caught |
| 4 | a public random number; an AI session that knew the engine | 12 of sigrok's decoders, below | 11 passed, 1 in part; 35 of 36 bus faults caught, of which 6 rest on a limit we chose or that is only recommended |

"Sealed" means that the session picked its protocols and committed a hash of the list before it opened any engine document.
Round 1 was easier, since its author knew the engine, and its limits led to changes in the chip. Rounds 2 and 3 are the fairer test.

Rounds 1 to 3 are for the chip of their time, which had one context and no compute records.

**What did not fit in rounds 1 to 3:**

- **GPIB** has 16 lines and a spec has 8 pins. Only the handshake runs directly: the driver needs an external shift register, and the checker
  sees three of the eight data lines.
- **SpaceWire** must start at 10 Mbit/s. The specs reached 2.1 sending and 5.7 checking. Rewritten for today's chip they reach 5.0 and 10, the
  10 with no margin at all, so they still cannot bring up a real link.
- **Fast parallel buses** such as LPC run, but far below their real clock rate.

**What the checkers missed there.** In round 2, MIDI data after a system message that takes none. In round 3 the checkers missed seven faults.
Software on the host catches three of them, for example a bad CRC. Four are caught by nothing: two flipped bits that cancel in SpaceWire's
parity, a short USB PD preamble, a GPIB line that moves in the same cycle as another, and a GPIB data line that is not connected to the
chip. These rounds are written up in full: [1](notes/HELDOUT.md), [2](notes/HELDOUT_ROUND2.md), [3](notes/HELDOUT_ROUND3.md).

**Round 4, on the chip described here.** A public random number drew 12 of the 60 protocol decoders of sigrok that SPEX had no spec for.
[The rules](../hardcaml/spex/draw/draw.py) were public before the number, and [the plans](../hardcaml/spex/draw/plans.txt) before the first spec: the part covered, each limit with its
source, and three faults for each pick. Drive is judged by a model of the other side, and by sigrok where it can read the signal. Check must stay silent on correct
traffic and log all three faults, in the right place and for the right reason.

| Pick | Result | Faults caught | Not reached or not checked |
|---|---|---|---|
| nes_gamepad, game controller | pass | 3 of 3 | button order, which no wire shows |
| adns5020, mouse sensor | pass | 3 of 3 | set-up time and length of one bit, clock duty |
| rc_encode, remote control | pass | 3 of 3, 2 weaker | that its four words are equal |
| t55xx, RFID tag commands | pass | 3 of 3 | sigrok cannot read its legal gaps |
| mrf24j40, radio | pass | 3 of 3, 1 weaker | SPI above 3.33 MHz; the radio allows 10 |
| nrf24l01, radio | pass | 3 of 3 | the same, and a pause inside a pulse |
| mlx90614, thermometer | pass | 3 of 3 | highest and lowest clock rate; a missing check byte is logged under another name |
| iec, Commodore serial bus | pass | 3 of 3 | one data hold time, the last pause |
| xfp, optical module | pass | 3 of 3 | highest clock rate, one 10 µs wait |
| morse | pass | 3 of 3, 2 weaker | accents and signs |
| aud, Renesas branch trace | **part** | **2 of 3** | above 10.5 MHz, the manual allows 20; clock duty, idle values, a fifth nibble, a missing command |
| flexray, static frame | pass | 3 of 3, 1 weaker | 5 and 10 Mbit/s, where 10 is usual; bit length inside a byte, header CRC alone |

"Weaker" faults break a limit that we had to choose, or that the source only recommends. 16 of the gaps in the last
column were tried in simulation, and the log stayed empty. The fault missed in `aud` is data that changes 90 ns after the clock edge, when 40 is allowed. New data is
allowed again at 100 ns, and the chip samples every 25 ns, so no spec can see it every time. The plan should have said so. A pass covers only the part in the plan: one FlexRay frame
at the lowest bit rate is not FlexRay. The [full results](../hardcaml/spex/draw/results.txt) name everything that was left out.
The 11 passing Drive specs were also run in the Stress role, at the earliest, latest and random legal moments, and stayed right.

**36 surprise faults.** One AI session had written both the specs and their faults, so a fresh one chose three more for each pick. It read only the plans and the protocol
documents, and [its list](../hardcaml/spex/draw/surprise.txt) was public before the first run. With the specs unchanged, 29 of 36 were caught. Of the seven misses, four break a limit
that was already listed as not checked. Three show gaps that were not: in `aud` a fifth nibble and a missing command, in `mlx90614` a missing check byte. This changes no result above.

## 6. How it was verified

A chip that accuses others of breaking the rules has to be right itself.

![Six layers: specs, engine in simulation, engine by proof, generated Verilog, routed gates, and the tests themselves](img/verification.svg)

**Two engines, compared every cycle.** The engine's rules are written in [ENGINE.md](ENGINE.md). The hardware and a reference model
were each written from that document, and the model never calls the hardware. Every test runs both and compares every
output on every cycle. That covers the protocol tests, 300 random specs of 3,000 cycles each with random pins and host traffic, and 600 random
pairs of specs on two contexts. In the last full run all 583 tests of the suite passed.

**Proofs that do not depend on the spec.** Simulation only covers the specs you try. In the formal proofs the SRAM contents are left
free, so a proof holds for *every* spec that could be loaded, with any activity on the pins. 160 groups of properties are proved. Three examples: in the Check role the chip never drives a pin, an unclear input never
silently picks an edge, and one context's operations never change the other's registers.

**Bugs planted on purpose.** A test that cannot fail proves nothing. In the last full run, 780 hand-written bugs went into the design, the compiler and the specs, one at
a time. Each names the test that must fail for it; a bug that does not build, times out or fails elsewhere does not count as caught. The proofs got
the same treatment with 302 bugs, and the host library with 119. All were caught, but not at the first try: earlier runs had survivors, and each one led to a better test.

**From simulation to gates.** 194,231 cycles recorded at the chip's pins are replayed on the generated Verilog and, in the official build, on the routed
gates. With delays from the layout, 644,279 cycles pass at 40 MHz at each of the three corners. As a control, a replay at 100 MHz must fail, and does.
A separate proof shows that the finished netlist is the same logic as the RTL.

**Someone else's opinion.** The open-source decoders of sigrok read our waveforms for 18 protocol scenarios and agree on the bytes.

## 7. How AI was used, and what it got wrong

Claude (mostly Claude Code) wrote most of the code, tests, proofs and documents, this one included. I chose the architecture, decided every change to the
rules, approved every hardening run and every push, and reviewed the results.

The mistakes were real. The most useful ones to know about:

- **It counted time-outs as success.** The planted-bug script treated a test run that never finished as a caught bug. In one run, 72 of 222
  results were in doubt. The earlier totals were withdrawn, and a time-out now fails the run.
- **It "proved" the wrong thing.** After an error in one proof, the script ran the prover on the previous proof's model and printed "proved". It
  now deletes the old model first, and all 25 core proofs of that time were run again.
- **It passed a test for the wrong reason.** In round 3, an illegal edge at the start of a GPIB waveform was flagged every time, so all nine
  planted faults looked caught, one of them on a line the chip cannot see. Fault tests in that round now have to run clean without the fault first.
- **It wrote for the wrong board.** The bring-up script used a register address of the RP2040. On the demo board's RP2350 the same address does the opposite.

The AI made mistakes in the design too, and the checks found them. The first three above were worse, because they were in the checks. The dated log is in
[AI_USE.md](AI_USE.md), and every bug found is in [BUGS.md](BUGS.md).

## 8. Limits

- **Simulation only.** No silicon, no FPGA board, no real device on the pins.
- **Two specs share one engine.** With two contexts each runs at half the clock, and a pulse of 50 ns or less can be missed by one of them.
- **Eight pins per spec.** The chip's other outputs can carry a spec's signals, but the chip cannot read them back.
- **Three cycles to enter a location.** So an interval between two locations takes at least 4 cycles, and a clock the engine makes itself stops at 5 MHz for JTAG and SWD.
- **16-byte FIFOs.** A longer message needs a host that refills them, the packet store or the data table.
- **40 MHz, with a thin margin on hold.** The smallest hold slack is 0.051 ns, beyond the 0.25 ns that the rule already asks for.
- **Model and hardware share a source.** Both were written by AI from the same document. A mistake in that document would be in both, and the comparison
  would not see it. The protocol devices written from the standards are the defence against that.
- **The host still works.** Some checksums, and finding the start of an Ethernet frame, are left to software.

## 9. What the specs taught the chip

The first version gave every location room for four edges. Across the 175 specs of the test suite the average is 1.71, and 84.6 % of the locations have one or
two. So the record was cut in half, and a location with more edges takes a second one. Entering a
location went from 5 cycles to 3, and the store has room for two specs or a table.

What is missing most now is a real chip or board to run on. The last test is the fairest answer to section 5: in simulation, of 12 protocols drawn by a public random
number, 11 passed and one worked in part, with 35 of 36 planted faults caught, of which 6 rest on a limit we chose or that is only recommended,
on a chip that was frozen before the draw.

---

Evidence for each number: [CLAIMS.md](CLAIMS.md). Pins, registers and wiring: [the datasheet](info.md). The instruction set: [ISA.md](ISA.md).
