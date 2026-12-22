# Sealed held-out round 2 (brief for a fresh session; prepared 2026-12-11)

The first held-out exercise (WO-4.2, 2026-12-07) was done by the session that built the
engine, so it shows less than it could. This round is for a **new session** that has not
seen this conversation. The preparing session (the one that wrote this brief) does not
choose the protocols and does not see them before the seal.

**Frozen hardware.** Tag `h20-freeze` (43b9cab), harden 20. Do not change anything under
`hardcaml/spex/src/` except `protocols.ml` (new specs only), and nothing in `formal/`,
`harden/`, root `src/`. If a protocol cannot be written on this engine, that is a result:
record why.

**Step 1: choose and seal (before reading any spec code).**
1. Choose 4 protocols that are not in `hardcaml/spex/src/protocols.ml` (families there on
   2026-12-11: a429 can cec dali dht22 dmx dshot em4100 eth10 hd44780 hdlc i2c i2s i3c
   iso7816 joybus jtag lin lpc m1553 mdio modbus microwire nec onewire ps2 qspi quad rc5
   rmii10 sd sdi12 sent sirc smbus spi step_dir swd uart unio usb_ls wiegand ws2812).
   Ideas, not binding: for example
   PMBus block reads, SPI-based nRF24 timing, BiSS-C, SSI encoders, HART-like FSK framing
   at logic level, IEC 60870 FT1.2, Profibus DP FDL telegrams, KNX TP1 bit timing, X10,
   Futaba S.BUS, PPM servo frames, IBM PS/2-like Sun keyboard, MIDI running status.
2. Write them one per line in a file **outside the repo**, then a line `salt: <32 random
   hex characters>`. Run `sha256sum` on it.
3. Add a row to the table below with the hash and the UTC time, and commit that row alone
   (message "held-out round 2: seal"). Only then read `hardcaml/spex/GUIDE.md`,
   `ENGINE.md` and the DSL in `src/spec.ml`.

**Step 2: per protocol.**
- An oracle from the protocol's public standard (never from a spec), a Drive test and a
  Check test with at least 3 planted faults each, in `hardcaml/spex/test/`.
- A spec in `protocols.ml`, written from GUIDE.md and ENGINE.md; existing specs may be
  read only after a first version compiles (record when you did).
- Record: wall-clock time, compile errors and what resolved each, engine limits met,
  questions the guide did not answer, and the result (pass / fail and why).
- `dune test` green (lockstep with the model on every cycle), and the TChecker check
  (`dune exec bin/tck.exe -- <tck-reach>`, TChecker 0.8 from v1/scripts/build_tchecker.sh)
  with the new specs added to its list.

**Step 3: reveal.** Publish the sealed file's contents in this file under the row; anyone
can check the hash. Results go to docs/CLAIMS.md (a new row) and docs/AI_USE.md.

| Sealed (UTC) | sha256 | Session | Revealed | Protocols | Result |
|---|---|---|---|---|---|
| 2026-12-11T19:22:51Z | 66d99142e9379b4d860e764124d9583cc06df563698c1320a47b4301f8f4b5b1 | fresh session (Opus 5.5, 2026-12-11) | 2026-12-11 (below) | SSI encoder, RC PPM, KNX TP1, MIDI running status | 4 / 4 expressed in Drive and Check on the frozen engine; every planted fault caught except one known MIDI limit (below) |

### Round 2 reveal and record (2026-12-11, fresh session, Claude Code Opus 5.5)

**Sealed file** (kept at `~/spex_heldout_r2_seal.txt`, outside the repo; `sha256sum` gives the hash
above). Its exact contents:

```
ssi_encoder (synchronous serial interface absolute encoder, Gray code, monoflop timeout)
ppm_rc (RC pulse-position modulation servo frames, 8 channels, sync gap)
midi (MIDI 1.0 31250 baud, running status channel messages)
knx_tp1 (KNX TP1 bit timing at logic level, 9600 bit/s, 35us zero pulse, even parity char)
salt: 96e343c44344130adfc939ec73ce181f
```

**Seal commit.** This brief is gitignored (`*.md`, .gitignore line 57), so the hash row could not be
committed as a file without forcing an ignored file into git. The commit `c13aac5` "held-out round 2:
seal" carries the hash in its message and changes no file (made with `git commit-tree`, so the 17
files another session had left staged were not swept in). Deviation from step 3 of the brief; the
owner may prefer `git add -f` of this file.

