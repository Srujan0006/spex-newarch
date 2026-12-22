<!-- Draft for the owner to edit. Before submission: add the name and team line here, as the owner gives them. -->

# SPEX: a chip that runs the specification

## 1. The problem and the idea

A chip that must learn new protocols after it is made usually gets a small processor. You write a program that toggles
the pins, count its cycles, and hope the timing matches the standard. If you want to *test* a device that speaks the protocol, you
write a second program, and then a third to measure its timing.

But a protocol standard is not a program. It says things like "after the clock falls, data must be stable within 300 ns" and "a 0 is
high for 250 to 550 ns". It is a set of states, clocks and time windows. Computer science has a name for that: a **timed
automaton**.

SPEX executes the timed automaton directly. You write down the states, what may happen in each, and when. The chip then plays one
side of the protocol, or watches a bus and reports whatever breaks the rules. Both come from the same kind of description, because
the timing windows are in it and are not hidden in instruction counts.

SPEX has **51 protocol families** (123 named specs) running in simulation, from UART, SPI and I2C to CAN, low-speed USB
and 10BASE-T Ethernet. It is an entry for Tiny Tapeout, 8x4 tiles on IHP SG13CMOS5L, designed in Hardcaml. The layout is finished and
passes the Tiny Tapeout checks. **No chip exists yet, and nothing here has run on hardware.**

## 2. The chip

