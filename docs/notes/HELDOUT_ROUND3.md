# Sealed held-out round 3 (brief for a fresh session; prepared 2026-12-18)

Rounds 1 (docs/HELDOUT.md) and 2 (HELDOUT_ROUND2.md) wrote 8 protocols after the engine was frozen. This round adds 4. It must
be done by a **new session** that has not worked on the engine. The session that wrote this brief chose no protocols.

**Frozen hardware.** The commit the owner names as the submission candidate (on 2026-12-18: `af09864`, branch
`pd/f1-hold25-eco`). Work on a new branch from it, in a new worktree. Change nothing under `hardcaml/spex/src/` except
`protocols.ml` (new specs only), and nothing in `formal/`, `harden/` or the root `src/`. A protocol this engine cannot express is
a result: record why.

**Step 1: choose and seal, before reading any spec code or engine document.**
1. Choose 4 protocols whose families are not in this list (everything in `protocols.ml` on 2026-12-18): a429 can cec dali dht22 dmx dshot
   em4100 eth10 hd44780 hdlc i2c i2s i3c iso7816 joybus jtag knx lin lpc m1553 mdio midi modbus microwire nec onewire ppm ps2 qspi
   quad rc5 rmii10 sd sdi12 sent sirc smbus spi ssi step_dir swd uart unio usb_ls wiegand ws2812.
2. Prefer protocols that differ from each other in how they carry data and time. At least one should be one you expect to be
   difficult: a round where everything was easy says little.
3. Write them one per line in a file outside the repo, then a line `salt: <32 random hex characters>`, and run `sha256sum` on it.
4. Put the hash and UTC time in the table below and in an empty commit (`git commit --allow-empty -m "held-out round 3:
   seal <hash>"`). This file is gitignored, so the commit is the proof of order. Only then read `docs/SPEC_GUIDE.md`,
   `hardcaml/spex/ENGINE.md` and `src/spec.ml`.

**Step 2: per protocol.**
- An oracle from the protocol's public standard, never from a spec. Check the oracle itself against a worked example in the
  standard first: round 2's SSI oracle was wrong and the spec matched it.
- A Drive test and a Check test, each with at least 3 planted faults. A fault that is not caught is recorded, not removed.
- A spec written from the guide and the semantics. Read existing specs only after a first version compiles, and record when.
- Record the time taken, compile errors, engine limits met, guide questions left unanswered, pass or fail and why.
- Fetch-ahead stays off. Do not add the new specs to its approval list.
- The tests run in lockstep with the reference model; run the whole suite before finishing.

**Step 3: reveal.** Copy the sealed file here, under the table. Add a row to docs/CLAIMS.md and docs/AI_USE.md. Commit locally; pushing needs the
owner's yes.

| Sealed (UTC) | sha256 | Session | Revealed | Protocols | Result |
|---|---|---|---|---|---|
| 2026-12-18T10:36:18Z | `5b9a9a1bddf15fe746b15d1d612ce9e578506e1f7e0c0594af7948d452bb6d43` | fresh session (Claude Code Opus 5.5), branch pd/heldout3 | 2026-12-18 (below) | SpaceWire, SAE J1850 VPW, USB PD BMC, IEEE 488 (GPIB) | 3 expressed at character / frame level in Drive and Check; GPIB handshake only (the data bus does not fit on 8 pins). SpaceWire not at its 10 Mbit/s start-up rate. 29/29 Drive and 33/40 Check faults caught |

### Round 3 reveal and record (2026-12-18)

**Sealed file** (kept at `~/heldout3/seal.txt`, outside the repo; `sha256sum` gives the hash above):

```
spacewire
j1850_vpw
usb_pd_bmc
ieee488_gpib
salt: b7f359064cd195812717470fb2f84f40
```

