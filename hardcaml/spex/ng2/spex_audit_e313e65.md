# SPEX pre-submission audit: e313e65 (branch no-g2, spex-newarch)

Date: 2026-12-13. Read-only audit: no code changes, pushes, tags or CI actions.
Labels: **[Measured]** = run or read during this audit; **[Source]** = read in code or docs; **[Memory]** = from notes or the brief, not checked.
Scratch outputs (logs, miters, downloaded artifacts), written `scratchpad/...` below, were in the
audit session's temporary folder and are not kept.

Published 2026-12-22 with two local paths removed; otherwise as written. It audits `e313e65`, not the frozen chip `6bd1895`.

## 1. Submission state and blockers

| Item | Result |
|---|---|
| `new-arch` on spex-newarch | **e313e65** (the fast-forward landed) [Measured: `gh api .../branches/new-arch`]. Default branch is `new-arch`. Your local `newarch/new-arch` ref is stale (e9f06e7); run `git fetch`. |
| Runs started by that push | gds **49148734019: in progress**; spex_verify 49148734056: **queued**; test 49148734088 and config_check 49148734134: success [Measured, about 19:00Z]. |
| Ancestry | 3266ffb is an ancestor of e313e65, through dec875a (the no-f1 commit, which had G2) [Measured]. The diff 3266ffb..e313e65 has no G2 code [Measured]. |
| Harden 20 identity | The `h20-freeze` tag is on **43b9cab**, not 3266ffb. gds 48785315160 ran on 43b9cab [Measured]. 3266ffb adds only protocol, image and TChecker software, and its `out/spex_chip.v` is byte-identical to 43b9cab's [Measured]. |
| What Tiny Tapeout takes | `tt_submission/commit_id.json` in run 49122583688 names repo spex-newarch, commit **e313e659bb…**, workflow 49122583688 [Measured]. The `src/spex_chip.v`, `src/project.v` and `info.yaml` in that artifact match the local e313e65 files byte for byte [Measured]. |
| Root and generated files | `sync_root.py --check`: "Root up to date". `gen_config.py --check`: matches [Measured]. A clean export of e313e65 regenerates `out/*.v` and the vectors byte-identical to the committed files [Measured]. `src/spex_chip.v` equals `out/spex_chip.v` plus the one-line header [Measured]. No hand-edited generated files found. |
| Precheck | All 9 checks pass (KLayout DRC, pin, boundary, layer, cell name, analog pin) [Measured: precheck_reports]. No waiver mechanism is used in `results.md` or `results.xml` [Measured]. |

**Blockers: none found in the design.** Decide one open item before you submit:

- **B1.** gds 49148734019 is rebuilding the same commit on the default branch. If it fails, or gives a different GDS (the route is not guaranteed to be deterministic), `new-arch` will carry a failed or different build next to the submitted artifact. I did not check whether the TT app takes the artifact you selected (49122583688) or the latest run on the default branch [Unverified]. Wait for it to finish, then confirm which run the submission references. spex_verify on `new-arch` is queued behind it; your own note says to cancel the queued spex_verify, let gds start, then rerun spex_verify [Memory]. I did not act on that.

## 2. Findings, most severe first

