# SPEX version 4: rules for F1, F2 and F3

**Status: approved by the owner 2026-12-27 with ten changes, which are in this text. All three parts are built since (2026-12-28); `docs/ENGINE.md` holds the rules as built, this file the decisions before the build.** Area, speed and lockstep numbers come from the throwaway branch `v4-probe`.
F1 was run there: RTL and model in lockstep, and each context against itself alone. **F2 and F3 were built there for area and timing only and never simulated**, so their cycle examples are the design, not a measurement.
Each part moves into `docs/ENGINE.md` before its model is written.

Words as in "Two contexts": a **context** is one running spec, A or B. A **slot** is a clock in which a context is evaluated; with one context every clock is a slot, with two every second one.
**"Cycle" below always means the spec's own slot.** With `dual` = 1 a cycle is 2 clocks. Points marked **[Q1] to [Q9]** were the owner's decisions; they are collected at the end.

What does not change unless a rule here says so: turns, ownership, clocks, prescaler, lanes, packet mode, table, log, trace, digest, tripwires, roles.

---

# F1. 256-bit records

The approved V6 rules of `docs/ENGINE.md` hold (record fields, late cycles, held edges, edge order, stress per run). The rules below replace or add to them for two contexts.

**F1.1 Store.** 128 records of 32 bytes. Record `r` is words `2r` and `2r + 1`. A context has a **base** and a **main count**:

    main record of location l     = base + l
    overflow record of location l = base + main_locs + l

A's base is always 0. Targets stay 6 bits; location 63 cannot be a target, as in V6. So a spec has at most 64 locations, and 0 to 62 can be reached by an edge.

**F1.2 Locations are the context's own.** `start_loc`, `recover_loc`, targets, CUR_LOC (0x07), 0x56, the log and the digest use locations from 0 **in the context's own spec**. In v3 B's locations were numbered after A's.

**F1.3 Registers** (written while both are Idle; else ignored with `host_err` cause 1; each write clears `image_valid`):

| CSR | Meaning | Reset | Out of range |
|---|---|---|---|
| 0x40 `main_a`, 7 bits | A's main count, 1..64 | 64 | 0 or above 64 acts as 64 |
| 0x41 `base_b`, 7 bits | B's first record | 0 | - |
| 0x42 `main_b`, 7 bits | B's main count, 1..64 | 64 | 0 or above 64 acts as 64 |
| 0x1E `spec_locs`, 8 bits | records `R` in the spec region, which is bytes 0 .. 32 x `R` - 1 | 128 | 0 or above 128 acts as 128 |
| 0x02 bits 7:6 / 0x50 bits 3:2 | stress mode of A / of B | 0 | - |

**F1.4 Checks at `start`.** Refused with `host_err` cause 4, and nothing starts, if one of these holds:
- `start_loc` or `recover_loc` of A is at or above `main_a`, or `main_a` is above `R`;
- with `dual` = 1, the same for B with `main_b`, or `base_b + main_b` is above `R`, or `base_b` is below `main_a`.

The chip knows how many main records there are, not how many overflow records. So it can prove only that the **main** regions are apart and inside the store. That B's base lies above A's overflow records is checked
by the joint compiler, and again by the loader from the image. **[Q1]** A wrong value written by hand can make A read B's record as its overflow; `crc_expect` does not catch that.

**F1.5 Time of an entry.** For an edge that fires in cycle t:

| Cycle | What happens |
|---|---|
| t + 1, t + 2 | FETCH: words 0 and 1 of the main record are read |
| t + 3 | FETCH: entry action. With `ovf`, overflow word 0 is read |
| t + 4 | first EVAL, edges 0 and 1. With `ovf`, overflow word 1 is read |
| t + 5 | EVAL, edges 0 and 1 |
| t + 6 | edges 2 and 3 too; with `ovf`, waiting violations are judged now |

Example, one context: UART TX location with a guard "clock 0 reads 3", clock reset by the entering edge. Fired in 100, clock reads 0 in 101 and 3 in 104, which is the first EVAL. So a bit can last 4 cycles.
Example, two contexts: A fires in clock 100. Its slots are 102, 104, 106; first EVAL in clock 108; edges 2 and 3 in clock 112.

