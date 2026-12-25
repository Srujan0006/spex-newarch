# Data table (version 3, F1, T1.1 to T1.4)

**PROPOSAL for the owner's review. Nothing here is built.** When it is approved this text moves into ENGINE.md. The rules of 2026-12-25 with the owner's decisions of the
same day: the encodings (after the scan in rule 7), the full address decode, no second read after a host write, and the spacing rule are approved.

A spec that plays a device (an EEPROM, a sensor) needs bytes to send back. Today the host must push each one in time. The table is a block of bytes in the
location store that the spec itself reads and writes. Marks: [checked] = checked in the code or by a search, [design] = a choice that can still change.

**T1.1 Where it lives**

1. The table is in the location store, above the spec region (`64 x spec_locs` bytes). Coverage keeps its own store and works in the same run.
2. Its address is `tbl_base x 16 | (tbl_ptr mod size)`. The size is a power of two, 16 to 4,096. The base is a multiple of the size, so no adder is needed.
   The pointer wraps inside the table.
3. The loader refuses a table that is misaligned, starts inside the spec region, passes byte 4,095 or overlaps a lane's packet region. The image CRC
   does not cover the table, so the loader reads it back and compares.
4. The hardware refuses a table write below `64 x spec_locs`, whatever the settings are. Table reads are not checked: a wrong base sends wrong bytes and
   harms nothing.

**T1.2 State and settings**

| Item | Bits | Meaning |
|---|---|---|
| `tbl_ptr` | 12 | current byte |
| `tbl_q`, `tbl_ok` | 8 + 1 | the byte at the pointer, read ahead, and whether it has arrived |
| `tbl_rv`, `tbl_infl` | 1 + 1 | a read is wanted; a read was granted in the last cycle |
| `tbl_w`, `tbl_wa`, `tbl_wv` | 8 + 12 + 1 | one waiting write |
| `tbl_late`, `tbl_drops` | 1 + 4 | sticky: a load came too early or a store was dropped; dropped stores, stops at 15 |
| CSR 0x48 `tbl_base` | 8 | start of the table / 16 |
| CSR 0x49 `{tbl_en, tbl_ro, 0, 0, tbl_size}` | 6 | on, read only, log2 of the size. 0 to 3 act as 4, 13 to 15 as 12 |
| CSR 0x4A, read only | - | `{tbl_late, 0, 0, 0, tbl_drops}` |

That is 63 flip-flops with the settings; the area is not known before it is built. 0x40 to 0x47 stay free for the parked overflow records (`main_locs`).

5. **A full address decode** (approved). The port decodes only bits 5:0 of a CSR address today, so a write to 0x41 also writes 0x01, and a burst that runs past
   0x3F writes CTRL [checked: `host_spi.ml`]. From phase 1 every CSR read and write checks all 16 address bits. An address with no register reads 0 and ignores
   writes, also the unused ones below 0x40. This is the only change a host can see with the table off. Tests: write and read back every address from 0x0000 to 0xFFFF
   in simulation, and a proof that a write changes no register but the one at its address.
6. `start` sets `tbl_ptr` to 0, clears `tbl_ok`, `tbl_late` and `tbl_drops`, and asks for byte 0. A store that waits is still written. After `stop` or a halt a
   waiting store is also written. A `spec_locs` write discards it, as for packets. The settings can be written only while Idle.

**T1.3 Operations** (edges only; at most one per edge)

| Operation | Effect | Encoding (with `tbl_en`) |
|---|---|---|
| `tbl_home` | `tbl_ptr` = 0 | `rx_op` none, no `send_bit`, `rx_pin[1:0]` = 1 |
| `tbl_addr` | `tbl_ptr` = `{tbl_ptr[3:0], rx_sr}` | the same, 2 |
| `tbl_load`, `tbl_load_rev` | `tx_sr` = `tbl_q` (or reversed), then `tbl_ptr` + 1. The TX FIFO is not popped | the same, 3, with `tx_op` load or load_rev |
| `tbl_store` | `rx_sr` is written at `tbl_ptr`, then `tbl_ptr` + 1 | `rx_op` push, `rx_pin[2]` = 1 |