| # | Sev. | What | Where | Evidence | Suggested fix |
|---|---|---|---|---|---|
| 0 | **High** (usage limit) | **SPI reads are unreliable at the documented SCK maximum of clk/6.** MISO changes on the falling SCK edge only after the 2-flop synchroniser, the edge detect and the `out_sr` register: δ + 2 clocks + clock-to-out after the external falling edge, where δ (0 to 1 clock) is the wait for the first clock edge. A mode-0 host samples 3 clocks after the falling edge. In the worst phase there is no margin left for the TT output path, the board or the host's setup time. A phase-swept RTL simulation reading CSRs 0x14..0x17 (`02 24 20 40`) gave these results. **clk/6:** 0/21 phases wrong at 0 ns of delay, **5/21 at 5 ns, 10/21 at 10 ns**. **clk/8:** 0/21 at 0, 5 and 10 ns. The cycle-based tests and the gl_test always use the most favourable phase (the input is captured half a clock after it changes), so they pass with exactly 0 cycles of slack. Writes (MOSI) are not affected. | `host_spi.ml:174-182,436-441`; limit stated in `info.yaml:29`, `docs/info.md:36`, `host/spex_host.py:16`, `ENGINE.md:475,1068` | [Measured: `scratchpad/spi/tb_spi_phase.v`] + [Source] | Document **SCK ≤ clk/8** (6 MHz at 48 MHz) and set it in `spex_host.py` and the examples. Changing `info.yaml` re-triggers the gds workflow (it is in the `paths` filter); `docs/info.md`, the host code and ENGINE.md do not. An RTL fix (driving MISO from the first sync stage, or pre-shifting on the rising edge) would need a re-harden, so it is not advised now. |
| 1 | High (docs) | The datasheet in the submission quotes harden 20 timing: setup slack 4.84 / 6.33 / 6.25 ns and "up to 62.7 MHz at the slow corner". e313e65 has **3.48 / 6.50 / 6.36 ns**, so the slow-corner limit is about **57.7 MHz**. README.md:15-19 also claims a delay-annotated replay at three corners (59.6 MHz slow), which was run only for harden 20. 59.6 MHz is above e313e65's STA limit. | `docs/info.md:57-61` (shipped in `tt_submission/docs/info.md`); `README.md:15-19` | [Measured] metrics.json, both builds | Update the numbers from run 49122583688. `docs/info.md` is not in the gds workflow's path filter, so changing it starts no new harden [Source: gds.yaml `paths`]. |
| 2 | Med | Hold WNS at the fast corner is **12.5 ps** (harden 20: 70.5 ps). The resizer target was 100 ps (`PL/GRT_RESIZER_HOLD_SLACK_MARGIN 0.1`), and routing used up the difference. The slack already includes 250 ps clock uncertainty (`CLOCK_UNCERTAINTY_CONSTRAINT 0.25`), a ±5 % early/late derate (`TIME_DERATING_CONSTRAINT 5`) and CRPR [Measured: min.rpt; resolved.json]. Only nominal RC was extracted (one `nom` SPEF; no min-RC corner). The worst path is `_44697_`→`_44689_`, 230 ps clock skew between `clkbuf_leaf_137` and `clkbuf_leaf_139`, and the next-worst slacks are 52, 65 and 71 ps. | run 49122583688, `59-openroad-stapostpnr/nom_fast_1p32V_m40C/min.rpt` | [Measured] | **Re-checked with my own OpenSTA run on the routed netlist and SPEF** [Measured]. It reproduces the sign-off exactly: 0.0125 / 6.3582 / 3.4809 ns. Fast-corner hold endpoints: **1 under 50 ps, 7 under 100 ps, 77 under 150 ps**. With no uncertainty and no derate, worst hold is **332 ps** (fast), 553 ps (typ), 899 ps (slow). Under a harsher OCV setting (±10 % derate, 50 ps uncertainty), hold is **144 ps** at fast and slow setup is 2.81 ns. Hold into the SRAM pins: 194 ps at fast (`u_cov/A_ADDR[5]`). Reset recovery: 16.8 ns. The half-cycle pin path into the falling-edge flops: 6.36 ns setup slack at fast. **Verdict: safe for silicon.** The 12.5 ps is almost entirely the 250 ps hold uncertainty, which is pure margin for hold (same-edge jitter cancels). Not checked: a min-RC parasitic corner. |
| 3 | Med | In `prove.sh`, the k-induction verdict (P14, P18) counts a group as proved unless the text contains FAILED or **both** results are empty. If one call times out (empty output), or prints `Status: UNKNOWN` or `ERROR`, the group reads "Property proved". Today both base and step print `Status: PASSED` for P14 and P18, so **today's results are sound** [Measured]. Related problems: **`prove_lanes.sh` never exits non-zero.** It prints FAILED or UNDECIDED but keeps no failure state, so `regress.sh` reports `PASS prove_lanes` whatever the verdicts are. Its own k-induction check (`*PASSED*PASSED*`) is correct. **CI never runs `prove.sh` or `prove_lanes.sh`.** spex_verify runs only mutation and vacuity, so the proofs exist only in local regress runs [Source: `.github/workflows/spex_verify.yaml`]. In my run, all of L1-L3 and L5-L7 printed "proved" [Measured]. | `formal/prove.sh`, the `case "$base$step"` line; `formal/prove_lanes.sh` (no exit status) | [Source] + [Measured] | Require `Status: PASSED` in both `$base` and `$step`. Make `prove_lanes.sh` track failures and `exit 1`, as `prove.sh` does. Consider a CI job that runs both proof scripts. |
| 4 | Low (resolved by this audit) | No delay-annotated replay of e313e65 had been run before this audit (gl_test is zero-delay). **I ran `synth/sdf_replay.sh` on the routed netlist (`final/nl`) with the `nom` SPEF at 48 MHz: fast (min delays), typ and slow all print `PASS: chip matches Hardcaml on 191517 cycles`.** All 32,459 instances were annotated [Measured]. Correction: the liberty files are in `~/pdk/ihp`; my earlier statement that they were missing was wrong. Limits of the method [Source: `synth/sdf_delays.py`]: each driver gets one wire delay for all of its loads (min or max). That can move clock skew by up to about 100 ps in either direction (for example `clkbuf_6_63_0` loads range from 5 to 106 ps). The functional flops have no setup or hold checks. So the replay catches gross timing errors, not hold margins of tens of picoseconds; STA (#2) is the hold sign-off. The 59.6 MHz slow-corner run and the 100 MHz planted-bug control were not repeated. | `scratchpad/sdf_{fast,typ,slow}/replay_*.log` | [Measured] | Archive these three results under `hardcaml/spex/ng2/`. Note the method limits in the datasheet if you quote the replay. |
| 5 | Med | Formal covers `spex_core` and the lanes only. The SPI host port (`host_spi.ml`: CSR decode, including this branch's 12-bit packet start, length and address change), `chip.ml` (debug mux) and `project.v` (reset synchroniser, SRAM wiring) have no properties. `chip.ml` has 0 mutants; `host_spi.ml` has 18 [Measured]. | `formal/`, `mutation/mutate.py` | [Measured] | Before the freeze, add a few host-port properties, or at least mutants in `chip.ml`. The equivalence check in section 3 covers this branch's `host_spi` edits. |
| 6 | Low | VGND worst IR drop is **30.3 mV** (2.5 % of 1.2 V). The `ir__drop__worst` metric reports VPWR only (0.6 mV). The harden 20 value is not in the local archive. | `60-openroad-irdropreport` log | [Measured] | Note both nets in the datasheet; compare with h20's logs if they are still in CI. |
| 7 | Low | The 611,684 "power grid violations" (same count in h20) come from GeneratePDN, before `Project.ExtendPowerStripes`. The later IR step reports "All shapes on net VPWR/VGND are connected", and LVS reports "Circuits match uniquely". | run 49122583688, steps 21, 22, 60 and 68 | [Measured] | None. Optionally explain this in the docs. |
| 8 | Low | The 251 max-fanout violations are all clock-tree buffers (247 `clkbuf_leaf_*`, 4 `clkbuf_N_N_N`, limit 8, fanout up to 19). There are 0 slew and 0 cap violations. | typ `checks.rpt` | [Measured] | None. They are CTS clustering artefacts. |
| 9 | Low | Magic illegal overlaps went from 189 to 236. All 236 are `obsm4`/`metal4` inside the macros: 94 in u_rec0, 94 in u_rec1, 48 in u_cov, 0 outside [Measured: `magic_overlaps.py` on GDS_logs]. | GDS_logs artifact | [Measured] | None. |
| 10 | Low | The chip vectors and the reference model both come from the RTL or the same spec. The vectors are recorded from Cyclesim of the RTL itself [Source: `vectors.ml`], so identical vectors only show that this stimulus gives the same output. The model shares `Layout` with the RTL and was written from the same ENGINE.md [Source: `model.ml:1-5`]. A spec misreading would pass both. | `test/vectors/vectors.ml`, `src/model.ml` | [Source] | Accept this as known. The held-out standards-based oracles are the independent check. |
| 11 | Low | Absolute home-directory paths are committed in 5 files (`out/tb.v`, `out/tb_chip.v`, `synth/ihp/ihp_typ.ys`, `synth/sta/rsz.tcl`, `synth/sta/run.sh`). This leaks the local username and makes `regress.sh` rewrite tracked files in any other checkout. `sync_root.py --check` fails outside `~/JaneStreet/SPEX`, because the SRAM model headers record a path relative to `~/pdk` [Measured: root_sync FAIL in the export, while the bodies match the PDK]. | as listed | [Measured] | Use paths relative to the repo; write the SRAM header with a fixed label. |
| 12 | Low | The gds.yaml timeout comment says "X1 harden 9", on a branch without X1. ENGINE.md says "not in harden 20" for X1, F1 and G2, which is correct but does not name the submitted build. | `.github/workflows/gds.yaml:16`; `ENGINE.md:164,187,254` | [Source] | Wording only. |
| 13 | Info | Nothing secret or personal was found in tracked files (token, key and email patterns) [Measured]. The licence is Apache-2.0 and is also in `tt_submission/` [Measured]. | | | |

## 3. What is verified, and how strongly

**RTL changes since harden 20: formally equivalent.** [Measured]
- This is a sequential equivalence check of `spex_chip.v` at 43b9cab (identical to 3266ffb's) against e313e65. I built a yosys miter, flattened it, legalised the flops to plain DFFs, wrote an AIG (3,624 latches per side) and ran ABC `dprove`. Result: **"Networks are equivalent"** (latch correspondence, then k-step induction, 93 s).
- Initial state: all flops 0 in both designs, except `ts_hi_m1_n`, which starts at all-ones in the new design (it is stored complemented). From that state, asserting `clear` reaches the cleared state, so the proof covers every state reachable after a reset.
- Sanity checks:
  - A first flow collapsed the miter to a constant, even with a planted bug. I rejected it and rebuilt the flow.
  - In the final flow, a planted bug (`ts_hi_m1` left uncomplemented) gives "UNDECIDED", never "equivalent". It sits too deep for a 20-frame BMC to reach.
  - The SRAMs sit outside `spex_chip` and `project.v` is unchanged, so the whole chip logic is covered.
- Hand review agrees, change by change [Source]:
  - `field_next`: the offsets follow `Edge.port_names_and_widths` order, and an elaboration `assert` forbids beat crossing.
  - `rx_k`: equal mod 8 for every 4-bit `rx_n`.
  - `ts_hi_m1`: the spec has a synchronous clear only and no async reset; clear gives ~0 = ones; ~(y-1) = ~y+1. The only reader is the log timestamp. The harness preload writes `ts_hi_m1_n` complemented.
  - `match_addr`: the only consumer is flag 7. The CSR readback keeps the 8-bit register (`host_spi.ml:263`). The model compares `land 0x7F`.
  - `m4` = {00, div[15:1], 00}.
  - The `pkt_cfg` and `a0` slices are identical.
  - `sw_byte`: mod-16 arithmetic.
- `gen.ml` rewrite: in all four generated files, 0 non-blocking assignments remain inside `always @*` blocks, 0 blocking assignments appear in clocked blocks, and no block is left open [Measured]. The rewrite matches fragile exact strings, but its output is correct today.
- Chip vectors (191,517 cycles) are byte-identical to h20's [Measured], but they are weak evidence on their own (finding #10).

**Regression on a clean export of e313e65** (`SKIP="vacuity mutation"`) [Measured]:
- PASS: build, dune test (756 s), generate, vectors, engine replay, chip replay, reset_sync, prove (**24/24 core groups**: PDR, plus k-induction for P14 at K=12 and P18 at K=8, both base and step PASSED), prove_lanes (L1-L7).
- root_sync FAILED, only because of the checkout location (finding #11). In the real repo it passes.

**CI on e313e65** [Measured]:
- gds 49122583688: gds, precheck, gl_test and viewer all pass. gl_test replayed all 191.5k cycles (1,915,411 ns of simulated time) in zero-delay mode, with the testbench clearing all 256 words of all three SRAMs [Source: `test/tb.v`].
- spex_verify 49122583682: mutation **222/222** killed (32 shards). Vacuity **70/73**; the 3 misses are exactly the 3 allow-listed mutants.
- test 49122583654 passes.

**Formal soundness** [Source + Measured]:
- `BMC=<depth>` mode can never print "Property proved", so it always counts as not proved. vacuity.py uses it only to look for counterexamples. Confirmed.
- Cut probes are limited to the `CUTS` regex: `sw_cnt`, lane outs, `pkt_push`/`pd`/`tx_req`. Each cut only adds behaviour. Any other undriven `f_` name fails the group.
- `setundef -anyseq` frees every host input and the SRAM read data, which is strong. Clear is asserted only in cycle 0, so a mid-run clear is not explored.
- Assumptions: CHECK_ROLE fixes the role and `open_drain`; P14/P15 assume `tx_req` only on a packet TX lane. Both are justified in the comments.
- P5 is weak: a single assertion, `!(tx_full && tx_empty)`.
- Vacuity is checked per group, not per assertion, so a single assert in a multi-assert group (for example P11 A11b, or P14's second assert) may never have been shown to break.

**Allow-list** [Source + Measured]: all three entries are BMC depth or time limits, and each property also has another mutant that does break it: L2 by "NRZI decode inverted", L6 by four other residual mutants, P20 by "bit-reversed load". Justified.

**Mutation** [Measured]:
- Every pattern matches exactly once in its file: engine 116, lane 40, host_spi 18, protocols 32, spec 11, images 2, tchecker 3, total 222. The RTL alone has 174.
- The only engine region with no mutant is lines 1-184 (interface declarations) [Measured].
- Oracles: the lockstep model (independent code, shared `Layout`), expect tests and the held-out standards-based oracles [Source].

**Physical, e313e65 against harden 20** [Measured, metrics.json]:

| | harden 20 | e313e65 |
|---|---|---|
| DRC (routing) | 0 | 0 |
| LVS | match | match |
| Antenna violations | 0 | 0 (19 diode cells, up from 10) |
| Setup WNS slow / typ / fast (ns) | 4.84 / 6.33 / 6.25 | 3.48 / 6.50 / 6.36 |
| Hold WNS fast / typ / slow (ns) | 0.071 / 0.289 / 0.610 | 0.0125 / 0.212 / 0.571 |
| Slew, cap violations | 0 | 0 |
| Max fanout (clock only) | 252 | 251 |
| Lint warnings (PDK models included) | 88 | 0 |
| Power (W) | 0.01288 | 0.01286 |
| Disconnected pins | 6, 0 critical | 6, 0 critical |

**Clock, IO and top-level wrapper** [Source]:
- Clock: `CLOCK_PERIOD` 20.8 ns, which matches `clock_hz` 48,000,000.
- IO: delay 20 %, clock transition 0.15 ns.
- Reset: async assert, 2-flop synchronous deassert, driving the chip's synchronous `clear`.
- Inputs: SPI pins pass through 2-flop synchronisers. Protocol pins pass through 2 flops; `pins_hn` is a falling-edge flop followed by a rising-edge flop.
- SRAM: the BIST pins are tied off (`BIST_EN`=0, all BIST inputs 0), with `A_DLY`=1 and `A_BM` all ones.
- `ena` and `ui_in[7:3]` are deliberately unused.

**Pinout and host software** [Source]:
- info.yaml has 8x4 tiles, matching pin descriptions, and `docs/info.md` in sync with `harden/info.md`.
- `spex_host.py` `FORMAT_VERSION = 2` matches the RTL's `format_version = 2`, and `num_locs` is 64. Branch `limits` has version 3 (X1, 128 locations), so this branch is correctly at 2/64.

## 4. Gaps nobody has checked

1. **SPI at an arbitrary phase on real hardware** (#0). Simulation shows the clk/6 problem; the real TT output-path delay is not known.
2. **A min-RC or max-RC parasitic corner.** Only nominal RC is extracted. The delay replay now passes at three corners (#4), and the hold breakdown is in #2.
3. **gds 49148734019 on `new-arch`.** It has not finished, and how its result relates to the submitted artifact is unverified (B1).
4. **SRAM power-up state.** Every replay zeroes the SRAMs first. I did not check whether firmware or the engine depends on initial SRAM contents, such as coverage counters before a clear.
5. **Mid-run `clear`, and `rst_n` asserted while the SPI is active.** Formal asserts clear only in cycle 0, and gl_test resets only between runs.
6. **The SPI host port under formal**, and `chip.ml` under mutation (#5).
7. **Per-assertion vacuity** inside multi-assert groups.
8. **Common-mode spec errors** shared by the model and the RTL (#10). Only the held-out oracles address this.
9. **VGND IR drop for harden 20**, for comparison (#6).
10. **Simulation SRAM models.** The behavioural models come from `ihp-sg13g2/libs.ref/sg13g2_sram` [Measured: path], while the GDS uses the CMOS5L macros through the TT flow. I did not check that the two views match (pin timing, `A_DLY` behaviour).

## Fixes for the owner to decide (none applied)

0. Document SCK ≤ clk/8 for the host SPI, and use it in `spex_host.py` (#0). Editing `info.yaml` re-runs gds; the other files do not.
1. Correct the timing numbers in `docs/info.md` and `README.md` (#1). This is a docs-only change and starts no harden.
2. Wait for gds 49148734019, confirm the submission's run reference, and rerun the queued spex_verify (B1).
3. Archive this audit's 3-corner replay results in `ng2/` (#4). Optionally add a min-RC STA run (#2).
4. Make the `prove.sh` k-induction verdict require `Status: PASSED` for both base and step, and make `prove_lanes.sh` exit 1 on any non-proof (#3).
5. Remove absolute paths from tracked files (#11), and correct the gds.yaml comment (#12).
