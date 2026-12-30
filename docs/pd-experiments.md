# Layout experiments

One row per experiment branch, so the history stays readable after the branches are deleted from this repository. The branches themselves
are kept in a private archive. MHz is the slow corner (1.08 V, 125 C), `1 / (20.8 ns - worst setup slack)`; all runs use a 20.8 ns clock.
[Measured] from each `gds` run's own reports. Hold is signed off at 0.25 ns clock uncertainty unless the row says otherwise.

These are experiments on version 1. Its last chip is `pd/rtl-batch4-pins`; the chip being submitted is version 4 (`area-timing.md`).

| Branch | Commit | What it changed | Result | Slow MHz | gds run |
|---|---|---|---|---|---|
| `probe/8x4-area` | b00b33e | floorplan probe: a 256x32 SRAM for packets in the right strip | gds, precheck, gl_test passed; only the viewer job failed. The first try (b49b416) failed global routing | 62.6 | 46426670652 |
| `limits` | d926be5 | 127 locations (X1), RX pin groups per edge (G2) and fetch-ahead (F1) together; nine hardens | never completed: congestion, then 3 routing errors that did not clear; cancelled at the 6 h runner limit | - | 49047103233 |
| `no-x1` | 4cf0d72 | `limits` without X1 | failed after CTS: 75 cells not placed | - | 49113543603 |
| `no-f1` | dec875a | `no-x1` without fetch-ahead | failed global routing (overflow 828) | - | 49116694480 |
| `no-g2` | e313e65 | none of the three; lint clean | passed, no violations; fast hold slack 0.013 ns | 57.7 | 49122583688 |
| `new-arch` | c189d32 | the development line up to `e313e65`'s chip, then the FPGA build, the sigrok check and the `chip.ml` tests (on `main` now) | same chip as `no-g2` | 57.7 | 49148734019 |
| `tools` | 71f839d | unused files removed; no chip change | - | - | - |
| `pd/a1-hold-uncertainty` | 449451a | hold uncertainty 0.25 to 0.10 ns | 2 slew violations; far fewer hold buffers (867, was 4764) | 62.9 | 49374780529 |
| `pd/a2-wire-400` | 94b75ab | wire length limit 200 to 400 um | 12 slew, 145 capacitance, 2 antenna violations | 50.4 | 49371500942 |
| `pd/a3-fanout-24` | 8e641d2 | fanout limit 16 to 24 | no change | 57.7 | 49371501179 |
| `pd/a4-setup-margin-1p5` | 4e31c7a | setup repair margin 3.0 to 1.5 ns | no change in the layout numbers (only the viewer job failed) | 57.7 | 49371500870 |
| `pd/a5-cts-cluster` | c08aa55 | clock tree cluster size and diameter | the run failed before final timing | - | 49371501242 |
| `pd/a6-sram-pin-buffers` | 418ee9b | a buffer at every SRAM signal pin | failed: hold -0.243 ns, 6 slew, routing DRC | 53.9 | 49418855296 |
| `pd/b1-async-reset` | 671871a | asynchronous reset | 3 slew violations; smaller cell area | 56.2 | 49377892371 |
| `pd/c1b-a1-b1` | e865453 | a1 and b1 together | 2 slew, 1 antenna violation | 61.4 | 49441414921 |
| `pd/c1c-eco` | f677434 | c1b and 2 ECO buffers | 1 antenna violation | 61.4 | 49481222446 |
| `pd/f0a-fence-1450` | ddf1ad1 | c1b, placement fence moved to x 1450 um | 1 slew violation | 60.0 | 49481130733 |
| `pd/f0b-fence-off` | b1cf451 | c1b, no fence | no slew, capacitance or antenna violations | 56.0 | 49481174740 |
| `pd/f1-fetch-ahead` | fee8e4d | c1b and fetch-ahead (the branch head, 29f97b9, is a later model fix) | failed: hold -0.890 ns, 8 slew, 9 capacitance | 55.2 | 49481275533 |
| `pd/f1-hold05` | d23c266 | fetch-ahead, hold repair margin 0.05 ns | 2 slew, 3 capacitance violations | 57.6 | 49551540466 |
| `pd/f1-fence-1450` | 0c4fc17 | fetch-ahead with f0a's fence | 3 slew violations | 52.0 | 49551606949 |
| `pd/f1-hold05-eco` | 169ab7e | f1-hold05 and 3 ECO buffers | no violations; fast hold slack 0.017 ns | 57.5 | 49617357134 |
| `pd/f1-bytemask` | 1d8bdb1 | f1-hold05, packet writes use the SRAM byte mask | failed: hold -0.034 ns, 101 slew, 1 capacitance | 62.4 | 49623165385 |
| `pd/f1-hold25` | 05580ee | fetch-ahead with hold repaired and signed off at 0.25 ns | 3 slew, 1 antenna violation | 50.1 | 50112218511 |
| `pd/f1-hold25-eco` | af09864 | f1-hold25 and 3 buffers at SRAM pins | no violations | 50.2 | 50216297351 |
| `pd/rtl-batch4` | bf7c891 | RTL batch 4: digest, tripwires, RX map, control options | setup -1.079 ns, 3 capacitance, 1 antenna violation | 45.7 | 50277567098 |
| `pd/rtl-batch4-pins` | 6bd1895 | batch 4 with the pin synchronisers moved and buffers on detoured nets; no RTL change | **frozen**: no violations; fast hold slack 0.104 ns | 51.5 | 50404320855 |
| `pd/heldout3` | fa80a37 | held-out round 3: four protocols sealed before the specs were written; no chip change (merged into `main`) | - | - | - |

The `a`, `b`, `c` and `f0` rows have the chip of `no-g2`, apart from what each row names. `pd/a1` and the rows from `pd/c1b-a1-b1` to
`pd/f1-bytemask` use 0.10 ns of hold uncertainty.