**An all-zero record is not a location that waits.** Its invariant field reads "clock 0 at most 0", so entering one is a TIMEOUT at the first check (in v3 it waited for ever). An empty location is written with field 3, no invariant.

**Shortest pulse** set by an edge and cleared by the next location's entry action: 3 cycles (was 5). Specs that count on the entry time in a constant need new constants: of the library, `eth10_tx` and `ppm_tx`.

**F1.6 Late cycles with two contexts.** They are the context's slots t + 4 and t + 5. The other context's slots do not count, and its reads never delay these: each slot has the port to itself, as FETCH has today.

**F1.7 Coverage.** Entry address = `{record 6:0, edge 0}`: edges 0 and 1 count at the main record, edges 2 and 3 at the overflow record. 256 entries, one per edge the store can hold.
Main records load faster, so with two contexts and `cov_wait` = 0 more updates collide (one test pair: 35 of 246 lost, v3 30; simulated). `cov_wait` = 1 stays the advice for pairs.
`dual` = 0 and 1 use the same address. The host library turns {location, edge} into it with base and main count, and refuses to read coverage if it does not know them.

**F1.8 Log.** An entry stays 48 bits. With `dual` = 1 the top bit of the time is the context (0 A, 1 B); the time then has 31 bits and wraps after 53.7 s at 40 MHz instead of 107.4 s. **[Q2]**
Without this bit an entry would not say whose location it names (F1.2).

**F1.9 Compiler.** As V6. Additions:
- Locations with overflow come first in each spec. The joint compiler lays the store out as A main, A overflow, B main, B overflow.
- Shortest time from an edge into a location to that location's next edge: **4** cycles for edges 0 and 1, **6** for edges 2 and 3 (was 6). Used for the table distance, the `hi` checks and the speed notes.
- It places the edges itself: if a spec's edge order costs it a window, it says which order would fit, and changes nothing silently, because the order is also the priority.

**F1.10 Port limits.** The engine's burst on the store is 2 or 4 reads instead of always 4, and a location can be left sooner. **No number of v3 is reused.** Before the RTL of stage 1 is final the exhaustive
search runs again for: longest wait of lane 0, lane 1, table, host; least table distance after an operation, a store and a `start`; for one and two contexts, 0 to 2 packet lanes. Until then the compiler uses
no table spec on v4.
**Done 2026-12-27** (`formal/port/port_search.sh`, exhaustive): the limits and distances are in ENGINE.md, F1.10. The search found that the RTL left out V6's late-cycle rule 5 (the last read is dropped when an
edge leaves): then a chain of overflow locations keeps lanes, table and host waiting without limit. The rule is now in the model, the RTL and property P36.

**F1.11 Image.** Format 5. Header changes: `spec_locs` counts records; `main_a`, `base_b`, `main_b`, stress of A and B are carried. A format 5 loader refuses format 4 and older; v3's loader refuses 5 (it compares
for equality). The chip's read-only CSR `format_version` becomes 5 and the loader compares it with the image before it writes. The chip itself cannot tell a v3 record from a v4 one, so **this check is the only guard**.

---

# F2. Compute records

A location with **policy 3** is a compute record. It has no edges. It runs 1 to 7 operations, one per cycle, and then goes to one of two locations.
To everything else on the chip it is a **longer load of the next location**.

**F2.1 Format** (256 bits)

| Bits | Part |
|---|---|
| 55:0 | header in its usual place |
| 127:56 | operations 0 to 2, 24 bits each |
| 223:128 | operations 3 to 6, 24 bits each |
| 239:224 | branch: 3:0 condition, 9:4 target if true, 15:10 target if false |
| 255:240 | reserved, 0 |

Targets are inverted, as in V6's edges.

One operation, 24 bits:

