# Area and timing

The chip being submitted (version 4), from the official build, gds run 52670356499 on b405f4d [Measured]:

| | |
|---|---|
| Clock | 25 ns (40 MHz), no timing exception |
| Worst setup slack, slow / typical / fast corner | 3.483 / 7.426 / 7.401 ns |
| Worst hold slack, 0.25 ns of uncertainty included | 0.584 / 0.264 / 0.051 ns |
| Slew, capacitance, antenna, LVS and routing errors | 0 |
| Standard cells | 34,343, 560,900 um2 |
| SRAM macros | 3, 235,850 um2 |
| Utilisation | 65.9 % (57.7 % for the standard cells alone) |
| Routed wire; worst IR drop | 1.658 m; 0.25 mV |

How this layout was found is under "Version 4: layouts". **Everything else in this file is history: earlier chips, studies and failed layouts, as written at the time.**

## Version 1 (chip 5590cc4)

Published 2026-12-22. These are the numbers of `5590cc4`, not of the later chip `6bd1895`. Every number is [Measured] from gds run 49158307680 (5590cc4) on Srujan0006/spex-newarch,
whose metrics are identical to e313e65's run 49122583688 (the archived metrics
files are not published), unless labelled otherwise.

### Area

Tiny Tapeout IHP SG13CMOS5L, 8x4 tiles: die 1,225,260 µm², core 1,208,170 µm².

| Item | Area (µm²) | Count |
|---|---|---|
| SRAM macros (two RM_IHPSG13_1P_256x64, one RM_IHPSG13_1P_256x32) | 235,850 | 3 |
| Standard cells, all | 509,540 | 36,655 |
| of which: combinational | 196,251 | |
| sequential (flip-flops) | 179,201 | 3,658 |
| timing-repair buffers | 117,506 | |
| clock tree (buffers + inverters) | 9,408 | |
| inverters | 7,027 | |
| Fill | 105,333 | |

Utilisation 0.617 (0.524 for the standard cells alone). The location store is 64 locations × 512 bits in
the two 256×64 macros (4 beats of 128 bits each); coverage is the 256×32 macro.

### Timing

Flow clock 20.8 ns (48 MHz); the specs assume 40 MHz (25 ns).

| Corner | Worst setup slack | Worst path | Rated clock |
|---|---|---|---|
| slow (1.08 V, 125 °C) | 3.48 ns | register to register | up to 57.7 MHz |
| typical (1.20 V, 25 °C) | 6.50 ns | protocol pin `uio_in[7]` into its falling-edge register (half cycle) | at least 69.9 MHz (lower bound) |
| fast (1.32 V, −40 °C) | 6.36 ns | same half-cycle input path | at least 69.2 MHz (lower bound) |

Hold slack 0.571 / 0.212 / 0.0125 ns (slow / typical / fast), after 250 ps of clock uncertainty and a 5 %
derate; 36 hold buffers. No setup, hold, slew or capacitance violations at any corner; route DRC 0, LVS
clean, antenna 0; no design-rule waivers. Routed wire length 1.476 m. Flow power estimate 12.9 mW.

The routed netlist with extracted cell and wire delays (OpenSTA SDF from the routed SPEF) replays the 191,517
chip-vector cycles at 48 MHz at all three corners (`synth/sdf_replay.sh`; logs `ng2/sdf_replay/`). Icarus does
not run setup or hold checks on SDF: STA is the sign-off for those.

**Why 57.7 MHz is enough:** every spec's timing is written in cycles of a 40 MHz clock, so the chip needs
40 MHz plus margin; 57.7 MHz at the slow corner is 44 % above it.

**Host SPI:** SCK at most clk / 8 (6 MHz at 48 MHz, 5 MHz at 40 MHz). SCK, MOSI and CS pass a two-flop
synchroniser and an edge detect, so MISO changes about two to three clocks after SCK falls; at clk / 6 a mode-0
host's sampling edge has no margin in the worst phase (pre-submission audit, `ng2/spex_audit_e313e65.md`).

## Version 2, group 1 (branch `v2`, c0c8d5c, trace, lane clock, byte compares, Ethernet align)

gds run 51269936045 (2026-12-23), against the recipe of version 1's last chip (6bd1895, run 50404320855) without its three buffers [Measured, CI]:

| | Version 2, group 1 |
|---|---|
| Setup slack slow / typical / fast | 1.367 / 6.428 / 6.301 ns: 51.5 MHz at the slow corner |
| Hold slack slow / typical / fast | 0.607 / 0.287 / 0.108 ns, after 0.25 ns of uncertainty |
| Slew, capacitance, route DRC, antenna | 0, 0, 0, 0; LVS clean |
| Standard cells | 572,316 um2 (6bd1895: 551,924); utilisation 0.669 (0.652; 0.665 had been projected) |

The worst slow path starts at a protocol pin's second synchroniser flop. The run's gate-level test and Tiny Tapeout precheck (with the foundry's design rules) passed;
its viewer job failed, because it found no page to show, which says nothing about the chip.
Delay replay of the routed netlist (`synth/sdf_replay.sh`, 244,978 cycles, 48 MHz) [Measured, this computer]: slow, typical and fast corner pass;
the control, the slow corner at 100 MHz, fails as it must (32,279 mismatches).

## Version 3, phase 0 (branch `v3`; before layout, nothing below has been laid out)

Whole chip, cells only, typical library, one plain Yosys recipe (`synth -flatten; dfflibmap; abc`). It compares versions; it does not predict a layout.
[Measured, this computer, 2026-12-25]

| Version | Area um2 | Change | Flops |
|---|---|---|---|
| Version 1's last chip, 6bd1895 | 424,331 | | 4,293 |
| Version 2, group 1 (laid out, so this is the budget) | 439,981 | | 4,437 |
| **v3 base: fetch-ahead removed (T0.1)** | **392,443** | -47,538 | 3,909 |

Savings on the v3 base (T0.2, T0.3), prototypes, not in the source:

| Change | Area um2 | Saves | What the user loses |
|---|---|---|---|
| Violation log 8 to 4 entries | 376,448 | 15,995 | a burst of more than 4 violations is counted but not all logged |
| Violation log 8 to 2 entries | 368,751 | 23,692 | the same above 2 |
| Both FIFOs 32 to 16 bytes | 369,402 | 23,042 | bursts and committed frames of 17 to 32 bytes, see below |
| One-cycle byte writes for packets (T0.3) | 389,442 | 3,001 | nothing known |
| The same, and the host writes records by byte, without its 128-bit buffer | 379,319 | 13,124 | nothing known |
| Byte writes, log 2, FIFOs 16 | 332,491 | 59,952 | both losses above |
| Clock gates instead of hold multiplexers on every enabled register of 8 bits or more (192 gates) | 356,380 | 36,064 | nothing in function; clock tree and hold risk |
| **Clock gates and byte writes; FIFOs 32, log 8** | **346,287** | 46,156 | the same risk only |
| Clock gates and byte writes, log 4 | 333,107 | 59,336 | log above 4 |
| Clock gates and byte writes, log 2, FIFOs 16 (154 gates) | 308,161 | 84,282 | both |

- With the final script (`synth/clock_gate/gate.sh`), after the owner chose byte writes, clock gates, log 4, FIFOs 32: **332,197** (200 gates, prototype RTL);
  the v3 base alone 356,264 (204 gates). Core of the chosen option in the recipe below: 288,742 um2, slack 13.25 ns, 116 gates.
- Clock gates in the host port alone (lane settings and the other host registers, 72 gates) save 8,874 of that.
- A clock gate cell (`sg13cmos5l_lgcp_1`) holds a latch, so it needs the owner's yes. Its hold slack is not measured: these numbers have no clock tree. Each gate adds a small
  clock branch of its own that the layout must balance. The flow has never been run with them, and nothing was simulated with them.
- The execution digest and the tripwires stay.

Core only, layout-based recipe (LibreLane's AREA 0 script, buffering and timing repair; slow corner, 20.8 ns, no wires):

| Core | Area um2 | Slack ns |
|---|---|---|
| Version 2, group 1 | 378,555 | 13.40 |
| v3 base | 331,451 | 13.60 |
| v3 base, byte writes for packets | 326,697 | 13.13 |
| v3 base, byte writes for packets and records | 325,674 | 13.63 |

**What needs more than 16 FIFO bytes or 2 log entries.** The peak fill of each FIFO and of the log, per spec, while every protocol test ran once (lockstep and speed table
left out) [Measured 2026-12-25]. A test may push more at once than its spec needs, so this is an upper bound for a patient host.

| Fill | Specs |
|---|---|
| TX above 16 | `spacewire_tx`, `usb_pd_tx` 32; `rmii10_tx` 25; `j1850_vpw_tx` 23; `sd_host` 20; `knx_tx`, `midi_tx` 18 |
| RX above 16 | `i2c_target` 32; `sdi12_monitor_v2` 31; `sd_host` 22; `swd_monitor` 18; `quad_monitor` 17 |
| Log above 2 | `uart_rx` 8, `quad_monitor` 7, `onewire_ctrl` 3 |

Test-only specs that fill a FIFO or the log on purpose are left out. With 16 bytes each of these needs a host that refills or empties the FIFO while the frame runs.
With frame commit (`rx_commit`) a frame longer than the RX FIFO can never be committed; no spec in the library that uses it held more than 16 bytes in its tests.

## How it got here

| Harden | Commit | Slow corner | What changed |
|---|---|---|---|
| 8 (2026-11-14) | | 56.0 MHz | first full new_arch chip at 8x4 |
| 9 / 10 | b4f24fa / 3e11707 | 56.7 / 56.9 MHz | Manchester RX phase tracker shrunk 262 → 74 flops per lane; parity flag |
| 11, 12 | 8b308b3, 80cd9c9 | failed hold (fast) | batch R1-R3; post-route clock-net detours of 0.3-0.5 ns |
| 13 | 93af691 | 55.5 MHz | clock routing kept on Metal3 and up: hold +0.073 ns |
| 14 | c2705be | 61.3 MHz | lane RX byte push staged one cycle; 3 SRAM output caps over |
| 18 | ebb7d2b | ≥ 60.0 MHz | batch 2 (R5-R8); GRT adjustment 0.18; caps cleared |
| 20 | 43b9cab | 62.7 MHz | batch 3 (kept changes, reset synchroniser); one buffer on `u_cov/A_DOUT[7]` |
| X1 / F1 / G2 trials | branches `limits`, `no-x1`, `no-f1` | did not close | 127 locations, fetch-ahead, RX map: congestion, hold buffers, routing |
| **e313e65 / 5590cc4** | | **57.7 MHz** | harden 20 + lint-clean RTL (sequentially equivalent); docs |

The log per harden and the decisions S54-S65 are local and not published.

The audit measured a 30 mV VGND drop [Measured by the auditor: `ng2/spex_audit_e313e65.md`]; the flow's own
IR report gives 0.6 mV worst. Neither is near a timing-relevant level.

### Trial layouts B and C (2026-12-25, local, not for submission)

B = one context, C = two contexts (the prototype on `v3-dual-throwaway`, 51432df). Both have clock gates and a log of 4; C also has the 16 byte-mask buffers. [Measured, LibreLane
3.1.0.dev3 at 48 MHz, timing repeated at 25 ns on the finished wires; hold figures already include the 0.25 ns target]

| | Group 1 | B | C |
|---|---|---|---|
| Setup at 25 ns, slow / typical / fast (ns) | - | 5.499 / 7.638 / 7.522 | 3.392 / 7.722 / 7.577 |
| Setup at 20.8 ns, slow (ns) | 1.367 | 1.299 | -0.808 (12 paths) |
| Hold, slow / typical / fast (ns) | 0.607 / 0.287 / 0.108 | 0.612 / 0.290 / 0.108 | 0.570 / 0.263 / 0.085 |
| Slew / capacitance violations | 0 / 0 | 4 / 0 | 0 / 0 |
| Routing DRC, LVS, antenna, foundry deck | 0 | 0 | 0 |
| Skew, slow, setup / hold (ns) | 0.565 / 0.583 | 1.036 / 0.727 | 1.138 / 0.767 |
| Hold cells: number / um2 | 5,567 / 90,907 | 2,763 / 45,119 | 4,142 / 67,637 |
| Clock tree without gates (um2) | 11,850 | 25,198 | 24,805 |
| Clock gates: number / um2 | none | 216 / 5,879 | 194 / 5,280 |
| Utilisation | 66.9 % | 54.1 % | 63.04 % |

C's slowest path starts at the mode bit `dual`, which cannot change during a run; it is the only start of a path below 0 at 20.8 ns. Without it the worst slack is +1.98 ns, and the worst
path from the turn flip-flop has +16.36 ns [measured on C's routed netlist and wires, slow corner]. (Correction 2026-12-26: this text first blamed the turn flip-flop, BUGS 46.) C with a log of 8 instead of 4: 427,611 against 415,045 um2 after
synthesis, +12,567 (+3.0 %), about one point of utilisation or a little more [estimated]. Not built.

### Version 3, phase 1: the data table (2026-12-25, no layout)

Same recipe as for layout C: clock gates by `gate.sh`, Yosys and ABC with the PDK's typical library for the area, the slow library and OpenROAD without wires for the slack at 20.8 ns.
Both columns were made in the same session. [Measured, synthesis]

| | Before (3a52968) | With the table | Change |
|---|---|---|---|
| Gated chip, cell area without the memories (um2) | 333,035 | 339,783 | **+6,748 (+2.0 %)** |
| Clock gates | 216 | 221 | +5 |
| Core, flip-flops | 2,766 | 2,814 | +48 |
| Core, slack at 20.8 ns, slow corner, no wires (ns) | 13.408 | 13.143 | **-0.265** |

The 332,658 um2 given earlier for the gated chip is from before the 16 buffers on the byte-mask nets (377 um2). The chip with two contexts and a log of 4 was 415,045 um2; with one table
unit per context it would be about 422,000 to 429,000 [estimated], below the 439,981 of version 2. The slack says nothing about a layout: C's own critical path is elsewhere.

### Version 3, phase 2: two contexts (2026-12-26, no layout)

Same recipe as for phase 1. [Measured, synthesis]

| | Phase 1 (2588099) | Two contexts | Change |
|---|---|---|---|
| Gated chip, cell area without the memories (um2) | 339,783 | 431,076 | **+91,293 (+26.9 %)** |
| Clock gates | 221 | 200 | -21 |
| Core, flip-flops | 2,814 | 3,906 | +1,092 |
| Core, slack at 20.8 ns, slow corner, no wires (ns) | 13.143 | 13.471 | +0.328 |

431,076 um2 is a little above the 422,000 to 429,000 estimated before the build, and **8,905 um2 (2.0 %) below the 439,981 of version 2**, which was routed at 66.9 % utilisation. For a layout this gives about 65 %
utilisation [estimated from layouts B and C]. The slack has no wires: layout C, the prototype, had -0.81 ns at 20.8 ns and +3.39 ns at 25 ns, the clock this version is signed off at (owner, D6). This RTL has two layouts, below: D failed, E passes.
The clock-gated netlist is proved equal to its source (`synth/clock_gate/check.sh`, 29,653 signals compared).

**After the owner's review (2026-12-26):** without the way for a context in Check to see the other's TX FIFO (10 flip-flops) the gated chip is **429,772 um2** (-1,303), 26.5 % above phase 1 and **10,209 um2 (2.3 %)
below** the 439,981; 200 clock gates, slack 13.573 ns at 20.8 ns in the slow corner, no wires (+0.102). Netlist proved equal to its source again (29,593 signals). This is the source of layout D.

**Layout D (2026-12-26, local, not a submission): FAILED.** Same flow and settings as layout C; source `out/spex_chip.v` of fbf803d, routed at 20.8 ns, then timed again at 25 ns with every path counted. [Measured on the
finished wires]

| | Layout C (prototype) | Layout D | Pass rule |
|---|---|---|---|
| Setup at 25 ns, slow corner (ns) | +3.392 | +2.452 | at least 0: passes |
| Setup at 20.8 ns, slow corner (ns) | -0.808 | -1.748 | for information |
| Hold, slow / typical / fast corner (ns) | +0.570 / +0.263 / +0.085 | +0.492 / +0.044 / **-0.235 (67 paths)** | at least 0: **fails** |
| Slew / capacitance violations | 0 / 0 | 0 / **1** (memory output `u_rec0/A_DOUT[4]`, 0.111 pF, limit 0.064) | 0: **fails** |
| Routing errors left | 0 | **10**, all at one place (802, 497 um): two shorts, counted several times | 0: **fails** |
| LVS errors | 0 | **3**, the same two shorts | 0: **fails** |
| Antenna violations | 0 | 0 | 0: passes |
| Foundry deck (KLayout) | 0 | **1** (`M2.b`, Metal2 spacing) | 0: **fails** |
| Utilisation | 63.0 % | 66.0 % | |
| Standard cells (um2) | 525,799 | 561,061 | |
| Wire length (um) | 1,460,852 | 1,653,848 (+13 %) | |

**All hold figures here already include the 0.25 ns target** (`set_clock_uncertainty 0.25`, both in place-and-route and in the sign-off) and the 5 % timing derate. Without the target D's worst hold slack is **+0.015 ns** (-0.235 + 0.250; the
path from `_30937_` to `_31237_`), and none of the 67 paths is negative; C's would be +0.335 ns. So D as drawn would hold in the fast corner by the tool's figures, with almost nothing left for clock jitter and for what the model misses. It still fails: the target is part of the rule.

Hold does not depend on the clock period, so a slower clock does not help. Its cause: two nets of the clock tree for the ungated flip-flops were routed with large detours, 2,055 um instead of 840 and 2,509 um instead of 845,
although their buffers stand almost where they do in C. In the fast corner this tree reaches its flip-flops at 0.91 ns on average (C: 0.61), the gated ones at 0.54 ns (C: 0.60). All these are faults of the layout; nothing
in them points to a fault in the logic. Not repaired by hand; layout E replaces it.

**Layout E (2026-12-26, local, not a submission): PASSES.** Same RTL as D (tag `v3-rtl-freeze`, ca61d84), same pass rule, no timing exception. Only the layout input and settings changed: [Measured on the finished wires]

| Change against D | Why |
|---|---|
| One `buf_4` beside each of the 160 memory outputs (netlist, proved equal to the RTL; +1 cell delay on each path from a memory) | D's capacitance violation was a memory output driving a long wire itself |
| Left edge of the blocked strip at the right side: x 1450 -> 1539.92 um | more room, less density at D's failing spot (routing use of that bin 98 % -> 44 % in the study) |
| `CTS_APPLY_NDR` = `none`: clock wires at normal width and spacing | the wider rule made clock nets hard to place, so they took detours |
| `GRT_ADJUSTMENT` 0.15 -> 0.10: global routing holds back less of each layer | fewer detours; the risk was more work for detailed routing |

| | Layout D | Layout E | Pass rule |
|---|---|---|---|
| Setup at 25 ns, slow / typical / fast corner (ns) | +2.452 slow | **+3.656** / +7.701 / +7.574 | at least 0: passes |
| Setup at 20.8 ns, slow corner (ns) | -1.748 | -0.544 (6 paths) | for information: E is a 40 MHz layout, not a 48 MHz one |
| Hold, slow / typical / fast corner (ns), 0.25 ns target included | +0.492 / +0.044 / -0.235 | +0.543 / +0.231 / **+0.060** | at least 0: passes |
| The same without the target, fast corner (ns) | +0.015 | +0.310 | for information |
| Slew / capacitance violations | 0 / 1 | 0 / 0 | 0: passes |
| Routing errors, LVS errors, antenna violations | 10, 3, 0 | 0, 0, 0 | 0: passes |
| Foundry deck (KLayout) | 1 | 0 | 0: passes |
| Utilisation; standard cells (um2) | 66.0 %; 561,061 | 65.3 %; 553,093 | |
| Wire length (um); detailed routing | 1,653,848; 155 minutes | 1,626,144; 81 minutes | |

The finished power grid is connected ("All shapes on net VPWR / VGND are connected"), worst IR drop 0.23 mV; the flow's 792,828 power-grid violations are counted before the stripes are extended over the memories, as on the
version 1's last chip (N28). Weak points: the hold margin in the fast corner is 0.060 ns over the target, less than layout C's 0.085, and none of this has run through the official workflow or Tiny Tapeout's precheck.

**Every attempt for this RTL.** "Study" is placement, clock tree and global routing only (about 13 minutes): estimates, no pass or fail by the rule. [Measured for D and E, estimated for the studies]

| Attempt | Settings | Result |
|---|---|---|
| D | as layout C | **failed**: hold -0.235 ns, 1 capacitance violation, 2 shorts, 1 foundry rule |
| Study b0 | D + 160 buffers | failed: global routing left congestion |
| Study b1 | b0 + fence 1539.92 | routes; longest clock net 1,267 um (D 2,923), all clock nets 18,935 um (D 18,541) |
| Study b2 | b1 + `CTS_APPLY_NDR` `none` | routes; longest 1,231 um, all 18,469 um |
| Study b3 | b1 + `CTS_APPLY_NDR` `root_only` | same result as b1 |
| Study b4 | b2 + `GRT_ADJUSTMENT` 0.10 | routes; longest 1,087 um, all 11,218 um; chosen for E |
| Study b5 | b2 with fence 1584.88 | failed: global routing left congestion |
| E | study b4, full run | **passed**; no further attempt made |

### Version 4: layouts (2026-12-28 on; the official build of layout G passed on 2026-12-29, run 52492290573, with the same metrics)

RTL `v4-rtl-freeze` (e5c5d70). Pass rule as for version 3. At most three full layouts (owner, 2026-12-28).

**Layout F (2026-12-28/29): FAILED.** Layout input 8dfa840 on `v4-build`. With layout E's settings global routing ended 17 wires over capacity, so F differed from E in: `PL_TARGET_DENSITY_PCT` 55 -> 60, `PL_MAX_PHI_COEFFICIENT`
default -> 1.02, `PL_WIRE_LENGTH_COEF` default (0.25) -> 0.4, `GRT_ADJUSTMENT` 0.10 -> 0.05, `PL_`/`GRT_RESIZER_SETUP_SLACK_MARGIN` 3.0 -> 1.0. They were chosen from 25 placement studies and 14 studies up to global routing. [Measured on the finished wires]

| | Layout E (version 3) | Layout F (version 4) | Pass rule |
|---|---|---|---|
| Routing errors | 0 | **199** (166 on Metal2, 30 on Metal3, 3 on Metal4) | 0: **fails** |
| LVS | clean | **netlists do not match** | clean: **fails** |
| Setup at 25 ns, slow / typical / fast corner (ns) | +3.656 / +7.701 / +7.574 | +0.165 / +7.494 / +7.455 | at least 0: passes |
| Hold, slow / typical / fast corner (ns), 0.25 ns target included | +0.543 / +0.231 / +0.060 | +0.506 / +0.179 / +0.005 | at least 0: passes |
| Slew / capacitance violations; antenna violations | 0 / 0; 0 | 0 / 0; 0 | 0: passes |
| Foundry deck (KLayout) | 0 | not run | 0 |
| Utilisation; standard cells (um2) | 65.3 %; 553,093 | 66.0 %; 561,998 | |
| Wire length (um); detailed routing | 1,626,144; 81 minutes | 1,674,585; 197 minutes | |

Cause of the routing errors: all 199 lie in one patch, x 500 to 650, y 250 to 450 um. It holds 5,042 cell pins, 25 % more than in layout E (4,025), and has the chip's highest Metal3 load. Global routing reported no overflow, so the studies did not show it.
Cause of the small slack: the flow's estimate of wire capacitance, which every repair step uses, is 47 % (F) and 49 % (E) of what is extracted from the finished wires. The repairs also look at the typical corner only. (BUGS 92, 93.)

**Measures before a layout (2026-12-29).** They must reject F and accept E; they do. All are taken from the placement after the last repair, before detailed routing.

| Measure | Limit | E | F |
|---|---|---|---|
| Most signal pins of cells in any 50 x 50 um window (steps of 5 um) | 545, 5 % above E | 519 | 550 |
| Setup at 25 ns, slow corner, on global-routing wires with the fitted capacitance (ns) [estimated] | at least 2 | +2.27 (routed: +3.66) | +0.14 (routed: +0.17) |
| Wires over capacity after rough routing with 18 % of the tracks held back; rounds | 0, as E | 0; 14 | 123; 90 |

The pin measure alone is weak: it rejects F by 5 pins, and F's worst window is not where F failed. The other two reject it clearly.

The fitted wire capacitance: least squares of layout E's extracted nets (22,405) on their global-routing lengths per layer. Metal2 0.171, Metal3 0.208, Metal4 0.150 fF/um; the flow's defaults are 0.093, 0.092, 0.092.
Estimated over extracted, sum over all nets: default 0.49 (E) and 0.47 (F); fitted 1.00 (E) and 0.97 (F, not used in the fit). Single nets above 200 um scatter from 0.82 to 1.20 (10 to 90 %).

**Studies for layout G**, from layout E's exact settings. "Strips": six cell-free strips of 5.76 um through F's failed patch. "Finer": `PL_MAX_PHI_COEFFICIENT` 1.02, `PL_WIRE_LENGTH_COEF` 0.4. "C": the fitted capacitance.
"3 corners": repairs at three corners and 25 ns. "Over": wires over capacity with 18 % held back. [Estimated]

| Study | Change against E | Pins | Slow setup (ns) | Over | Result |
|---|---|---|---|---|---|
| a1 | strips | - | - | - | global routing fails after the repairs |
| b1 | C | - | - | - | global routing fails |
| c1 | C, strips | - | - | - | global routing fails after the repairs |
| r60, s60, q55 (F's settings, with and without strips) | | 533, 554, 527 | -0.36, -1.38, -0.95 | - | too slow |
| a2 | strips, finer | 528 | +1.74 | - | too slow |
| b2 | a2 + C, repair margins 20 % | 535 | +6.90 | 19 | routing |
| c2 | b2 + 3 corners | 530 | +2.51 | 13 | routing |
| d3 | b2, partial blockage of 80 % density over the patch instead of strips | 784 | - | thousands | the detailed placer empties the patch and crowds its edge |
| e3 | b2, two sites of extra space per cell instead of strips | 502 | +6.97 | 12 | routing; fast hold -0.03 |
| f4, g4, h4, i4, k5 | b2 or c2 with density 63; fence 1494.96; finer still (1.01); one strip less; nine strips | k5: 543 | - | - | all route worse than c2 |
| m5 | c2, repair margins 5 % | 537 | +2.82 | 16 (one crossing) | routing |
| o6, p6 | m5 with extra space for strips; `PL_WIRE_LENGTH_COEF` 0.5 | 501, 538 | - | 8, 101 | routing |
| n6 | m5 + synthesis `AREA 2` | 547 | +2.82 | 2 | pins and routing |
| **q7** | n6 + extra space | **508** | **+3.11** | **0** (13 rounds) | meets all |
| r7 | n6, strips moved 10 um | 522 | +2.91 | 0 (22 rounds) | meets the limits, more rounds than E |
| s7 | n6, repair margins 20 %, schedule 1.025 | 517 | +3.05 | 0 (14 rounds) | meets all |
| G, first form | q7 with repair margins 20 % and the 13 synchroniser flops at x 850 to 900 | 543 | +3.16 | 0 (43 rounds) | meets the limits, but far more rounds than E: not used |
| G, second form | s7 with the flops at x 850 to 900 | 523 | +3.03 | 0 (49 rounds) | the same |
| **G, as run** | s7 with the flops at x 260 to 308, beside their loads | **519** | **+3.03** | **0** (17 rounds; with the 10 % that G uses: 5, E 6) | meets all |

The studies from n6 to s7 left the synchroniser flops where the placer put them. Pinning them at x 850, as for the version 2 chip whose loads were at x 1130 to 1220, cost most of the routing headroom: in version 4 their loads are at x 231 to 359.

Extra space only around cells with many pins is not possible in this flow: the global placer takes one value for all cells. So e3, o6 and q7 widen every cell. Synthesis: `AREA 1` 1.1 %, `AREA 2` 1.3 % fewer pins; `AREA 3` 27 % more.

**Layout G (2026-12-29, attempt 2 of 3, local, not a submission): PASSES.** Layout input 387bcb3 on `v4-build`, RTL `v4-rtl-freeze`, no timing exception. No third attempt is needed. [Measured on the finished wires]

| | Layout E (version 3) | Layout F (version 4) | Layout G (version 4) | Pass rule |
|---|---|---|---|---|
| Routing errors | 0 | 199 | **0** | 0: passes |
| LVS errors; antenna violations | 0; 0 | do not match; 0 | **0; 0** | 0: passes |
| Foundry deck (KLayout) | 0 | not run | **0** | 0: passes |
| Setup at 25 ns, slow / typical / fast corner (ns) | +3.656 / +7.701 / +7.574 | +0.165 / +7.494 / +7.455 | **+3.483 / +7.426 / +7.401** | at least 0: passes |
| Hold, slow / typical / fast corner (ns), 0.25 ns target included | +0.543 / +0.231 / +0.060 | +0.506 / +0.179 / +0.005 | **+0.584 / +0.264 / +0.051** | at least 0: passes |
| Slew / capacitance violations | 0 / 0 | 0 / 0 | **0 / 0** | 0: passes |
| Utilisation; standard cells (um2) | 65.3 %; 553,093 | 66.0 %; 561,998 | 65.9 %; 560,900 | |
| Wire length (um); detailed routing | 1,626,144; 81 minutes | 1,674,585; 197 minutes | 1,658,096; 82 minutes | |
| Clock gates; hold buffers; antenna diodes | 200; 43; 9 | 174; -; - | 174; 20; 6 | |
| Worst IR drop (mV) | 0.23 | - | 0.25 | |

The estimates before routing against the result, setup in the slow corner: G +3.03, measured +3.48; fast hold +0.096, measured +0.051. The slow corner's limit is 46.5 MHz [estimated, 25 - 3.483 ns] against E's 46.8.
The finished power grid is connected. The flow also counts 829,840 power-grid violations, before the stripes are extended over the memories, and 242 illegal overlaps in Magic; layout E has 792,828 and 228. Neither is in the pass rule; LVS and the foundry deck are clean.
[Proved] `check.sh` and `final.sh`: the finished netlist equals the frozen RTL, 19,734 signals, 6 of 6 planted bugs caught (BUGS 94).
[Simulated] The netlist with its own delays at 25 ns, slow, typical and fast corner, and once without delays: 0 differences in 194,231 chip cycles, 136,589 group 1 cycles and 313,459 cycles of two contexts (table, `cov_wait`, two specs at a time, compute records, `alt` pins, `uo` outputs, a wire). The control at 100 MHz fails, 60,104 cycles differ. No setup or hold check in the replay; that is the sign-off's.
Weak points: the hold margin in the fast corner is 0.051 ns over the target, 0.009 less than E's; one extraction corner (nom); not built by the official workflow, no Tiny Tapeout precheck.

**Stage 2 design (no F3), same settings as c2, on paper only:** 526 pins in the worst window, +3.36 ns, 0 over with 14 rounds, as easy to route as E. By the pin measure alone it is not clearly easier (c2: 530). [Estimated]

### Building version 3 in the official workflow (prepared 2026-12-26; nothing pushed, no run started)

**Can `gds.yaml` build it from the repository's files alone? Yes, once the gated netlist and the settings below are committed.** Checked on this computer with the official tool (Tiny Tapeout's support tools, the pinned
version) in a separate clone: `--create-user-config` accepts the gated netlist with its 200 gates and 176 buffers, and the settings that `--harden` hands to LibreLane equal those of the local layout E, all 76 of them
(one comment differs). The source files differ only by the line "Generated by" on top. LibreLane version and PDK commit are the same as here. Not checked: a run on GitHub itself.

The gates and buffers are cells of the PDK named in the Verilog, so Yosys keeps them; no script has to run in the workflow. These steps are done locally today and are not in the workflow:

| Local step | How it gets into the build |
|---|---|
| Clock gates, 16 byte-mask buffers, 160 memory output buffers (`gate.sh`) | commit the result as `harden/src/spex_chip.v`; `sync_root.py`, `judge.sh` and `regress.sh` now demand that this file equals `out/spex_chip.v` and must compare it with the output of `gate.sh` instead |
| Proof that the gated netlist equals the RTL (`check.sh`) | a step in `config_check` or `spex_verify` (Yosys, z3, under 2 minutes) |
| Names of the 8 pin flip-flops (`pin_cells.py`, after a first global placement) | `PIN_SYNC` in `gen_config.py`: `_31546_` to `_31553_` for this netlist. Any change of the netlist renames them. Old names can still exist on other cells, and then nothing stops the run |
| Places of the 160 buffers (`harden/sram_buf.py`) | into `MANUAL_GLOBAL_PLACEMENTS` by `gen_config.py`, as numbers, since `config_check` has no PDK |
| Layout settings: fence, clock wires, routing reserve | `gen_config.py` |
| Timing at 25 ns | the workflow routes at 20.8 ns and only warns about setup at the slow corner. Add a step after the build that repeats the timing step at 25 ns and fails on any violation |
| Foundry deck | already in the `precheck` job |
| Proof that the final netlist equals the gated one (`final.sh`) | a job after `gds` on the uploaded netlists; the synthesis netlist (step 06) has to be added to the upload |
| Replay of the two-context vectors, and with delays | `gl_test` replays only `test/vectors_chip.txt`, without delays. Run both locally on the uploaded netlist and wires, or add a job (Icarus, OpenSTA) |
| `test.yaml` (RTL, no PDK) | it would stop at the three PDK cells: `test/Makefile` needs a file with small models of `sg13cmos5l_lgcp_1`, `buf_4` and `buf_8`. Tried: both vector sets pass with such a file |

**Run time against the 360 minutes of the `gds` job.** [Measured] earlier jobs: 81, 83, 90, 127 and 134 minutes; version 2's detailed routing took 91 of its minutes. Detailed routing here: C 67 minutes, B 73, D 155.
[Estimated] a version 3 layout that routes well needs about 110 to 150 minutes, one as bad as D about 200. `precheck` (91 to 142 minutes) is a job of its own with its own limit.
