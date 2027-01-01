# Formal results (version 4, the chip being submitted; what stage 3 added: other inputs, outputs and wires)

Totals on the frozen RTL (commit 406053f), from `results/totals.json`; `scripts/totals.py --check` compares each marked number:

- 160 groups [=proofs.proved] of 160 [=proofs.all] proved, P34j2 and P41_21_3 among them, which stage 1 had left undecided (P41_21_3: 8,672 s by reachability). At least one planted bug breaks each group or another case of the same
  property: 160 [=proofs.proved and broken by a planted bug].
- 302 planted bugs [=vacuity.caught] of 302 [=vacuity.all] aimed at a property break it.
- 780 planted bugs [=bugs.caught] of 792 [=bugs.all] fail the test named for them in `mutation/expected.json`, the other 12 [=bugs.caught by a property only] only their property.
- 119 [=host.caught] of 119 [=host.all] planted bugs of the host library fail their named test.

New in this stage, each with planted bugs that break it (`vacuity.py`):

| Group | What it says (ENGINE.md, F3) | Proved by |
|---|---|---|
| P57 | `uo[4 + k]` changes only in the turns of the context that its code names, while the settings stand still and the engine is the pin's source; with one context a code that names B shows 1; an output that is off shows nothing | PDR |
| P58 | a wire changes only in its owner's turn; after a clock in which both contexts were Idle all three are 0 | PDR |
| S9 | the registers 0x43 to 0x47 change only by a write to their own address while no context runs, and are 0 after reset (S8 extended: the core is told of each try) | PDR |
| `off_equiv.sh`, `SELF=5` (EQ5) | with the new settings 0 the core gives the same 65 outputs in every cycle as stage 2's core, whatever `ui` does. Control: `out_sel` free, then `own_err` or a pin differs in frame 6 | signal correspondence over 10 steps |
| `off_equiv.sh`, `SELF=6` (EQ6) | the same stream on `ui[3..7]` with `alt` = 1 as on `uio[0..4]` with `alt` = 0, for any choice of these pins and any levels on the inputs not in use: every output is the same, the lanes' and the log's with them. Trace mode is off, it records `uio`; the falling-edge samples are the same in both | signal correspondence |

In every other group the new settings and `ui` are free inputs, so the old properties hold for any use of them; P30 (trace) now reads `uio`, not the logical pins.

# Formal results (version 4, stage 2: compute records and FIFOs of 16 bytes)

[Measured] 2026-12-27, on `out/spex_core.v` of the stage 2 sources. The lane and the host port are stage 1's.

| Group | What it says (ENGINE.md, F2) | Proved by |
|---|---|---|
| P54 | a compute record with n operations takes n + 3 of its context's turns, whichever way it branches, with one context and with two; the branch is the condition on the last operation's flags | PDR, 20 s |
| P55 | in a turn of a compute record the other context's registers (every register that exists once per context, by the generator's names) keep their values; no pin, FIFO, lane, CRC or log is touched, and the table only by its owner. What a turn leaves in r0 to r3, the flags and `tx_sr` is what the same context finds in its next turn (BUGS 70) | PDR, 29 s |
| P56 | no pin change is lost between the last turn in which a location judges and the next one, whatever lies between: it is latched, its age is the turns since it was seen (up to 15), a second one makes it a double change | PDR, 76 s |
| P37, P38 | extended: an operation moves the pointer like `addr` and asks for the byte once, after the record; a source read too early is 0xFF with `tbl_late` (BUGS 69) | PDR |
| P17_0 to P17_7 | as P17, one pin each: with ages of 4 bits all eight at once are undecided (900 s) | k-induction, K = 2, about 20 s each |
| P24, P30, P39 | as before, with the operations among the cycles in which nothing is judged | k-induction |
| P7 | extended (A7d): with an ambiguity no edge at all fires, but for the policy `continue`, and in the late cycles not even then (BUGS 74) | PDR, 0.3 s |
| P34, P40, P41 | the store port's limits and the compiler's distances of stage 1 also hold with the operations' reads; a pointer write in a record counts as an operation when its byte is asked for. New lemma, proved with them: after a pointer write no byte is held or on its way until it is asked for. Without it the induction of P40_21_5 fails | as in stage 1 |
| `off_equiv.sh`, `SELF=4` | for every store without a compute record the core gives the same 65 outputs in every cycle as stage 1's core with FIFOs of 16 bytes | signal correspondence over 10 steps (`PRE="scorr -F 10; dc2;"`; with one step the rest is undecided at 3000 s) |
| the other core groups | as before | as before |