| Bits | Field | Values |
|---|---|---|
| 2:0 | operation | 0 add, 1 subtract, 2 compare, 3 add with carry, 4 and, 5 xor, 6 move, 7 shift right |
| 3 | with carry | subtract: also subtracts C. Shift right: C enters at the top. Must be 0 for the others |
| 6:4 | destination | 0 to 3 `r0` to `r3`, 4 `tx_sr`, 5 `cnt`, 6 `tbl_ptr`, 7 wires |
| 9:7 | source A | 0 to 3 `r0` to `r3`, 4 `rx_sr`, 5 table byte, 6 `cnt`, 7 clock 0 |
| 12:10 | source B | the same |
| 13 | use constant | source B is the constant |
| 21:14 | constant | 8 bits. With "use constant" 0, bit 14 chooses clock 0's byte: 0 low, 1 high; the others must be 0 |
| 22 | set flags | |
| 23 | last | this is the last operation. Operation 6 is always the last |

**F2.2 The operations.** All on 8 bits. `move` takes source B and does not look at A. `compare` is a subtract that writes no destination. Flags, only if "set flags" is 1:

| Flag | Set to |
|---|---|
| Z | the result is 0 |
| N | bit 7 of the result |
| C | add: carry out. Subtract and compare: **1 = borrow**, so A < B unsigned. Shift right: the bit shifted out. And, xor, move: C is kept |

**The compiler refuses `compare` without "set flags"**: it would do nothing.

**`cnt` has 8 bits**, like every result, so a write replaces all of it and nothing is cut off. As a source it reads all 8 bits: in operation 0 the value the entry action left, afterwards the value the operation before wrote. `cnt_zero` in the
next location sees the written value. `cnt` counts down past 0 to 0xFF, as today; a loop that starts from a computed 0 runs 256 times unless the spec branches on Z first.

The spare bit is used because one bit gives 16-bit subtract and 16-bit shift, for almost no area. **[Q3]**

**F2.3 Time.** For an edge that fires in t into a compute record with n operations:

| Cycle | What happens |
|---|---|
| t + 1, t + 2 | FETCH, two reads |
| t + 3 | entry action |
| t + 4 .. t + 3 + n | operations 0 .. n - 1 |
| t + 4 + n, t + 5 + n | FETCH of the target |
| t + 6 + n | the target's entry action |
| t + 7 + n | the target's first EVAL |

**A compute record adds exactly n + 3 cycles**, whichever way it branches. The branch is decided in the last operation's cycle, **with the flags that operation sets**; it costs no cycle of its own.
Every operation sees what the one before it wrote. An operation also sees the entry action: a clock reset there reads 0 in operation 0.

Example, LIN checksum step, byte just received in `rx_sr`, n = 3, entering edge fires in 1000 and resets clock 0:

| Cycle | Operation | r1 before | after |
|---|---|---|---|
| 1004 | `r1 := r1 + rx_sr`, set flags | 0xF0, `rx_sr` 0x20 | 0x10, C = 1 |
| 1005 | `r1 := r1 adc 0` | 0x10 | 0x11 |
| 1006 | `r2 := r2 - 1`, set flags, last | r2 = 1 | r2 = 0, Z = 1: "if zero" is taken |

1007 and 1008 load the target, 1009 is its entry action, 1010 its first EVAL. There clock 0 reads 9. With two contexts the same happens in clocks 1008, 1010, 1012 and 1020.

**F2.4 Registers.** `r0` to `r3`, Z, C and N, a set per context: 35 bits each. An accepted `start` clears both sets. `recover`, a halt and `stop` keep them. The host cannot read them; a spec shows a value by sending it or
branching on it. **[Q4]**

**F2.5 Header of a compute record.** Pin action, clock reset, `cnt` operation, TX operation, prescale, `accepting` and `irq_on_entry` work as in any location, in t + 3. `watch` and the invariant fields must be 0 / 3 (none).
**The plan's header has a watch mask; here it must be 0,** because a change seen during the record is judged by the location that follows, with that location's mask, as in any load. Two masks would give two answers.