**Order of events** (UTC; git and `date` output). 10:36:18 sealed, empty commit `addb2e8` on af09864. 10:36:23 first engine
document opened. About 10:40 to 10:44 the standards were fetched and the oracles' examples worked out. 10:47:51 commit `0743df1`: all 8
specs compiled, none run. 11:01:54 commit `fa80a37`: tests and spec fixes. Files changed against af09864: `src/protocols.ml`,
`test/hr3.ml`, `test/test_hr3_{spacewire,j1850,usb_pd,gpib}.ml`.

**What the session had seen before the seal.** This brief, `CLAUDE.md` (loaded automatically with it: the four roles and the
layout, no spec or semantics) and one-line memory notes. No engine document or source file.

**Existing specs.** None was read, before or after. The last 300 bytes of `protocols.ml` (the end of the MIDI monitor) were on
screen when the new specs were appended. ENGINE.md's "Protocol limits" tables, which describe workarounds of older specs, were read.

**Time.** 26 minutes from seal to commit, for all four together. The design was done in one pass, so there is no honest figure
per protocol. Compile errors: 0 in the specs, 1 in a test helper. Compiler warnings: 0.

| Protocol | Locations Drive / Check | Expected | Result |
|---|---|---|---|
| SpaceWire, ECSS-E-ST-50-12C Rev.1 | 26 / 26 | medium | Every byte value, FCT / EOP / EEP, time-codes and Nulls; parity made and checked on the chip. Drive to 19 cycles a bit (2.1 Mbit/s), Check to 7 (5.7 Mbit/s); 6 fails |
| SAE J1850 VPW | 8 / 11 | medium | Drive with bitwise arbitration against another node; Check to the corners of the receive limits. CRC-8 by the host |
| USB PD BMC, R3.3 V1.0 | 8 / 24 | hard | SOP messages up to 73 symbols and Hard Reset; both trailing edges; Check at 121 to 148 cycles a bit. 4b5b and CRC-32 by the host |
| IEEE 488 handshake | 8 / 7 | hard (pins) | Talker through an external 74HC595, several listeners, EOI, ATN, no-listener error. The monitor sees DIO1-3 only |

**Faults.** Drive: 29 of 29 caught (7, 8, 7, 7). Check: 33 of 40 caught by the monitor (9/10, 8/9, 7/10, 9/11). The 7 not caught by it:

| Fault | Why |
|---|---|
| SpaceWire: two wrong data bits in one character | the parity bit cannot see it; a limit of the protocol |
| J1850: a wrong data bit, every symbol legal | the CRC is the host's; the host check catches it |
| USB PD: a wrong symbol bit; a missing EOP | 4b5b and CRC are the host's; the host check catches both |
| USB PD: a 48-bit preamble | the monitor does not count the preamble: both counter loads are used for symbol framing |
| GPIB: NRFD rises in the same cycle as DAV falls | the guard reads the level, already high |
| GPIB: DIO4-8 change while DAV is low | not on the chip's pins (by construction; there is nothing to inject) |

**Spec defects found by the planted faults or corner tests, after the first version compiled** (the first versions of three of the
four monitors were wrong):
1. GPIB monitor: a change of data or NRFD in the cycle of a taken edge was consumed silently (3 faults missed). Data changes are
   now an edge of their own, NRFD a level in the guard.
2. USB PD monitor: windows wide enough to accept 250 kbit/s; now 5 % outside Table 5.9. After a violation the host could not
   tell where the next frame started; a 0x00 byte now ends broken frames too.
3. J1850 monitor: a symbol of exactly 96 us read as short (one cycle), and a frame with no bytes was accepted.

**Errors in the tests and oracles.**
- The first GPIB waveform began with an illegal NDAC rise. The monitor logged it, so all 9 faults looked caught, including the one on a
  line the chip cannot see. Every Check fault test now first requires no violation without a fault.
- The helper's enable trace was one cycle off the pins, so all 7 USB PD Drive faults were first "caught" for the wrong reason.
- The SpaceWire decoder took a Null cut off by the end of the run as an ESC. Three planted faults did not do what they said (D and S
  together, the disconnect time, J1850 arbitration in a passive 1) and were corrected.