**Planted bugs.** [Measured] 2026-12-28: all 204 core bugs of `vacuity.py` break their property on this design, each with every net the property reads still there (BUGS 72, 74 and 75 say which had to be corrected). The 46 lane and 37 host port bugs were not run again:
that Verilog is stage 1's, byte for byte.

# Formal results (version 4, stage 1: the 256-bit record)

[Measured] 2026-12-27, on `out/spex_core.v`, `out/spex_lane.v` and `out/spex_host_spi.v` of the stage 1 sources. The lane RTL is byte for byte version 3's.

| Group | What it says (ENGINE.md, F1) | Proved by |
|---|---|---|
| P1 to P33, P35 to P39, P43 to P49, L4, CHECK_ROLE | as before; P3, P7, P13, P17, P18, P24, P25 and P36 restated for the new record and its late cycles | as before |
| P36 | the engine's read cycles: 2 or 4, the last only if no edge leaves. "An edge leaves" is worked out from the record's bits, not from the RTL's wire (BUGS 64) | PDR, 0.3 s |
| P50 | late cycles (V6 rules 1, 3, 4): an edge that fires while edges 2 and 3 are read leaves no watched change unseen | PDR |
| P51 | what can wait at the store port, one cycle at a time: only what was asked for the cycle before, or waited and was not granted | PDR |
| P34, P40, P41, `_0` to `_3` | the waiting limits of F1.10, on a model of the port that keeps only P51's contract (52 registers) | reachability (BDD) and PDR side by side |
| P40, P41, `_4` and `_5` | no store lost, no load too early at the compiler's distances, on the whole core | PDR, or k-induction |
| P52 | a log entry holds the time of the change, all 32 bits, with one context; with two, bit 31 is the context (F1.8). The time is a free input, so times above 2^31 are covered | PDR, 156 s |
| P53 | what P52 assumes of the timestamp's two registers | PDR, 64 s |
| `off_equiv.sh`, `SELF=1` | with the table and the second context off, none of their other settings changes any of the 65 outputs. Its control, `dual` on, differs in frame 3 | signal correspondence |
| `off_equiv.sh`, `SELF=3` | a host that never gets the store port sees the same 56 outputs in every cycle as one that does: all but `pkt_busy`, `pkt_rdata` and `host_err` with its cause; the other accesses to the store are the same too. Its control, a `stop` that waits for the host's request, differs in frame 4 | signal correspondence, 3 min |
| S1 to S8, L1 to L10 | host port and lanes | as before |

`off_equiv.sh` against version 3's cores cannot be used here: their record is another one. That a spec behaves as on version 3 except for the entry time was tested at stage 1 (commit e298c24, `scripts/padded.py`), not proved, and not since: on the final design the script reports 19 of 491 tests that its list does not accept (BUGS 104).