**F2.6 Pin changes.** During FETCH and the operations each pin's first change is latched and ages; a second one is a double change (AMBIGUOUS if the next location watches the pin or an edge waits on it). Pins hold.
A chain of compute records is one load. Nothing is cleared between them.
**The compiler warns when sight of a pin is lost:** a location watches pin p, a compute record (or a chain) follows, and the location after it does not watch p. Then a change of p in the load is judged by nobody. The warning names the pin, the
two locations and the number of cycles: (n1 + 3) + .. + (nk + 3) + 3, from the edge's cycle to the first EVAL. Example: n = 3 gives "pin 2 is not watched for 9 cycles between `data` and `reply`".

**F2.7 Age.** The ages (cycles and ticks) get 4 bits, 0 to 15. The first change that is not judged in the old location is seen in t + 1, so at the first EVAL its age is at most 6 + n, and 8 + n when edges 2 and 3 are judged.
For a chain of k compute records with n1 .. nk operations the compiler requires

    (n1 + 3) + .. + (nk + 3) + 3 + (2 if the location after them has an overflow record) <= 15

unless that location watches no pin and none of its edges waits on a change.
So one record of 7 operations always fits. Two in a row fit with 6 operations together, 4 before an overflow location. A loop of compute records alone is refused.

Example: a watched pin changes in 1001, in the load of the record above. At the first EVAL, 1010, its age is 9. A TIMEOUT or UNEXPECTED is logged with time 1001, and an edge that takes the change and resets clock 0 sets it to 9.

**F2.8 No invariant.** The next location's invariant is checked with the real clock. The compiler adds n + 3 to the shortest and longest time of every path through the record, and refuses a spec in which a window or invariant
of the next location can be over before its first EVAL.

**F2.9 Table.** Needs the table's ownership (rule 7 of Two contexts); without it a source reads 0xFF, a write does nothing, and `own_err` is set.
- *Table byte as a source* is `tbl_q`. With `tbl_ok` = 0 it is 0xFF and sets `tbl_late`. **It does not move the pointer**: the byte can be summed here and then sent by a `tbl_load` edge. **[Q5]**
- *`tbl_ptr` as a destination* does `tbl_ptr = {tbl_ptr[2:0], result}`, the same as `tbl_addr` today: high byte first, then low. **The pointer has 11 bits, not the plan's 12** (the table is at most 2,048 bytes).
- The read of the new byte is asked for **once, in the cycle after the record's last operation**, so two pointer writes in one record are one table operation for the port. After the first write `tbl_ok` is 0.
- **The compiler refuses a table byte as a source after a pointer write in the same record**: the byte cannot be there yet, so it would always read 0xFF. The same holds along a chain, by the least distance.
- The least distance counts from that cycle, and to the cycle of an operation that uses the table byte.

**F2.10 Clock 0 as a source.** 16 bits, read as two bytes in two cycles, and it counts between them. The library gives one macro of 3 operations:

    r1 := clk0.hi          -- clock reads c
    r0 := clk0.lo          -- clock reads c + 1
    r0 := r0 - 1           -- r1:r0 = c

If the low byte passes 0xFF between the two reads, r0 is 0 and becomes 0xFF, and r1 was read before the carry, so both are right. Example: c = 0x01FF: r1 = 1, then the clock is 0x0200, r0 = 0 - 1 = 0xFF. Result 0x01FF.
The clocks stop at 0xFFFF, so 0xFFFF reads as 0xFFFE; all other values are right [computed over all 65,536]. **The guide says: 0xFFFE and above mean "too long".**
Only without a prescaler: with one the clock may not tick between the reads and the result is then 1 low; the compiler refuses the macro in a location with a prescaler.
Below 256 the low byte alone is enough. No area is spent on holding the high byte. **[Q6]** Test: every one of the 65,536 values, on the model, and on the RTL around every carry and at the end of the range.

**F2.11 Coverage.** Each run of the record counts once, at its main record: entry 0 if the branch was true, entry 1 if false. The visits are the sum. The value stored with it is clock 0 in the last operation's cycle and age 0.
"Always" can reach only entry 0; the coverage report does not list entry 1 as missing. For the digest and the trace a compute branch is a taken edge 0 or 1.