![Block diagram: the host's SPI port loads a spec into SRAM; the engine runs it on eight pins, with two bit lanes, FIFOs, a violation log and coverage counters](img/block.svg)

A spec is up to 64 **locations** (states). Each has up to four **edges**, and an edge has three parts:

- a **guard**: pin levels, pin changes, a time window on one of three clocks, a data flag such as "a byte is waiting";
- an **action**: drive or release pins, shift bits, reset clocks;
- a **target** location.

The engine sits in one location. Every cycle it tests all four guards at once and takes the first true one. That is the whole
instruction set. An edge back to the same location costs no extra time; moving to a new one takes 5 cycles, because its record has
to be read from SRAM.

Fast serial protocols need more than one decision every few cycles, so two **bit lanes** beside the engine handle bit timing, CRC,
bit stuffing and Manchester coding. The spec tells a lane when to start and reacts when it is done.

![The routed die, rendered from the final layout: three SRAMs, the logic between them, and the empty strip right of the placement fence](img/layout.png)

At the slow corner the chip runs at up to 51.5 MHz. The specs assume a 40 MHz clock, so one cycle is 25 ns.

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

The compiler turns each location into one 512-bit record. The host sends the records over SPI, the chip checks their CRC-32 and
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

Drive and Check normally use two specs, one that sends and one that listens, in the same language and on the same engine. Stress
is a setting on an edge's time window, and Cover needs nothing extra.

Here is one simulated run of the checker for WS2812 LED data, where a bit's value is the width of its pulse. The test bench sends 32 bits
with varying but legal timing, except one: a 0 held high for 600 ns, when 550 is the most allowed.

![Top: the data line, with the one fault logged as UNEXPECTED 50 ns after it happened. Bottom: the pulse widths the chip measured, inside their legal windows](img/check-cover.svg)

The chip logs that one fault and nothing else, 50 ns after it happens: two cycles, which is the input synchroniser. The same run's coverage says how close
the *good* bits came to the limits. A tester that only says pass or fail cannot tell you that.

## 5. Does it handle protocols it was not designed for?

This was tested three times. Each time the engine was frozen first and the protocols
were written afterwards. A limit found was written down, not fixed on the spot.

| Round | Who chose, who wrote | Protocols | Result |
|---|---|---|---|
| 1 | I chose; the AI session that had built the engine wrote them | 25, from DALI and SD cards to ARINC 429 and Modbus | all expressed as driver and checker, one 16 minutes over its 2-hour limit |
| 2 | a fresh AI session, sealed | SSI, RC servo PPM, KNX, MIDI | all four; 17 of 18 bus faults caught |
| 3 | a fresh AI session, sealed | SpaceWire, SAE J1850, USB Power Delivery, IEEE 488 (GPIB) | three at frame level, GPIB only in part; 33 of 40 bus faults caught |

"Sealed" means that the session picked its protocols and committed a hash of the list before it opened any engine document.
Round 1 was easier, since its author knew the engine, and its limits led to changes in the chip. Rounds 2 and 3 are the fairer test.

**What did not fit:**

- **GPIB** has 16 lines and SPEX has 8 pins. Only the handshake runs directly: the driver needs an external shift register, and the checker
  sees three of the eight data lines.
- **SpaceWire** must start at 10 Mbit/s. The spec reaches 2.1 sending and 5.7 checking, so it cannot bring up a real link.
- **Fast parallel buses** such as LPC run, but far below their real clock rate.

**What the checkers missed.** In round 2, MIDI data after a system message that takes none. In round 3 the checkers missed seven faults.
Software on the host catches three of them, for example a bad CRC. Four are caught by nothing: two flipped bits that cancel in SpaceWire's
parity, a short USB PD preamble, a GPIB line that moves in the same cycle as another, and a GPIB data line that is not connected to the
chip. All rounds are written up in full: [1](notes/HELDOUT.md), [2](notes/HELDOUT_ROUND2.md), [3](notes/HELDOUT_ROUND3.md).

## 6. How it was verified

A chip that accuses others of breaking the rules has to be right itself.

![Six layers: specs, engine in simulation, engine by proof, generated Verilog, routed gates, and the tests themselves](img/verification.svg)

**Two engines, compared every cycle.** The engine's rules are written in [ENGINE.md](ENGINE.md). The hardware and a reference model
were each written from that document, and the model never calls the hardware. Every test runs both and compares every
output on every cycle. That covers the protocol tests and 300 random specs of 3,000 cycles each, with random pins and host traffic.

**Proofs that do not depend on the spec.** Simulation only covers the specs you try. In the formal proofs the SRAM contents are left
free, so a proof holds for *every* spec that could be loaded, with any activity on the pins. 41 groups of properties are proved for unlimited
time. Two examples: in the Check role the chip never drives a pin, and an unclear input never silently picks an edge.

**Bugs planted on purpose.** A test that cannot fail proves nothing. In the last full run, 290 hand-written bugs went into the design, the compiler and the specs, one at
a time, and the test suite had to fail for each. The proofs got the same treatment with 116 of their own. All were caught, but not at the first try: in the run
before, one bug survived, because a test checked an error flag and not what the chip actually did.

**From simulation to gates.** 244,978 cycles recorded at the chip's pins are replayed on the generated Verilog, on the routed gates, and on the routed gates
with delays from the layout, at 48 MHz at all three corners. As a control, the same replay at 100 MHz must fail, and does.

**Someone else's opinion.** The open-source decoders of sigrok read our waveforms for 13 protocol scenarios and agree on the bytes.

## 7. How AI was used, and what it got wrong

Claude (mostly Claude Code) wrote most of the code, tests, proofs and documents, this one included. I chose the architecture, decided every change to the
rules, approved every hardening run and every push, and reviewed the results. That setup needs checks that do not trust the author, which is why the last
section looks the way it does.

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
- **One automaton at a time.** The two bit lanes run beside it, but two unrelated protocols cannot each have their own spec.
- **Eight pins.**
- **Five cycles to enter a location.** A clock the engine makes itself therefore stops at 3.33 MHz for JTAG and SWD. A faster mode exists, for a list of tested specs only.
- **Model and hardware share a source.** Both were written by AI from the same document. A mistake in that document would be in both, and the comparison
  would not see it. The protocol devices written from the standards are the defence against that.
- **The host still works.** Some checksums, and finding the start of an Ethernet frame, are left to software.

## 9. What comes next

The specs themselves say where the chip wastes effort. Each location has room for four edges, but across the test suite:

| | All 175 specs in the coverage file | The 132 that are real protocol specs |
|---|---|---|
| Locations with an edge | 2,022 | 1,881 |
| Edges per location, average | 1.71 | 1.73 |
| Locations with one or two edges | 84.6 % | 84.2 % |
| Specs using 32 locations or fewer | 169 | 126 |

(`python3 scripts/count_specs.py`, from `hardcaml/spex`. The other 43 are small specs that only tests use. Versions of one protocol count separately, locations without
edges are left out, and round 3 is not in the file.)

So more than half of the edge space in the records is empty. If a record with two edges fits in half the space, entering a location could take fewer cycles, and
the same SRAM could hold more. That is the first thing to study for a second version, together with two smaller additions the specs kept
asking for: a clock output on the bit lanes, for faster SPI, and a long trace memory for recording an unknown bus.

---

Evidence for each number: [CLAIMS.md](CLAIMS.md). Pins, registers and wiring: [the datasheet](info.md).
