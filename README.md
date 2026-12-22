# SPEX: a chip that executes protocol specifications

An entry for the [Jane Street protocol emulator ASIC competition](https://blog.janestreet.com/protocol-emulator-asic-competition/): Tiny Tapeout, IHP SG13CMOS5L, 8x4 tiles, deadline 2027-01-18.

**Try it first:** [UART hello at 115,200 baud](hardcaml/spex/examples/uart/README.md), one of eight
[examples](hardcaml/spex/examples/) that run in simulation: `python3 host/spex_run.py run uart --sim` from
`hardcaml/spex`, after `dune build host/bridge/bridge.exe`.

SPEX does not run a program. It runs a **timed-automaton specification** of the protocol: locations, clocks, timing windows and pin events. The same spec runs in four roles:

| Role | What the chip does |
|---|---|
| Drive | plays the controller or the target |
| Check | watches a bus and flags timing or sequence violations, with a timestamp and the spec state |
| Stress | drives at the earliest, latest, random or swept edge of every legal timing window |
| Cover | records which spec transitions a device exercised, and the minimum and maximum measured timing of each |

The engine is checked against an independent reference model on every cycle of every test, and formal proofs on the RTL hold for every spec that could be loaded (the SRAM contents are free in the proofs).

**Status (2026-12-20):** the engine (Hardcaml, `hardcaml/spex/`) hardens at 8x4 with fetch-ahead (off at reset)
and an asynchronous reset (chip frozen at commit 6bd1895): LVS clean, 0 routing DRC, Tiny Tapeout precheck
passed, no setup, hold, slew or capacitance violations with 0.25 ns of clock uncertainty, up to 51.5 MHz at the slow corner
(the specs assume 40 MHz).
The routed netlist matches the Hardcaml simulation through the chip's pins, both without delays and with extracted
cell and wire delays at all three corners (48 MHz). The host SPI clock must stay at or below clk / 8. The engine's semantics are in
[docs/ENGINE.md](docs/ENGINE.md), the claims with their evidence in [docs/CLAIMS.md](docs/CLAIMS.md).

## What it can do

- **51 protocol families** (112 named specs: drivers, targets, transmitters, receivers and checkers): UART, SPI, I2C, CAN, USB low speed, JTAG, SWD, 1-Wire, I3C, HDLC
  and others. The full list is in [docs/info.md](docs/info.md).
- **10BASE-T Ethernet, transmit and receive**, with link pulses and frames up to 1518 bytes from the packet store. The chip makes the transmit FCS; on receive the host library checks it.
  `hardcaml/spex/host/spex_eth.py` drives it. It needs a 40 MHz clock and fetch-ahead off, and has only been simulated so far.
- **Learn a bus**: record an unknown bus with the chip, then generate a checker and a player for it
  (`hardcaml/spex/host/capture.py`, `hardcaml/spex/bin/learn.ml`).
- **Self-checks on the chip**: an execution digest to compare a run with the simulation, and tripwires that the proofs say can
  never set.

## Layout

```
hardcaml/spex/src/       the engine (Hardcaml): engine.ml, lane.ml, host_spi.ml, chip.ml; the reference model
                         model.ml / lane_model.ml; the spec DSL and compiler spec.ml, layout.ml (record format),
                         loader.ml (image file and SPI load), protocols.ml (the specs)
hardcaml/spex/test/      expect tests in lockstep with the model, protocol tests against software devices,
                         random specs; test/vectors/ records the replay vectors
hardcaml/spex/formal/    formal properties (Yosys, ABC PDR, k-induction) and their vacuity mutants
hardcaml/spex/mutation/  the RTL and compiler mutants
hardcaml/spex/synth/     gate-level and delay-annotated replays, reset synchroniser check, pre-placement STA
hardcaml/spex/harden/    the harden configuration; sync_root.py writes the Tiny Tapeout project at the root
src/ test/ info.yaml     the Tiny Tapeout project (generated from hardcaml/spex/harden/)
docs/info.md             the datasheet page (generated, same script)
.github/                 CI: Tiny Tapeout gds (+ precheck, gl_test, viewer), test, docs, config_check;
                         spex_verify (tests, proofs, vacuity and mutation runs)
```

## Build and check

From `hardcaml/spex`, with OCaml 5.2, Hardcaml v0.17, Icarus Verilog 12 and Yosys:

```
dune build && dune test                      # expect tests, all in lockstep with the reference model
dune exec bin/gen.exe -- out                 # generated Verilog
./_build/default/test/vectors/vectors.exe $PWD/out && (cd out && iverilog -g2012 -o simv tb.v spex_sim_top.v && vvp -n simv)
formal/prove.sh && formal/prove_lanes.sh && formal/prove_spi.sh   # formal proofs
python3 formal/vacuity.py                    # each property must fail on a planted mutant
python3 mutation/mutate.py                   # mutation run
```

The root is a standard Tiny Tapeout project: `cd test && make` replays 244,978 cycles recorded from the Hardcaml
simulation through the chip's pins (cocotb, Icarus; `GATES=yes` for the gate-level netlist), and the `gds` workflow
hardens it. After an RTL change, copy `out/spex_chip.v` to `hardcaml/spex/harden/src/`, regenerate the vectors and
run `python3 hardcaml/spex/harden/sync_root.py` (`--check` reports a stale root).


## Use of AI

Most of the code, tests, proofs and documents here were written by Claude Code sessions (Anthropic's Claude models),
working from a written semantics ([docs/ENGINE.md](docs/ENGINE.md)) and the owner's decisions. The owner chose the architecture,
decided every rule change, approved every harden and push, and reviewed the results. An independent Claude Fable review of the
design was measured item by item before anything changed.

The checks do not trust the AI that wrote the code:
- the reference model and the RTL are written separately from the semantics, and they are compared on every cycle of every test;
- protocol devices and oracles come from the standards, not from our specs;
- every test and proof has a planted bug that must make it fail (`mutation/mutate.py`, `formal/vacuity.py`);
- timing numbers come from the hardening runs' own reports.

The AI's mistakes were real. Examples: a mutation run counted unfinished test runs as caught bugs; a layout was recorded as clean
while it had an antenna violation; a USB CRC initial value was wrong. A dated log of what AI did, what checked it and what it got
wrong is in [docs/AI_USE.md](docs/AI_USE.md); the bugs found are in [docs/BUGS.md](docs/BUGS.md).

## Licence

Apache-2.0.