**Order of reading** [Measured, UTC]: seal 19:22; then CLAUDE.md (read before the seal), GUIDE.md,
ENGINE.md (lines 1-560; the lane, packet and 10BASE-T sections were not needed), `src/spec.ml`,
`src/layout.ml` constants, `test/harness.ml`, the first 20 lines of `src/protocols.ml` (its opens) and
`bin/tck.ml`; the first version of all 8 specs compiled at 19:38. One existing test header
(`test_nec.ml`, lines 1-80) was read at 19:41 for the test style, after that compile. No other spec
in `protocols.ml` was read.

**Files.** Specs appended to `src/protocols.ml` (`hr2_fault`, `ssi_master`, `ssi_monitor`, `ppm_tx`,
`ppm_monitor`, `knx_tx`, `knx_monitor`, `midi_tx`, `midi_monitor` and their host records); tests
`test/test_ssi.ml`, `test_ppm.ml`, `test_knx.ml`, `test_midi.ml` (each holds its oracle) and the
protocol-free helper `test/hr2.ml`; the 8 specs added to `bin/tck.exe`'s list. Nothing else under
`src/`, nor `formal/`, `harden/` or root `src/`, was changed.

| Protocol | Specs (locations) | Wall clock | Compile errors | Planted faults (Drive / Check) | Result |
|---|---|---|---|---|---|
| SSI, 13-bit encoder, 1 MHz | `ssi_master` (5), `ssi_monitor` (9) | 19:38-20:00 | spec 0; test 0 | 4/4 master faults rejected by the oracle (12 clocks, 2.5 MHz clock, no tm wait, sampling a half period early); 5/5 bus faults logged (DATA glitch while CLK low, 10 us clock stall, burst one clock short, 5 us monoflop, DATA never low after the word) | pass |
| RC PPM, 8 channels | `ppm_tx` (13), `ppm_monitor` (8) | 19:38-20:09 | spec 0; test 2 (float/int in the oracle) | 4/4 encoder faults (0.6 ms separator, 0.5 ms short base, bit 0 weighted 2, 1 ms sync); 4/4 bus faults (150 us separator, 7 channels, 700 us channel, 1.5 ms sync: logged as a wrong channel count, as the oracle also reads it) | pass |
| KNX TP1, logic level | `knx_tx` (6), `knx_monitor` (13) | 19:38-20:40 | spec 0; test 3 (float/int in the oracle) | 4/4 transmitter faults (odd parity, 50 us pulse, 9000 bit/s, 12-bit characters); 4/4 bus faults (parity, 60 us pulse, a bit 20 us late, a character 1 bit early) | pass |
| MIDI, running status | `midi_tx` (3), `midi_monitor` (47) | 19:38-20:12 | spec 0; test 2 (float/int, an or-pattern) | 3/3 transmitter faults (1.6 % slow, MSB first, 7 data bits); 4/5 bus faults (data before any status, 2-byte message cut short, 1-byte message cut short with a real-time byte between, framing error); **missed: a data byte after F6** (a known limit, below) | pass, with one documented limit |

Every Drive and Check run above is a lockstep run (RTL and model compared every cycle by the harness).
Times: SSI and MIDI at 40 MHz rates (SSI) or an 8 MHz scale (MIDI n = 256, 1280 at 40 MHz); PPM and KNX
at u = 8 cycles per us (every time 5 times shorter than at 40 MHz), since the specs take u, n and the
windows as parameters. [Measured: the four tests, `inline-test-runner -only-test`; then the whole
`dune test` in hardcaml/spex, 2026-12-11 ~21:00 UTC: exit 0, no output, 12 min 41 s wall clock.]

**Fixes after the first runs** (the specs compiled; these came from the tests):
- SSI monitor: after a clock stall it stayed in the bit location and logged every later edge. Added a
  `stall` edge at hmax in every bit location, a fault location and a `quiet` wait (both lines high, no
  clock edge for tm_min). A first quiet rule (tm_max since any change) lost the next read; a second
  (hmax) resynchronised inside the stalled burst and logged it twice.
