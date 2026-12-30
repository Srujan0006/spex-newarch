# SPEX source: layout, build and checks

Start with the [write-up](../../docs/WRITEUP.md). Paths below are from the repository root.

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
hardcaml/spex/figures/   the scripts and data behind the figures in docs/img
hardcaml/spex/harden/    the harden configuration; sync_root.py writes the Tiny Tapeout project at the root
src/ test/ info.yaml     the Tiny Tapeout project (generated from hardcaml/spex/harden/)
docs/info.md             the datasheet page (generated, same script)
.github/                 CI: Tiny Tapeout gds (+ precheck, gl_test, viewer), test, docs, config_check;
                         spex_verify (the test suite, planted bugs, proofs, vacuity, host library,
                         FPGA build, sigrok)
```

## Build and check

From `hardcaml/spex`, with OCaml 5.2, Hardcaml v0.17, Icarus Verilog 12 and Yosys:

```
dune build && dune test                      # expect tests, all in lockstep with the reference model
dune exec bin/gen.exe -- out                 # generated Verilog
./_build/default/test/vectors/vectors.exe $PWD/out && (cd out && iverilog -g2012 -o simv tb.v spex_sim_top.v && vvp -n simv)
formal/prove.sh && formal/prove_lanes.sh && formal/prove_spi.sh   # formal proofs
python3 scripts/check.py suite               # every test, proof and planted bug, one by one: suite, proofs, vacuity, bugs, host
python3 scripts/totals.py --check            # results/totals.json against the stored results; these are of commit 7664cc2, so run it there
                                             # (later commits changed one test and one comment; spex_verify runs everything again)
```

The root is a standard Tiny Tapeout project: `cd test && make` replays 194,231 cycles recorded from the Hardcaml
simulation through the chip's pins (cocotb, Icarus; `GATES=yes` for the gate-level netlist), and the `gds` workflow
hardens it. After an RTL change, copy `out/spex_chip.v` to `hardcaml/spex/harden/src/`, regenerate the vectors and
run `python3 hardcaml/spex/harden/sync_root.py` (`--check` reports a stale root).
