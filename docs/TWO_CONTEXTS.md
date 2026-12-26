# Two contexts (version 3, phase 2): proposed rules

**Status 2026-12-26: proposal, waits for the owner's approval. No RTL, no layout.** Covers T2.2 to T2.4 of the version 3 plan. When approved, the rules move into
ENGINE.md. Labels: *searched* = exhaustive search over all states of a model of the store port; *simulated* = on the throwaway prototype's RTL; *measured* = synthesis or timing
analysis; *estimated* = arithmetic. Nothing here is proved yet: the proofs come with the RTL.

A **context** is one running spec: A or B. A **slot** is a clock in which a context is evaluated. "Clock" is always the chip's clock, 25 ns at 40 MHz.

## Turns

1. **`dual` is a mode, written only while both contexts are Idle.** With `dual` = 0 the chip is the phase 1 chip, cycle for cycle; A is the only context.
2. **With `dual` = 1 the turns always alternate:** A, B, A, B. A context that is Idle leaves its slots unused; the other does not get them.
   **This differs from the plan** (T2.1: "with one running, it has every cycle"). With the plan's rule a spec's clocks count twice as fast from the moment the other stops, so a UART
   would change its bit time in the middle of a byte, and a halt in B would break A. That contradicts T2.2 ("each spec behaves as on a chip with half the clock"; "a halt in B must
   not stop A"). Fixed turns also shorten every distance and wait below. A spec that needs every clock runs with `dual` = 0.
3. **Each spec behaves as on a chip with half the clock:** 20 MHz, resolution 50 ns. Every window, prescaler and divider of the engine counts slots. The bit lanes, the table unit, the host port
   and the pins' synchroniser keep the full clock. The compiler takes the chip's clock and `dual`, and halves the clock itself.

   *Example 1: a change of location (6 slots, as today).*

   | Clock | 100 | 101 | 102 | 103 | ... | 110 | 111 | 112 |
   |---|---|---|---|---|---|---|---|---|
   | Turn | A | B | A | B | | A | B | A |
   | A | edge fires | - | loads the new location | - | | last loading slot | - | first evaluation |
   | B | - | evaluates | - | evaluates | | - | evaluates | - |

   A is away for 12 clocks (300 ns) instead of 6. B is not disturbed.

## Pins

4. **`own` mask, 8 bits:** pin p belongs to A (0) or B (1). Written only while Idle.
5. A context's action on a pin it does not own changes nothing and sets `own_err` (rule 9). Both contexts read all pins.
6. Values and enables are held in one register per context. A pin shows its owner's register in every clock, so it never moves with the turns.
7. A pin driven by a lane, or by "lane AND engine", must belong to the context that owns the lane. The loader checks this.

   *Example 2.* `own` = 0b00000100. In clock 200 A sets pin 0 low: pin 0 falls after clock 200, as today, and stays low in B's slots. In clock 201 B's action sets pin 0 high:
   pin 0 stays low, `own_err` = 1.

## Shared parts

8. Each part has one owner bit, written only while Idle:

   | Part | If the other context uses it |
   |---|---|
   | TX FIFO | no pop; the load gives 0xFF; its `tx_empty` flag reads 1 |
   | RX FIFO | no push, not counted as a drop |
   | Lane 0, lane 1 (a bit each) | the command is ignored; the lane's flags read 0 |
   | Data table | no operation; a load gives 0xFF |
   | Byte CRC | no update; `crc_good` reads 0 |

   Shared by both without an owner: the violation log, coverage, the trace, the digest, the 64 locations.
9. **The loader refuses** a pair in which a spec uses a part or a pin it does not own. If a host program goes round the library, the hardware ignores the operation as in rule 8 and sets the sticky
   bit `own_err`, with the context and the part of the first case. `err_clear` clears it.
10. **Per context:** start location, recover location, role. **Shared:** every other host setting a spec depends on (`cnt_a`, `cnt_b`, `cnt_updown`, byte compares, `rx_map`, `rx_group`, `rx_inv`,
    `rx_commit`, `crc_mode`, `keep_chg`, `pre_entry`, `par_run`). **The joint compiler refuses a pair that needs two values of the same setting** and names it. The plan did not cover this.
    The four demo pairs need no second value.
11. **Store:** the joint compiler puts B's locations after A's and renames them. More than 64 together is refused with the count.

## Start, stop, halt

12. **One `start` command starts both.** It takes effect in A's next slot, so 0 or 1 clock later than today. B's first slot is the clock after A's.
13. A `start` while they run restarts both (today's rule for one). It drops nothing that waits: a table store that waits is still written.
14. **`stop`** stops both; each finishes the slot it is in.
15. **A halt is per context.** The halted context goes Idle, its flag is set, its pins do what a halt does today, and its table read is cancelled if it owns the table. The other context is not touched.
    With `halt_both` = 1 the other one stops in its next slot, as by a `stop`; only the first has `halted_viol`.

    *Example 3: start and halt.*

    | Clock | 301 (B's slot) | 302 (A) | 303 (B) | ... | 351 (B) | 352 (A) | 353 (B) | 354 (A) |
    |---|---|---|---|---|---|---|---|---|
    | A | the `start` comes | loads its first location | | | | evaluates | | evaluates |
    | B | | | loads its first location | | violation, policy halt | | Idle | |

    A runs on as if B had never been there.
    With `halt_both`, A evaluates in 352 for the last time.

## Log, trace, status

16. **Log times stay in clocks.** The time is the clock of the slot minus the age of the change; ages count slots, so they are doubled. A change that arrives in the other context's slot is seen
    one clock later, so **a time can be up to 1 clock (25 ns) late**. It is never early.
17. A and B never log in the same clock. The log's 4 entries and its drop counter are shared; the location number says which context it was.

    *Example 4.* A watched pin's change comes out of the synchroniser in clock 405, B's slot, while B loads a location. B's first evaluation is clock 411: 3 slots later, age 3.
    Logged time: 411 - 2 x 3 = 405. Without the doubling it would be 408. The same change in clock 404 (A's slot) is first seen by B in 405 and logged as 405.
18. **Trace** records the pins in every clock, not every slot. Trace and coverage still share one memory: one or the other.
19. **Status.** STATUS and CUR_LOC keep their meaning for A, except `irq`, `rx_avail`, `vlog_avail` and `tx_full`, which are the chip's. New CSRs (free addresses in v3):

    | Address | Content |
    |---|---|
    | 0x50 (read/write, Idle) | {`dual`, `halt_both`, 0, 0, 0, 0, role of B 2} |
    | 0x51 (read/write, Idle) | `own`, pin mask |
    | 0x52 (read/write, Idle) | owners {0, 0, CRC, table, lane 1, lane 0, RX, TX} |
    | 0x53 / 0x54 (read/write) | start / recover location of B |
    | 0x55 (read) | B: {running, `halted_viol`, accepting, `in_entry`, 0, 0, 0, 0} |
    | 0x56 (read) | current location of B |
    | 0x57 (read) | {`own_err`, context, 0, 0, 0, part 3} |

    A write while a context runs is refused with `host_err` cause 1, like the table's settings.

## Coverage (T2.3)

20. A and B have different locations, so they never share a counter. But one update needs the memory for two clocks, and the neighbour can fire in the next clock. Today that second update is dropped and counted.

    **Measured on the prototype's RTL [simulated].** Updates and losses of one run; "all phases" = total over 6 or 12 start offsets. The RTL's drop counter and a separate count from
    the recorded fire times agreed in every run.

    | Pair | Alone: A / B lose | Both: updates, lost in the worst run | All phases | With one shared waiting place [computed] |
    |---|---|---|---|---|
    | I2C controller + I2C checker, 100, 384, 555 kHz | 0 / 0 | 280, 0 | 0 | 0 |
    | SPI controller + SPI checker, 1.00, 2.50, 3.33 MHz | 0 / 0 | 275, 0 | 0 of 3,300 at each speed | 0 |
    | **EEPROM from the table + I2C checker, 100 and 400 kHz** | 0 / 0 | 302, **105 (35 %)** | 630 of 1,812 | 0 |
    | I2C controller 384 kHz + UART receiver 115,200 baud | 0 / 0 | 195, 4 (2 %) | 24 of 2,340 | 0 |
    | The same, UART 1 Mbaud | 0 / 0 | 391, 26 (7 %) | 238 of 4,694 | 0 |
    | *Not a demo pair:* SPI flash from the table + SPI checker, 0.50 and 1.00 MHz | **10 of 174** / 0 | 336, 162 (48 %) | 972 and 963 of 2,016 | 0 |

    Why: a loss needs both contexts to fire in neighbouring clocks. When both wait for the same outside edge, they do so every time. When one drives the edge and the other
    sees it come back, they do not. A target that stretches SCL would make both wait for the same edge again (not run). Two pairs failed at half the clock, so they are not demo speeds:
    the UART receiver at 2 Mbaud and the flash at 2.00 MHz (logged violations, not silent).
21. **Proposed fix, the smallest: one waiting place shared by both contexts** (25 bits: address, clock value, age), in front of the update's first step.
    - **Guarantee:** nothing is lost as long as no context fires in two successive slots of its own. A change of location takes 6 slots, so only self loops can do that.
      [searched: all 7,921 such patterns of 18 clocks; without the place 6,643 of them lose something]
    - Up to 3 fires in 3 neighbouring clocks are also kept; a 4th is lost and counted.
    - **Size: 1,954 um2; one place per context, as in the plan, 4,024 um2** [measured, synthesis of the place alone, before clock gating]. The second place gained nothing in any run.
    - *Decision:* should it also work with `dual` = 0? It would end the flash's 10 losses in 174, but the chip with `dual` = 0 would then not equal phase 1 in its coverage results.
      Proposal: no, "off means off".

    *Example 5: both react to one SCL edge.*

    | Clock | 500 (A) | 501 (B) | 502 | 503 | 504 |
    |---|---|---|---|---|---|
    | Fires | A | B | | | |
    | Memory, today | | reads A's counter | writes it | | |
    | | | B's update dropped, counter + 1 | | | |
    | Memory, with the place | | reads A's counter; B's update waits | writes it | reads B's counter | writes it |

22. **A lost update is always counted and shown.** The count (0 to 254, 255 = "255 or more") and `cov_overrun` stay as they are, one for both contexts. Today `read_coverage` in the host library
    says nothing about them; a user must read the flags or the drop counters. Proposal: `read_coverage` returns `lost` with every counter, and every report that prints
    coverage begins with "N updates lost: counts, least and greatest times are bounds only" when N is not 0. Planted bug: a report without the line.

## Memory port (T2.4)

23. Order as in phase 1: location loading, lane 0, lane 1, table, host.
24. **Least distance between two table operations**, in the owner's slots [searched again 2026-12-26, with a store that still waits at a `start`, the `start` coming from A, B or both in either order]:

    | Lanes in packet mode | Fixed turns (rule 2): after home, addr, load / after a store / after a `start` | The plan's turns |
    |---|---|---|
    | None | **6 / 7 / 7** | 7 / 8 / 8 |
    | One, no second requests | 7 / 11 / 8 | 8 / 14 / 14 |
    | One | **10 / 12 / 12** | 13 / 20 / 19 |
    | Two, no second requests | 12 / 13 / 13 | 19 / 20 / 20 |
    | Two | **18 / 22 / 18** | 27 / 38 / 32 |

    With the plan's turns the approved numbers of ENGINE.md rule 26 hold. In both cases a `start` never needs more than a store, so there is no exception like the 31 of rule 23. The compiler uses the
    bold numbers if fixed turns are approved.
25. **Longest waits in clocks** [searched], with a `start` / for the host without one within 63 clocks (a host request never meets a `start`, proof S6):

    | Lanes in packet mode | Table read, fixed turns / plan | Read after a store, fixed / plan | Host, fixed / plan |
    |---|---|---|---|
    | None | 10 / 10 | 12 / 12 | 11 / 15 |
    | One | 17 / 19 | 22 / 26 | 21 / 21 |
    | Two | 34 / 36 | 41 / 44 | 35 / 39 |

    All are below the 53 cycles after which a host read would come too late.
26. **Lanes** (the table is below them, so it changes nothing): a byte is never dropped if lane 0's bytes are 17 clocks apart and lane 1's 20 [proved for the port alone, P34]. The divider gives at least 32.
27. **10BASE-T.** With one context (`dual` = 0) nothing changes. With two, the lane's bytes are 32 clocks apart, so the port is fast enough [estimated from rule 26]. Whether its specs keep up at half the clock is
    **not tested, so it is not claimed**; T2.5 has to run it.

## Timing

28. **Correction: layout C's slowest path does not start at the turn flip-flop.** It starts at `dual`, the mode bit, which drives the multiplexers of all context registers. It cannot change during a run.
    [measured on C's routed netlist and wires, slow corner, 20.8 ns]

    | | Slack (ns) |
    |---|---|
    | As laid out, all paths | -0.81 |
    | Without paths from `dual` | **+1.98**, no path below 0 |
    | Worst path from the turn flip-flop | **+16.36** |

    So the turn needs no copies. (In the prototype it only selects the pins' registers; the owner checks of rules 5 to 9 will add load to it, so this must be measured again with the RTL.) `dual` can be left out of the timing because of rule 1: it is written while Idle, and a `start` comes at least 64 clocks later (a whole SPI byte).

    **Copies measured anyway**, of the critical select `dual`, each copy a register of its own for 32 bits of context state in turn. Core of the prototype, recipe of area-timing.md
    [measured, synthesis, slow corner, 20.8 ns, **no wires**]:

    | Copies | none (straight from the host port) | 1 | 4 | 16 |
    |---|---|---|---|---|
    | Slack (ns) | 13.203 | 12.888 | 13.221 | 13.203 |
    | Core area (um2) | 374,374 | 375,780 | 376,466 | 378,667 |

    No clear gain: the differences are as large as the tool's own scatter. Without wires this recipe cannot show the 3.3 ns that the select's tree costs in layout C, so only a layout could show what copies are worth. The
    timing exception costs nothing and removes the path.


## Decisions for the owner

| | Question | Proposal |
|---|---|---|
| D1 | Turns: fixed, or all clocks to the one that runs (plan) | fixed (rule 2) |
| D2 | Pair that needs two values of one host setting | refuse it (rule 10) |
| D3 | Waiting places for coverage: one shared, or one per context (plan) | one shared (rule 21) |
| D4 | Waiting place also with `dual` = 0 | no (rule 21) |
| D5 | Start or stop one context alone | not offered; one command for both (rules 12 to 14) |
| D6 | Timing exception on `dual`, or copies of it | exception (rule 28) |

Planted bugs to come with the RTL, at least two per rule group: turns that skip an Idle context, B's action on A's pin, a part used without owning it, a halt that stops both, ages not doubled, a waiting place that
overwrites, a loss that is not counted, a store dropped at a `start`.