**Standards.** Every oracle was checked on published values first.
- SpaceWire: Figures 5-15, 5-16, 5-17 of [ECSS-E-ST-50-12C Rev.1](https://ecss.nl/wp-content/uploads/2019/05/ECSS-E-ST-50-12C-Rev.1(15May2019).pdf).
- USB PD: Figure 5.1 of [USB PD R3.3 V1.0](https://www.usb.org/document-library/usb-power-delivery). **The CRC bits printed in row (g) of that figure
  contradict the text:** they give residual EE9EAD31, not the required C704DD7B. The oracle follows the text (and the figure's
  arrows); the figure's SOP, payload and EOP bits and its txCrc 46B50D97 agree.
- J1850: the SAE document is not public. Symbols and limits from the Motorola
  [S12BDLC Block Guide](https://www.cse.chalmers.se/~svenk/mikrodatorsystem/HC12/reference_manuals/S12BDLCV1.pdf), seven CRC vectors from
  [AUTOSAR SWS CRC Library R22-11](https://www.autosar.org/fileadmin/standards/R22-11/CP/AUTOSAR_SWS_CRCLibrary.pdf). No published whole-frame waveform was found.
- IEEE 488.1 is not public either. The order of events is from [PHY 406F, University of Toronto](https://faraday.physics.utoronto.ca/PVB/Drummond/Micro/ln_par.pdf);
  **T1 = 2 us is [Memory]**, not checked against the standard.

**Engine limits met**

| Limit | Hit by | Effect |
|---|---|---|
| 8 protocol pins | GPIB (16 lines) | no direct data bus; external shift register for Drive, 3 of 8 data lines for Check |
| 6 cycles per location change, 4 edges per location | SpaceWire: a bit needs 2 edges, so 2 bits a location | no 10 Mbit/s (4 cycles a bit), the rate the standard requires after reset: the specs cannot start a conforming link at 40 MHz, only run one already set to 2 Mbit/s |
| One automaton | SpaceWire | no link state machine or flow control (it needs receive and transmit together) |
| No CRC-8/0x1D or CRC-32 over engine-framed bits | J1850, USB PD | the host's (the known CRC limit, 2 more hits) |
| No table lookup | USB PD 4b5b | the host's; one FIFO byte per 5-bit symbol |
| RX shifts only the pin's level | J1850 (bytes inverted), USB PD (each bit shifted at a moment when the level equals it) | 2 more hits |
| A watched change in the cycle of a taken edge is lost | GPIB monitor | an explicit edge first (1 earlier hit: QSPI) |
| Two counter loads | USB PD monitor | preamble length not checked |
| Partial push only knows the bits since the last push | USB PD monitor | the first Sync-1 arrives without its first bit (0x0C) |

Not covered: J1850 in-frame response and break; USB PD loss of the first preamble edge; GPIB acceptor and controller roles, and an ATN
asserted while DAV is low (obeyed after the byte).

**Questions SPEC_GUIDE.md left open** (answered by ENGINE.md or `spec.ml`): that the counter loads are host settings and how a test
sets them (`Spec.Host`, `H.apply_host`); the frame-end mark `last_byte`; partial push and pin groups; that a watched change in the cycle
of a taken edge is not reported (only in ENGINE.md's limits table); that an interval of n cycles between two pin changes reads
n - 1 in a window (rule 1 says it for `at` only); and that a driven pin reads back 3 cycles later.

**Suite.** [Measured] `dune build @test/runtest` on `fa80a37`, 2026-12-18 11:01:55 to 11:14:45 UTC: 84 test files, no difference, exit 0. Every round 3 test ran in lockstep with the reference
model; no disagreement in any run. Mutation, proofs and TChecker were not run (not in this brief). Pushed to `newarch` (`pd/heldout3`, fa80a37) on 2026-12-18 with the owner's yes; not merged or tagged. CI: spex_verify run 50284790402, result not read yet.
