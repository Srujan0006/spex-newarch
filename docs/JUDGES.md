# For the judges: one page

**The idea.** SPEX speaks protocols it was not designed for, and tests whether other devices follow them. It executes the *specification* of a protocol: states, clocks and time windows.
**Everything here is simulation or proof. No chip exists yet, and nothing ran on an FPGA or a board.**

**The best evidence.** After the chip was frozen, a public random number drew 12 protocols: 11 passed, 1 in part. 35 of 36 planned faults were caught, of which 6 rest on a limit we
chose or that is only recommended. Counted apart, 29 of 36 surprise faults were caught, chosen by an AI session that had not seen the specs; `aud` missed all three of its own, 3 of
the 7 misses showed gaps we had not listed, and no spec was changed afterwards. [Rules](../hardcaml/spex/draw/draw.py), [plans](../hardcaml/spex/draw/plans.txt), [results](../hardcaml/spex/draw/results.txt).

**One command to try**, from the root, about 6 minutes (OCaml 5.2, Hardcaml v0.17, Python 3, Icarus Verilog 12, cocotb). It builds the RTL from source, checks that it is the RTL of the
layout, and replays 194,231 cycles at the chip's pins:

```bash
hardcaml/spex/scripts/judge.sh
```

## The competition page, point by point

| Asked for | Where SPEX meets it | Gap |
|---|---|---|
| New protocols after fabrication | [write-up](WRITEUP.md), section 5 | 8 pins a spec; about 5 MHz for a clock the engine makes |
| UART, SPI, I2C | [examples](../hardcaml/spex/examples/); SPI modes 0-3, I2C at 100 and 400 kHz, both roles | simulation only, as everything here |
| Stretch: low-speed USB | [example](../hardcaml/spex/examples/usb_ls/example.py): send and receive, CRC on the chip | no USB drivers on the pins; full speed is out of reach |
| Stretch: 10 Mbit Ethernet | [datasheet](info.md): `eth10_tx` sends, `eth10_rx_v2` finds the frame start and checks the FCS on the chip | the host must read each frame in time, and with the older `eth10_rx`, which the example uses, it also does framing and FCS; no line driver |
| JTAG, SWD, PS/2, CAN | [examples](../hardcaml/spex/examples/), [datasheet](info.md) | CAN with a transceiver needs the two-pin spec, tested in simulation only |
| What you would do differently from PIO and PRU | write-up, section 4 | they are faster |
| Something nobody thought of | Check, Stress and Cover roles: write-up, section 4 | |
| Tiny Tapeout, IHP CMOS5L, 8x4 tiles | [info.yaml](../info.yaml), [gds workflow](../.github/workflows/gds.yaml) | hold slack is thin, 0.051 ns |
| Public repository, RTL, tests, passing GDS and precheck | [src](../src/), [test](../test/), [runs](https://github.com/Srujan0006/spex-newarch/actions); gate-level test too | |
| Open source | [Apache-2.0](../LICENSE) | |
| Architecture and instruction set | [ISA.md](ISA.md), two pages; [ENGINE.md](ENGINE.md), every rule | |
| Assembler or toolchain, example programs | [SPEC_GUIDE.md](SPEC_GUIDE.md), [examples](../hardcaml/spex/examples/); specs are written in OCaml | |
| Documented way to load a program, and external parts | [datasheet](info.md): host SPI, wiring | the board script ran against stand-ins only |
| Verification write-up | write-up, section 6; [CLAIMS.md](CLAIMS.md) | model and RTL were written by the same AI from one document |
| How AI was used | write-up, section 7; [AI_USE.md](AI_USE.md), [BUGS.md](BUGS.md) | |
| Optional: FPGA test, video | | no hardware run, no video yet |

**The order of the draw** (rules, number, plans, specs) is in the history of the public branch `drawn`, and a script checks it:

```bash
git clone -o newarch -b drawn https://github.com/Srujan0006/spex-newarch drawn && cd drawn && python3 hardcaml/spex/draw/gate.py --final
```

On `main` it also lists four files that hold no logic: a comment in `protocols.ml`, the author's name in `info.yaml` and its source, and the text of the datasheet. The chip's hash is the same.
