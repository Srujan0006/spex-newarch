# Area and timing (submitted chip 5590cc4)

Published 2026-12-22. These are the numbers of `5590cc4`, not of the frozen chip `6bd1895`. Every number is [Measured] from gds run 49158307680 (5590cc4) on Srujan0006/spex-newarch,
whose metrics are identical to e313e65's run 49122583688 (the archived metrics
files are not published), unless labelled otherwise.

## Area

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

## Timing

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

gds run 51269936045 (2026-12-23), against the frozen chip's 50404320855 recipe without its three buffers [Measured, CI]:

| | Version 2, group 1 |
|---|---|
| Setup slack slow / typical / fast | 1.367 / 6.428 / 6.301 ns: 51.5 MHz at the slow corner |
| Hold slack slow / typical / fast | 0.607 / 0.287 / 0.108 ns, after 0.25 ns of uncertainty |
| Slew, capacitance, route DRC, antenna | 0, 0, 0, 0; LVS clean |
| Standard cells | 572,316 um2 (frozen chip 551,924); utilisation 0.669 (0.652; 0.665 had been projected) |

The worst slow path starts at a protocol pin's second synchroniser flop. The run's gate-level test and Tiny Tapeout precheck (with the foundry's design rules) passed;
its viewer job failed, because it found no page to show, which says nothing about the chip.
Delay replay of the routed netlist (`synth/sdf_replay.sh`, 244,978 cycles, 48 MHz) [Measured, this computer]: slow, typical and fast corner pass;
the control, the slow corner at 100 MHz, fails as it must (32,279 mismatches).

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