**F2.12 Check role.** Operations run, also those that write `tx_sr`, `cnt`, `tbl_ptr` and wires. Pin actions do nothing. A checker reports a wrong value by branching to a location with no edges and invariant 0: a TIMEOUT is
logged there, with a location name that says what is wrong.

**F2.13 Illegal fields.** The compiler and the loader refuse: reserved bits set, conditions 7 to 15, "with carry" on another operation, constant bits set without a use, no "last" before operation 6 followed by non-zero
operations, `watch` or an invariant, a target outside the spec, a compute record with `ovf`. The hardware, if it gets one anyway: reserved bits are ignored, condition 7 is never true (conditions look at 3 bits), and the
record still ends after at most 7 operations. No illegal value can stop the engine or touch the other context.

**F2.14 `stop`, `start` and a halt of the other context** act in any cycle of a compute record, as in FETCH. `stop` in an operation's cycle: that operation still writes, nothing else happens.
**`start` wins over an operation.** In the slot in which a context's `start` takes effect its operation writes nothing: not `r0` to `r3`, the flags, `tx_sr`, `cnt`, the pointer or the wires, and no branch is counted. So the registers and flags are 0 and the
pointer is 0 after every `start`. With two contexts this holds for B in B's slot, one clock after A's.

**F2.14a A run may begin in a compute record.** `start_loc` and `recover_loc` may name one. The first operation is then 4 cycles after the `start` (or the violation) and the first EVAL n + 7 after it, as for an edge.
After a `start` the registers and flags read 0 in operation 0; after a recovery they hold what they held at the violation. The compiler counts the `start` and the recovery as an edge into the record: age (F2.7), table distance (F2.9).
Both ways are tested, with one and two contexts.

**F2.15 Language.**

    compute "check" [ r1 := r1 + rx; r2 := r2 xor rx; cmp r0 len ] ~if_zero:"done" ~otherwise:"next_byte"

The text format gets the same words. The compiler prints per record: operations, cycles added, age used of 15.

**Limits to say in the datasheet.** A computed byte can go to `tx_sr`, `cnt`, `tbl_ptr` or a wire, **not to the RX FIFO and not into the table**. There is no multiply, no left shift by itself (`r + r` does it), no call and return.

**Demos.** The host is idle from `start` on.

| Demo | What v3 cannot do alone |
|---|---|
| LIN frame, both directions | the inverted sum with end-around carry; v3's sum unit is modulo 256 and only compares |
| I2C sensor, 16-bit registers, PEC sent | register number times 2 as the table address, and sending a PEC. v3 can already take a 16-bit *byte* address and check a PEC, so the demo must use the scaled address and send the PEC |
| Length-prefixed UART frame, checked and answered | the length comes from the data |
| Checker of the LIN checksum in Check role | logs a wrong checksum itself; v3 leaves it to the host |

**Planted bugs** (at least two per rule; these come first): carry not kept; flags set without "set flags"; borrow inverted; an operation skipped; `last` ignored; the branch uses the flags from before the last operation; the branch
inverted; registers shared between contexts; registers not cleared by `start`; cleared by `recover`; a change lost in an operation cycle; the age stops at 7; the table read asked for after the first pointer write;
`tbl_late` not set; a pin action during an operation; coverage of the false branch counted as true;
a write of an operation survives a `start` in its cycle (one bug each for register, flag, pointer and wire); the clock macro off by one at a carry.

**Proofs, each with a vacuity check:** a record takes n + 3 cycles for every content; one context's operations change nothing of the other's; a change on a pin in any cycle is in `changed` at the next EVAL with the right age;
with no policy 3 in the store the chip equals stage 1.

---

# F3. More pins, and wires between the specs

A spec keeps 8 **logical pins**. New settings say what each one reads and what else it drives. All are 0 at reset, and then the chip equals stage 2.

**F3.1 Registers** (written while both are Idle, else ignored with `host_err` cause 1)