7. **The encodings are free** (approved, subject to this scan). [checked] A recorder in the compiler noted every spec that these programs compile: the whole test suite
   (418 tests, held-out rounds 2 and 3 included), the 37 host tests with their learned specs, the named images that the examples load, the reachability check, the WS2812 figure
   and the test vector generators. **817 different named specs under 231 names: none uses either combination.** The 870 random specs of the lockstep tests
   are apart: they are compiled with the checks off and use both on purpose (846 and 582 of them). With `tbl_en` = 0 they must behave as today, and phase 1 must
   run them with it on as well. In the sources only five helpers write `rx_pin`; none sets bit 2 on a push, and `tx_width` is always used with a `send_bit`.
8. **With `tbl_en` = 0 they do what they do today:** a plain push; nothing, or a wider shift, for `rx_pin[1:0]`.
9. **Shift width.** `a_tw` is `rx_pin[1:0]` on every edge with no RX op, also without a `send_bit` [checked]. So `tbl_home` with a TX shift would shift
   by 2. The compiler refuses a TX shift on an edge with a table operation, and code 3 without a load. The hardware is not changed: that path is long.
10. `rx_pin[2]` with no RX op stays `crc_init` and may be combined with codes 1 to 3. A lane command may too.
11. **`tbl_store` is not a push to the host.** Nothing goes to the RX FIFO, the byte CRC, the last-byte compare or the frame commit. It clears the count of
    shifted bits, as a push does. The compiler refuses it with the partial or commit bit; the hardware ignores those bits.
12. With `tbl_ro` a store writes nothing and still moves the pointer. That is no error: a write-protected EEPROM does the same.
13. **Entry actions cannot use the table** (no `rx_pin` there). [checked] None of the 817 named specs loads in an entry action,
    so this costs nothing. What does cost: a table load cannot share an edge with a `send_bit` or an RX shift. The four SPI targets do that today, so an SPI device needs one more location.

**T1.4 Timing**

14. **A load never waits.** It takes `tbl_q` in its own cycle, so pin timing never depends on the store port.
15. An operation in cycle t gives the new pointer, `tbl_ok` = 0 and the read request in t+1. A read granted in cycle g gives `tbl_ok` = 1 in g+2.
16. **Never an old byte.** Every operation drops a read that is on its way, also one that arrives in the same cycle. A load with `tbl_ok` = 0 gives 0xFF, sets
    `tbl_late` and still moves the pointer.
