# SPEX: a chip that executes protocol specifications

SPEX does not run a program. It runs a **timed-automaton specification** of a protocol: states, clocks, timing windows and pin
events. It can play one side of a protocol, watch a bus and log every timing or sequence violation, stress a device at the edges of
its legal timing, and measure how close a device comes to the limits.

It has **51 protocol families** (124 named specs), among them UART, SPI, I2C, CAN, low-speed USB, JTAG, SWD and 10BASE-T Ethernet. A new protocol is a
new spec loaded over SPI. One chip can run two specs at once, for example a controller and a checker for its bus.

**Read the [write-up](docs/WRITEUP.md) first.** It explains the idea, the results and what does not work.

![Block diagram of the chip](docs/img/block.svg)

## Status

An entry for the [Jane Street protocol emulator ASIC competition](https://blog.janestreet.com/protocol-emulator-asic-competition/): Tiny Tapeout, 8x4 tiles, IHP
SG13CMOS5L, written in Hardcaml. The RTL is frozen. The official build is clean at 40 MHz, the clock the specs assume: LVS, routing DRC, antenna and the
Tiny Tapeout precheck pass, with no setup, hold, slew or capacitance violation in any corner. **Simulation only: nothing has run on hardware yet.**

## Try it

With OCaml 5.2, Hardcaml v0.17 and Python 3, from `hardcaml/spex`:

```bash
dune build host/bridge/bridge.exe && python3 host/spex_run.py run uart --sim
```

This loads a spec into the simulated chip and sends `hello` at 115,200 baud. `python3 host/spex_run.py list` shows the other
[examples](hardcaml/spex/examples/).

## Where things are

| | |
|---|---|
| [docs/WRITEUP.md](docs/WRITEUP.md) | the idea, flexibility, verification, use of AI, limits |
| [docs/JUDGES.md](docs/JUDGES.md) | one page: questions, short answers, commands to check them |
| [docs/ISA.md](docs/ISA.md) | the instruction set on two pages |
| [docs/SPEC_GUIDE.md](docs/SPEC_GUIDE.md) | how to write a spec |
| [docs/info.md](docs/info.md) | datasheet: protocols, pins, registers, wiring |
| [docs/ENGINE.md](docs/ENGINE.md) | the engine's exact rules |
| [docs/CLAIMS.md](docs/CLAIMS.md) | every claim with its evidence |
| [docs/AI_USE.md](docs/AI_USE.md), [docs/BUGS.md](docs/BUGS.md) | what AI did and got wrong; every bug found |
| [hardcaml/spex/README.md](hardcaml/spex/README.md) | source layout, build and check commands |

Most of the code, tests and documents were written with Claude Code; the write-up says how that was checked.

Licence: Apache-2.0.