| CSR | Meaning |
|---|---|
| 0x43 / 0x44 `alt_a` / `alt_b` | bit p: logical pin p of A / of B reads its other input |
| 0x45 `out_sel` low | bits 3:0 for `uo[4]`, bits 7:4 for `uo[5]` |
| 0x46 `out_sel` high | bits 3:0 for `uo[6]`, bits 7:4 for `uo[7]` |
| 0x47 `wire_own` | bits 2:0: 1 = wire k is set by B, 0 = by A |

**F3.2 Inputs.**

| Logical pin | `alt` = 0 | `alt` = 1 |
|---|---|---|
| 0 to 4 | `uio[p]` | `ui[3 + p]` |
| 5 to 7 | `uio[p]` | wire p - 5 |

`ui[3..7]` pass the same two flip-flops as `uio`, so they are 2 clocks old in the same way. Everything a spec does with a pin uses the logical pin: guards, watch, changes, RX shifts, the RX pin map, the lanes' data and clock
(with the `alt` of the lane's owner). The **trace records `uio`**, as today. **[Q7]** The host library warns when the trace is on and a loaded spec uses an `alt` pin or a wire: the trace does not show it.

**The violation log's 8 pins are the context's logical pins**, as it sees them through its `alt` in that cycle. So a fault on `ui[3..7]` or on a wire is visible in the entry. The host library's text names them so. Test: a violation caused by a `ui` pin
and one caused by a wire, each with `uio` at the opposite level.

**F3.3 `alt` never makes a change.** A context compares the pins now with the pins one of its slots ago, **both seen through the present `alt`**. So a write of `alt` in Idle cannot look like a change, whatever the levels are.
Example: `uio[2]` = 1, `ui[5]` = 0, `alt_a[2]` goes 0 to 1 in clock 50, `start` in 51. In the first EVAL logical pin 2 reads 0 and its past sample also reads 0: no change.

**F3.4 Reading one pin and driving another.** `alt` moves only the input. The output of logical pin p stays at `uio[p]`, if the context owns it. So with `alt_a[0]` = 1 a full-duplex UART reads `ui[3]` and drives `uio[0]`.
**Such a pin does not see its own output**, so an open-drain bus needs `alt` = 0; the loader refuses it otherwise.

**F3.5 Outputs.** A 4-bit code per output `uo[4 + k]`: bit 3 on, bit 2 context, bits 1:0 logical pin 0 to 3. Off: debug nibble bit k. On: the value of that context's logical pin, **after its pin source** (engine, lane, clock,
inverted), or 1 if the pin is released. The output is never released, so the loader refuses it for a pin with open drain and warns if the spec ever releases it.

**F3.6 Ownership.** `own` still says which context drives each `uio`. New: **logical pins 0 to 3 of a context keep their value also when it does not own `uio[p]`**, so an SPI controller of A can drive `uo[4..6]` while B owns
`uio[0..2]`. `own_err` for a pin is set only if the context owns neither `uio[p]` nor an output that shows the pin.
**A limit:** pin sources (CSRs of `pin_src`) are one per pin number for the whole chip. If A and B both drive logical pin p, on different chip pins, they have the same source. The joint compiler refuses the pair when they need
different ones.
An output cannot be read back inside the chip. **A checker sees `uo[4..7]` only through a board wire to an input**, or by a wire (F3.7) that carries something else. The datasheet says so.

**F3.7 Wires.** Three bits, 0 at reset and in every clock in which both contexts are Idle. So a run that starts from Idle begins with 0, and going back to 0 can never look like a change to a running spec.
A `start` during a run keeps them (clearing them there would be a change in the first load); the host library stops first. Operation destination 7 writes result bits 2:0 to the wires **the context owns**; the others keep their value and nothing is reported. **[Q8]**
**The joint compiler refuses an operation that writes a 1 to a wire its context does not own, when it can tell**: that is a `move` of a constant.
An `and` with a constant that is 0 at the wires it does not own is certainly right. For anything else the compiler warns that the bits are not known.
**A halted owner's wires keep their value** while the other context runs on, like a level left on a board. The other context cannot see the halt from the wire; a spec that must notice it puts a limit on its wait. The datasheet says so. The wires go to 0 when
both are Idle.
A wire already is a flip-flop of the chip's clock, so it skips the synchroniser.

