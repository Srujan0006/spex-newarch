# SPEX: a chip that executes protocol specifications

An entry for the [Jane Street protocol emulator ASIC competition](https://blog.janestreet.com/protocol-emulator-asic-competition/): Tiny Tapeout, IHP SG13CMOS5L, 8x4 tiles, deadline 2027-01-18.

SPEX does not run a program. It runs a **timed-automaton specification** of the protocol: locations, clocks, timing windows and pin events. The same spec runs in four roles:

| Role | What the chip does |
|---|---|
| Drive | plays the controller or the target |
| Check | watches a bus and flags timing or sequence violations, with a timestamp and the spec state |
| Stress | drives at the earliest, latest, random or swept edge of every legal timing window |
| Cover | records which spec transitions a device exercised, and the minimum and maximum measured timing of each |

The engine is checked against an independent reference model on every cycle of every test, and formal proofs on the RTL hold for every spec that could be loaded (the SRAM contents are free in the proofs). The v1 specs were model-checked with TChecker; the new_arch specs are not yet.

**Status (2026-12-11):** the engine (Hardcaml, `hardcaml/spex/`) hardens at 8x4 with the pre-freeze RTL batches
(harden 19): LVS clean, 0 routing DRC, Tiny Tapeout precheck passed, no setup, hold or slew violations, one SRAM
output 14 % over its capacitance limit (0.073 pF against 0.064 pF, on a path with 12.6 ns of slack), up to 62.0 MHz
at the slow corner (the specs assume 40 MHz). The routed netlist matches the Hardcaml simulation through the chip's
pins, both without delays and with extracted cell and wire delays at all three corners (59.6 MHz at the slow
corner, 48 MHz at the others). This repository holds the code; the design documents are kept separately.

## Layout

```
hardcaml/spex/src/       the engine (Hardcaml): engine.ml, lane.ml, host_spi.ml, chip.ml; the reference model
                         model.ml / lane_model.ml; the spec DSL and compiler spec.ml, layout.ml (record format),
                         loader.ml (image file and SPI load), protocols.ml (the specs)
hardcaml/spex/test/      expect tests in lockstep with the model, protocol tests against software devices,
                         random specs; test/vectors/ records the replay vectors
hardcaml/spex/formal/    formal properties (Yosys, ABC PDR, k-induction) and their vacuity mutants
hardcaml/spex/mutation/  the RTL and compiler mutants
hardcaml/spex/synth/     synthesis, gate-level and delay-annotated replay scripts
hardcaml/spex/harden/    the harden configuration; sync_root.py writes the Tiny Tapeout project at the root
src/ test/ info.yaml     the Tiny Tapeout project (generated from hardcaml/spex/harden/)
docs/info.md             the datasheet page (generated, same script)
v1/                      SPEX v1 Python model, specs and TChecker exporter (earlier work)
experiments/             area probes and floorplan experiments (earlier work)
.github/                 CI: Tiny Tapeout gds (+ precheck, gl_test, viewer), test, docs; model and tchecker (v1/);
                         newarch_harden (manual)
```

## Build and check

From `hardcaml/spex`, with OCaml 5.2, Hardcaml v0.17, Icarus Verilog 12 and Yosys:

```
dune build && dune test                      # expect tests, all in lockstep with the reference model
dune exec bin/gen.exe -- out                 # generated Verilog
./_build/default/test/vectors/vectors.exe $PWD/out && (cd out && iverilog -g2012 -o simv tb.v spex_sim_top.v && vvp -n simv)
formal/prove.sh && formal/prove_lanes.sh     # formal proofs
python3 formal/vacuity.py                    # each property must fail on a planted mutant
python3 mutation/mutate.py                   # mutation run
```

The root is a standard Tiny Tapeout project: `cd test && make` replays 101,252 cycles recorded from the Hardcaml
simulation through the chip's pins (cocotb, Icarus; `GATES=yes` for the gate-level netlist), and the `gds` workflow
hardens it. After an RTL change, copy `out/spex_chip.v` to `hardcaml/spex/harden/src/`, regenerate the vectors and
run `python3 hardcaml/spex/harden/sync_root.py` (`--check` reports a stale root).

v1: `cd v1 && python3 -B -m pytest -q`.

## Licence

Apache-2.0.