**Each limit is exact where a proof says so:** the same group one clock tighter must fail, and does for every P34, P40 and P41 limit except the ones listed here.
- Not proved, but searched: P34j2 (a host request with two contexts that both restart; S6 shows it cannot occur on the chip) and P41_21_3 (the host's 39 clocks, two contexts, two lanes): undecided then, proved in stage 3. `formal/port/port_search.sh` visits every state of the port
  and gives the same limits; one clock tighter, P41_21_3 has a counterexample.
- Not shown to be exact: P41_10_1 is 18 for a lane that asks once (27 is for one that asks again), P41_10_3 also holds one clock tighter for the same reason, and P41_20_3 one clock tighter was undecided at 400 s.
- Slow ones, on an otherwise idle machine: P40_21_3 26 min, P41_21_0 20 min, P41_21_1 18 min (all by reachability), P41_21_4 37 min and P41_21_5 61 min (k-induction, K = 48, base by bmc3 to 50 clocks), P40_21_5 11 min (K = 40; the step fails at 34).

**Planted bugs.** 186 core, 46 lane and 37 host port bugs of `vacuity.py`, and the new ones for P13, P52 and P53, each break their property, except "V6 rule 1: a change in a late cycle does not age", which was aimed at the wrong one (BUGS 72; it breaks P18). "AMBIGUOUS: suppression dropped" did not either, since P7 left out half of its rule (BUGS 74; it breaks P7 as completed in stage 2). Two did not at first: the lane 1 byte bug removed a net that P14 cuts (BUGS 63), and P36 trusted the RTL's wire
(BUGS 64). `len_max ignored` ran out of time here (900 s, step 19 of 40, busy machine); its lane RTL and properties are unchanged, and GitHub's run on version 3 broke it on 2026-12-27.

# Formal results of earlier chips (6bd1895)

[Measured] 2026-12-22, all 41 groups proved, unbounded: `formal/prove.sh` (30), `formal/prove_lanes.sh` (6) and
`formal/prove_spi.sh` (5), Yosys and ABC as below, on Verilog generated from the current sources. They differ from 6bd1895 only
in a comment, and `spex_chip.v` is identical. The properties are in `spex_props.sv`, `lane_props.sv` and `spi_props.sv`; the
sections below describe P1 to P23 and the lane groups, P24 to P29 and S1 to S5 came later. The planted-bug check
(116 of 116) is spex_verify run 50582234034.

**Version 3, branch `v3`, base without fetch-ahead.** [Measured] 2026-12-25: all 34 core groups and the 5 host SPI groups are proved. P24 now states the normal
entry only: in the first EVAL cycle the record registers hold the store's record (k-induction, k = 12); three planted bugs in the entry break it.

**Version 3 with one-cycle byte writes and the log of 4.** [Measured] 2026-12-25, on `out/spex_core.v` of that change: 51 core groups and the 6 host SPI groups
are proved; the lane RTL is unchanged. New: P34 (the longest wait at the store port, 15 groups: PDR up to 187 s, two by k-induction, k = 30 and 22), P35 (never a
read and a write, one mask bit), P36 (the engine's read cycles). P14 is restated for the masked write, P15 also says exactly when a byte is accepted and that a
dropped one is counted, S2 covers single record bytes. S6 (new, SPI port): a `start` comes at least 63 cycles after a packet request.
**Searched, not proved:** P34j2, the host's 41 cycles with two contexts that both restart (undecided at 1500 s, PDR and
k-induction; S6 shows it cannot occur on the chip); bmc3 finds nothing longer in 45 cycles. Each limit fails when it is one cycle tighter. 18 planted bugs each break their property.

**Version 3 with the data table.** [Measured] 2026-12-25, on `out/spex_core.v` and `out/spex_host_spi.v` of that change. New groups:

| Group | What it says (rules of ENGINE.md, Data table) | Proved by |
|---|---|---|
| P37 | which edge does what, the pointer, the byte a load takes, no read in Idle (6 to 16) | PDR, 0.2 s |
| P38 | a store is taken, written once at its own address, never in the spec region; or it is counted and sets `tbl_late` (2, 4, 12, 18); priority (20, 21) | PDR, 0.7 s |
| P39 | a load with a byte gives the last byte written to that address, whoever wrote it, unless a lane or the host wrote after the read ahead (16, 17, 19) | k-induction, k = 4 |
| P40, 26 groups | the longest waits, no store lost and no load too early at the compiler's distances (22, 23), 0 to 2 lanes in packet mode | PDR up to PDRMAX; k-induction for six groups with two lanes, k = 24, 34 and 70 |
| S7 | a CSR address without a register changes nothing, the table's registers change only while the engine is stopped (5) | PDR, 29 s |
| `off_equiv.sh` | with the table off, all 52 outputs of the core equal the core before it (3a52968) in every cycle for every input (1, 8); registers start at 0 | signal correspondence |

P40's names: lanes in packet mode, second numbers or not, what is checked. Every limit fails when it is one cycle tighter. The distances 7, 13 and 31 (after a `start`, two lanes) fail for loads one cycle shorter; 25 with two lanes does not, it is there for the host's limit (rule 23). One start may come at any time,
except in the host's groups (S6: no host request waits then). "No store lost" is weak without lanes: there it holds at any distance.
P40_21_3 (the host's 53 cycles): the step passes at K = 70 (yices, 342 s; at 54 it fails from a state that cannot be reached), the base by ABC's bmc3 with the same lemmas, 72 cycles, 187 s. On 2026-12-26 `prove.sh` also proved it in a single run, base and step both by k-induction at K = 70 (yices, 45 min with other work running; use T=14000).
P34 was proved again (15 groups, the same limits) after its input assumption was repaired: until then no receiving lane could ask for the port in it (BUGS 43). P16, P19, P20 and P29 now name the table's edges.

**Version 3 with two contexts.** [Measured] 2026-12-26, on `out/spex_core.v` and `out/spex_lane.v` of that change. The older groups run with `dual` tied to 0. New groups:

| Group | What it says (rules of ENGINE.md, Two contexts) | Proved by |
|---|---|---|
| `off_equiv.sh`, `TWO=1` | with `dual` = 0, `cov_wait` = 0 and no write to CSRs 0x50 to 0x52, all 54 outputs equal those of phase 1 (2588099) in every cycle for every input (1). Its control, `dual` free, differs in frame 2 | signal correspondence, after one lemma on the timestamp |
| P43 | the turns alternate; a pin's registers change only in its owner's turn (2, 6) | PDR, 1 s |
| P44a, b | a context in Check drives no pin (5, 12) | PDR, 1 s |
| P45 | a stop stops both; Idle means both (11, 14). Assumes no stop in the 3 clocks after a start: over the host port they are 64 or more apart | PDR, 1 s |
| P46, P49 | every coverage update is written once at its own address or counted as lost (21, 22) | PDR, 89 s |
| P47 | with `cov_wait` and no context taking edges in two turns in a row, no update is lost (21) | PDR |
| P48 | with `cov_wait` = 0 exactly the updates of before are dropped (21) | PDR |
| P41, 14 groups | no store lost, no load too early, the host's limit, at the compiler's distances 6/7, 10/12, 18/22 (24), 0 to 2 lanes in packet mode; one start at any time | PDR for 00, 10_4, 10_5, 11_4; k-induction for 10_3, 11_3, 11_5 (k = 24 to 30), 20 (k = 48) and 21_4, 21_5 (k = 48); the base of 21 by bmc3, 50 clocks |
| S7, S8 | S7 now takes "running" as either context (11). S8: mode and owners change only by a write to their own address while no context runs, and each try is reported; B's two locations follow their writes (19) | PDR, 34 s and 0.1 s |
| L10 | a lane's flags last 2 clocks or more (19a). Assumes strobes 4 or more clocks apart, no 1-bit CRC, `crc_ok` with a residual set | PDR |

**P41's distances are safe, not the least possible.** They were set for a `start` of one context alone, which this chip does not have (rule 12). A bounded search (60 clocks, bmc3) with one of them
made smaller finds a counterexample at 6 turns after a store with one lane, at 6 after a load with one lane that may ask twice, and after a `start` at 6 without lanes and at 13 with two lanes. It finds none without lanes at 3 after a
load or 4 after a store (a change of location takes 6 anyway), nor with one lane at 9 after a load or 11 after a `start`.
The host's limits (11, 21, 35 clocks) fail one clock tighter without lanes, with one lane that may ask twice and with two; with one lane that may not, 20 clocks also held for 60 clocks.
16 planted bugs in `vacuity.py` each break their property. The older groups were proved again on this core, the lane and the host port.
**After the owner's review** (2026-12-26, the TX FIFO follower taken out of the core): all 103 core groups proved again, `off_equiv.sh` with `TWO=1` too, and the 14 planted bugs in the core and the lane fail again. P40_21_3 by k-induction, K = 70, base and step, 34 min.
**P41_21_3**, the host's limit of 35 clocks with two lanes that may ask twice, is now proved: k-induction, K = 64, base by bmc3 to 66 clocks, 56 min. At 34 clocks there is a counterexample; the step fails at K = 48 and 56. A host read is too late only after 53.

**Version 2 (an earlier chip).** [Measured] 2026-12-22: all 32 core groups and the 5 host SPI groups are proved on
the version with trace mode; the lane RTL is unchanged. New: P30 (each trace entry, its address, the count and the elapsed time;
k-induction, k = 4) and P31 (`trace_cone.sh`: with coverage off, no output but the trace's own is reached by the trace settings in the netlist).
P25 also covers changes lost to a full trace. Some P30 planted bugs fail only the induction step, because the state they need
is thousands of cycles away; `test/test_trace.ml` shows the same bugs on a running chip.

**With V2, the lane clock output** [Measured] 2026-12-22: all 34 core groups, the 7 lane groups and the 5 host SPI groups are proved. New: P32 (a
sample pulse comes D cycles after each strobe that was not dropped, and at no other time; PDR, 0.25 s) and L8 (the clock output). L4 covers the
two clocks and the reserved sources, L5 and L6 also a receiver sampled by strobes. 21 planted V2 bugs each break their property. The
table below is from the V1 run; every group in it was proved again.

**With V3, the byte compares** [Measured] 2026-12-22: all 34 core groups and the 5 host SPI groups are proved; the lane RTL is unchanged since V2. New: P33
(flags 7, 13 and 15 equal their formulas with `match8` on and off, and `prev_rx` is the last pushed byte; PDR, 0.13 s). S1 covers the new registers.
17 planted V3 bugs each break their property; the one that needs a full RX FIFO is found by a bounded search (frame 43), as for P5 and P27.

**With V4, the Ethernet align mode** [Measured] 2026-12-23: all 34 core groups, the 8 lane groups and the 5 host SPI groups are proved. New: L9 (align
mode; k-induction, k = 4). L5 and L6 also cover align mode, with a reference that searches for the pattern itself, L6 the full 32-bit residual, L7 the phase
with `align` free, S3 the new setting bit. 14 planted V4 bugs each break their property. Two L6 bugs need a chosen CRC register value; their counterexamples
come from a narrow configuration (`NARROW=2`), where the unmutated lane has none to depth 30.

| Group | Proved by |
|---|---|
| P1 | PDR, 0.08 s |
| P3 | PDR, 0.09 s |
| P4 | PDR, 0.08 s |
| P5 | PDR, 0.02 s |
| P6 | PDR, 5.51 s |
| P7 | PDR, 0.09 s |
| P8 | PDR, 1.81 s |
| P9 | PDR, 7.51 s |
| P10 | PDR, 0.07 s |
| P11 | PDR, 0.23 s |
| P12 | PDR, 0.05 s |
| P13 | PDR, 0.05 s |
| P14 | k-induction, k = 12 |
| P15 | PDR, 0.11 s |
| P16 | PDR, 1.97 s |
| P17 | PDR, 145.64 s |
| P18 | k-induction, k = 8 |
| P19 | PDR, 0.15 s |
| P20 | PDR, 0.11 s |
| P21 | PDR, 0.24 s |
| P22 | PDR, 0.14 s |
| P23 | PDR, 0.11 s |
| P24 | k-induction, k = 12 |
| P25 | PDR, 0.95 s |
| P26 | PDR, 0.06 s |
| P27 | PDR, 0.19 s |
| P28 | PDR, 0.07 s |
| P29 | PDR, 0.06 s |
| CHECK_ROLE | PDR, 0.72 s |
| L1 | PDR, 11.26 s |
| L2 | k-induction, k = 6 |
| L3 | k-induction, k = 12 |
| L4 | PDR, 0.01 s |
| L5 | k-induction, k = 12 |
| L6 | k-induction, k = 12 |
| L7 | k-induction, k = 4 |
| S1 | PDR, 0.02 s |
| S2 | PDR, 0.01 s |
| S3 | PDR, 0.01 s |
| S4 | PDR, 0.02 s |
| S5 | PDR, 40.46 s |

# Formal results of earlier chips (5590cc4)

Published 2026-12-22. These runs cover version 1's chip `5590cc4`, not its last one, `6bd1895`. [Measured] 2026-12-14 on branch `new-arch` 71f839d+ (RTL = 5590cc4 = e313e65): `formal/prove.sh`
(9 min 48 s) and `formal/prove_lanes.sh` (40 s), Yosys 0.33, yosys-abc, yosys-smtbmc with yices. Logs in the
session scratchpad; rerun with the two commands. Both scripts exit 1 unless every group ends in a proof
(k-induction needs `Status: PASSED` in both base and step since d855373).

Free in every proof: the SRAM contents (so every loadable spec), the pins, and the host inputs. "Unbounded"
means a proof for all time (PDR, or k-induction with the base case and the inductive step both passing).

## Core (`out/spex_core.v`, `formal/spex_props.sv`)

| Group | Property | Engine | Result | Time |
|---|---|---|---|---|
| P1 | the winning edge is the lowest-index edge whose guard is true | ABC PDR | proved, unbounded | 0.05 s |
| P3 | the first pin change and its time are kept (a change seen while fetching is not lost) | PDR | proved | 0.05 s |
| P4 | at most one TIMEOUT per location visit | PDR | proved | 0.05 s |
| P5 | the FIFO flags are consistent | PDR | proved | 0.01 s |
| P6 | the timestamp counts every cycle | PDR | proved | 2.3 s |
| P7 | an ambiguous input history never silently selects a change-triggered edge | PDR | proved | 0.05 s |
| P8 | while running, host record writes never reach the store | PDR | proved | 2.2 s |
| P9 | a recover jump goes to the recover_loc latched at the last start | PDR | proved | 0.6 s |
| P10 | the engine never leaves IDLE while image_valid = 0 | PDR | proved | 0.05 s |
| P11 | image_valid rises only when a complete sweep ends with a CRC match | PDR | proved | 0.2 s |
| P12 | with the CAN-to-UART bridge on, lane RX bytes never reach the RX FIFO | PDR | proved | 0.05 s |
| P13 | packet mode: in a FETCH read cycle the store port does the engine's read | PDR | proved | 0.04 s |
| P14 | packet mode: an accepted lane byte is written to its address inside the region configured when it was accepted (version 3: one-cycle write, the byte mask keeps the other bytes) | k-induction, k = 12 | proved | (in total) |
| P15 | packet mode: accepted minus written bytes equals the write register's valid bit (each byte written once or dropped and counted, in order) | PDR | proved | 0.05 s |
| P16 | data flag 6 is the parity of rx_sr | PDR | proved | 0.01 s |
| P17 | (R1) a latched pin change's tick age is the clock-0 increments since it was seen | PDR | proved | 217 s |
| P18 | (R1b) a clock-0 reset by the winning edge leaves clock 0 at the largest tick age of the edge's latched changes (it counts from the change) | k-induction, k = 8 | proved | (in total) |
| P19 | (R2, R8) rx_n counts the bits shifted since the last push; a partial push stages them aligned | PDR | proved | 0.2 s |
| P20 | (R3) tx_last changes only on an engine load, taking the head byte's frame-end mark (0 from an empty FIFO) | PDR | proved | 0.14 s |
| P21 | (R5) the committed count never exceeds the fill level, the host's empty is "nothing committed", and a violation's rewind leaves nothing uncommitted | PDR | proved | 0.7 s |
| P22 | (R8) in Drive or Stress an action changes only its drive mask and its send group, each group pin taking its tx_sr bit | PDR | proved | 0.2 s |
| P23 | (M1) kept changes: never a watched pin, only from a visible change, and an unwatched change is kept unless the winning edge used it (never dropped) | PDR | proved | 0.15 s |
| L4 | a lane drives only the pins whose source select names it | PDR | proved | 0.02 s |
| CHECK_ROLE (P2) | in the Check role the engine never drives a pin | PDR | proved | 1.1 s |

## Bit lanes (`out/spex_lane.v`, `formal/lane_props.sv`)

| Group | Property | Engine | Result | Time |
|---|---|---|---|---|
| L1 | stuffing: the line never shows more than stuff_len equal bits (CAN and USB modes) | PDR | proved | 21.7 s |
| L2 | TX -> RX loopback returns the bytes (two lanes, one configuration, one clock pin) | k-induction, k = 6 | proved | |
| L3 | the CRC field sent is the CRC of the data bits sent | k-induction, k = 12 | proved | |
| L5 | RX header skip and length field (CAN DLC), NRZ and NRZI, both stuffing modes | k-induction, k = 12 | proved | |
| L6 | RX CRC residual mode: after each pushed byte crc_ok is the residual check | k-induction, k = 12 | proved | |
| L7 | the Manchester receive phase tracker never runs away | k-induction, k = 4 | proved | |
| L8 | (V2, branch `v2`) a sending lane's clock: every half at least div_int >> 1 cycles, one pulse for each bit sent, idle level outside Run, MOSI stable as long on both sides of the sampling edge | k-induction, k = 3 | proved | |
| L9 | (V4, branch `v2`) align mode: while hunting nothing is stored and the counters hold; hunting ends exactly at the pattern, and only a GO starts it again; the half-bit correction happens only while hunting; END stores no partial byte; GO drops the old frame's last byte | k-induction, k = 4 | proved | |

## Non-vacuity

Each group must fail on a planted RTL mutant (`formal/vacuity.py`): **70 / 73** break their property
[Measured: spex_verify run 49122583682 on e313e65]. The three others hit the 900 s limit, and the tests kill
each mutant: L2 "RX MSB-first shift takes the wrong end" and L6 "residual crc_ok sticky" (BMC clean to depth 40
within the limit), P20 "an empty-FIFO load keeps the old mark" (it only differs after the 32-deep FIFO wraps a
marked slot: more than 33 pushes).

## Not covered by formal

The SPI host port (`host_spi.ml`), the chip top (`chip.ml`: the debug mux) and `project.v` (reset synchroniser,
SRAM wiring) have no properties (audit #5). They are covered by simulation: the chip-pin vectors, the host
library tests, `test_spi_host.ml` (including the four debug views since 2026-12-14), the reset-synchroniser
check (`synth/reset_sync`) and the sequential equivalence of e313e65 with harden 20.