*Delay.* The operation runs in clock c. The wire has its new value from **c + 1**.
- Two contexts: c + 1 is the other context's slot, so **it sees the change 1 clock (half of its cycle) after the operation**, always.
- The owner itself, or a single context, sees it in its next cycle.

Example: B decides "address matched" in clock 2000 with `wires := 1`. In 2001 A's edge that waits on logical pin 5 rising (`alt_a[5]` = 1) can fire; A's clock then resets with age 0, as for any pin.
A pin takes 2 clocks more, for the synchroniser. So a wire and a pin that change together do **not** arrive together: the wire is seen 2 clocks earlier.
A wire that changes twice between two of A's slots cannot happen: B has one operation per slot. During A's FETCH changes latch, and two are a double change, as for pins.

**F3.8 What stays on `uio` only.** The falling-edge sampler (CSR for 10BASE-T). The loader refuses it for a lane whose data pin has `alt` = 1. A lane's early sample is taken after the first flip-flop, for `ui` as for `uio`; for
a wire it is the wire.

**F3.9 Single context.** `alt_a`, `out_sel` with context A and the wires work with `dual` = 0. The loader refuses a setting that names B.

**Demos.** (1) SPI controller on `uo[4..6]` and `ui`, with the FIFOs, beside an I2C device on `uio` with the table: no shared chip pin. (2) B tells A over a wire that the address matched. (3) full-duplex UART on one logical pin.

**Planted bugs:** `alt` of the other context used; a past sample seen through the old `alt`; `ui` sampled after one flip-flop; output shows the value before the source; a released pin shows its stored value; wire written by the
context that does not own it; wires kept over Idle; wire seen one clock late; a halt clears its owner's wires; the log shows `uio` instead of the logical pins; ownership ignored for `uio` after F3.6; `out_sel` written during a run.

**Proofs:** all new settings 0: every output equals stage 2. `uio[p]` depends only on its owner's registers, and `uo[4 + k]` only on the context its code names. A wire changes only in its owner's slot. Lanes see the same
stream through `alt` as on `uio`.

---

# Order of work and what is measured each time

Stage 1 starts when v3's official build has passed and every changed test output of stage 0 has a stated cause. Inside stage 2 two proofs come first: no watched pin change is lost, and a record takes exactly n + 3 cycles. Then the demos.
Limits: 445,000 um2 is the target, 450,000 the most; the slack may fall by 1.5 ns in total from v3's 13.57 ns (core, 20.8 ns).

F1, then F2, then F3, each: these rules into `docs/ENGINE.md`, model, RTL, lockstep, directed tests, planted bugs, proofs, area and slack. A stage is not started before the last one's tests pass.

# Decisions (all approved as proposed, 2026-12-27)

| # | Question | Decision |
|---|---|---|
| Q1 | Overlap of A's overflow records with B: checked by the loader only, or two more registers (overflow counts) and a check in the chip | loader and joint compiler only |
| Q2 | Context in the log: the top time bit (no area, times wrap at 53.7 s with two contexts), or a 7th byte per entry | top time bit |
| Q3 | Use the operation's spare bit as "with carry" for subtract and shift | yes |
| Q4 | Registers not readable by the host | yes: no area for it |
| Q5 | The table byte as a source does not move the pointer | yes |
| Q6 | A 16-bit clock by a macro of 4 operations instead of 8 flip-flops per context | the macro, now of 3 operations (F2.10) |
| Q7 | The trace keeps recording `uio` only | yes |
| Q8 | A write to a wire the context does not own is ignored without `own_err` | yes: one operation writes all three, the compiler checks the owners |
| Q9 | FIFOs of 16 bytes instead of 32, which pays for F2 and F3 | yes, with the loss known: a host that puts more than 16 bytes in ahead, or reads later than 16 bytes, loses bytes (counted). Longer frames then need packet mode or a host that keeps up |
