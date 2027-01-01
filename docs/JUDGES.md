# For the judges: one page

SPEX executes the *specification* of a protocol: states, clocks and time windows. From one language it plays a side of the protocol, or watches a bus and names each broken rule.
It is a finished Tiny Tapeout layout (8x4, IHP SG13CMOS5L, 40 MHz), written in Hardcaml. **Everything here is simulation or proof; no chip exists yet.**

## If you have five minutes

Read sections 1, 4 and 5 of the [write-up](WRITEUP.md): the idea, the four roles, and the test with protocols that were drawn by a public random number.

## Questions you may have

| Question | Short answer | Where to look |
|---|---|---|
| Can it do a protocol you did not plan for? | 12 picks by a public random number after the chip was frozen: 11 passed, 1 in part. 35 of 36 planted faults caught, of which 6 rest on a limit we chose or that is only recommended | [rules](../hardcaml/spex/draw/draw.py), [plans](../hardcaml/spex/draw/plans.txt), [results](../hardcaml/spex/draw/results.txt) |
| How do I program it? | states and edges in OCaml, 32 bytes each | [two-page reference](ISA.md), [guide](SPEC_GUIDE.md) |
| Why not PIO or a PRU? | they are faster; SPEX knows the limits and reports what breaks them | write-up, section 4 |
| Is the design right? | a reference model compared in every cycle, 160 groups of proofs for any spec, 780 planted bugs | write-up, section 6; [claims](CLAIMS.md) |
| Is the layout clean? | no violation in any corner, no exception; hold slack is thin, 0.051 ns | [datasheet](info.md), Timing |
| What did AI do, and get wrong? | most of the code; its worst mistakes were in the checks | write-up, section 7; [AI_USE](AI_USE.md), [BUGS](BUGS.md) |
| What does not work? | 8 pins a spec, about 5 MHz for a clock the engine makes, half speed with two specs | write-up, section 8 |

## Check it yourself

From the root, with OCaml 5.2, Hardcaml v0.17, Python 3, Icarus Verilog 12 and cocotb:

| Command | What it shows |
|---|---|
| `hardcaml/spex/scripts/judge.sh` | builds the RTL from source, checks that it is the RTL of the layout, and replays 194,231 cycles at the chip's pins (about 6 minutes) |
| `cd hardcaml/spex; dune build host/bridge/bridge.exe; python3 host/spex_run.py run uart --sim` | loads a spec into the simulated chip and sends `hello` |
| `hardcaml/spex/draw/replay.sh` | runs all 12 drawn protocols, each cycle repeated on the RTL (needs Verilator) |

**The order of the draw.** Rules, then number, then plans, then specs: each step is a commit on the public branch `drawn`, and a script reads the order from the history:

```bash
git clone -o newarch -b drawn https://github.com/Srujan0006/spex-newarch drawn && cd drawn && python3 hardcaml/spex/draw/gate.py --final
```

On `main` the same script also lists four files. They were changed on 30 December, before the draw, and hold no logic: a comment in `protocols.ml`, the author's name in
`info.yaml` and its source, and the text of the datasheet. The chip's hash is the same.

## Please keep in mind

- The same AI wrote specs, models and tests. sigrok's decoders and the makers' documents are the outside opinion, and there is no outside opinion on the hardware.
- A pass covers the part named in the plan, not the whole protocol.
- The [results](../hardcaml/spex/draw/results.txt) list the limits in the plans that the checkers do not check. 36 more faults, chosen by a session that had not seen the specs,
  were then run: 29 were caught, and three of the seven misses were not on that list.
