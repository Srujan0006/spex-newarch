# Formal results (submitted chip 5590cc4)

Published 2026-12-22. These runs cover the submitted RTL `5590cc4`, not the frozen chip `6bd1895`. [Measured] 2026-12-14 on branch `new-arch` 71f839d+ (RTL = 5590cc4 = e313e65): `formal/prove.sh`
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
| P14 | packet mode: an accepted lane byte is written to its address inside the region configured when it was accepted (read-modify-write keeps the other bytes) | k-induction, k = 12 | proved | (in total) |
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