- KNX monitor: a character one bit early sent the monitor to its quiet hunt and misframed the rest of
  the telegram (7 entries, two wrong bytes). The early fall is now logged and taken as the new start.
- Oracle bug (mine): the SSI encoder model restarted its bit count on every falling edge, so it sent
  the MSB 13 times; the master's RX matched the broken encoder, so it was the model, not the spec.

**Engine limits met.**
- *No way for an edge to log a violation.* A grammar error (MIDI) or a timing class error (PPM, KNX,
  SSI stall) has no pin change that UNEXPECTED could catch, so each goes to a location whose invariant
  expires one cycle into EVAL (TIMEOUT, policy continue) and leaves at clock 2 = 2: one location and
  about 8 cycles per fault class (13 such locations in the 8 specs). The TChecker test's "violation
  location entered with its invariant already expired" suggests this is the known pattern; the guide
  does not say so.
- *No register for protocol state beyond cnt.* The MIDI monitor keeps its parser state (7 values) in
  the bit counter (host: cnt_updown, cnt_b = 0), finds it with count-down chains and rebuilds it with a
  self-loop that increments once per cycle of a clock window: 47 locations. Byte classification is a
  decision tree on bits 3-7 as they arrive (13 locations), because flags see only rx_sr[0].
- *The low bits of a byte are gone before its class is known.* System common messages F1-F7 differ in
  bits 0-2, which the tree would have to carry through bits 3-7; so after any F0-F7 the MIDI monitor
  accepts data bytes freely. The planted "data after F6" fault is therefore missed (the oracle flags it).
- *One flag per guard.* KNX: "last data bit" (cnt_zero) and the parity check (flag 6) needed separate
  locations (`lo_p`, `p1`); KNX TX counts bits on clock 1 instead of cnt so the parity edge can test
  flag 6. PPM TX: "bit set" and "last byte" needed the `tail` location.
- *The prescaler is per location.* PPM cannot run a ÷64 frame timer beside ÷1 pulse timing, so the
  encoder's frame period is not fixed (sync of at least `sync_us`, then the next marked frame).
- *No period-to-value conversion* (with SENT, now 2): the PPM monitor checks timing and the channel
  count only; the encoder converts a byte to a time by 8 binary-weighted locations (exactly linear).
- Not limits: 13-bit SSI words need cnt_a = 5 (R6 CSR) and the R2 partial push; KNX's even parity is
  flag 6 (the transmitter shifts the bus level into rx_sr as it sends); MIDI framing is plain UART.
- Not done (scope): KNX collision detection / arbitration loss and the ACK character; MIDI system common
  lengths; SSI Gray decoding (host).

**Questions the guide did not answer** (GUIDE.md is a setup and instructor guide; spec writing came from
ENGINE.md and `spec.ml`):
1. How to log a violation for a data or grammar error (see the first limit).
2. How to run one test file: GUIDE says `dune test` takes about 15 s; it took over 10 minutes here (two
   sessions sharing the CPU). The runner's `-only-test <file>` works and takes 10 s to 6 min per file.
3. How a test sets the host CSRs a spec needs (cnt_a, cnt_updown): found `Harness.load_v2` and
   `Spec.Host` by reading the harness.
4. Where oracles live in `hardcaml/spex` (v1 had `tests/oracles/`); followed the existing tests, which
   keep the oracle in the test file.
5. Entry-reset timing: that a location entered at an edge in cycle t with its clock reset in the entry
   action fires `at v` in cycle t + 6 + v had to be worked out from the FETCH description; it held
   exactly (PPM channel widths are exactly 1000 us + V q cycles).
6. `Spec.Host` warns "cnt op 3 loads cnt_b = 0: cnt_zero is true at once" for the MIDI monitor, where
   that is intended; there is no way to mark it as intended.

**TChecker** [Measured: `dune exec bin/tck.exe -- ~/tools/tchecker/bin/tck-reach`, TChecker 0.8,
2026-12-11]: the 8 new specs have 298 targets and no dead location or edge; the 3 existing planted
timing faults are still reported dead.

**Committed** (2026-12-11): `3266ffb` on new-arch, on top of the owner's `b19dfc8`: the specs, the four tests, `test/hr2.ml` and the 8 entries in `bin/tck.ml`. Not pushed.
