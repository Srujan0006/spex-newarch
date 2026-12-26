# Two contexts (version 3, phase 2): rules

**Status 2026-12-26: the owner's decisions D1 to D6 are in the text. The file itself still waits for the owner's approval; until then no phase 2 RTL, no layout.** Covers T2.2 to T2.4 of
the version 3 plan. When approved, the rules move into ENGINE.md. Labels: *searched* = exhaustive search over all states of a model of the store port; *simulated* and *proved, prototype* = on
the throwaway prototype's RTL, which is not the chip; *measured* = synthesis or timing analysis; *estimated* = arithmetic. Every proof is repeated on the real RTL.

A **context** is one running spec: A or B. A **slot** is a clock in which a context is evaluated. "Clock" is always the chip's clock, 25 ns at 40 MHz.

## Turns

1. **`dual` is a mode, written only while both contexts are Idle.** With `dual` = 0 the chip is the phase 1 chip, cycle for cycle; A is the only context.
2. **With `dual` = 1 the turns always alternate:** A, B, A, B. A context that is Idle leaves its slots unused; the other does not get them.
   This replaces T2.1's "with one running, it has every cycle" (owner, D1). With that rule a spec's clocks would count twice as fast from the moment the other stops: a UART would change its bit
   time in the middle of a byte, and a halt in B would break A.
   **One spec alone runs at full speed only with `dual` = 0.** With `dual` = 1 it runs at half speed even if the other context is halted or has nothing to do. The spec guide, the datasheet and the host
   library's text must say so.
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
10. **Settings and conflicts** (owner, D2). The joint compiler refuses a pair only when both specs depend on the same shared setting and need different values; it names the setting and both values.
    A spec depends on a setting only if one of its edges uses it.

    | Kind | Settings | Rule |
    |---|---|---|
    | Per context | role, start location, recover location | each has its own |
    | Per pin | open drain, pin source select (4 bits a pin), the RX group of a pin (`rx_map` entry, `rx_group`) | the pin's owner decides |
    | With a part | `rx_commit` (RX FIFO); `crc_mode` and its source (byte CRC); table base, size, `tbl_ro` (table); lane configuration and packet settings (lane) | the part's owner decides |
    | **Shared** | `cnt_a`, `cnt_b`, `cnt_updown`, `match8`, `match_a` (also the I2C address), `match_b`, `match_mask`, `rx_inv`, `keep_chg`, `par_run`, `pre_entry` | **refused if both use it with different values** |
    | Tools, no spec depends on them | coverage, trace and its pin mask, watermarks, `rx_to_tx` | one for the chip |

    A context may read a pin it does not own. If it shifts that pin in and needs another group width than the owner set, that is a real conflict too, and is refused.

    **Demo pairs refused: 0 of 5** (the four of T2.5 and T4.1's sensor with a checker), and 0 of 2 with the repository's own SMBus monitor as the checker. Over all 861 pairs of the 42 images: 79 have a real
    conflict, all in the counter settings (`cnt_a`, `cnt_b`, `cnt_updown`) or the byte compares; a rule that refuses every difference would refuse 453. [computed from the specs; pins and parts are not
    looked at here]
11. **Store:** the joint compiler puts B's locations after A's and renames them. More than 64 together is refused with the count.

## Start, stop, halt

12. **One `start` command starts both, one `stop` stops both** (owner, D5). There is no way to start or stop one of them alone. The `start` takes effect in A's next slot, so 0 or 1 clock later than today. B's first slot is the clock after A's.
13. A `start` while they run restarts both (today's rule for one). It drops nothing that waits: a table store that waits is still written.
14. **`stop`** stops both; each finishes the slot it is in.
15. **A halt is per context and does not stop the other.** The halted context goes Idle, its flag is set, its pins do what a halt does today, and its table read is cancelled if it owns the table. The other context is not touched.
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
19. **Status.** All new settings are 0 at reset. STATUS and CUR_LOC keep their meaning for A, except `irq`, `rx_avail`, `vlog_avail` and `tx_full`, which are the chip's. New CSRs (free addresses in v3):

    | Address | Content |
    |---|---|
    | 0x50 (read/write, Idle) | {`dual`, `halt_both`, `cov_wait` (rule 21), 0, 0, 0, role of B 2} |
    | 0x51 (read/write, Idle) | `own`, pin mask |
    | 0x52 (read/write, Idle) | owners {0, 0, CRC, table, lane 1, lane 0, RX, TX} |
    | 0x53 / 0x54 (read/write) | start / recover location of B |
    | 0x55 (read) | B: {running, `halted_viol`, accepting, `in_entry`, 0, 0, 0, 0} |
    | 0x56 (read) | current location of B |
    | 0x57 (read) | {`own_err`, context, 0, 0, 0, part 3} |

    A write while a context runs is refused with `host_err` cause 1, like the table's settings.

## Coverage (T2.3)

20. A and B have different locations, so they never share a counter. But one update needs the memory for two clocks, and the neighbour can fire in the next clock. Today that second update is dropped and counted.

    **Measured on the prototype's RTL, `cov_wait` = 0 [simulated].** Updates and losses of one run; "all phases" = total over 6 or 12 start offsets. The RTL's drop counter and a separate count from
    the recorded fire times agreed in every run.

    | Pair | Alone: A / B lose | Both: updates, lost in the worst run | All phases | All phases with `cov_wait` = 1 |
    |---|---|---|---|---|
    | I2C controller + I2C checker, 100, 384, 555 kHz | 0 / 0 | 280, 0 | 0 | 0 [computed] |
    | SPI controller + SPI checker, 1.00, 2.50, 3.33 MHz | 0 / 0 | 275, 0 | 0 of 3,300 at each speed | 0 [computed] |
    | **EEPROM from the table + I2C checker, 100 and 400 kHz** | 0 / 0 | 302, **105 (35 %)** | 630 of 1,812 | 0 (400 kHz simulated, 100 kHz computed) |
    | I2C controller 384 kHz + UART receiver 115,200 baud | 0 / 0 | 195, 4 (2 %) | 24 of 2,340 | 0 [computed] |
    | The same, UART 1 Mbaud | 0 / 0 | 391, 26 (7 %) | 238 of 4,694 | 0 of 2,347 |
    | *Not a demo pair:* SPI flash from the table + SPI checker, 0.50 and 1.00 MHz | **10 of 174** / 0 | 336, 162 (48 %) | 972 and 963 of 2,016 | 0 of 2,016 |

    Why: a loss needs both contexts to fire in neighbouring clocks. When both wait for the same outside edge, they do so every time. When one drives the edge and the other
    sees it come back, they do not. A target that stretches SCL would make both wait for the same edge again (not run). Two pairs failed at half the clock, so they are not demo speeds:
    the UART receiver at 2 Mbaud and the flash at 2.00 MHz (logged violations, not silent).
21. **One waiting register, shared by both contexts** (owner, D3; 25 bits: address, clock value, age), in front of the update's first step, **with its own enable bit `cov_wait`, 0 at reset** (owner, D4).
    - The bit works with one context or two. It is written only while Idle.
    - **`cov_wait` = 0 and `dual` = 0: the chip equals phase 1.** [proved on the prototype for the coverage part: the register is never used and exactly today's updates are dropped. The proof for the whole chip
      comes with the RTL, as for the table.]
    - An update takes the memory if it is free, else it merges with the update that is being read (same location and edge, as today), else it takes the register if that is empty or is just being
      emptied, else it is lost and counted.
    - **No update is lost if neither context fires on two of its own turns in a row** [proved on the prototype's RTL, unbounded, every fire pattern and address free]. The same holds for one
      context with `dual` = 0. Without the condition, and with the bit at 0, the same proof fails.
    - **Every loss is counted** [proved on the prototype's RTL, no condition on the fires]: every fire is written, still on its way, or counted as lost, and it is written to its own address.
      Two planted bugs (a full register overwritten; a waiting update forgotten when another fires) break this proof.
    - Up to 3 fires in 3 neighbouring clocks are kept in any case; a 4th is lost and counted.
    - The host's coverage writes are refused while the register is full, as they are today while an update is under way.
    - **Size: 1,954 um2**, against 4,024 for one register per context [measured, synthesis of the register alone, before clock gating].

    **SPI flash from the table, one context (`dual` = 0), one read of 6 bytes [simulated]:**

    | SCK | Edges taken | `cov_wait` = 0: in the memory / lost | `cov_wait` = 1: in the memory / lost |
    |---|---|---|---|
    | 0.50 MHz | 174 | 164 / 10 | **174 / 0** |
    | 1.00 MHz | 174 | 164 / 10 | **174 / 0** |
    | 2.00 MHz | 174 | 164 / 10 | **174 / 0** |

    The flash does take edges on two turns in a row (a bit's edge, then the byte's end), so the guarantee above does not cover it; its runs are never longer than 3. With the checker as second context at 0.50 and
    1.00 MHz: 336 of 336 in the memory, 0 lost, in all 6 start phases (162 and 161 lost without the bit). The EEPROM with its checker at 400 kHz: 302 of 302 (105 lost without). The I2C controller with a
    1 Mbaud UART: 0 lost of 2,347.

    **Compiler warning** when a spec can break the condition: a self loop is taken and an edge of the same location can be true one turn later. An edge is ruled out if its clock window cannot be open yet.
    - *By the engine alone* (the second edge needs no pin change): a warning with the location and both edges. In the 42 images: 5 specs (`spi_flash`, `lpc_monitor`, `can_uart`, `eth10_rx`, `eth10_tx`).
    - *Only if pins change on two turns in a row* (faster than 100 ns with two contexts, 50 ns with one): a warning with the pin and that time; the spec's author can state the shortest time between two changes of
      its pins, and then it is silent. 15 more images.
    - The warning is on the safe side: it looks at windows and pins, not at whether the flags can really be true. [computed with a trial version of the check]
    - The demo pairs give no warning of the first kind.

    *Example 5: both react to one SCL edge.*

    | Clock | 500 (A) | 501 (B) | 502 | 503 | 504 |
    |---|---|---|---|---|---|
    | Fires | A | B | | | |
    | Memory, `cov_wait` = 0 | | reads A's counter | writes it | | |
    | | | B's update dropped, counter + 1 | | | |
    | Memory, `cov_wait` = 1 | | reads A's counter; B's update goes into the register | writes it | reads B's counter | writes it |

22. **A lost update is always counted and shown** (agreed). The count (0 to 254, 255 = "255 or more") and `cov_overrun` stay as they are, one for both contexts. Today `read_coverage` in the host library
    says nothing about them. New: `read_coverage` returns `lost`, the number of lost updates since the drop counters were cleared, with every counter; and every report that prints coverage begins with
    "N coverage updates lost", also when N is 0. When N is not 0 it adds that counts, least and greatest times are bounds only. Planted bugs: a report without the line; `lost` read from another drop counter.

## Memory port (T2.4)

23. Order as in phase 1: location loading, lane 0, lane 1, table, host.
24. **Least distance between two table operations**, in the owner's slots, fixed turns **(approved)**; a `start` counts as a store:

    | Lanes in packet mode | After home, addr, load / after a store | Without a `start` of the other context alone |
    |---|---|---|
    | None | **6 / 7** | 6 / 6 |
    | One | **10 / 12** | 7 / 7 |
    | Two | **18 / 22** | 12 / 17 |

    **What makes them larger is not a store that waits at a `start`.** It is a `start` of the *other* context while the table's owner runs on: the other one loads its location again, up to 4 more
    reads in neighbouring turns just while the request waits, and the lanes that waited go first. Without that case my search gives 6/6, 7/7 and 12/17, the same as the owner's independent
    search. A store that waits at a `start` matters only for the distance *after* that `start`: 6, 12 and 18 slots, all within the approved numbers.

    **By rule 12 the case cannot happen on this chip:** one command restarts both, so the owner's own request is cancelled or counted from the `start`. With both restarted the distance after a `start` is 7, 12 and 14.
    So the approved numbers have room to spare. They stay as approved: they remain right if a `start` of one context alone is ever added. [searched 2026-12-26]

    These numbers replace ENGINE.md rule 26 (7/8, 13/20, 27/38), which was for the plan's turns. The compiler and header byte 14 change with the RTL.
25. **Longest waits in clocks** [searched, fixed turns, with a `start` of either context; the host's without one within 63 clocks, because a host request never meets a `start`, proof S6]:

    | Lanes in packet mode | Table read | Read after a store | Host |
    |---|---|---|---|
    | None | 10 | 12 | 11 |
    | One | 17 | 22 | 21 |
    | Two | 34 | 41 | 35 |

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

    So the turn needs no copies. (In the prototype it only selects the pins' registers; the owner checks of rules 5 to 9 will add load to it, so this must be measured again with the RTL.)

    **No timing exception** (owner, D6). Phase 2 is signed off at **25 ns with every path counted, those from `dual` too**; layout C had +3.392 ns there. If 48 MHz is wanted later, the proposal is a
    **bounded multicycle path** from `dual`, not a false path, and only together with:
    - a reset of both contexts that the hardware holds for several clocks after `dual` changes, longer than the path's bound;
    - a proof that no register behind `dual` takes a new value within that time;
    - a gate-level replay with the layout's delays at 48 MHz, with `dual` changing in both directions.

    **Copies measured anyway**, of the critical select `dual`, each copy a register of its own for 32 bits of context state in turn. Core of the prototype, recipe of area-timing.md
    [measured, synthesis, slow corner, 20.8 ns, **no wires**]:

    | Copies | none (straight from the host port) | 1 | 4 | 16 |
    |---|---|---|---|---|
    | Slack (ns) | 13.203 | 12.888 | 13.221 | 13.203 |
    | Core area (um2) | 374,374 | 375,780 | 376,466 | 378,667 |

    No clear gain: the differences are as large as the tool's own scatter. Without wires this recipe cannot show the 3.3 ns that the select's tree costs in layout C, so only a layout could show what copies are worth.

## Decisions (owner, 2026-12-26)

| | Question | Decision |
|---|---|---|
| D1 | Turns | fixed; full speed for one spec only with `dual` = 0 (rule 2) |
| D2 | Two specs, one setting | refuse only a real conflict; settings of a pin follow its owner (rule 10) |
| D3 | Waiting registers for coverage | one, shared (rule 21) |
| D4 | Waiting register with one context | its own enable bit, 0 at reset, for one context or two (rule 21) |
| D5 | Start and stop | both together; a halt stops one, unless `halt_both` (rules 12 to 15) |
| D6 | Timing exception on `dual` | none; sign-off at 25 ns (rule 28) |
| | Distances | 6/7, 10/12, 18/22 (rule 24) |
| | Lost updates | shown by `read_coverage` and every report (rule 22) |

Planted bugs to come with the RTL, at least two per rule group: turns that skip an Idle context, B's action on A's pin, a part used without owning it, a halt that stops both, ages not doubled, a waiting register that
overwrites, a loss that is not counted, a store dropped at a `start`, a conflict of settings that is not refused, a spec that can break rule 21's condition without a warning.