17. **Order.** The waiting write always goes before the table's read. So a read of an address with a waiting write returns the new byte, without a compare.
18. A store is taken if no write waits or the waiting one is granted in that cycle (the lanes' rule). Otherwise the new byte is dropped and counted, `tbl_late` is
    set, and the pointer still moves, so later bytes land in their places.
19. **Bytes the host or a lane writes into the table during a run** (approved) are seen by reads granted after that write. The byte already in `tbl_q` is not read again, so
    **the old byte may be sent once**. A value of several bytes **can be read half-updated**: some bytes old, some new. A host that needs a whole value
    changes it while the device is idle, or keeps two copies and switches `tbl_base` at the next `start`. The datasheet must say both.
    **A byte the spec itself stores always reads back as the new value:** the store moves the pointer on and drops the byte read ahead, and the waiting write goes before any
    later read (rules 16 and 17). To be proved: after an accepted store to P, every later load from P gives that byte until P is written again. Exceptions, both
    visible: a store dropped by rule 18 (`tbl_late`, `tbl_drops`), and a table with `tbl_ro`.
20. **Priority:** FETCH, lane 0, lane 1, table (write, then read), host.
21. **The lanes' limits do not change:** the table is below them. [checked: same search]
22. **New limits**, one context, 1 = the first cycle the request is up [exhaustive search over all states of the port; to be proved on the RTL]:

    | Lanes in packet mode | Table read | Store: its write | Read after a store | Host, no table | Host with the table |
    |---|---|---|---|---|---|
    | None | 5 | 5 | 6 | 5 | 11 |
    | One | 6 / 11 | 6 / 11 | 11 / 12 | 6 / 11 | 12 / 17 |
    | Two | 11 / 17 | 11 / 17 | 12 / 18 | 11 / 17 | 23 / 53 |

    Second number: a lane may ask again 2 cycles later (rule 8 of One-cycle byte writes). A restart does not lengthen a table wait: `start` begins a new request.
23. **Least distance between two table operations** (approved), in the spec's own cycles. "Host with the table" above holds only with it:

    | Lanes in packet mode | After home, addr or load | After a store |
    |---|---|---|
    | None | 7 | 8 |
    | One | 13 | 14 |
    | Two | 25 | 25 |

    None and one are the limit + 2 (rule 15). Two lanes would need 19 and 20, but then the host could wait 71 cycles, longer than the 64 between its bytes at the fastest
    allowed SCK. 25 is the smallest distance that keeps it at 53 (24 still gives 71).
24. **How the compiler counts:** over all paths from one table operation to the next, the shortest one. A change of location is 6 cycles, a stay is 1, and a window
    with a lower limit on a clock reset on the path counts as that limit.
    - **It assumes two packet lanes** unless the spec's host options say none or one. It refuses a spec that can be too fast and names the two edges.
    - **The image carries the result.** Header byte 14 (0 in every image so far; byte 13 once held the fetch-ahead mark) holds what the spec is
      safe for: 0 no table operation, 1 no packet lane, 2 one, 3 two.
    - **The loader refuses** to start a spec when the host has switched on more packet lanes than that, and refuses to switch on a lane that would. It checks at both
      moments, because lanes can be set before or after the image. A host program that goes round the library gets 0xFF and `tbl_late`, never an old byte; its own port
      requests can then wait without limit. The lanes are not affected.

**Two contexts** (T2.2 decides which context owns the table; here one context owns it. Not part of phase 1)

25. The contexts take turns, so one slot is 2 clocks while both run, and a change of location costs 6 slots = 12 clocks. If one is idle, the other gets every clock (plan T2.1).
    The other context may be started once during a wait; the owner's own `start` begins a new request. A host request never meets a `start` (S6).
    [Exhaustive search over both contexts, both modes and the change between them; not proved on RTL, which does not exist yet]

    | Lanes in packet mode | Table read, clocks | Read after a store, clocks | Host, no table | Host with the table |
    |---|---|---|---|---|
    | None | 13 | 14 | 9 | 15 |
    | One | 14 / 19 | 20 / 26 | 10 / 11 | 16 / 21 |
    | Two | 25 / 35 | 26 / 44 | 11 / 21 | 27 / 39 |

    Second number: a lane may ask again 2 cycles later. "Host, no table" is for two contexts that both keep their turns.

26. **Least distance with two contexts** (second requests included; after home, addr or load / after a store):

    | Lanes in packet mode | Both always run: clocks | Both always run: slots | Rule: slots, also when the other context starts or stops |
    |---|---|---|---|
    | None | 12 / 14 | 6 / 7 | **7 / 8** |
    | One | 19 / 24 | 10 / 12 | **13 / 20** |
    | Two | 36 / 38 | 18 / 19 | **27 / 38** |

    The last column is larger because a context that runs alone uses a slot every clock. The compiler can only count the spec's own cycles, so that column is the rule for a chip
    with two contexts. For lanes it is stricter than rule 23: a spec image must say which rule it was checked with.

**A host read still arrives in time after 53 cycles** (SCK at its limit, clk / 8: 64 cycles per byte)

| Cycle | What happens |
|---|---|
| 0 | the port sees SCK fall after a byte's last bit: it loads byte n and asks for byte n + 1 |
| 1 | the request strobe |
| 2 | the request waits in the port: waiting cycle 1 |
| 54 | waiting cycle 53: granted, the store reads |
| 55 | the store's word is out; its byte is picked |
| 56 | `pkt_rdata` holds byte n + 1, the port is free again |
| 64 | the port loads byte n + 1 |

So 8 cycles are left, 7 if the samples of an unsynchronised SCK move by one. The first byte has more: it is asked for at the end of the address and loaded after a dummy byte, 68 cycles
later. A write asked for in cycle 1 is done by cycle 54, and the next one comes in 65. [Rows 1 to 56 from the RTL's registers; the last row simulated on the real port
(`spex_host_spi.v`, 20 bytes): a byte that is ready in cycle 64 is read correctly, one in 65 is wrong.] With two contexts and the distances of rule 26 the longest host wait is 39 cycles, so there is more room.

**Worked examples** (one context, no packet lanes unless named; R = a FETCH read, T = a table read, W = a table write, 0/1 = lane 0/1, . = free)

| | Cycles 0, 1, 2 ... | What happens |
|---|---|---|
| 1. `tbl_addr` in 0, on to the next location | `. R R R R T . .` | read granted in 5, the byte arrives in 6 (first EVAL), `tbl_ok` in 7. A load in 6 gives 0xFF and `tbl_late`, in 7 the byte |
| 2. `tbl_addr` in 0, same location | `. T . .` | granted in 1, `tbl_ok` in 3. The compiler still asks for 7 |
| 3. `tbl_load` in 0, same location | `. T . .` | `tx_sr` has the byte in 1; the next byte is ready in 3 |
| 4. `tbl_addr` A in 0, `tbl_addr` B in 1 | `. T T . .` | A's byte arrives in 2 and is dropped; B's is ready in 4. A load in 3 gives 0xFF, never A's byte |
| 5. Store to P in 0, `tbl_addr` P in 1, lane 0 asks in 1 | `. 0 W T . .` | write in 2, read in 3, ready in 5: the new byte |
| 6. Two stores, in 0 and 1, lane 0 asks in 1 | `. 0 W T . .` | the second finds the first still waiting: dropped, counted, `tbl_late`. A store in 2 would be taken |
| 7. `stop` in 1, a store from 0 waits, lane 0 asks in 1 | `. 0 W .` | the store is written in 2 |
| 8. Size 16, pointer 15, `tbl_load` in 0 | `. T . .` | byte 15 is sent; the read in 1 is for byte 0 of the table |
| 9. Lanes 0 and 1 ask in 1, `tbl_addr` in 0, next location | `. R R R R 0 1 R R R R T .` | an edge in 6 leaves again: granted in 11, ready in 13. This is the limit for two lanes without second requests |

## How fast an SPI flash device can be

**Correction:** the first version of this section said "about 1 MHz" for a read. That counted a change of location for the address and for the load. Neither needs one.

Plain read (03h), mode 0, no packet lanes, at the fastest SCK that works, a half period of 9 cycles:

| Cycle | Location | What happens |
|---|---|---|
| 0 | address byte 3 | the last address bit is sampled (SCK's rise reached the pin 1 cycle before) |
| 1 | address byte 3 | the bit counter is 0: `tbl_addr`, on to the data location |
| 2 to 5 | FETCH | four reads of the store |
| 6 | FETCH, entry action | port free: the table read is granted |
| 7 | data, first EVAL | the byte arrives |
| 8 | data | `tbl_ok`; 7 cycles after `tbl_addr` the rule allows the load: `tbl_load_rev` |
| 9 | data | SCK's fall (it reached the pin 1 cycle before): the first data bit is driven |
| 10 | data | MISO holds it; the controller samples it at the next rise, 8 cycles later |

So the time from the last address bit's rise to the next fall must be 9 cycles: 1 for the edge after the bit, 7 for the rule, 1 for the load before the bit can be sent.

| | Half period | SCK at 40 MHz |
|---|---|---|
| Read (03h), no packet lanes | 9 cycles | **2.22 MHz** |
| The same with `keep_chg`, so that the fall may come before the load | 8 | 2.50 MHz |
| Read, one packet lane (13 cycles) | 15 | 1.33 MHz |
| Read, two packet lanes, what the compiler assumes unless told (25 cycles) | 27 | 0.74 MHz |
| **Fast read (0Bh)** | 5 | **4.00 MHz** |

**Fast read** has 8 dummy clocks between the address and the first data bit, so the table never limits it. Its limit is the command decode (two changes of location before the second
address bit) and the time MISO needs. Real flash chips run far faster than both.

[Simulated on today's RTL with a stand-in: the same edges and locations, the TX FIFO in place of the table, and the 7, 13 or 25 cycles as a window. Half periods in
steps of 0.5 cycle around each limit, four phases each; the limit is the smallest one from which all tried ones work. A real run needs the table.] I2C at 400 kHz has 52 cycles
of SCL low, more than the 25 that two packet lanes need.

**Planned proofs** (T1.5): a table write never lands in the spec region or outside the table; an accepted store is written exactly once; a load gives the byte at the
pointer or 0xFF with `tbl_late`; the limits of rule 22, tight; with `tbl_en` = 0 every output equals the base design, except rule 5.

**For the owner to approve:** the whole text, and in particular what is new since the first version: header byte 14 and the loader's check (rule 24), the read-back guarantee
(rule 19), the two-context limits (rules 25 and 26, information for phase 2).

**The finder (phase 3)** starts as a program on the host (T3.0; owner, 2026-12-25). No chip area is reserved for it.
