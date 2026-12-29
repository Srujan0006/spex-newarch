# SPEX engine semantics (v0.1)

This is the behaviour both the RTL (`src/engine.ml`) and the reference model
(`src/model.ml`) implement. If the two disagree on any output on any cycle, the
test harness stops with the cycle number and both output sets.

**This first part is the engine as it began; the sections after it change it.** On branch `v4`: a record has 256 bits, and one with edges 2 or 3 takes a second one (F1); there is a fourth phase, COMPUTE, with the registers r0 to r3 and the flags Z, C and N
(F2); the ages have 4 bits and stop at 15 (F2.7); the FIFOs hold 16 bytes.

## State

| State | Width | Notes |
|---|---|---|
| `sync1`, `pins_s`, `pins_q` | 8 each | 2-flop synchroniser, then the previous value for change detection |
| phase | IDLE, FETCH(beat 0..4), EVAL | |
| `cur_loc` | 6 | current location |
| role | 2 | latched at start: 0 Drive, 1 Check, 2 Stress |
| active record | 512 | 4 beat registers of 128 bits |
| `changed` | 8 | pin changes latched during FETCH |
| change ages | 8 x 3 | cycles since each latched change was seen (log timestamps) |
| tick ages | 8 x 3 | clock increments since then (windows and resets; R1, R1b) |
| `pre` | 9 | the prescaler's counter, 0 at start |
| clocks c0, c1, c2 | 3 x 16 | saturate at 0xFFFF |
| timestamp | 32 | free running from reset |
| `pout`, `poe` | 8 each | pin output value and enable registers |
| `tx_sr`, `rx_sr`, `cnt` | 8 each | data path |
| LFSR | 16 | reset value 0xACE1, taps 16, 14, 13, 11 |
| TX FIFO, RX FIFO | 16 x 8 | 32 deep until version 4 (Q9: the area pays for the compute records), 8 before 2026-11-14 |
| violation log | 4 x 48 | `{timestamp 32, loc 6, kind 2, pins 8}`; kind 0 AMBIGUOUS, 1 UNEXPECTED, 2 TIMEOUT, 3 both |
| coverage | 256 x 32 SRAM | `{count 8, min 12, max 12}` per `{loc, edge}` |

## Reset

Registers use the asynchronous reset pin, driven by the synchronised reset; release is synchronous. Cycle behaviour
after reset is unchanged. (pd/b1, 2026-12-14: `Reg_spec ~reset` in place of `~clear`; `project.v`'s `rst_sync`
releases the core's `clear` two rising edges after `rst_n` rises. Each flop's `RESET_B` pin now does the clearing,
so the tie cells and the clear gate in front of each D input go away.)

## Each cycle

Let `chg_now = pins_s xor pins_q` and `changed_all = changed | chg_now`. Each latched
change keeps its age: 1 in the cycle after it was seen, +1 per cycle (saturating at 7);
in the first EVAL cycle the age is the number of cycles since it was seen.

**FETCH beat b** (b = 0..4). For b < 4 the location store is read at
`{cur_loc, b}`. The word read in beat b arrives in beat b + 1 and is stored as record
beat b. `changed` accumulates `changed_all`. On beat 4 the **entry action** runs (from
the header, which arrived in beat 1) and the phase becomes EVAL. Entry therefore
takes 5 cycles in which no edge can fire.

**EVAL.** For each edge k = 0..3:

```
fire_k = valid
       & ((pins_s xor pin_val) & pin_mask) == 0          pin levels
       & (chg_mask == 0 | (changed_all & chg_mask) != 0)  pin change
       & lo <= v_k <= hi                                   timing window
       & flag[flag_sel] xor flag_inv                       data flag
       & stress_ok                                         Stress role only
```

**A pin change is judged against the clocks as they were when it was seen.** A change
seen during FETCH waits up to 5 cycles for the first EVAL cycle; its edge must not be
judged against the clock of that later cycle. So `v_k`, the clock value edge k is judged
with, is:

- `clock[clk]` if the edge has `chg_mask == 0`, or if the clock is saturated (0xFFFF);
- otherwise `max(clock[clk] − a, 0)`, where `a` is the largest **tick age** among the
  latched changes on the edge's `chg_mask` pins (the earliest change, the one that would
  have fired the edge first), and 0 if only `chg_now` pins match. The floor at 0 covers a
  clock the entry action reset after the change was seen: the change counts as seen at
  the reset.

A pin's tick age counts the clock increments since its change was seen (R1, 2026-12-06;
until then the age in cycles was used, which at ÷N judged a change up to 5 ticks early):
in FETCH a new change starts at 1 if the cycle is a prescaler tick and at 0 otherwise, a
latched one adds 1 in each tick cycle (saturating at 7), and EVAL clears it. At ÷1 it
equals the cycle age, which the log timestamps keep using.

**A reset by a change-waiting edge (R1b, 2026-12-06).** When the winning edge's action
resets clocks, they read that edge's tick age `a` (as above; 0 for an edge without a
change) instead of 0, so they count from the change the edge waited on: exact at ÷1, to
one tick at ÷N. An entry action's reset still gives 0. [Measured: test_change_age.ml;
before, a rise 30 cycles after a fall seen in FETCH read 26 to 28 instead of 29.]

The same `v_k` is used by the Stress tests (`v_k == lo`, `v_k == hi`) and is the value
coverage records for a taken edge. The age is at most 5 in practice (3 bits, saturating
at 7), so this is a 3-bit subtract per edge.

The lowest k with `fire_k` wins. If an edge wins, its action runs. If its target is
the current location it is an internal transition: no fetch, no entry action, and
evaluation continues next cycle. Otherwise the phase becomes FETCH(0) at the target.

If a relevant pin is ambiguous (see Pins: it changed more than once before EVAL):

- **AMBIGUOUS** (kind 0), whether or not an edge fires; edges whose `chg_mask` includes
  such a pin cannot fire, and unless the policy is continue no edge fires this cycle.

If no edge fires:

- **UNEXPECTED** (kind 1) if `changed_all & watch != 0`;
- **TIMEOUT** (kind 2) if the invariant is enabled, `clock[inv_clk] > inv_hi`, and no
  TIMEOUT has been logged in this visit. Any taken edge re-arms it. Both: kind 3.

One entry is logged per cycle. AMBIGUOUS wins over UNEXPECTED and TIMEOUT in that cycle;
a TIMEOUT that loses is **deferred, not dropped** (`to_logged` stays clear, so under
continue it is logged on the next EVAL cycle if no edge fires; under halt or recover the
visit ends anyway). Kind 0 is free because an empty cycle never logs; hosts read entries
only while `vlog_empty = 0`. A violation pulses `viol` the next cycle and is written
into the log one cycle after that, through a one-entry stage register (WO-1.1,
2026-11-29, to take the log write off the slowest path). So for a violation in cycle t:
`viol` is high in t+1, the entry is written at the end of t+1, and `vlog_empty` falls
(and `irq` rises for "log not empty") in t+2. The full check, the log drop counter and
`vlog_overflow` are taken in the write cycle t+1, against the log as it is then (a host
pop in t+1 does not make room for it, as before). A staged entry is always written:
`stop` or `start` in t+1 does not drop it; a `start` in t+1 clears `vlog_overflow` as
every `start` does, while a drop in that cycle is still counted. Then the
policy: 0 halt (IDLE, `halted_viol` set), 1 continue, 2 jump to the host's
`recover_loc` (with a fetch), 3 halt. `changed` and the ages are cleared in every
EVAL cycle.

**Kept changes (M1, batch 3, 2026-12-09; CSR 0x2D CONFIG2 bit 0 `keep_chg`, default 0).**
With `keep_chg` = 0 nothing changes: `changed` and the ages clear in every EVAL cycle, so
in EVAL a change is visible only in the cycle it arrives. With `keep_chg` = 1 an 8-bit
register `kept` holds, per pin, a change that no taken edge used, **until an edge uses it
or the location is left** (as a processor's event latch: "a change, then act later" works):

- At the end of every EVAL cycle, `kept` = `changed_all & ~watch & ~used`, where `used` is
  the winning edge's `chg_mask` when an edge fires and 0 otherwise. A change on a
  **watched** pin is never kept: a watched change that no edge takes is UNEXPECTED in the
  cycle it is first visible, as before.
- `kept` counts only in EVAL; any other cycle clears it. Leaving the location (FETCH), a
  halt, `stop` or `start` drops it; a self loop stays in EVAL and keeps it. Changes
  latched during FETCH are visible in the first EVAL cycle as before, so a new location
  sees only changes from its own visit.
- In EVAL, `changed_all = changed | chg_now | kept`, so a guard's pin-change term sees a
  kept change. A kept change is judged at the current clock (age 0); for R1b, a reset by an
  edge that used only a kept change reads 0. A kept change is not AMBIGUOUS. UNEXPECTED,
  TIMEOUT, AMBIGUOUS and log timestamps are unchanged.
- A kept bit says only that the pin changed since the location was entered (or since an
  edge last used it): `falls clk` still tests the pin's level now.

**Writing specs with `keep_chg`.** An edge that waits for "a change after X", with X a flag
(a TX byte arriving, a lane going done), would fire on a change kept from before X. Put
such an edge in a location entered when X is seen, so the kept changes from before X are
dropped by the FETCH: the HDLC transmitter's idle location waits for the TX byte alone and
goes to `arm`, whose edge waits for the clock fall [Measured: test_hdlc.ml; with "idle:
falls clk & TX byte" and `keep_chg` the frame started on a fall from before the byte and a
frame was lost, 2026-12-09].

Worked examples (÷1, location L in EVAL, pin 1 = clk unwatched, pin 2 watched):
1. *A change, then a flag later* (HDLC). Edge 0: `falls clk & flag lane_done`; clk falls
   in t, `lane_done` turns true in t+1 (or any later cycle of the visit). Without
   `keep_chg` nothing fires (the spec waits for the next fall); with it, edge 0 fires in the
   cycle the flag turns true.
2. *A change latched in FETCH.* The fall is latched in L's FETCH; in the first EVAL cycle t
   the flag is false; with `keep_chg` edge 0 fires when the flag turns true.
3. *A self loop.* clk and pin 3 fall in t; edge 1 `changes pin3` goes back to L: the clk
   fall is kept and edge 0 fires once its flag is true. Edge 1 going to another location
   (FETCH) drops it.
4. *A watched change.* Pin 2 changes in t and no edge fires: UNEXPECTED (timestamp t); pin 2
   is not kept, with or without `keep_chg`.

[Measured: test_keep_chg.ml (each firing window with and without keep_chg); test_hdlc.ml
(the transmitter's closing flag waits on the fall and the done flag, and fails without
keep_chg); formal P23.]

The timestamp logged for UNEXPECTED is the cycle the synchronised change was first
seen (`pins_s` changed), even when it was seen during FETCH. For TIMEOUT it is the
cycle it is logged: the first EVAL cycle with the clock past `inv_hi` (later than the
clock's first cycle past `inv_hi` if that was during FETCH; one more cycle if it was
deferred by AMBIGUOUS). For AMBIGUOUS it is the cycle of the second change.

### 128 locations (X1, 2026-12-11; branch `limits`, not in harden 20)

The store holds 128 records (two 512 x 64 macros: 512 words of 128 bits, 8,192 bytes)
and coverage 512 entries (one 512 x 32 macro, address {loc 7, edge 2}). Location numbers
are 7 bits everywhere: `cur_loc`, `start_loc`, `recover_loc`, CSR 0x07 CUR_LOC; `spec_locs` is 1..128 (reset 128; a write of 0 or above 128 reads
as 128). The record keeps its 512 bits and the edge its 112: the edge's `valid` bit and
its 6-bit `target` become one 7-bit `target`, and **target 127 means no edge** (`valid` =
`target` != 127). So location 127 can be entered only by `start` or `recover` (the
compiler refuses an edge to it; a spec of 128 locations is possible only with location
127 unreached by edges, so the compiler limit is 127). The record holds the target's
complement (target t is stored as t xor 127), so an all-zero edge word is still no edge and a
zeroed store holds no edges, as before; images are format version 3 (targets moved; 4 since version 3 of the chip, see Data table).

Byte addresses are 13 bits (byte `a[3:0]` of word `a[12:4]`); the records space is
{loc 7, beat 2, byte 4}; packet `pkt_start`, `pkt_len`, `pkt_cnt` and the host's packet
address are 13 bits (`pkt_start` bytes 24-25 bits 12:0; `pkt_len` bytes 26-27 bits 12:0,
`pkt_en` byte 27 bit 7). The coverage space is {loc 7, edge 2, byte 2} (11 bits).

A violation log entry is 56 bits: {7 zeros, loc[6], timestamp 32, loc[5:0], kind 2, pins
8} (loc[6] is byte 6 bit 0); the host reads 7 bytes, and reading byte 6 pops (it was byte 5). Bytes 0-5 are as
before.

### Entry time (version 3, 2026-12-25: fetch-ahead removed)

Every entry takes 5 cycles of FETCH: an edge fired in t runs the next location's entry action in t+5, and its first EVAL is t+6, whatever the
time spent in the location before. The shadow, the prediction and their store reads (F1) are gone. CONFIG2 (CSR 0x2D) bit 1 ignores writes and
reads 0; image header byte 13 is 0.

**Speed.** Fastest setting at which each spec works against its protocol's device, 40 MHz clock [Simulated: test_speed_table.ml; the middle column was
measured on version 2, group 1, with fetch-ahead on]. The owner accepted the loss on 2026-12-25.

| Protocol | Version 2, fetch-ahead on | Version 3 | Setting now |
|---|---|---|---|
| UART TX | 6.67 Mbit/s | 6.67 Mbit/s | 6 cycles per bit |
| UART RX | 5.00 Mbit/s | 3.33 Mbit/s | 12 cycles per bit (was 8) |
| I2C controller | 2.00 MHz | 1.67 MHz | quarter bit of 6 cycles (was 5) |
| SPI controller | 3.33 MHz | 3.33 MHz | half period of 6 cycles |
| JTAG host, SWD host | 6.67 MHz | 3.33 MHz | half period of 6 cycles (was 3) |

## Actions

An action (entry action or edge action) does, in this order of reading:

- **Clocks**: each clock in `clk_reset` reads 0 on the next cycle; others count up.
- **Pins** (Drive and Stress roles only): for pins in `drive_mask`, `pout = out_val`,
  `poe = out_oe`. If `tx_pin_en`, pin `tx_pin` is set to the old `tx_sr[0]` and
  enabled. In Check role the pin registers never change.
- **tx_op**: 1 load from TX FIFO, 2 load bit-reversed, 3 shift right filling with 1.
  A load from an empty FIFO gives 0xFF.
- **rx_op** (edges only): 1 shift in `pins_s[rx_pin]` at the MSB (LSB-first data),
  2 shift in at the LSB (MSB-first data), 3 push `rx_sr` into the RX FIFO. With op 3,
  `rx_pin` bit 0 set makes it a **partial push** (R2, 2026-12-06): `rx_n` counts the
  shifts since the last push (saturating at 8) and `rx_msb` records the last shift's
  direction; a partial push pushes `rx_sr << (8 − rx_n)` after MSB-first shifts or
  `rx_sr >> (8 − rx_n)` after LSB-first ones (the bits as if zeros had been shifted in
  until the byte was complete) and pushes nothing when `rx_n` is 0. Any push clears
  `rx_n`; `rx_sr` is unchanged. The byte goes through the same one-cycle push stage
  [Measured: test_partial_push.ml; formal P19].
- **Pin groups** (R8, 2026-12-08). TX: an edge with `rx_op` = none (and not the
  location entry) takes a send width w from `rx_pin` bits 1:0 (0: 1 pin, 1: 2, 2: 4,
  3: 8). With `tx_pin_en`, pins `tx_pin` + i (i < w, none past pin 7) take the old
  `tx_sr[i]` and are enabled, and `tx_op` 3 in that edge shifts right by w, filling with
  1s. The location entry and edges with an RX op send one pin, as before. RX: CSR 0x2C
  `rx_group` {width 4:3, base 2:0}. A shift (op 1 or 2) whose `rx_pin` equals `base`
  takes w pins, `base` .. `base` + w - 1 (none past pin 7; the missing pins read 0),
  with pin `base` + i as bit i of the group g: op 1 gives `(g << (8 − w)) | (rx_sr >> w)`
  and op 2 `(rx_sr << w) | g`. A shift of any other pin takes one pin. `rx_n` counts
  bits, adding w (saturating at 8), so a partial push aligns groups the same way.
  Nibble-wide MSB-first TX needs the host to swap nibbles. Nothing comes from the edge
  word for RX, because a shift has no free bits [Measured: test_groups.ml; formal P19,
  P22].
- **RX group per edge** (G2, 2026-12-11; branch `limits`, not in harden 20). CSRs
  0x30..0x37 `rx_map[r]` {width code 4:3, base 2:0}, reset `{0, r}`. A shift (op 1 or 2)
  of an edge with `rx_pin` = r reads the group (base, w) = `rx_map[r]`; if that entry's
  width code is 0 and its base equals `rx_group`'s base, the width is `rx_group`'s (so with
  the reset table every spec reads as before). The edge chooses its group by its
  `rx_pin`: for QSPI with IO0..IO3 on pins 4..7, `rx_map[0]` = {4 pins, base 4} lets one
  edge shift IO0 alone (`rx_pin` 4) and another the nibble (`rx_pin` 0). The partial push
  counts w as before. A location's watch and pin guards are unaffected (they name pins,
  not map entries). Change the table while Idle, like the other CONFIG CSRs.
- **cnt_op**: 1 decrement, 2 load `cnt_a`, 3 load `cnt_b` (R6, 2026-12-08: host CSRs
  0x0E and 0x0F, reset 7 and 8, so a spec that never writes them loads 7 and 8 as
  before). With CONFIG bit 7 `cnt_updown`, op 2 increments instead (op 1 still
  decrements, op 3 loads `cnt_b`): a position counter (quadrature) or an up-count to 0
  from `256 - n`. `cnt` is 8 bits and wraps; the host reads it at CSR 0x29. The CSRs and
  the CONFIG bit are read every cycle, like the other CONFIG bits: change them while Idle.

- **lane command** (edges only, when `tx_pin_en = 0`): the 3-bit `tx_pin` field is the
  command for the bit lanes (see Bit lanes): 0 none, 1 / 5 GO lane 0 / 1, 2 / 6 END,
  3 / 7 CRC, 4 reset both lanes. An edge cannot `send_bit` and command a lane together.

Entry actions cannot send a bit, touch `rx_sr` or command a lane (no room in the header).

Data flags: 0 true (inverted: `tx_last`, the byte in `tx_sr` was marked by the host as
its frame's last; R3, 2026-12-06), 1 `cnt == 0`, 2 `tx_sr[0]`, 3 `rx_sr[0]`, 4 TX FIFO empty,
5 RX FIFO full, 6 `^rx_sr` (the parity of the RX shift register: 1 when it holds an odd
number of ones), 7 `rx_sr[7:1] == match_addr[6:0]`; 8..11 lane 0 `done`,
`crc_ok`, `sync_hit`, `error`; 12..15 the same for lane 1 (read 0 if the chip has one lane).

**Frame-end mark (R3, 2026-12-06).** TX FIFO entries are 9 bits: the host marks a byte
as its frame's last (over SPI, a TX-space write with address bit 15 set; the address
auto-increments, so a burst from 0 never sets it). An engine load (`tx_op` 1 or 2) sets
`tx_last` to the head's mark, or 0 from an empty FIFO; lane pops and the bridge ignore
the mark, and bridged bytes are unmarked. The guard `last_byte` is flag 0 inverted
(before, "never"); it has no negated form, so a spec puts it before the edge for the
other case. In the RTL each edge's flag-mux input 0 is `~(flag == 0 & inv & tx_last)`,
so the mux and its inversion are unchanged [formal P20].

**Flag 6 (2026-12-05).** Until 2026-12-05 flag 6 read `lfsr[0]`; no spec, test, proof or
mutant used it. It now reads the parity of `rx_sr`, so a spec can check a parity bit
against the 8 bits it shifted in (odd parity: the parity bit must differ from the flag;
even: equal), and can make one by shifting its own transmit pin into `rx_sr` as it sends.
The LFSR is unchanged and still drives Stress mode 3. Reason: no parity flag was the one
limit three WO-4.1 protocols hit (PS/2, LIN, SWD; see Protocol limits). It fully serves
byte parity (PS/2, UART with parity); a 32-bit parity (SWD) still needs the host or
byte-level location pairs, and LIN's PID parity (over bit subsets) still needs the host.

**Prescaler.** The header's 2 spare bits are the prescaler of the record in the record
registers: ÷1, ÷8, ÷64, ÷512. A free-running 9-bit counter `pre` (0 at start) counts
every cycle; with ÷N the clocks count only in cycles where the low log2(N) bits of
`pre` are all 1 (÷1: every cycle). Resets are unaffected. During FETCH the header
is still the old record's in beats 0 and 1 and the new record's from beat 2 on (it
arrives in beat 1 and is registered at its end), like every other header field.

**Entry at the new rate (batch 4, 2026-12-18; CONFIG2 bit 4 `pre_entry`, default 0; in the frozen chip, 6bd1895).**
With the bit set, in the first cycle the new record's prescaler applies (FETCH beat 2) and only if that prescaler is not ÷1: every clock that the entering edge (or `start`) reset restarts at 0,
or 1 if that cycle ticks, and so does the tick age of every change latched by then. Clocks the edge did not reset keep
counting. A window after a ÷1 into ÷N entry is then right to within one tick and the third consequence below
does not apply [Measured: test_batch4.ml at 12 phases of `pre`, into ÷8, ÷64 and ÷512; formal P28].

Three consequences for specs, found writing the NEC IR and Wiegand specs (2026-12-06)
[Measured: test_nec.ml, test_wiegand.ml]:

- **Window values.** At ÷1 the clock reads v in the (v + 1)th cycle after its reset, so
  an interval of k cycles is `at (k - 1)`. At ÷N it reads v after v ticks: v·N cycles
  when the reset came on a tick-aligned cycle (an edge that fired on a window did), and
  up to N − 1 cycles fewer after a reset at a pin change. An interval of k ticks is
  therefore `at k` at ÷N (`Protocols.ticks ~prescale k` gives the right value).
- **A window value lasts N cycles.** A self-loop on an `at` window fires on each of the N
  cycles unless its action resets that clock or makes its guard false (the NEC sample
  shifted one bit 8 times). Self-loops that set a pin are harmless; ones that shift,
  count or push need a reset (the NEC receiver times its sample on clock 1 and resets it).
- **The first 2 cycles after an edge count at the old rate.** The edge at cycle t loads
  the new header at the end of FETCH beat 1 (cycle t + 2), so cycles t + 1 and t + 2 still
  use the old record's prescaler and the new one applies from t + 3. A clock reset by an
  edge from a ÷1 location into a ÷N one therefore starts the new rate at 2, not 0: from
  ÷1, `after 4` fired 12 cycles after the edge into ÷8, and 32 from a ÷8 location (the exact
  count depends on `pre`'s phase) [Measured:
  test_microwire.ml]. Give such a window a margin of 2, or reset the clock in the new
  location's entry action (beat 4: the new rate applies).

A pin change seen during FETCH is judged by its age **in ticks** (EVAL above; R1 and R1b,
2026-12-06), so at ÷N it is judged at the clock value it was seen at, and a clock reset by
such an edge counts from the change to within one tick [Measured: test_change_age.ml;
formal P17, P18]. Until then the age was in cycles and the change was judged up to 5 ticks
early; the specs written before that avoid entering a location just before a change it
times (the NEC receiver's sample is a self-loop); they were left as they are.

Stress role, per edge: 0 fire as soon as the guard holds, 1 only when the clock
equals `lo`, 2 only when it equals `hi`, 3 random (below). Clock select 3 reads clock 2.

Stress mode 3: once the guard holds inside the window, the edge fires on each eligible
cycle with probability 1/16 (`lfsr[3:0] == 0`), and is forced at `hi`. The firing point
is therefore a **truncated geometric distribution**: earlier eligible cycles are more
likely, and all remaining probability is concentrated at `hi`.

## Pins

Inputs pass a 2-flop synchroniser. A pad level is guaranteed to be seen only if it is
held for at least **2 core-clock cycles**; a change is seen 2 or 3 cycles after the pad
(sampling phase), so logged timestamps are exact to the synchronised change and within
+0/+1 cycle of the pad. Shorter pulses may be seen or missed.

**Half-cycle sample (WO-3.3, 2026-12-04).** Each pad is also sampled on the falling clock
edge, in the chip wrapper (`pins_hn`, a core input), then passes one rising-edge flop like
the synchroniser's first. `pins_h` is the result, aligned with `pins_s`: the pads half a
cycle before the sample that `pins_s` holds. Only the bit lanes use it (Manchester
receive). A device that changes its pins on rising clock edges gives `pins_h = pins_s`.

During FETCH each pin keeps one `changed` bit, the age of its first change, and a
`multi` bit set when the pin changes again before EVAL (including a change in the first
EVAL cycle on a pin whose `changed` bit is already set). In EVAL every cycle is judged on
its own, so `multi` can only arise from FETCH.

A pin is **relevant** if it is in the location's `watch` mask or in the `chg_mask` of
any valid edge. On the first EVAL cycle, if `multi & relevant != 0`:
- every edge whose `chg_mask` includes such a pin is **suppressed** (cannot fire);
- an **AMBIGUOUS** violation is logged, whether or not another edge fires, with the
  timestamp of the **second** change on the lowest such pin (each pin keeps a 3-bit
  second-change age, like the first-change age);
- then the location's policy applies: halt or recover as usual; under continue, the
  lowest non-suppressed true edge (if any) fires in the same cycle.

`multi` is set only during FETCH, judged only on the first EVAL cycle after it, then
cleared; self-loops do not refetch, so AMBIGUOUS is logged at most once per fetch, even
under continue. `multi` on a pin that is not relevant is ignored. Level-only guards (`pin_mask`) are
unaffected, since they read the current level. A spec that must react to a pulse
shorter than the 5-cycle FETCH on a relevant pin will see AMBIGUOUS, never a silent
wrong edge: specs should allow at most one change per relevant pin per FETCH.

Pin source select (host CSR, 3 bits per pin): the value of pin p is `src(p)` of
0 `pout[p]`, 1 lane 0 `out`, 2 NOT lane 0, 3 lane 0 AND `pout[p]`, 4 NOT lane 0 AND
`pout[p]`, 5 lane 1, 6 NOT lane 1, 7 lane 1 AND `pout[p]`. The enable is always
`poe[p]`. Then the output stage: for open-drain pins (host mask) the pad is driven low
when the value is 0 and `poe = 1`, and released otherwise.

Reaction time: a pin change at the pad is seen 2 cycles later (`pins_s`); an edge that
fires on it changes `pout` the cycle after. Pad to pad: 3 cycles plus the output pad.

**RX group per edge (G2, 2026-12-11, back in batch 4).** An RX shift takes its group from entry `rx_pin` of the RX map (8
entries {width 1:0, base 2:0}, CSRs 0x30-0x37) when that entry has a width; the reset map is one pin each, so a spec that
never writes it behaves as before [formal P26].

**Inverted and running-parity receive (batch 4).** CONFIG2 bit 2 `rx_inv` inverts the pins before the RX group is taken, so
pins a narrow group does not read still shift in as 0; pin guards, changes and logs are not inverted. CONFIG2 bit 3
`par_run` makes flag 6 the parity of every bit shifted since the last `start`, `crc_init` edge or committing push (bits shifted in
that same cycle do not count), instead of the parity of `rx_sr`'s 8 bits [formal P16].

**Digest (batch 4; CSRs 0x38-0x3B, little-endian).** 32 bits, 0 after `start`. In each cycle with a taken edge or a
violation, d := step^20(d xor (w << 12)), where w = {taken, violation, kind 1:0, edge 1:0, location 5:0, pins 7:0} (20
bits) and step is one Galois shift of x^32 + x^22 + x^2 + x + 1. Equal runs give equal digests; different runs collide with
probability about 2^-32 [Estimate: a linear code, so not for errors chosen by an adversary]. The four bytes are not latched
together: read it stopped.

**Tripwires (batch 4; CSR 0x3C bits 3:0, sticky; CTRL bit 3 or reset clears).** 0: a pin is
driven while the role is Check; 1: an open-drain pin is driven high; 2: an illegal phase or FETCH beat; 3: a FIFO count out of
range. Formal P27 proves none can set, so a 1 on silicon is a fault.

**TX underrun (batch 4; CSR 0x13 bit 4, sticky, CTRL bit 3 clears).** Set by an engine load from an empty TX FIFO or a lane's load with
no byte to take [formal P29]. What is sent does not change.

## Coverage

With `cover_en`, every taken edge updates `{cur_loc, edge}` in a 1-port SRAM:
count + 1 (saturating at 255), and min/max of the edge's `v_k` (saturated to
12 bits). The update is a read in stage S1 and a merged write in S2. If an edge fires
while S1 is busy: the same address is merged, a different address is dropped and
`cov_overrun` is set.

Coverage collected while `cov_overrun` is set (or the coverage drop count is non-zero)
is incomplete: counts and min/max are lower bounds.

## Trace (version 2, V1; approved by the owner 2026-12-22)

The violation log holds 4 entries, so recording an unknown bus depends on how fast the host reads. Trace mode writes
pin changes into the coverage SRAM instead: 256 entries with exact times, and no host traffic while it runs. It works
beside any spec in any role and changes nothing the engine does.

**Registers.** All are free in version 1.

| CSR | Contents |
|---|---|
| 0x2D CONFIG2 bit 5 | `trace_en` |
| 0x2D CONFIG2 bit 6 | `trace_wrap`: 0 stop when full, 1 keep the newest 256 entries |
| 0x2E (read/write, reset 0xFF) | `trace_mask`: the pins whose changes make an entry |
| 0x2F (read) | `trace_ptr`: entries written, modulo 256 |
| 0x3C (read) | bits 7 and 6, `full` and `wrapped` (at 0x3D before V3; bits 3:0 are the tripwires): `full` at least 256 entries written, `wrapped` more than 256 |

The host writes these three settings only while the engine is Idle. `trace_en` is latched at an accepted `start`, which
also clears `trace_ptr`, `full` and `wrapped`, traced run or not.

**An entry** is `{delta 24, pins 8}`, with `pins` in bits 7:0: the levels of all 8 pins (`pins_s`, whatever the mask) and
the cycles since the entry before. Entry k is at address k mod 256.

**Each running cycle** of a traced run, with `gap` the cycles since the last entry:

```
first  = the run's first cycle (the one after the start)
change = not first and ((pins_s xor pins_q) & trace_mask) != 0
marker = not first and gap == 2^24 - 1
if first or change or marker:
    write {first ? 0 : gap, pins_s};  gap = 1
else
    gap = gap + 1
```

- **The baseline is entry 0.** Every accepted `start` of a traced run writes it, always, with delta 0 and the levels in the
  first cycle. There is no status register for it. A change in the first cycle is part of it.
- **`delta` is a difference of cycle numbers.** Entries decided in cycles t and t + 1 give delta 1, so `gap` restarts at 1,
  not 0, and a reader adds the deltas as they are. Only entry 0 has delta 0.
- **Marker or change** is not stored. A reader compares the entry with the one before, under `trace_mask`: equal is a pure
  marker, different is a change, also when delta is 2^24 - 1. Entry 0 makes this possible for the first marker.
- **A marker** keeps the time exact on a quiet bus: about every 0.42 s at 40 MHz. A change in the marker's cycle
  shares its entry, so one cycle never needs two writes.
- **Nothing is lost at any pin speed**: one entry per cycle is possible, and the port takes one write per cycle.
- **The end.** The cycle of a `stop`, or of a violation that halts, is still a running cycle and is recorded.
- **A `start` while running** begins a new trace at entry 0. The old one is gone.

**Full.** With `trace_wrap` 0 nothing is written after entry 255. Each later change counts in the coverage drop
counter (CSR 0x24) and sets `cov_overrun`; markers do not count. With `trace_wrap` 1 the newest entry replaces the oldest.

**Reading.** Only while Idle, through the coverage space (space 2: address k x 4, little-endian). `full` = 0: entries 0 to
`trace_ptr` - 1. `full` = 1: 256 entries, the oldest at `trace_ptr`. The time of an entry is the sum of the deltas
after the oldest one. The oldest entry's own delta is not used: it is 0, or it counts from an entry that is gone.

**The write is staged by one cycle**: what cycle t decides is written in t + 1. If a run's last
cycle decided an entry, a coverage access in the cycle after it is refused (`host_err` cause 2; a read's data is then
not valid), as for the coverage pipeline.

**Trace or coverage, not both.** They share the SRAM port. A `start` with `trace_en` and `cover_en` both set is refused
(`host_err` cause 4). During a traced run `cover_en` has no effect. A `start` that turns trace on has
`cover_en` 0, so its own cycle updates no coverage either. Trace overwrites coverage counts, so clear them before the next covered run.

**Example 1.** Pin 0 only, `start` accepted in cycle 0, `stop` in cycle 5:

| Cycle | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---|---|---|---|---|---|---|
| `pins_s[0]` | 1 | 0 | 0 | 0 | 1 | 0 | 1 |
| event | start | first | | | change | change, stop | Idle |
| entry decided | | {0, 0} | | | {3, 1} | {1, 0} | |
| SRAM write | | | {0, 0} | | | {3, 1} | {1, 0} |

The fall in cycle 1 is in the first entry. The fall in the stop cycle is recorded. The rise in cycle 6 is not.

**Example 2.** A change near the marker limit, written here with 10 in place of 2^24 - 1. The pin is 1 in the first entry:

| The pin falls | Entries |
|---|---|
| 9 cycles after the first entry | {0, 1} {9, 0} |
| 10 cycles after | {0, 1} {10, 0} (one entry is both marker and change) |
| 11 cycles after | {0, 1} {10, 1} {1, 0} |

**Properties to prove.** (1) Until `full`, the entries are 1 + changes + markers. (2) The sum of the deltas plus `gap`
equals the cycles since the first entry. (3) Every other output is the same with `trace_en` 0 and 1, except coverage, its drop counter and `cov_overrun`, and the `host_err` cases above.

**Limits.** The trace starts and stops with the engine. Its times count from its own start and are not tied to
TIMESTAMP. A quiet bus still writes markers, so it fills the store in 107 s at 40 MHz; with `trace_wrap` 1 the markers
then push out older changes. The half-cycle samples (`pins_h`) are not recorded.

**Cost.** About 80 flip-flops, 2 % of the 4,303 on the version 1 chip, and no new SRAM [Estimate].

## Host access rules

| Access | Idle | Running |
|---|---|---|
| `start` | starts; latches role, `start_loc`, `recover_loc` | restarts at `start_loc`; latched changes dropped |
| `stop` | no effect | stops at the end of the cycle; both lanes reset (as the lane reset command); FIFOs kept |
| `recover_loc` write | takes effect at the next `start` | takes effect at the next `start` |
| Location-store write | done | **ignored, sets `host_err`** (cause 1) |
| Coverage write | done (ignored with `host_err` cause 2 while the coverage pipeline drains after `stop`) | ignored, sets `host_err` (cause 2) |
| Coverage read (`cov_re`) | done | ignored (read data 0), sets `host_err` (cause 2) |
| Lane configuration CSR write (`lane_we`) | done while the lane is Idle or Done | refused while that lane is Armed or Run, sets `host_err` (cause 3) |
| TX push / RX pop / log pop | done | done (the FIFOs are dual-access) |
| TX push while `rx_to_tx` (bridge) | refused, sets `host_err` (cause 6) | refused, sets `host_err` (cause 6) |
| Packet byte read / write (space 7, Packet mode) | done; a write inside the spec region is refused (cause 7) | done, through the store arbitration; same refusal |
| `spec_locs` write | done, clears `image_valid` | ignored, sets `host_err` (cause 1) |
| Any access during `clear` | ignored | ignored |

`host_err` is sticky until the host writes `err_clear` (CTRL bit 3); `host_err_cause`
keeps the first cause (1 store write while running, 2 coverage access while running or
draining, 3 lane CSR write while the lane is active, 4 start while the image is not
valid, 5 store or coverage access during the image check sweep, 6 TX push while
`rx_to_tx`, 7 packet write inside the spec region). The rule covers the lanes' configuration CSRs only; status, write-1-to-clear
and IRQ-enable bits stay writable.

`stop`: the engine's pins are released (`poe = 0`) and so are lane-sourced pins (their
enable is `poe`), so a stopped chip drives nothing. Both lanes go Idle: a partial RX byte
is dropped (and counted in that lane's RX drop counter), a partial TX frame is cut off
and its line released. The FIFOs keep their bytes.

A lane CSR write in the same cycle as the engine's GO for that lane lands (the lane was
not active yet), and the frame uses it: the lane reads `frame_bits` directly at its first
bit start (the cycle after GO at the earliest), and the registered values derived from
the bit timing CSRs are first used at the sample point, 2 or more cycles into the bit
(`div_int >= 4`). A write is therefore either refused (Armed or Run) or fully in place
before the frame starts.

## Image validation

The host validates format and compatibility; the chip permits execution only of bytes
whose read-back CRC matches the approved digest.

- Read-only CSRs: `format_version` (2 since 2026-12-02 and on the frozen chip; 3 on branch `v2` since V4; 4 on branch `v3` since the data table) and `caps` (lanes, edges per location, record
  bits / 16, locations). The host loader checks the image header (magic, format version,
  location count, caps required, CRC-32) against them and the CRC over the file **before
  writing anything**, and writes unused locations as zero records, so the image always
  covers the whole store.
- CRC: CRC-32 as zlib's `crc32` (IEEE 802.3, reflected, initial and final XOR all ones)
  over the **spec region** (Packet mode: the first 4 × `spec_locs` words; the whole
  store with the reset value 64), the words in address order, each as 16 bytes
  little-endian (byte 0 = bits 7:0). Packet space above it is not covered, so packet
  traffic never clears `image_valid`.
- `image_valid` is owned by the hardware; the host cannot set it. Any accepted store
  write clears it, and so does a `crc_expect` write.
- `verify` (idle only) starts a sweep: the chip reads the store one word at a time and
  feeds one byte per cycle into the CRC, 64 × `spec_locs` + 1 cycles (4097 for the whole
  store, about 0.1 ms at 40 MHz),
  with `image_valid` 0 meanwhile. At the end `image_valid` = (CRC == `crc_expect`).
- During the sweep the store belongs to it: host store writes and coverage accesses are
  refused (`host_err` cause 5, BUSY). A store write, a `start`, a `crc_expect` write or
  `clear` aborts the sweep and leaves `image_valid` 0; a refused coverage access does
  not abort it.
- `start` while `image_valid = 0` is refused and sets `host_err` cause 4. A refused start
  latches nothing (`role`, `start_loc`, `recover_loc` stay as they were).

## Host side (core ports)

`start` (role, `start_loc`, `recover_loc`), `stop` (see Host access rules; a `start` while running restarts the engine at `start_loc` and drops the pin changes latched so far; found by formal property P3); location-store and coverage writes are ignored
while running; TX push, RX pop, log pop. `irq` = RX holds at least `rx_wm` bytes (`rx_wm`
= 0 acts as 1, so any byte; 5 bits, CSR 0x1C), or TX holds at most `tx_wm` bytes while
`tx_wm_en` (5 bits, CSR 0x1D), or log
not empty, or halted on violation, or an entry with `irq_on_entry` since the last
`irq_ack`. FIFO heads are only defined when the FIFO is not empty.

## Limits and loss accounting

The TX and RX FIFOs are 16 bytes deep (version 4; 32 before), the violation log 4 entries (8 until version 3; review F2,
2026-11-14: TX / RX were 8; a log entry is 48 bits, so the log stays small and its overflow
is counted). The host SPI clock is at most
clk/8 (5 MHz at 40 MHz; clk/6 has no MISO margin in the worst phase, audit 2026-12-13). The host must drain RX at the protocol's byte rate; bytes it
does not take in time are dropped and counted.

Five saturating 8-bit drop counters count lost data, one event per source per cycle:
RX lane 0, RX lane 1, RX engine (a push into a full FIFO, a push into a full wait
buffer, and for a lane a partial RX byte dropped by `stop` or the reset command, or in
packet mode a byte that met a full write register or a full region), the
violation log (an entry into a full log), and coverage (an update dropped while S1 is
busy). They are not cleared by `start` (the overflow bits are); only `drop_clear` clears
them. `tx_collision` (sticky, cleared by `err_clear`) is set when the engine and a lane
pop the TX FIFO in the same cycle.

**Shortest pulse set by an edge and cleared by an entry action = 5 cycles.** An output
that an edge action sets and the next location's entry action clears lasts the 4-cycle
FETCH plus one cycle. A pulse set by an entry action and cleared by a timed self-loop edge
(an internal transition: no fetch) is set in single cycles instead. 10BASE-T link pulses
(`eth10_tx`) use the second form since 2026-12-05: `lpw` 6 gives 100 ns at 40 MHz, the
nominal width [Measured: test_eth10.ml; lpw 5 / 7 give 75 / 125 ns], so this limit no
longer applies to 10BASE-T. Receivers must accept 0.6 BT to 2.0 BT [Source: UNH-IOL 10BASE-T
Embedded MAU Test Suite v5.3, test 14.2.4, citing IEEE 802.3-2008 14.3.1.3.2 and Figure
14-12]; the transmit template's time points (Figure 14-12, 14.3.1.2.1) were not checked,
and the waveform at the connector depends on the board's TD network.

### Protocol limits (WO-4.1 specs)

What a spec could not say directly, and how it got around it. The plan adds RTL for a
limit only when three or more protocols hit the same one; the count is in the last column.

| Limit | Hit by | Workaround | Count |
|---|---|---|---|
| No parity flag | PS/2 (device and monitor); LIN (PID parity); SWD (request parity, 32-bit data parity); Wiegand (parity over bits 1-13 and 14-26, across bytes) | flag 6, the parity of `rx_sr` (2026-12-05), serves byte parity (UART 8E1/8O1); PS/2 still uses two locations per data loop; LIN, SWD and Wiegand: the host computes the parity it sends and checks the parity it receives (the SWD specs push the data parity bit as a byte) | 4: **byte parity done (flag 6)**; parity over bit subsets stays with the host |
| No adder (checksums) | LIN (checksum: inverted sum with end-around carry) | the host computes and checks it | 1 |
| One data flag per guard | JTAG host (last bit of the last byte: `cnt == 0` and TX empty); SWD host (header bit and TX empty; `cnt == 0` and TX empty at a byte load) | branch into separate locations first (JTAG: on TX empty at the byte load; SWD: header decoded before the wait for the request byte), or rely on edge order (SWD: a rise on `cnt != 0` first, then a rise that waits for TX not empty) | 2 |
| RX pushes whole bytes only | JTAG monitor (a scan not a multiple of 8 bits leaves its last bits in `rx_sr`); SWD (the 3-bit ACK and the parity bit each take a byte); Wiegand receiver (26-bit frames) | **lifted by the partial push (R2, 2026-12-06)**: the JTAG monitor pushes a scan's last bits when it ends (not at a pause), SWD's ACK and parity bits arrive right-aligned, Wiegand ends a frame with its last bits left-aligned and no repeated byte [Measured: test_jtag.ml, test_swd.ml, test_wiegand.ml] | 3: done (R2) |
| An engine-made clock edge after a location change needs 6 cycles | JTAG host, SWD host (half period >= 6: 3.3 MHz at 40 MHz; 5 fails) | one location per clock period, the other edge a self-loop. Fetch-ahead (versions 1 and 2) brought it to 3; removed in version 3 (Entry time) | 2 |
| No TX FIFO level flag or end marker (a frame's end is known only from TX empty); **lifted by the frame-end mark (R3, 2026-12-06)**: JTAG, DMX512, SENT and I2S end a frame on a marked byte, so frames can be pushed back to back [Measured: test_tx_mark.ml, test_jtag.ml, test_dmx.ml, test_sent.ml, test_i2s.ml]; the old workarounds remain for unmarked hosts | JTAG host (the last-byte decision reads TX empty, so a host that falls behind ends the scan early); SWD host; DMX512 transmitter (a packet ends when the TX FIFO stays empty); SENT transmitter (two frames pushed together run as one, no sync between); I2S transmitter (SCK stops when the FIFO is empty at a frame end) | SWD: a rise that needs a byte waits for it (SWCLK stretches) [Measured: test_swd.ml]; JTAG: the host must push the whole scan before the engine reaches its last byte; DMX: marks between slots are legal, so the spec waits up to `mtbs` for the next byte and the host ends a packet by pausing longer [Measured: test_dmx.ml]; SENT: the host pushes the next frame after the previous one has started its pause [Measured: test_sent.ml]; I2S: the host keeps the FIFO fed | **5: above the plan's threshold (owner decision; R3)** |
| 64 locations | SWD host (51), SWD monitor (42) | none needed yet. **Built on branch `limits` (X1, 2026-12-12, not hardened):** 127 locations (7-bit targets, 127 = no edge), two 1P_512x64 + one 1P_512x32 in a new floorplan (gen_config.py); directed tests, 10 mutants, all proofs [Measured]. Harden 20 keeps 64 | 1 |
| One automaton and two lanes | protocols needing two independent state machines at once (full-duplex with unrelated timing) | the lanes cover the receive side (`with_uart_rx`, `test_lane_plus_engine.ml`); a second engine needs new semantics, model and proofs. **Dropped (owner, 2026-12-12)** | 0 |
| One RX pin group per chip (R8) | a spec that must receive on two different pin groups in one frame | one group per loaded spec (the host sets it). **Built on branch `limits` (G2, 2026-12-11, not hardened; in batch 4 and the frozen chip, 6bd1895, 2026-12-19):** a group per edge through the RX map (CSRs 0x30-0x37, indexed by the edge's rx_pin; no edge-word bits); test_rx_map.ml, 6 mutants, P26 [Measured] | 0 |
| No byte comparison | NEC IR receiver (inverted address and command bytes) | the host compares them; version 2: `nec_rx_v2` (V3) | 1 |
| No period-to-value conversion (a pulse's length coding one of many values) | SENT receiver (16 values per nibble) | the monitor checks the timing only; the transmitter picks the period through a 15-location tree on the nibble's bits, one of 16 leaves timing it [Measured: test_sent.ml]; decoding is left to another receiver or the host | 1 |
| 16-bit clocks (1.6 ms at ÷1 and 40 MHz) | NEC IR (a 9 ms leader, 40 ms between frames), Wiegand (pulse interval up to 20 ms, frame end after it) | the prescaler: ÷64 (1.6 us ticks) at 40 MHz; see the three consequences under Prescaler | 2 |

### Protocol limits found by the held-out exercise (WO-4.2, 2026-12-07, RTL frozen at 93af691)

Six protocols the owner chose (docs/notes/HELDOUT.md): DALI, SDI-12, DShot600, Philips RC-5, Sony
SIRC, HD44780. All six were expressed in Drive and Check; nothing was impossible. Counts include the
WO-4.1 hits above where the limit is the same.

| Limit | Hit by | Workaround | Count |
|---|---|---|---|
| The bit counter loads only 7 or 8 | RC-5 (14-bit frames), SIRC (4- and 7-bit tail bytes of 12-, 15- and 20-bit frames) | transmitters pack 7 + 7 bits or decrement on both edges of a bit (4-bit tails) or once more on a byte's first bit (7-bit tails); RC-5's monitor pushes the last 5 bits with R2 and checks the frame length on clock 1 (both endings are seen 28 half bits after S1's middle); SIRC's monitor checks the exact bit count at the frame's end [Measured: test_rc5.ml, test_sirc.ml] | 2 |
| One pin per edge (send_bit drives one pin, an rx shift samples one) | HD44780 (4-bit bus: D7..D4 set by 4 edges and captured by 4 shifts, one location each) | the writer takes about 25 cycles to set a nibble (harmless); the monitor needs the data held about 25 cycles after E falls (the datasheet needs 10 ns), so it cannot capture a bus at the minimum hold; a parallel bus wider than a nibble would be worse [Measured: test_hd44780.ml] | 1 |
| RX shifts the pin level only (no inverted shift or inverted engine pin; pin_src inverts lanes only) | SDI-12 (negative logic: TX and RX bytes inverted), RC-5 and SIRC monitors (the bit is the inverse of the level at the sample) | the host inverts the bytes (one XOR); parity flag 6 is unchanged by inverting 8 bits | 3 (host workaround is trivial) |
| One clock window per guard | HD44780 monitor (tAS on clock 2 and tcycE on clock 1, or the busy time on clock 0, at the same E rise) | edge order: a change edge first, then an early-rise edge on clock 2 to a violation location, then the edges that take the rise with their own window [Measured: test_hd44780.ml, exact thresholds] | 1 |
| An engine-made edge after a location change needs 6 cycles | HD44780 writer (tAS of 2 cycles: an [at] that never fired; now [after], so tAS is at least 6 cycles, 150 ns, above the 40 ns minimum) | [after] instead of [at] | 3 with JTAG, SWD (harmless here) |
| Entry actions cannot command a lane (compiler rule) | DShot monitor (GO for the RX lane) | GO on the edge into the waiting location | 1 |
| One byte comparison (flag 7 against match_addr) | SDI-12 monitor (the command's '!' found; the response's CR LF cannot be, so its end is a 1.66 ms pause) | as described; version 2: `sdi12_monitor_v2`, `sdi12_recorder_v2` (V3) | 2 with NEC (no comparison at all there) |
| 16-bit clocks | DALI (4 Te = 66667 cycles at ÷1), SDI-12 (15 ms), RC-5 (28 half bits on clock 1) | the prescaler (÷8, ÷64) | 5 with NEC, Wiegand (the prescaler is the RTL answer, already in) |

Not limits: the 4-bit CRC of DShot is the remainder mod x^4 + 1, so the RX lane checks it in
hardware in residual mode; RS of the HD44780 rides on the R3 frame-end mark; SDI-12's even parity is
flag 6. Recovery after a violation needed care in four specs (DALI, SDI-12, DShot, HD44780: wait for
an idle gap or a long high before re-arming; resync flushes partial bytes with R2).

The compiler now refuses duplicate location names (an edge to a duplicated name went to
the first one; three such bugs in the SWD specs, 2026-12-05). A restart releases the
engine's pins for the entry fetch, so a clock the engine drives needs a pull-down (SWD:
with a pull-up the restart made a rising edge) [Measured: test_swd.ml].

Not done in this session (scope, not an engine limit): NEC repeat codes from the transmitter
(the receiver accepts them). PS/2 host to device was done in batch 2 (test_ps2_h2d.ml).

#### Batch 2 (19 protocols, the owner's list, 2026-12-07, RTL still 93af691)

All 19 were expressed in Drive and Check (docs/notes/HELDOUT.md, batch 2 table and summary).
Counts are batch 2 hits; "with" adds earlier ones.

| Limit | Hit by | Workaround | Count |
|---|---|---|---|
| No CRC or sum over framed bytes (lane CRCs are bit-serial over every clocked bit; no adder) | SMBus PEC (ACK bits between bytes), Modbus CRC-16 (start / parity / stop bits), DHT22 checksum (a byte sum) | the host computes and checks; the engine frames and pushes [Measured: test_smbus.ml, test_modbus.ml, test_dht22.ml] | 3 |
| One pin per edge | QSPI (nibbles), SD 4-bit data, LPC LAD[3:0] | four locations per nibble: slower clocks than the bus allows | 3 (with HD44780: 4) |
| No RX FIFO flush on a violation | EM4100, SMBus, Modbus, ARINC 429, CEC monitor | the host takes the last N bytes per IRQ or rejects by CRC; TX can drop a frame's rest by loading up to the R3 mark (CEC initiator after a NAK) | 5 |
| Flag 6 covers 8 bits | 1553 (17-bit parity), ARINC 429 (32-bit parity), EM4100 (5-bit row parity) | two location families per byte (1553, ARINC: 21 and 33 locations); EM4100's rows are the host's | 3 |
| The bit counter loads only 7 or 8 and only counts down | EM4100 rows of 5, quadrature position, DHT22's 5 bytes | location families; every quarter step pushed for the host to count | 3 (with RC-5, SIRC: 5) |
| One RX operation per edge | quadrature (shift A, shift B, push: 3 locations, ~15 cycles per state) | changes closer than that are consumed unseen: a maximum count rate | 1 |
| External clock faster than the engine follows | LPC LCLK (33 MHz), RMII REF_CLK (50 MHz) | timing from the engine's own clock; the pins sampled at fixed offsets | 2 |
| TX bytes cannot be replayed | ISO 7816 (character repetition after an error signal), EM4100 (the tag repeats its frame) | the host pushes again | 2 |
| No comparison on TX bytes (flag 7 compares rx_sr only) | CEC (a broadcast's ACK sense follows the header's destination) | one spec per sense | 1 |
| A watched change in the same cycle as a taken edge is consumed, not UNEXPECTED | QSPI (CS rise) | explicit edges for such pins first | 1 |
| The clocks count 2 cycles at /1 when a /1 location's edge enters a prescaled one (Prescaler, above) | MicroWire busy poll | [after] with a margin [Measured: test_microwire.ml] | 1 |
| Static open-drain mask, two lanes, one lane command per edge, compiler recover over-approximation, no TX underrun flag | I3C; SD; RMII; SD; ARINC 429 | as noted in each test header | 1 each |

Not limits: 16-bit windows (PS/2's 2 ms wait, CEC's 2.4 ms bits) are covered by the prescaler; the
engine drops a NAKed frame's rest by loading up to the R3 mark; the R2 partial push carries 1- and
7-bit fields (CEC EOM / ACK, EM4100's last 7 bits; MSB-first partial bytes are left-aligned).
Recovery after a violation needed a quiet rule in seven monitors (1553, ARINC 429, EM4100, DHT22,
CEC, Modbus, PS/2 inhibit): wait for an idle gap longer than any gap inside a frame before taking a
new start.

Two more things learned in batch 4 (2026-12-06): a pin change is not kept for the next
EVAL cycle, so an edge that needs a change and a flag that turns true one cycle later
(a lane's registered `done`) waits for the next change: the HDLC transmitter starts its
closing flag on the done flag alone [Measured: test_hdlc.ml] (lifted by M1, batch 3,
2026-12-09: with `keep_chg` the change is kept until used, and the HDLC transmitter now
waits on the fall and the done flag; see Kept changes); and a spec that enters a
location just before a timed edge should not chain two FETCHes (R1b, MDIO).

Frame boundaries on receive: the DMX512 receiver raises the IRQ on entering its
mark-after-break location; the previous packet's slots are then all in the RX FIFO and
the next packet's first slot is at least 11 bit times away, so the host drains one
packet per IRQ [Measured: test_dmx.ml].

### Pending RTL changes (one batch before the 2026-12-13 freeze)

Owner decision (2026-12-06): collect every bug and limit that needs RTL here, finish the
WO-4.1 protocols, then make one RTL change (model, RTL, proofs, mutants, one harden)
before the freeze. Add each new item the day it is found, with its evidence.

| # | Item | Kind | Found by | Proposed change | Status |
|---|---|---|---|---|---|
| R1 | Change age subtracted in cycles from a tick-valued clock: at /N a pin change seen during FETCH is judged up to 5 ticks early (should be at most 1) | bug (semantics) | NEC receiver, a surviving planted bug (test_nec.ml, 2026-12-06) | at /N subtract 1 tick when a tick fell in the last `age` cycles (`pre`'s low bits below `age`), at /1 subtract `age` as now; SEMANTICS/ENGINE EVAL rule, model, RTL, a proof that v_k at /N is the clock when the change was seen | done (aa55b59): model, RTL, test_change_age.ml, P17, 2 mutants |
| R1b | A clock reset by an edge whose change was seen during FETCH happens when the edge fires, up to 5 cycles after the change, so the next window on that clock is late by the change's age | semantics gap (same mechanism as R1) | MDIO monitor: a fall in a FETCH reset clock 0 3 cycles late and the next minimum-low check failed (test_mdio.ml, 2026-12-06) | reset such a clock to the change's age (in ticks at /N, as R1) instead of 0; do with R1 | done (aa55b59): P18 (k-induction, EVAL lemma), 2 mutants |
| R2 | RX pushes whole bytes only | limit at 3 (JTAG, SWD, Wiegand) | WO-4.1 specs | a partial push (rx_sr with a bit count), or a push op that left-aligns the bits shifted since the last push | done (8dfade5): partial push, test_partial_push.ml, P19, 5 mutants; Wiegand, SWD, JTAG use it |
| R3 | A frame's end is known only from TX empty (no TX level flag, no end marker) | limit at 5 (JTAG, SWD, DMX512, SENT, I2S) | WO-4.1 specs | a 9th TX FIFO bit marking a frame's last byte, read as a flag (a host push with the mark: TX address bit 15) | done (80d0004): TX address bit 15 (not odd: bursts auto-increment), test_tx_mark.ml, SPI test, P20; JTAG, DMX, SENT, I2S use it |
| R4 | f_flag6 wire rename (formal P16 name only, no logic) | proof plumbing | regression on 3e11707 | already in local commit a5afafc; goes out with the batch | done (a5afafc), goes out with the batch |
| C1 | project.v says "The engine's clear is synchronous: after rst_n goes high, clear stays high for two more cycles"; since B1 the core flops reset asynchronously | comment only | spex-findings-vs-repo, F-10 (2026-12-17) | reword the comment in harden/src/project.v, then sync_root.py; a push starts a harden, so take it along with the next chip change | done on `pd/rtl-batch4` (2026-12-18, not hardened) |

**Batch plan (owner: R1, R1b, R2 and R3 together, 2026-12-06).** The header (64 bits)
and edge (112 bits) are full, so nothing gets a new field; each item uses an encoding no
spec uses today (checked: no push has `rx_pin` ≠ 0, no guard uses flag 0 inverted).

- **R1, tick ages.** Each pin gets a second 3-bit age that counts prescaler ticks (the
  clocks' increment enable) instead of cycles; at /1 it equals the cycle age. The window
  adjustment (`lo + age`, `hi + age`, precomputed in 17-bit registers, as today) uses the
  tick age; log timestamps keep the cycle age. The existing boundary handling stays and
  gets tests with tick ages: `lo = 0` passes when the clock is below the age (the old
  floor at 0, the entry-reset case), `hi = 0xFFFF` is not overflowed (17 bits) and a
  saturated clock is judged as saturated. Rule: a change is judged against the clock value it had
  when it was seen. Cost: 24 flops and 8 small incrementers, off the EVAL path.
- **R1b, reset to the change's age.** When the winning edge waited on a change, a clock
  it resets reads that edge's tick age (0 for an edge without a change, as now), so the
  next window counts from the change. Cost: a 4:1 mux of 3 bits selected by the winner,
  beside the existing reset-mask mux on the clock's input. Timing risk: low to moderate.
- **R2, partial push** (`rx_op = push`, `rx_pin = 1`). A 4-bit count of shifts since the
  last push (saturating at 8) and the last shift's direction. The partial push pushes
  the bits shifted in since the last push as if zeros were shifted in until the byte was
  complete (MSB-first: `rx_sr << (8 - n)`; LSB-first: `rx_sr >> (8 - n)`), and nothing
  when n = 0. Any push clears n. The aligned byte goes into the existing one-cycle engine
  push stage, so the RX FIFO timing is unchanged. Cost: about 5 flops and an 8-bit
  shifter, off the EVAL path. Specs: Wiegand (no repeated byte), SWD ACK and parity, JTAG
  scan tails.
- **R3, frame-end mark.** The TX FIFO becomes 9 bits wide (32 flops); a host write to the
  TX space with address bit 15 set pushes a byte marked as its frame's last. Not an odd
  address: the SPI address auto-increments in every space, so a burst at 0 already
  writes odd addresses. The host writes a frame's body at 0 and its last byte as a
  one-byte write at 0x8000 (host_spi doc, spi_host.ml, docs/info.md, the MicroPython
  library). A register `tx_last` takes the mark on each engine load (0 for an
  empty-FIFO load); lanes and the bridge ignore it. Guard encoding: flag 0 inverted reads
  `tx_last` ("the byte in tx_sr is its frame's last"); the opposite polarity comes from
  edge order, and the compiler refuses `not_flag Flag.tx_last`. To stay off the EVAL
  path, each edge's flag input 0 becomes `~(code0_inv & tx_last)` from registers, so
  `mux ^ inv` is unchanged. Specs: DMX and SENT (frames end on the mark, not on a pause),
  JTAG host (last byte), I2S (stream end).
- **R4** goes out with it.

Order of work (each step: model first, then RTL, lockstep `dune test` green):
1. ENGINE.md rules and a DECISIONS entry for the changed EVAL rule (R1, R1b).
2. R1 + R1b in model and RTL; a test where a change lands in a FETCH at /8 and /64 (the
   NEC 2T case: judged right without the self-loop workaround) and the MDIO back-to-back
   FETCH case; formal P17 (at /N the judged value equals a ghost snapshot of the clock at
   the change) and P18 (after such a reset the clock equals the ticks since the change).
3. R2 in model and RTL; Wiegand, SWD and JTAG specs use it; P19 (the pushed byte is the
   aligned value).
4. R3 in host SPI, model and RTL; DMX, SENT, JTAG and I2S use it; P20 (`tx_last` is the
   mark of the last loaded entry).
5. Mutants for each (at least two per item), vacuity mapping, then the full regression:
   prove (21 groups), lanes, vacuity, mutation, core and chip replays, cocotb.
6. One push and harden 11. Pass marks as before. On a miss, read the worst path: if it
   runs through new logic, drop that item and re-harden once; the freeze leaves time for
   one retry, not two. If the worst path does not point at one item, keep the bug fixes
   (R1, R1b) and drop R3, then R2: those lift limits that have workarounds.

Schedule (owner, 2026-12-06): 12-06 to 12-08 R1 + R1b, then R2, then R3, each model
first with `dune test` green; 12-09 the full regression (most of a day); 12-09 or 12-10
push and harden 11; 12-11 to 12-12 the one retry, if needed. After each item, local
timing: `synth/sta/run.sh out/spex_core.v <tag>` (yosys + OpenSTA, slow corner, no
wires; baseline before the batch: worst path 14.21 ns, slack 6.38 ns at 20.8 ns); a path
through new logic near the top of the list is the warning sign. Lockstep's random
programs generate flag 0 inverted, so once the model has `tx_last` they exercise it; the
compiler pads with all-zero edges (`valid = 0`), never flag 0 inverted.

**Batch 2 plan (owner's list, 2026-12-08; proposed, not approved yet).** Four items from
the WO-4.2 limits, built on c2705be (lane push stage, harden 14: 61.3 MHz slow, 3 SRAM
output cap violations to fix in config at the next harden). The edge and header are still
full, so each item uses an encoding no spec emits today (checked 2026-12-08: `rx_pin` is 0
whenever `rx_op` = none; a push uses only `rx_pin` bit 0; no spec reads flag 14, lane 1
`sync_hit`; CONFIG bits 7:6 and CSRs 0x0E, 0x0F, 0x1F, 0x29.. are free) or a host CSR.

| # | Item | Encoding | Cost / risk |
|---|---|---|---|
| R5 | RX frame commit (limit at 5) | CONFIG bit 6 `rx_commit`. A push with `rx_pin` bit 1 commits: the host sees RX bytes only up to the last commit (`rx_empty`, the head, the watermark count committed bytes; `rx_full` counts all). A logged violation drops the uncommitted bytes (the write pointer goes back to the commit pointer in the log-write cycle). A partial push with nothing shifted and bit 1 commits only. Lane bytes in the RX FIFO are committed by the engine's commits. Off: the commit pointer follows the write pointer (today's behaviour). | a 6-bit pointer, a compare, a mux; low |
| R6 | General counter (limit at 5) | CSRs 0x0E `cnt_a` (reset 7) and 0x0F `cnt_b` (reset 8): `cnt_op` 2 loads `cnt_a`, 3 loads `cnt_b` (the reset values keep every spec as it is). CONFIG bit 7 `cnt_updown`: `cnt_op` 1 decrements, 2 increments, 3 loads `cnt_b` (quadrature position). `cnt` readable at CSR 0x29. Not from the edge word: no free bits for a value. | two 8-bit CSRs, a +1 beside the -1; low |
| R7 | Byte CRC / checksum unit (limit at 3) | CSR 0x1F `crc_cfg` {src 2 (0 engine RX pushes, 1 engine TX loads), mode 1:0 (0 off, 1 CRC-8 poly 0x07 init 0 MSB first: SMBus PEC; 2 CRC-16/Modbus, reflected 0xA001 init 0xFFFF; 3 8-bit sum)}. Re-initialised by `start`, by every commit (R5) and by an edge with `rx_op` = none and `rx_pin` bit 2. While mode != 0, flag 14 reads `crc_good`: the CRC modes, register = 0 after the check bytes (the residue); the sum, the byte before the last equals the last byte (DHT22). Value readable at CSRs 0x2A-0x2B. | a 16-bit register, a byte-wide update (8 unrolled steps, off the EVAL path: it takes the staged push byte); moderate |
| R8 | Multi-pin shift and drive (limit at 4) | TX, per edge: an edge with `send_bit` and `rx_op` = none takes its group width from `rx_pin` bits 1:0 (0: 1 pin, 1: 2, 2: 4): pins `tx_pin` + i get `tx_sr[i]`, and `tx_op` 3 in that edge shifts by the width. RX, per CSR (no free edge bits with a shift): CSR 0x2C `rx_group` {width 4:3, base 2:0}: a shift of pin `base` takes pins `base` .. `base` + w - 1 (pin `base` + i is bit i of the group; LSB-first puts the group at the top of `rx_sr`, MSB-first at the bottom). Groups do not wrap past pin 7. MSB-first nibble TX: the host swaps nibbles. | 8-bit muxes on the TX pin and both shift paths, next to the old critical path; timing check needed |

| M1 | A pin change is lost if no edge uses it in its arrival cycle (HDLC: change, then a flag a cycle later) | musts plan Phase 2 | working plan, not published | CSR 0x2D CONFIG2 bit 0 `keep_chg`: an unused unwatched change stays visible until an edge uses it or the location is left (see Kept changes; S52) | done (batch 3, 2026-12-09, local): model + RTL, test_keep_chg.ml (5 sweeps), HDLC workaround removed, SPI test, P23, 7 mutants |
| M2 | `rst_n` drives the falling-edge pin register and `clear` directly (half-cycle worst path; unsynchronised release) | musts plan Phase 2 | harden 18 STA | 2-flop synchronizer in project.v: async assert, release 2 cycles after rst_n rises; pins_hn reset from it | done (batch 3, 2026-12-09, local): synth/reset_sync/run.sh (4 mutants), chip vectors wait 2 cycles after release |

Order: R5, R6, R7, R8 (value per gate first; R8 last, so a timing miss drops only R8).

Status (2026-12-08, on c2705be, not committed yet): R5-R8 built in model and RTL; lockstep
900000 cycles clean; new tests test_rx_commit.ml (7 cases), test_crc_unit.ml,
test_counter.ml, test_groups.ml (5 cases); formal P19 extended to group widths, P21 (R5,
with the wait-buffer assert) and P22 (R8) proved, all 23 core groups and 6 lane groups
prove; vacuity: 8 R5/R8 mutants each break their property; mutation R5 8/8 (the rewind /
wait-buffer mutant by P21 only), R6 3/3, R7 8/8, R8 6/6. Local STA unchanged within its
error [Estimate]. Harden config: post-GRT cap margin 30 -> 50 % for harden 14's three SRAM
A_DOUT cap misses.
Harden 15 (e56256a, 2026-12-09) failed global routing on congestion (6100 overflows, wire
1.92 -> 2.77 m). R8 restructured (owner): the group logic is computed once from the
winning edge's fields instead of per edge before the winner mux; local synth 25385 -> 24526
cells (h14 23975) [Estimate]. Semantics unchanged.
Each: ENGINE.md rule, model, RTL, lockstep `dune test`, a test with planted bugs from the
protocol's standard (SMBus PEC, Modbus CRC-16, DHT22 sum, QSPI / RMII groups), a formal
property, two or more mutants. Then the full regression, regenerate, one harden with the
cap fix in config. Freeze 2026-12-13 leaves about one harden plus one retry.

Below the threshold, noted but not planned: one data flag per guard (2: JTAG, SWD); an
engine-made clock edge after a location change needs 6 cycles (2: JTAG, SWD); 16-bit
clocks (2: NEC, Wiegand; the prescaler covers them); no byte comparison (1: NEC); no
adder (1: LIN); 64 locations (1: SWD).

## Bit lanes

A lane serialises or deserialises one bit stream with its own bit timing, line code,
bit stuffing and CRC. **Anything fixed for the whole protocol is a host CSR; the record
carries only commands (the `tx_pin` field, see Actions) and flags (codes 8..15).** The
lane treats a frame as one continuous bit stream: the host packs the fields into bytes,
and the lane sends `frame_bits` data bits from the TX FIFO, or receives that many into
the RX FIFO. It does not parse fields (an RX frame's length is `frame_bits`).

**The host writes a lane's CSRs only while that lane is Idle, and not in the cycle
before a GO to that lane** (the CSR value must be the same in the GO cycle as in the cycle
before). The RTL keeps registered copies of values derived from the CSRs, such as the
sample point, and registers its own data and clock pins from the synchroniser's first
flop: `d` and `cs` equal `pins_s[data_pin]` / `pins_s[clk_pin]`, and their delayed copies
equal the same bits of `pins_q`, only once `data_pin` and `clk_pin` have been unchanged
for 2 cycles. An Idle lane and the GO cycle read no pin, so under this rule the
difference is invisible from the cycle after GO. A write over SPI takes far longer than
one cycle, so the rule matters only for a GO issued by a running spec in the cycle right
after a host CSR write lands.

**Configuration (CSRs, per lane):** `dir` (0 TX, 1 RX); bit timing `div` (16-bit integer
≥ 4, 8-bit fraction) or `clk_pin_en` with `clk_pin` and `clk_edge` (0 rising, 1 falling);
line `code` (0 NRZ, 1 NRZI, 2 Manchester); `stuff` (0 off, 1 after `stuff_len` equal bits
insert the complement (CAN), 2 after `stuff_len` ones insert a 0 (USB)); CRC `poly` and
`init` (32 bits, left-aligned: bit 31 is the CRC's MSB), `crc_width` (0..32), `crc_inv`;
`sync` and `sync_mask` (16 bits); `data_pin`; `lsb_first`; `readback` (TX); `frame_bits`
(16 bits, written by the host per frame); RX only: `skip` (6 bits, leading data bits not
put into bytes), `len_en`, `len_pos` (6 bits) and `len_max` (4 bits) for a frame length
taken from a 4-bit length field (CAN DLC); `crc_resid` (RX, CRC residual mode, below).

**State:** `mode` (Idle, Armed, Run, Done); phase `ph`, fraction `acc`, `extra`; data
bits so far `cnt`; `bitpos` (0..7) and `byte`; `crc` (32), `crc_left`, `crc_bad`; stuffing
`run` and `last`; `sr` (16, last data bits); line level `out`; `prev` (NRZI RX); sticky
flags `crc_ok`, `sync_hit`, `error` with the error kind {stuff, bit, lost arbitration}.
Flag `done` is `mode == Done`. `out` is 1 except in Run and Done of a TX lane.

**Bit timing** (divider; Run and Done). The current bit lasts `L = div_int + extra`
cycles. Let `e = ph`, except where an RX lane sees its data pin change (`pins_s` vs
`pins_q`) and resynchronises to that edge: NRZ and NRZI, `e = 0` (the edge is a bit
start); Manchester, the phase tracker below. In Armed the first change is a bit start
for every code (Manchester: idle high and a first bit 1, as the 802.3 preamble).

**Manchester receive phase tracker (WO-3.3, 2026-12-04).** State: `hoff` (the bit grid's
half-cycle offset, 1 bit) and `mbit` (valid and value). A data pin change is **early** if
`pins_h[data_pin]` already shows the new level (the change came in the first half of the
cycle before), else **late**. The grid phase now in half cycles is `P = 2 ph + hoff`.
- In Armed, the first change: `e = 0`, `hoff = early`.
- In Run or Done, a change: its grid phase in quarter cycles is
  `q = 2 P − (early ? 3 : 1)`. With `m = 4 × (div_int >> 1)`, if `m − div_int < q <
  m + div_int` it is the **mid-bit transition**: `mbit = (valid, pins_s[data_pin])`, and
  with `err = q − m`, `P' = P − 1` if `err ≥ 2`, `P + 1` if `err ≤ −2`, else `P`; then
  `e = P' >> 1`, `hoff = P' & 1`. Other changes are ignored (`e = ph`).
- `P + 1` only happens with `q < m`, so `e ≤ div_int >> 1`, and `P − 1` only with
  `q > m`, so `e ≥ (div_int >> 1) − 1 ≥ 1`. A correction never crosses a bit's last
  cycle or its start.
- GO clears `hoff` and `mbit`. The tracker leaves NRZ, NRZI, TX lanes and `clk_pin_en`
  unchanged.

Measured on the model before the RTL (PROGRESS, 2026-12-04): divider 4, 200 frames per
point, every frame passes up to +-12.5 ns of edge jitter (today's rule: none at +-10 ns),
and also with the TX clock 2000 ppm off.

The cycle is a bit start if
`e = 0`, the sample point if `e = div_int >> 1` (Manchester RX: `(div_int >> 1) +
(div_int >> 2)`), and the bit's last cycle if `e = L − 1`; then `ph = 0` and
`{extra, acc} = acc + frac` (9 bits), else `ph = e + 1`. With `clk_pin_en`, a cycle is
both bit start and sample point when `clk_pin` shows the selected edge (`pins_s` vs
`pins_q`); there is no last cycle.

**TX (Run, at each bit start)** the lane picks the next slot, in this order:
1. a stuff bit, if `stuff` is on and `run == stuff_len`: the complement of `last`
   (mode 1) or 0 (mode 2); not counted, not in the CRC;
2. a data bit, if `cnt < frame_bits`: bit `bitpos` of `byte` (`lsb_first`: bit 0 first,
   else bit 7 first). If `bitpos == 0`, `byte` is first loaded from the TX FIFO (a pop;
   0xFF if empty). The CRC takes the bit; `cnt += 1`; `bitpos += 1` (mod 8);
3. a CRC bit, if `crc_left > 0`: `crc[31] xor crc_inv`; `crc <<= 1`; `crc_left −= 1`;
4. nothing: `mode = Done`, `out = 1`.

Stuffing count, for every slot sent or received (stuff bits included): mode 1
`run = (run ≠ 0 and slot == last) ? run + 1 : 1`, `last = slot`; mode 2
`run = slot ? run + 1 : 0`.
Line level: NRZ `out = slot`; NRZI `out` toggles when the slot is 0; Manchester
`out = NOT slot` for the first half and `out = slot` from the sample point on.

**Readback** (TX with `readback`, NRZ/NRZI, divider timing): at the sample point, if
`pins_s[data_pin] ≠ out`, the lane sets `error` (kind: lost arbitration if `out = 1`,
bit error if `out = 0`) and goes Idle. `out` reaches `pins_s` about 3 cycles after it
changes (output register, pad, synchroniser), so readback needs `div_int ≥ 8`.
Manchester and readback need the divider (with `clk_pin_en` the bit start and the
sample point are the same cycle).

All lane state is registered: what a cycle decides (a slot, `out`, a push, a pop) is
seen from the next cycle, except the push and pop strobes themselves, which act on the
FIFOs in the same cycle. In Done only the bit timing runs (no slots, no sampling).

**RX (Run, at each sample point):** `raw = pins_s[data_pin]`; the bit is `raw` (NRZ),
`raw == prev` (NRZI, then `prev = raw`), or for Manchester `mbit`'s value if it is valid,
else `raw`. Every sample point clears `mbit`. Then:
1. if `stuff` is on and `run == stuff_len`, it is a stuff bit: if it is not the expected
   value (as for TX), `error` (kind stuff) and Idle;
2. else it is a data bit: `sr = {sr[14:0], bit}`, `sync_hit` if `(sr ^ sync) & sync_mask
   == 0`; if `cnt < limit`: CRC update; if `cnt ≥ skip`, shift into `byte` (`lsb_first`:
   `{bit, byte[7:1]}`, else `{byte[6:0], bit}`) and when `bitpos` wraps the byte is
   pushed to the RX FIFO (the first `skip` data bits only enter the CRC and `sr`);
   `cnt += 1`; else if `crc_left > 0`: `crc_bad |= bit ≠ crc[31] xor crc_inv`,
   `crc <<= 1`, `crc_left −= 1`, and on the last one `crc_ok = NOT crc_bad`;
3. after a data bit or a good stuff bit, if `cnt == limit`, `crc_left == 0` and no
   stuff bit is due (`run ≠ stuff_len` after this bit, or stuffing off): `mode = Done`.
   So a stuff bit that follows the last CRC bit (CAN) is read and checked first, as TX
   sends it before going Done.
Armed: the first change on the data pin starts Run with that cycle as the bit start
(`ph = 1` next). With `clk_pin_en`, GO goes straight to Run.
**Length field (RX, `len_en`).** `limit` is `frame_bits` until the field is known. The
field is the 4 data bits ending at data-bit index `len_pos` (first received is the MSB,
as CAN's DLC); in the cycle after that bit is taken, the lane computes
`L = skip + 8 × min(field, len_max)` (8 bits) and, if `L < frame_bits`, uses `limit = L`
from the next cycle on (a bit takes at least 2 cycles, so no sample falls in between);
GO clears it. `frame_bits` stays the cap. The host keeps `skip > len_pos` (the bytes
start after the field), so `cnt` never already exceeds `L`. CAN 2.0A: `skip` 19,
`len_pos` 18, `len_max` 8, `frame_bits` 83 (DLC 9..15 mean 8 bytes); CAN 2.0B (29-bit
identifier): `skip` 39, `len_pos` 38, `frame_bits` 103. One configuration takes one
format. A remote frame (RTR 1) has a DLC but no data: the lane expects data and reports
a CRC or stuff error (DLC 0: a good frame with nothing to push). TX lanes ignore these
fields.
**CRC residual (RX, `crc_resid`).** For frames that a command ends (`END`, for example on
USB's end of packet) rather than a count, so neither the length nor a header folded into
`init` need be known in advance. The host receives the CRC field as data (`crc_width` 0:
the CRC bytes are pushed like the rest) and sets `frame_bits` to the longest frame. With
`crc_resid`:
- `len_en` is ignored and `len_pos` is the **CRC start**: data bits with index below
  `len_pos` do not enter the CRC (`crc` stays at `init`), so a header the host does not
  know (USB's PID) can still be pushed (`skip` ≤ `len_pos`) without entering the CRC;
- `sync` / `sync_mask` hold the **residual**, compared with `crc[31:16]` (CRCs up to 16
  bits; the residual left-aligned at bit 15, as `poly`), and `sync_hit` stays 0;
- in the cycle after each byte is pushed at a byte boundary (a full byte, not the partial
  byte of an END), `crc_ok = ((crc[31:16] xor sync) and sync_mask) == 0`. It is not sticky:
  each byte boundary sets or clears it, so after an `END` it tells whether the frame up to
  its last whole byte ended on a good CRC. GO and the reset command clear it.
The flag codes are unchanged (8 + 4 l + 1 is `crc_ok`). TX lanes ignore `crc_resid`.
USB low speed, DATA0 / DATA1 of any length: NRZI, stuffing 2 / 6, LSB first, `poly`
0x8005 << 16, `init` 0xFFFF << 16, `crc_width` 0, `skip` 8 (SYNC), `len_pos` 16 (SYNC and
PID outside the CRC), residual `sync` 0x800D with `sync_mask` 0xFFFF, `frame_bits` 96 (SYNC,
PID, 8 data bytes and the CRC); the RX FIFO gets the PID, the data and the 2 CRC bytes.

An RX frame with `frame_bits = 0` and no CRC still takes one sample (step 2 with nothing
to receive) before Done; with stuffing and `stuff_len = 1` that sample can make a stuff
bit due, so the lane waits for it. Do not use an empty RX frame with `stuff_len = 1`.

CRC update with bit b: `fb = b xor crc[31]`, `crc = (crc << 1) xor (fb ? poly : 0)`.

**Commands** (lane l):
- GO: `mode` = Run (TX, or RX with `clk_pin_en`) or Armed (RX); `ph = 0`, `acc = extra
  = 0`, `cnt = bitpos = 0`, `crc = init`, `crc_left = 0`, `crc_bad = 0`, `run = 0`,
  `last = 1`, `prev = 1`, `sr = 0`, `out = 1`, flags and error cleared.
- END: an RX lane with `bitpos ≠ 0` pushes the partial `byte`; `mode` = Idle. The push
  is staged (WO-1.2, 2026-11-30, with the engine push stage of the RX FIFO arbitration):
  for an END command in cycle t (the byte as it is after t's step), the lane's push is
  in t+1, where it takes part in the RX FIFO arbitration (or the bridge) like any lane
  push, so the byte is readable from t+2. The lane is Idle in t+1, so no other push of
  that lane can meet it. A staged push is always delivered: a lane reset, `stop` or GO
  in t+1 does not drop it.
- CRC: `crc_left = crc_width`; if `mode == Done`, back to Run (the bit timing has kept
  running). Armed during the frame, the CRC follows the data with no gap. A CRC command
  in or after the cycle of the bit start that found no data left sends at least one idle
  bit (1) before the CRC, which a receiver counting bits cannot know about: arm the CRC
  before the data ends (formal L2 assumes this).
- reset (code 4): both lanes Idle, flags and errors cleared, `crc = 0`.
Commands act at the end of the cycle (after this cycle's lane step).

**Lane byte push stage** (WO-1.2 round 3, 2026-12-08, from harden 13's worst slow path,
lane phase → sample → byte push → TX FIFO slot through the bridge). An RX byte that
completes at a sample in cycle t (`bitpos` 7 → 0) is pushed by the lane in t+1, like
END's partial byte: it competes in the RX FIFO arbitration, enters the bridge, or is
taken by the packet unit in t+1, and with no competition it is readable (`rx_empty`
falls, `rx_full`, the watermark and the drop count see it) from t+2. The byte is the
lane's `byte` register in t+1, which holds the byte of t (nothing else writes `byte` in
an RX lane). A staged push is always delivered: a lane reset, END, `stop` or GO in t+1
does not drop it. A staged byte push and a staged END push never meet (END pushes only
when no byte completed in its cycle). The lane's own uses of the push (the CRC residual
check in t+1, END's partial byte, `lost`) stay at t. Engine pushes are staged by one
too, so the order of lane and engine bytes is unchanged; the delay is one cycle added
to every lane byte's path to the host.

**RX FIFO arbitration.** Lane 0, lane 1 and the engine (`rx_op` push) can push in the
same cycle. Priority: lane 0, lane 1, engine. A push that loses waits in its own
one-entry buffer and goes in the first cycle no higher-priority push happens; a push
into a full buffer is dropped, sets `rx_overflow` and is counted.
The engine's push reaches the arbitration one cycle after its action, through a
one-flop stage (WO-1.2, 2026-11-30, together with the END stage in the lane commands:
nothing the engine decides in a cycle is written into the RX FIFO in that cycle). The
byte is `rx_sr` in t+1, which is the byte of the action cycle t, since a push action does
not change `rx_sr`. So for an engine push in cycle t: the byte competes (or enters the
engine's wait buffer) in t+1, and with no competition it is readable, `rx_empty` falls,
`rx_full` (the guard flag and the status bit) and the RX watermark IRQ count it, from
t+2. A full wait buffer is checked, and a drop counted, in t+1. A staged push is always
delivered: `stop` or `start` in t+1 does not drop it. A spec that tests `rx_full` before
each push must leave at least one cycle between pushes (the I2C target's write stretch
leaves eight bits).
**Byte CRC / checksum unit (R7, 2026-12-08; CSR 0x1F `crc_cfg` {src 2, mode 1:0}).** A
16-bit register `crc` and a check bit `crc_good` follow the bytes the engine frames:
with `src` 0 each engine RX push (the staged byte, R2's aligned byte for a partial push,
in t+1 for a push action in t, whether or not the byte gets into the FIFO); with `src` 1
each engine TX load (the FIFO head as loaded, 0xFF from an empty FIFO, not bit-reversed,
in t+1 for a load in t). Modes: 1 CRC-8, polynomial 0x07, MSB first, initial 0 (SMBus
PEC); 2 CRC-16/Modbus, reflected polynomial 0xA001, initial 0xFFFF; 3 an 8-bit sum,
initial 0. Per byte b: CRC-8 `crc = step8(crc xor b)`; Modbus `crc = rstep8(crc xor b)`;
sum `crc = (crc + b) mod 256`. `crc_good` after the byte: the CRC modes, `crc = 0` (the
check bytes were included: the residue); the sum, the sum before b equals b (the last byte
is the checksum of the ones before: DHT22). While mode is not 0, **flag 14 reads
`crc_good`** instead of lane 1's `sync_hit` (no spec read it, 2026-12-08); a guard sees a
byte's result from t+2 for a push or load in t. **Fresh start:** a commit (R5's bit, with
or without `rx_commit`, in its stage cycle after its own byte), a violation's rewind, or
an edge with `rx_op` = none and `rx_pin` bit 2 marks the unit fresh: the next byte starts
from the initial value; `crc` and `crc_good` keep their values until then, so a spec
checks flag 14 after the frame's committing push. `start` and mode 0 set `crc` to the
initial value (0 for mode 0) and clear `crc_good` and fresh. The host reads `crc` at CSRs
0x2A (bits 7:0) and 0x2B.

**RX frame commit (R5, 2026-12-08; CONFIG bit 6 `rx_commit`).** With `rx_commit` set
the RX FIFO keeps a committed count `rc` beside its fill level `used`: the host sees only
committed bytes (`rx_empty` is `rc = 0`, a pop needs `rc > 0`, the RX watermark IRQ
counts `rc`), while `rx_full` (flag 5, the drop test) counts all of them. An engine push
with `rx_pin` bit 1 set **commits**: when its byte enters the FIFO, every byte in the
FIFO after that cycle's push is committed. A commit travels with its byte through the
push stage and the engine's wait buffer: a byte that waits keeps its commit; a commit
whose byte is dropped (full wait buffer) is merged into the waiting byte's. A partial
push with nothing shifted (R2) and bit 1 set commits without a byte: at once in the
stage cycle, or with the waiting engine byte if there is one. In the cycle a violation
entry is written (t+1 for a violation in t, the log stage), the FIFO drops every
uncommitted byte (`used` = `rc`), that cycle's push included, and the engine's wait
buffer is emptied; a commit in that cycle is ignored. Lane bytes are committed by the
engine's commits like any other byte (a lane byte in the lane's wait buffer is not
dropped by the violation; it enters later, uncommitted). Without `rx_commit`, `rc`
follows `used` every cycle (the old behaviour) and the commit bit does nothing. The
RX drop counters and `rx_overflow` do not count bytes a violation drops.

**Bridge (`rx_to_tx`, CONFIG bit 3).** A lane byte that wins the arbitration goes into
the TX FIFO instead of the RX FIFO (engine pushes still go to RX), so a spec can forward
received bytes on another pin with `tx load` and no host traffic. A lane byte into a
full TX FIFO is dropped, sets `rx_overflow` and is counted in that lane's RX drop
counter. While the bit is set the host's TX pushes are refused (`host_err` cause 6).
Formal P12: with the bit set, the RX FIFO takes no lane byte. The collision rule below
is about two consumers of TX; an RX lane feeding TX is a producer (compile with the
lane in `rx_lanes`), and `tx_collision` keeps its meaning (two pops in one cycle).

**TX FIFO.** If the engine and a lane both pop TX in one cycle, both receive the same
byte and one byte is popped; `tx_collision` is set. Compiled specs never do this: the
compiler rejects an engine `tx load` / `load_rev` that may run while a TX lane may be
active (from a GO or CRC command to an END, the reset command, or an edge guarded on the
lane's done flag), searching the location graph with every location a possible start
and a recover-policy location able to jump to any location.

## Lane clock output (version 2, V2; approved by the owner 2026-12-22)

A TX lane makes the clock of a synchronous bus (SPI controller) next to its data, and gives the other lane its sample
points. The engine then only drives chip select and starts the lanes, so its entry time no longer limits the clock.

**Settings.** Byte 28 of each lane's CSRs, reset 0, written under the lane rules (only while that lane is Idle):

| Bits | Name | Lane | Meaning |
|---|---|---|---|
| 0 | `ck_en` | TX | make a clock |
| 1 | `cpol` | TX | the clock's idle level |
| 2 | `cpha` | TX | 0: data is sampled at the first edge of a bit; 1: at the second |
| 3 | `samp_lane` | RX | take the sample points from the other lane |
| 6:4 | `samp_dly` | RX | sample `D = 1 + samp_dly` cycles after the strobe, 1 to 8 |

**CSR 0x3E `pin_src_hi`** (read/write, reset 0): bit p is a fourth, top bit of pin p's source. With it 0, codes 0 to 7
mean what they meant. Code 8 is lane 0's clock, code 9 lane 1's clock. Codes 10 to 15 are reserved and read as code 0
(engine). The engine still decides whether the pin is driven, and open drain applies, as for a lane's data.

**The clock** is `ck = cpol xor act`. `act` is a register of the lane, 0 at reset, and `slot` says that a bit is being sent.
In Run of a TX lane with `ck_en` and the divider (bit start, sample point and slot as in Bit lanes):

```
at a bit start:   a slot is sent   -> act = cpha;      slot = 1
                  no slot is left  -> act = 0;         slot = 0   (mode = Done)
at the sample point (e = div_int >> 1), if slot = 1:
                                      act = not cpha;  strobe in this cycle
GO, END, lane reset, stop, a readback error:
                                      act = 0;         slot = 0
```

- **The clock is at `cpol` in Idle, Armed and Done.** With `cpha` 0 the last bit ends with the clock active. The bit start that
  finds no slot returns it to `cpol` in the same cycle that `mode` becomes Done, whatever `out` does (it goes to 1).
- **Every slot gets one clock pulse**: data bits, CRC bits and stuff bits. No pulse comes without a slot.
- **The strobe is at mid-bit in all four modes**, because the sampling edge is there: the first edge with `cpha` 0, the second with `cpha` 1.
- **A bit lasts `L = div_int + extra` cycles.** Its first half is always `div_int >> 1`. An odd divider or a fraction makes
  only the second half longer, so no half is shorter than `div_int >> 1`. The mean clock is `f / (div_int + frac / 256)`.
- **A late CRC command** pauses the clock at its idle level. The other side sees no extra bit.
- **An empty TX FIFO does not stop the clock.** The lane sends 0xFF and sets `tx_underrun`, as without a clock.
- **An abort** (END, GO, lane reset, `stop` or a readback error in Run) returns the clock to `cpol` in the next cycle, which can cut a pulse.
- If a bit start and a sample point fall in one cycle (`div_int` below 2, not a legal divider) the bit start wins.
- `ck_en` does nothing in an RX lane or with `clk_pin_en`: the clock stays at `cpol`.

**The sample points.** An RX lane with `samp_lane` uses the strobe, `D` cycles later, as bit start and sample point in one, as
`clk_pin_en` does with a pin edge; `samp_lane` wins if both are set. GO puts it straight into Run. A strobe of cycle x samples
in cycle x + D, and the bit is `pins_s[data_pin]` of that cycle: the pad level two cycles earlier. Up to 8 strobes can be on
their way at once, since D can be longer than a bit. A GO to this RX lane, a lane reset or a `stop` in cycle g drops the
strobes of cycles up to g. **Nothing else does**: Done, END or a new GO of the TX lane leave them on their way, so with a large
D the last bits still arrive after the TX lane is Done. NRZ, NRZI, stuffing and CRC work. Manchester does not: it needs the divider.

**Example.** `div_int` 4, two bits 1, 0, `cpol` 0, GO to the TX lane in cycle 0, `D` = 3:

| Cycle | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| decided | bit 0 | | strobe | | bit 1 | | strobe | | no slot | | |
| MOSI | 1 | 1 | 1 | 1 | 1 | 0 | 0 | 0 | 0 | 1 | 1 |
| SCK, `cpha` 0 | 0 | 0 | 0 | 1 | 1 | 0 | 0 | 1 | 1 | 0 | 0 |
| SCK, `cpha` 1 | 0 | 1 | 1 | 0 | 0 | 1 | 1 | 0 | 0 | 0 | 0 |
| RX lane samples | | | | | | bit 0 | | | | bit 1 | |

**Either way round.** Lane 0 can send and lane 1 receive, or lane 1 send and lane 0 receive. The strobes on their way are
kept once, for both directions, since only one lane at a time can send with a clock and the other receive.

**Which D works.** Let MISO change d cycles after the clock edge leaves the chip's output flop. **d is only what is outside the
chip's flops**: the output pad and mux, the device's clock-to-output time, and the input pad. The chip's output flop and its two synchroniser
flops are already in the formula, as part of D, so they take nothing from d. Every bit is read correctly for

```
max(1, 3 + d - H)  <=  D  <=  min(8, 2 + d + div_int - H)        H = div_int >> 1
```

| Divider (clock at 40 MHz) | d = 0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---|---|---|---|---|---|---|
| 4 (10 MHz) | 1-4 | 2-5 | 3-6 | 4-7 | 5-8 | 6-8 | 7-8 |
| 5 (8 MHz) | 1-5 | 2-6 | 3-7 | 4-8 | 5-8 | 6-8 | 7-8 |
| 8 (5 MHz) | 1-6 | 1-7 | 1-8 | 2-8 | 3-8 | 4-8 | 5-8 |

At divider 4 there is no D that suits every device. D = 3 works for d = 0 to 2 and D = 4 for d = 0 to 3. For a real delay
of T cycles, not a whole number, the middle of the window at divider 4 is D = 2 + T. About 10 ns for pads and mux and 6 to 15 ns
for a flash part give T of 0.6 to 1 cycle at 40 MHz [Estimate; check the device's data sheet], so D = 3 is nearest the middle and D = 4
is the choice for a slower device or a long cable.

**Using it.** The spec: CS low; GO to the RX lane; GO to the TX lane; wait for the **RX** lane's `done`, never the TX lane's; CS high. Both lanes have the same
number of bits. GO to the TX lane in cycle g gives the first clock edge in cycle g + 2 (`cpha` 1) or g + 2 + H (`cpha` 0), so
with `cpha` 1 CS must fall at least one action earlier. With D above L - H the last sample comes after the TX
lane is Done, and a CS that rises then lets the device release MISO before its last bit is read.
Set `cpol` before the pin is driven, since a change shows on the pin at once. **Drive SCK before CS falls**, at least one
action earlier: a spec that turns both on in one action can show the device a clock edge as it is selected.

**Unchanged.** With byte 28 and `pin_src_hi` at 0 every output is the same as before.

**Properties, proved** (L8 for 1 to 3, P32 and L5 for 4; formal/RESULTS.md). (1) Without an abort every clock half lasts at least `div_int >> 1` cycles. (2) The clock's pulses equal the
slots sent, and it is at `cpol` outside a frame. (3) MOSI is stable for `div_int >> 1` cycles before and after each sampling edge.
(4) An RX lane with `samp_lane` samples exactly D cycles after each strobe that was not dropped, and at no other time.

**Checked before this was written** [Simulated on a small model of these rules, not the chip's model]: 16,128 frames of 24 bits, all four
modes, dividers 4, 5, 8, 4 1/2, 6 37/256 and 13 200/256, d = 0 to 6, D = 1 to 8, against an SPI device written from the bus definition. No short or extra
pulse, and the working D are exactly the formula's. A CRC command in every cycle around the end of the data gave no extra pulse;
without the `slot` condition 48 of those frames were wrong.

**Limits and cost.** One controller at a time: the TX lane takes one lane and the RX lane the other. A transfer without MISO needs only
the TX lane. No QSPI. The host's SPI port (SCK up to clk / 8) is slower than a 10 MHz
bus, so a transfer longer than the 16-byte FIFO needs packet mode at that speed. The delay d is a whole number of cycles here; a real device needs margin on both sides, which
is why a middle D is the right choice. About 34 flops [Estimate]: 14 for the settings, 8 for `pin_src_hi`, 8 for the strobes on their way, 4 for `act` and `slot`.
10 MHz at 40 MHz works in simulation of the RTL and the model (`test/test_clock.ml`: 300 bytes each way without a gap); not laid out.

## Byte compares (version 2, V3; approved by the owner 2026-12-22)

Flag 7 compares seven bits of the receive register with one value. With the option `match8`, three flags compare all eight bits: with
a value A, with a value B, and with the inverse of the byte received before. A spec can then act on two different characters.

**Why not one value and a mask, as first planned.** It saves nothing in the two specs it was meant for [Measured on the specs and by trying
all 128 characters with all 256 masks]:

- SDI-12 needs `!` (end of a command) and LF (end of a response). `!` alone is already found without error by today's seven bits, since the spec
  checks parity. No single value and mask takes both characters without taking at least 6 others.
- NEC sends each byte and then its inverse. The value to compare with is the byte before, not a constant.

**Settings.** All reset to 0 except the mask. Change them only while the engine is Idle; as for `match_addr`, the chip does not check this.

| CSR | Name | Meaning |
|---|---|---|
| 0x2D bit 7 | `match8` | 0: all flags as before. 1: the table below |
| 0x05 | `match_addr` | value A, now all 8 bits (bit 7 is already stored and read back) |
| 0x3D | `match_b` | value B |
| 0x3F | `match_mask` | reset 0xFF. A 1 bit is compared, a 0 bit is not, in all three compares |

- **The mask is stored as written, not inverted.** Its reset value 0xFF compares all 8 bits, as for `trace_mask`, so a host that never writes it gets a full compare. Mask 0 makes
  all three flags true; the compiler refuses it with `match8`, the chip accepts it.
- **The trace flags move.** 0x2E and 0x2F hold V1's mask and pointer, and 0x3F was the only free CSR, so 0x3D is freed: `full` and `wrapped` go to 0x3C bits 7 and 6. 0x3C is
  now `{full 7, wrapped 6, 0, 0, tripwires 3:0}`. No chip with trace mode exists, so nothing depends on the old place.
- **Tripwires are bits 3:0 of 0x3C only**; a reader masks with 0x0F. The two halves have separate clears: an accepted `start` clears `full` and `wrapped` and never a tripwire; CTRL
  bit 3 clears the tripwires and never a trace flag. P27 watches the four tripwire bits inside the engine, so it does not see the move.

**The flags**, with `match8` 1:

| Flag | With `match8` 0 | With `match8` 1 |
|---|---|---|
| 7 | `rx_sr[7:1] == match_addr[6:0]` | A: `((rx_sr[7:0] ^ match_addr[7:0]) & match_mask) == 0` |
| 15 | lane 1 `error` | B: `((rx_sr[7:0] ^ match_b[7:0]) & match_mask) == 0` |
| 13 | lane 1 `crc_ok` | C: `((rx_sr[7:0] ^ ~prev_rx[7:0]) & match_mask) == 0` |

- **No shift with `match8` 1**: bit k of `rx_sr` is compared with bit k of the value. The old compare is one bit off (`rx_sr` bit k + 1 with `match_addr` bit k), so an I2C address 0x50 is
  `match_addr` 0x50 in the old mode, and 0xA0 with mask 0xFE in the new one.
- All 16 flag codes are in use, so B and C borrow two of lane 1's, as flag 14 does for the byte CRC unit. The record format does not change, and any edge
  can use them, inverted too. Lane 1 itself works as before; a spec with `match8` only cannot read its `error` and `crc_ok`. The host still can.
- A flag reads `rx_sr` as it is at the start of the cycle. **An edge that shifts a bit does not see that bit in its own guard**; the next cycle does.
- With `rx_inv` the register holds inverted levels, so the values are the characters themselves.

**`prev_rx`**, the byte of the engine's most recent RX push. A change in cycle t is seen from cycle t + 1:

| Event in cycle t | `prev_rx` |
|---|---|
| reset, or an accepted `start` | 0x00 (`start` wins over a push in the same cycle) |
| a full push (only edges push; an entry action has no RX field) | `rx_sr` |
| a partial push (R2) with 1 to 8 bits | the aligned byte, as pushed |
| a partial push with no bits | unchanged: there is no byte |
| a push whose byte is lost to a full RX FIFO | updated: the compare follows the line, not the FIFO |
| a violation that drops uncommitted bytes (R5) | unchanged |
| a lane byte, a shift, `stop`, a refused `start` | unchanged |

- It is kept whatever `match8` is.
- **An edge that pushes compares with the byte before it.** In the cycle after a full push `rx_sr` equals `prev_rx`, so C is false until new bits are shifted in (with mask 0 all three
  are always true).
- Before the first push of a run C compares with ~0x00 = 0xFF. `start` does not clear `rx_sr`, so a spec uses C only after a push and eight more bits.

**Example, C.** NEC sends 0x04, then 0xFB. `match_mask` 0xFF:

| Cycle | `rx_sr` | `prev_rx` | C | Edge taken |
|---|---|---|---|---|
| t | 0x04 | 0x00 | 0 | push |
| t + 1 | 0x04 | 0x04 | 0 | |
| u (8 bits later) | 0xFB | 0x04 | 1 | guard C true: push |
| u + 1 | 0xFB | 0xFB | 0 | |

**What the two specs gain** [Measured: compiled]:

| Spec | Locations now | With V3 | Change |
|---|---|---|---|
| SDI-12 monitor | 14 | 9 | one copy of the character's three locations serves command and response; 1 of the 5 saved needs no V3 |
| SDI-12 recorder | 11 | 11 | the response ends at LF, not after a 1.66 ms pause |
| NEC receiver | 13 | 15 | two more, but the chip now refuses a frame whose inverse bytes are wrong; today the host does that |

These become new specs beside the old ones. Two differences to accept: a response with no LF, such as SDI-12's binary packets, is a TIMEOUT in the new monitor (the old one ends it by
the pause), and a `!` inside a response lets the next character come later than normal. NEC with a 16-bit address sends no inverse of the address, so the new
receiver takes an option that checks the command only. It pushes with `rx_commit`, so the host sees a frame only once all of it has been checked.

**Compiler.** `Spec.Host` gets `match8`, `match_a`, `match_b` and `match_mask`. In a spec the compares have names of their own (`Flag.match_b`, `Flag.match_inv`: the lane codes plus 16, a bit the
record does not keep), so the compiler can tell a compare from a lane flag. With the host settings given it refuses: a compare with `match8` off; lane 1's `error` or `crc_ok` with
`match8` on; `match8` on with mask 0; a value over 8 bits.

**Unchanged.** With `match8` 0 every output is the same as before, whatever the other three registers hold.

**Properties to prove.** (1) With `match8` 1 flags 7, 15 and 13 equal the three formulas, against a reference that keeps its own `prev_rx` from the pushed bytes. (2) With `match8` 0 flags
7, 13 and 15 are the old ones. (3) The registers take their writes and reset values (S1).

**Tests.** All 256 bytes against A and B with every one-bit mask, 0x00 and 0xFF. C after full, partial, empty and dropped pushes, and after a restart. Random lockstep with
`match8` on. SDI-12: every character in place of `!` and of LF, a missing LF. NEC: every one-bit error in each of the four bytes. At least two planted bugs per rule.

**Cost** [Measured, synthesis before placement]: 25 flops by count: 8 for `prev_rx` in the core; 8 for `match_b`, 8 for the mask and 1 for `match8` in the host port. Core 26,570 cells
against V2's 26,340, buffered area 382,241 um² against 379,516 (+0.7 %). Worst slack at the slow corner 7.63 ns against 7.42 ns, within the noise of resynthesis. The worst path through `prev_rx` (compare C)
has 11.36 ns, so C does not set the clock.

**Limits.** Three compares, not a table: a table needs bits in each edge to pick a value, and an edge that shifts has none free. Only received bytes are compared,
not sent ones (CEC's broadcast bit stays a limit).

## Ethernet align mode (version 2, V4; approved by the owner 2026-12-22)

Today the lane stores a raw 10BASE-T frame from its first edge, and the host finds the start delimiter (SFD), aligns the bytes and checks the FCS. With this mode the lane does all three:
the packet region holds the frame from destination to FCS, `pkt_cnt` is its length and the lane's `crc_ok` says whether the FCS was good.

**Setting.** One new bit per lane, `align`: lane configuration byte 28 bit 7 (free, reset 0). RX lanes only; a TX lane ignores it. No new CSR.

| Field | With `align` 0 | With `align` 1 |
|---|---|---|
| `sync`, `sync_mask` | sync pattern, or the residual with `crc_resid` | always the start pattern, compared with the last 16 bits |
| `crc_resid` | compares `crc[31:16]` with `sync` | compares all 32 bits of `crc` with the constant 0xC704DD7B |
| `frame_bits`, `skip`, `len_pos` | count from the first bit | count from the first bit after the pattern |

For Ethernet: `sync` 0xAAAB, `sync_mask` 0xFFFF, `poly` 0x04C11DB7, `init` 0xFFFFFFFF, `crc_width` 0, `crc_resid` 1, `lsb_first` 1, `frame_bits` 65535, `skip` 0, `len_pos` 0. 0xAAAB is
the end of the preamble and the SFD in line order, newest bit in bit 0. The constant is what the CRC register holds after any frame followed by its own FCS [Measured: sketch, every good frame].

**State.** Two bits per lane, both 0 with `align` 0: `hunt` (the pattern has not come yet) and `slip` (the bit grid looks half a bit off). GO sets `hunt = align` and `slip = 0`.

**Hunting** (`hunt` 1, mode Run). At each sample point:
1. `sr` takes the bit, as always. `cnt`, `bitpos`, `byte` and `crc` do not change and nothing is pushed. The lane never goes Done while hunting, whatever `frame_bits` is.
2. If `((sr_next ^ sync) & sync_mask) == 0`: `sync_hit = 1`, `hunt = 0`, `slip = 0`. **The next bit is data bit 0**: the first bit in the CRC and in the first byte.

`hunt` never comes back before the next GO, so the same pattern inside the frame does nothing. `sync_hit` is sticky, with `crc_resid` too.

**Finding the right half of the bit** (Manchester with the divider, while hunting). The lane takes the first edge as the start of a bit. That is right only if the first edge received is
the first edge sent. If the receiver misses the start of the preamble, the first edge is usually the middle of a bit; the tracker then ignores every edge as a bit boundary and never recovers.
The preamble 1010... changes only in the middle of its bits, so:
1. A sample point with no mid-bit change since the last one (`mbit` empty, this cycle's change included) sets `slip`.
2. With `slip` 1 the next change on the pin is taken as a mid-bit change, whatever the phase: `e = div_int >> 1`, `hoff = early`, `mbit` = the new level, `slip = 0`.

After the pattern the tracker works as today.

**END** on a lane with `align` 1 pushes no partial byte. The line reads 1 after the frame, and the lane stores 1 or 2 such bits before the END [Measured: 1,000 frames]; 802.3 also
tells a receiver to drop bits after the last whole octet [Not checked against the text]. These bits are not counted as lost.

**GO on a running lane** with `align` 1 drops a byte that completes in the GO's own cycle. Without this rule the byte stage would push it one cycle later, as the first byte of the
**next** frame, with a good `crc_ok` [found by the noise test, 4 of 24,000 bursts, before the rule]. A byte that completed a cycle earlier is pushed in the GO cycle and still belongs
to the old frame. With `align` 0 the old rule stays: a spec sends END before it sends GO again.

**What `crc_ok` means.** As in residual mode: each byte boundary sets or clears it, so after the END it speaks for all whole bytes. GO and reset clear it. While a frame is coming in it can
be 1 for a moment, so read it only after the END.

**Example 1, the start** [sketch trace]. Divider 4, the first 46.5 bits of the preamble are lost, first byte 0x02:

| Cycle | Pin | What happens | Seen in the next cycle |
|---|---|---|---|
| 14 | 1 → 0 | first edge: Armed to Run, taken as a bit start (wrong: it is a middle) | `ph` 1 |
| 17 | 0 | sample point, no mid-bit change came | `slip` 1 |
| 18 | 0 → 1 | taken as a mid-bit change | `ph` 3, `mbit` 1, `slip` 0 |
| 19 | 1 | sample point: bit 1 | `sr` 0x0001 |
| 23, 27, ... 75 | | one bit every 4 cycles | `sr` 0x5555 after cycle 75 |
| 79 | 1 | bit 1: the pattern matches | `sr` 0xAAAB, `hunt` 0, `sync_hit` 1, `cnt` 0 |
| 83 | 0 | data bit 0 = 0 | `cnt` 1 |
| 111 | 0 | data bit 7: byte 0x02 is complete | pushed in cycle 112 |

**Example 2, the end.** A 64-byte frame:

| Event | `pkt_cnt` | bits over | `crc_ok` |
|---|---|---|---|
| byte 63 stored | 63 | 0 | 0 |
| byte 64 stored (the last FCS byte) | 64 | 0 | 1 |
| one or two idle 1 bits | 64 | 1 or 2 | 1 |
| END | 64 | dropped | 1 |

**No "last good boundary" register.** The plan asked to keep the count and `crc_ok` of the last byte boundary where the residual matched, because of the extra idle bits. It is not needed:
the extra bits never fill a byte, even if the END comes after 29 quiet cycles instead of 8 (at 33 they do) [Measured]. It would also be wrong: a damaged frame whose first 64 bytes happen
to be a good frame would be reported as a good 64-byte frame. With the rule above it reads `crc_ok` 0 [Measured].

**Measured on a sketch** (the lane model with these rules, an 802.3 encoder from the test folder, random phase, 10 ns of jitter unless stated; 300 frames per point):

| Case | Today, host library's method | Align mode |
|---|---|---|
| whole preamble | 300 | 300 |
| 0.5, 1 or 1.5 bits lost | 32 | 300 |
| 2 bits lost | 300 | 300 |
| 2.5 to 7.5 bits lost, in half bits | 2 to 85 | 300 |
| 40 and 45 bits lost | not run | 300 |
| 47, 47.5, 48 bits lost | not run | 299, 299, 300 |
| 48.5 bits lost or more | not run | 0: fewer than 16 bits are left |
| 12.5 ns of jitter, clock 0 / -500 / +500 ppm | 300 / 281 / 276 | 300 / 281 / 276 |
| 64 lengths from 64 to 1,518 bytes, ±100 ppm | not run | all good |
| each of the 512 one-bit errors in a 64-byte frame | not run | all refused, count 64 |
| random noise before the frame, 5 gaps, 500 frames each | not run | 500 each |

With an 8-bit pattern (`sync_mask` 0x00FF) the noise test had 130 to 140 false starts in 500, and lost 30 or 31 frames when the noise ended less than 2 bits before the preamble. So the
rule is 16 bits. Noise can still contain the 16-bit pattern by chance: a longer run found that in 0.2 to 0.6 % of bursts of 21 to 220 random half bits. The spec then arms the lane again at the
next quiet time, so only a frame that follows with no quiet time is lost: 2 or 3 of 3,000 [Measured: lane RTL and model]. The receiver on the frozen chip has the limit in the "Today" column: it needs the preamble from its first edge, or 2 whole bits later.

**Idle bits after the frame, exactly.** The lane has no Manchester error check: it does not reject idle bits and does not stop by itself.
- The 1 or 2 idle bits do go into `sr`, `byte`, `cnt` and the CRC register. They cannot change `crc_ok`, because `crc_ok` is written only in the cycle after a **whole byte** completes
  (and by GO and reset). `pkt_cnt` counts whole bytes only.
- What stops the lane is the spec's END after 8 quiet cycles (2 bit times). The spec sits in one location with no fetch during a frame, so nothing can delay that END. Eight stray bits need
  more than 29 quiet cycles.
- If a spec sent no END, the line's idle bits would fill a byte, and that fails safe: a 0xFF byte is stored, `pkt_cnt` is one too high and `crc_ok` goes to 0. A good frame is then refused; a bad one is never accepted.

**The half-bit correction is for hunting only.** `slip` can be set only with `hunt` 1, and the pattern match clears both in the same cycle. From the first data bit on the tracker is today's,
bit for bit, so a wrong edge inside a frame cannot move the grid by half a bit. L7 (the phase stays inside the bit) is proved again with `align` free, and L9 proves that `slip` implies `hunt`.

**The new receive spec, `eth10_rx_v2`** (beside `eth10_rx`, which stays): four locations.
- `wait0`: until RD has been quiet for 8 cycles and the host has given region 0 back (a doorbell byte in the TX FIFO). Pops it, GO lane 0, to `rx0`.
- `rx0`: a change on RD restarts the quiet clock. After 8 quiet cycles: with `crc_ok`, END, one byte into the RX FIFO as a notice, to `wait1`; else with `sync_hit`, a bad frame: `cnt` + 1
  and GO lane 0 again, in the same location. With neither, nothing: the lane goes on hunting.
- `wait1` and `rx1`: the same for lane 1 and region 1, then back to `wait0`.

`sync_hit` replaces `eth10_rx`'s "frame in progress" counter. So noise and link pulses never end a frame, and the counter is free.

**Bad frames are counted, with no new hardware.** The lane stores a bad frame and says `crc_ok` 0; it drops nothing itself. The spec re-arms the lane, which overwrites that frame, and
increments `cnt` (CONFIG `cnt_updown`, `cnt_op` 2); the host reads it at CSR 0x29. It is `cnt`, not `cnt_a`: `cnt_a` is a reload value that only the host writes. 8 bits, wraps at 256. It counts frames with
an SFD and a bad FCS, collision fragments too. A preamble that just stops counts as well: the idle line reads 1 1, which completes the pattern. Noise without the pattern is not counted. `cnt` is not cleared by `start`, so the host uses differences.

**Two frames in a row.** Frames can be 9.6 us apart, 384 cycles; the host cannot read one that fast. Lane 0 and lane 1 listen to the same pin in turn, each with its own region. The host
takes the regions in turn, 0, 1, 0, ... A third frame is lost if the first has not been read by then.

**Store budget** (4,096 bytes):

| Part | Bytes | Size |
|---|---|---|
| spec, 4 locations | 0 to 255 | 256 |
| free, for a spec of up to 16 locations | 256 to 1023 | 768 |
| region 0, lane 0 | 1024 to 2559 | 1,536 |
| region 1, lane 1 | 2560 to 4095 | 1,536 |

Both regions hold the longest frame, 1,518 bytes with its FCS. A lane cannot write outside its own region: the packet unit checks every address against that lane's `pkt_start` and `pkt_len`
(P14), and the loader (`Loader.packet_regions`) refuses regions that overlap each other or the spec. A frame longer than its region loses its end, is counted in the RX drop counter, and the host's length check refuses it.

**Host library.** `AlignReceiver.read` in `host/spex_eth.py` gets `pkt_cnt` bytes, checks 64 to 1,518 bytes and drops the last 4. The length check stays with the host for two reasons: four 0x00 bytes also have a
good FCS, and a frame longer than its region loses bytes while `crc_ok` still covers all of them. `deframe` stays for the old spec.

**Checks before loading** (`set_lane` in `host/spex_host.py`). `align` 1 is refused with `dir` 0, with bit stuffing, or with `sync_mask` 0 (the first bit would match). `align` with
`crc_resid` is refused unless `poly` is 0x04C11DB7, `init` all ones, `crc_width` 0 and `len_pos` 0. The chip checks none of this.

**Without `crc_resid`** the mode is a plain "wait for a sync word, then receive a counted frame", for NRZ too, with the ordinary counted CRC and length field. This costs nothing extra. It gets
lockstep and one directed test, and no protocol claim.

**Unchanged.** With `align` 0 the lane does exactly what it does now.

**Format version.** V4 ends group 1, so the image format version goes from 2 to 3 here, once for V1 to V4, in the chip, `loader.ml` and `spex_host.py` together. `caps` keeps its values (2 lanes, 4 edges, 64 locations): the record has not changed. The old
branch `limits` also used the number 3 for its 127-location format; it was never merged, and its images fail the location check.

**Properties to prove** (lane group L9). (1) While hunting nothing is pushed and `cnt`, `bitpos`, `byte` and `crc` hold. (2) `hunt` ends exactly when a reference shift register of
the sampled bits matches, and only GO sets it. (3) With `align` and `crc_resid`, `crc_ok` after a byte boundary equals "the 32-bit CRC was the constant". (4) An END with `align` pushes nothing.
(5) With `align` 0, `hunt` and `slip` stay 0, and `slip` is never 1 without `hunt`.

**Tests.** The plan's list, on model and RTL in lockstep, with the 802.3 encoder that does not use the lane: 0 to 7.5 preamble bits lost in half bits, 64 to 1,518 bytes, extra
idle bits, every one-bit error in a short frame, noise before the preamble, two frames at the minimum gap and a third that must be dropped cleanly, with noise right before a good frame (no quiet time between them), and a late END. Also a good frame as the start of a
damaged one, no SFD at all, a pattern inside the data, GO during a frame, and random lane settings with `align` on and off. At least two planted bugs per rule.

**Cost** [Measured, synthesis before placement, 2026-12-23]: 6 flops (two state bits per lane in the core; one setting bit per lane in the host port [by count]) and, in the core, 105 cells and +0.3 % area
over V3 (26,675 cells, 383,448 um2 after buffering). Worst slack 7.50 ns at the slow corner against 7.63 ns, within the noise of resynthesis. The estimate was 100 to 200 cells, mostly the two 32-bit compares. The pattern compare exists already, and its result goes only into
flops, not into the same cycle's counters.

**Limits.** Receive only, 10 Mbit/s, one direction at a time. No collision detection. The bad-frame count wraps at 256. Noise that runs into a frame with no quiet
time and happens to contain the 16-bit pattern loses that frame. Simulation only.

## 256-bit records with late overflow (version 2, V6; rules approved by the owner 2026-12-23, not built)

Replaces the 512-bit record and fetch-ahead. Measured on a prototype (local branch `v2-g2-probe`, `docs/notes/GROUP2_PROBES.md` there): core cells -12.7 %
against V4 with everything below, no timing gain; the spec store shrinks by 43 % over 232 specs [calculated from the compiled specs, not built].

**Record.** 256 bits, two words: a header (56 bits) and two edges (100 bits each). A location with 3 or 4 edges sets the header's
`ovf` bit and has a second, *overflow* record with edges 2 and 3 at the same bit positions. Changes against today's fields:

| Field | Now | V6 |
|---|---|---|
| pin action | mask, value, enable: 3 bits per pin | 2 bits per pin: keep, drive 0, drive 1, release. A released pin's stored value becomes 0 |
| `lo`, `hi` | 16 bits | 15 bits and a x2 scale bit per edge. Above 32,766 the window is rounded outwards by at most 1 cycle; `hi` all ones = no upper bound |
| `inv_en`, `inv_clk` | 1 + 2 bits | 2 bits, 3 = no invariant |
| `target`, `valid` | 6 + 1 bits | 6 bits, inverted; 0 = no edge, so location 63 cannot be a target |
| `stress` | 2 bits per edge | 2 bits per run, CSR 0x02 bits 7:6. Edges with no upper bound are never stressed |

**Store.** Records are 32 bytes apart; the store holds 128. Location `l` is record `l`. Two registers, both taken only while Idle, and
both clear `image_valid`:

| CSR | Meaning | Reset | Out of range |
|---|---|---|---|
| 0x40 `main_locs`, 7 bits | number of main records, 1..64. The overflow record of location `l` is record `main_locs + l` | 64 | 0 or above 64 acts as 64 |
| 0x1E `spec_locs`, 8 bits | number of records `R` in the spec region, which is bytes 0 .. 32 x `R` - 1 | 128 | 0 or above 128 acts as 128 |

A start is refused (`host_err`, cause 4) if `start_loc` or `recover_loc` is at or above `main_locs`, or if `main_locs` is above `spec_locs`. So neither can
name an overflow record. The compiler numbers the locations with overflow first (location 0 stays the start), so the overflow records leave no gaps.
CSR addresses 0x40 and up are a second page; 0x00 to 0x3F keep their meaning.

**Entry.** For an edge that fires in cycle t:

| Cycle | What happens |
|---|---|
| t + 1, t + 2 | FETCH, words 0 and 1 are read |
| t + 3 | FETCH, entry action; with `ovf`, overflow word 0 is read |
| t + 4 | first EVAL; edges 0 and 1 count. With `ovf`, overflow word 1 is read |
| t + 6 | edges 2 and 3 count (with `ovf`) |

The clocks do not shift: a clock reset in cycle t counts from t whatever the location's size. Only the cycle in which edges 2 and 3 become active is later.
Today the entry action is in t + 5 and the first EVAL in t + 6, so no edge counts later than now. A clock reset in t reads 3 in t + 4 and 5 in t + 6.

**Late cycles** (t + 4 and t + 5 of a location with `ovf`):
1. Pin changes stay latched and age as in FETCH. A second change on a latched pin is a double change, as in FETCH.
2. Nothing is judged a violation. TIMEOUT, UNEXPECTED and AMBIGUOUS wait for t + 6; a change is still logged with the cycle it was seen.
3. Edge 0 or 1 does not fire while a latched change from an earlier cycle on a watched pin is waiting that this edge does not use, nor
   while a watched pin, or one that edge 0 or 1 waits on, has a double change. So a fast edge cannot hide a violation on a watched pin.
4. A self-loop edge that waits on a change does not fire before t + 6. Other self-loops may; the load goes on.
5. If an edge leaves the location, the load is dropped. Edges 2 and 3 were never on offer.

**Edge order now matters for speed**, not only for priority: the edges needed first go in places 0 and 1.

**Compiler.** It refuses an edge whose window closes before the edge can count: `hi` below 3 (edges 0, 1) or 5 (edges 2, 3) if every way
into the location resets the edge's clock, below 0 or 2 if the entry action resets it. Edges that wait on a pin change are exempt (a change is judged with the clock as it
was when seen). With a prescaler it only warns.

**Compiler: held edges.** Rule 3 can hold edge 0 or 1 until t + 6. The compiler must prove that no window ends before that. The rule applies to an edge 0 or 1 of a location
with `ovf` that has an upper bound, does not wait on a pin change itself, and can be held (the location watches a pin, or edge 0 or 1 waits on one):
- the clock is reset by every edge into the location: `hi` must be at least 5;
- the clock is reset by the entry action: `hi` must be at least 2;
- the clock is not reset on every way in: refused, since nothing can be proved.

The spec is then refused, with the location and edge in the message. The condition approved by the owner named another way out, the full 5-cycle entry for such a location. It is not
built, because it would not help in the first and third case: the full entry evaluates the edge in t + 6 as well, exactly when the hold ends, so
the same window is missed on every entry instead of only some. It would also need a header bit, and all 56 are used. No spec in the test suite is refused by this rule.

**Stress mode.** One mode per run (CSR 0x02 bits 7:6). An edge with no upper bound is not stressed, and it is no longer possible to stress one edge alone.

**Removed.** The shadow, the prediction, CONFIG2 bit 1 (reads 0), `fetch_ahead.ml`, proof P24, image header byte 13 bit 0.
Image format 4; the loader refuses older images. Lanes, packet mode, trace and coverage keep their rules.

**Specs to change:** `eth10_tx`, `ppm_tx` (constants, by their written timing rules) and `swd_host` (edge order).

**Checks planned.** Lockstep with a count of late cycles, held edges and deferred violations; whole-range speed table; P17 and P18 for
the new entry; a new property that a change on a watched pin is never lost in the late cycles, with a planted bug that breaks it; at least two mutants per
rule above; then the group's layout.

**Approved choices (2026-12-23).**
1. Late overflow: 3 cycles for everyone; edges 2 and 3 become active two cycles later, the clocks do not shift.
2. Violations wait and fast edges hold back in the late cycles, on condition that the compiler proves a held edge cannot miss its window.
3. Overflow records after the main records, with the main count in a register and the hardware check of the start and recover location. (The proposal had
   no check; the owner asked for it. Cost with the wider region register: 143 um2 of cells before layout.)
4. Stress mode per run instead of per edge.
5. JTAG and SWD at half period 4 instead of 3 with fetch-ahead: 5 MHz instead of 6.7 MHz at a 40 MHz clock, with no prediction and no approval list.

## 256-bit records with two contexts (version 4, F1; rules approved by the owner 2026-12-27, built on branch v4)

A **context** is one running spec, A or B; **cycle** means the spec's own slot, which is 2 clocks with `dual` = 1. The V6 rules above hold (record fields, late cycles, held edges, edge order, stress per run). The rules below replace or add to them for two contexts.

**F1.1 Store.** 128 records of 32 bytes. Record `r` is words `2r` and `2r + 1`. A context has a **base** and a **main count**:

    main record of location l     = base + l
    overflow record of location l = base + main_locs + l

A time over 32,766 is stored halved, and an odd one is rounded so that the window gets wider by 1, never narrower: `lo` down, `hi` up. Example: 40,001 to 50,001 is stored as 20,000 and 25,001 and runs as 40,000 to 50,002.
An upper limit of 65,533 or 65,534 would need 32,767, which means no limit, so the compiler refuses it.

A's base is always 0. Targets stay 6 bits; location 63 cannot be a target, as in V6. So a spec has at most 64 locations, and 0 to 62 can be reached by an edge.

Bit positions in a record, bit 0 first. An overflow record has its two edges (2 and 3) at the same places and a header of zeros:

| Header, bits | Field | Edge, bits from 56 (edge 0, 2) or 156 (edge 1, 3) | Field |
|---|---|---|---|
| 0..15 | pin codes, 2 bits per pin: 0 keep, 1 drive 0, 2 drive 1, 3 release | 0..7 | change mask |
| 16..18 | clocks to reset | 8..22 | `lo` |
| 19..20 | TX operation | 23..37 | `hi`, all ones = no upper bound |
| 21..22 | counter operation | 38 | scale: `lo` and `hi` count double |
| 23..24 | invariant's clock, 3 = no invariant | 39..46, 47..54 | pin mask, pin values |
| 25..40 | invariant's limit | 55..56 | clock (3 reads clock 2) |
| 41..48 | watched pins | 57..60, 61 | flag, flag inverted |
| 49..50 | policy | 62..77 | pin codes |
| 51 | accepting | 78, 79..81 | send a bit, its pin or the lane command |
| 52 | interrupt on entry | 82..84 | clocks to reset |
| 53..54 | prescaler | 85..86, 87..88, 89..90 | TX, RX, counter operation |
| 55 | `ovf` | 91..93, 94..99 | RX pin, target inverted (0 = no edge) |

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

**F1.10 Port limits.** The engine's burst on the store is 2 or 4 reads instead of always 4, and a location can be left sooner. No number of v3 is reused.

*The last read is dropped when an edge leaves.* Overflow word 1 is read in the first EVAL. If an edge leaves the location in that same cycle the word is not needed, so the read is not made and the port is free for that clock.
(A self-loop stays in the location, so it does read.) Without this rule a chain of overflow locations, each left in its first EVAL, would read in every cycle, and lanes, table and host would wait without limit.
Example: location P with four edges is entered from an edge in cycle 100: reads in 101, 102, 103. Edge 0 fires in 104 and leaves: 104 is free, the next FETCH reads in 105. If nothing fires in 104, overflow word 1 is read in 104.

*Limits*, in clocks, from a request to the grant. Exhaustive search over all states of the store port, `formal/port/port_search.sh`; the same program gives v3's published numbers for v3's load.
Packet lanes at 32 or more clocks per byte beside a table (4 cycles per bit), 16 or more without:

| Contexts, packet lanes | lane 0 | lane 1 | table read, write | read after a store | read after `start` | host |
|---|---|---|---|---|---|---|
| 1, none | - | - | 5 | 10 | 10 | 25 |
| 1, one | 9 | - | 15 | 20 | 20 | 35 |
| 1, two | 9 | 19 | 25 | 30 | 30 | 35 |
| 2, none | - | - | 10 | 17 | 15 | 19 |
| 2, one | 17 | - | 20 | 27 | 25 | 29 |
| 2, two | 17 | 27 | 30 | 37 | 50 | 39 |

The write's limit is for a store with no `start` while it waits. With one `start` in that time it is 4 clocks more with one context (9, 14 or 19, 29), and with two contexts 17, 27 and 37 (P40, P41).

*Least distance between two table operations*, in the context's own cycles, for which these limits hold. The compiler refuses a spec that can go below it:

| Contexts, packet lanes | after a load or address operation | after a store | after `start` |
|---|---|---|---|
| 1, none | 7 | 12 | 12 |
| 1, one | 17 | 22 | 22 |
| 1, two | 31 | 36 | 36 |
| 2, none | 6 | 10 | 10 |
| 2, one | 11 | 15 | 15 |
| 2, two | 16 | 20 | 26 |

A spec without a store needs after `start` only what it needs after a load: no store of its own can still wait from the run before, and another image's is written long before this one is loaded and checked
(searched too: a read then waits at most 5, 15 and 25 clocks after `start` with one context, 10, 20 and 30 with two).

*Fast packet lanes.* With two packet lanes on an external clock of 2 cycles per bit (16 clocks per byte) the host can wait without limit; from 20 clocks per byte on it waits at most 25 clocks, 29 with two contexts
[searched over every state, `formal/port`]. The host library and the loader refuse to switch on the second packet lane, and to start, if a byte takes fewer than 20 clocks on either; a lane on an outside clock needs its speed from the user
(`clocks_per_byte`), as the chip cannot tell. While the host is kept out, only its own packet access waits: `stop`, `start`, every status output, the log, the coverage and the FIFOs are the same in every cycle as with a host that is served
[proved without a time limit, `off_equiv.sh SELF=3`], so STATUS and the CSRs answer. A second packet access then sets `host_err`. A partial byte at END can be lost on lane 1 up to 6 cycles
per bit with one context, on lane 0 up to 8 and on lane 1 up to 9 with two; `rx_overflow` and the lane's drop counter show it. The compiler warns below 7, 9 and 10 (END together with a `start` is not counted, and lane 0 is safe with one context).

**F1.11 Image.** Format 5. Header changes: `spec_locs` counts records; `main_a`, `base_b`, `main_b`, stress of A and B are carried. A format 5 loader refuses format 4 and older; v3's loader refuses 5 (it compares
for equality). The chip's read-only CSR `format_version` becomes 5 and the loader compares it with the image before it writes. The chip itself cannot tell a v3 record from a v4 one, so **this check is the only guard**.

## Compute records (version 4, F2; rules approved by the owner 2026-12-27 with ten changes, all in the text below)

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

| Condition | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---|---|---|---|---|---|---|
| true if | always | Z | not Z | C | not C | N | not N |

Operation `k` with `k < 3` is bits `56 + 24k` and up, else `128 + 24(k - 3)` and up. **Destination 7, the wires, belongs to stage 3: until then the hardware writes nothing for it and the compiler refuses it.**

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
of the next location can be over before its first EVAL. **Except the invariant of a location without edges:** it only reports (F2.12), so it is meant to be over.

**F2.9 Table.** Needs the table's ownership (rule 7 of Two contexts); without it a source reads 0xFF, a write does nothing, and `own_err` is set.
- *Table byte as a source* is `tbl_q`. With `tbl_ok` = 0 it is 0xFF and sets `tbl_late`. **It does not move the pointer**: the byte can be summed here and then sent by a `tbl_load` edge. **[Q5]**
- *`tbl_ptr` as a destination* does `tbl_ptr = {tbl_ptr[2:0], result}`, the same as `tbl_addr` today: high byte first, then low. **The pointer has 11 bits, not the plan's 12** (the table is at most 2,048 bytes).
- The read of the new byte is asked for **once, in the cycle after the record's last operation**, so two pointer writes in one record are one table operation for the port. After the first write `tbl_ok` is 0.
- **The compiler refuses a table byte as a source after a pointer write in the same record**: the byte cannot be there yet, so it would always read 0xFF. The same holds along a chain, by the least distance.
- The least distance counts from that cycle, and to the cycle of an operation that uses the table byte.
- With `tbl_en` = 0 a source reads 0xFF and a pointer write does nothing; neither is an error. `tbl_late` and the read of the byte belong to an operation that really uses it: a shift has no source B, a move no source A.
- **After a `start`** the byte is there after 12 cycles in a spec that stores (one context, no packet lane; 10 turns with two contexts), after 7 (6 turns) in one that does not. So a record in the start location itself, or entered in the first cycles, cannot use it: its operations
  come 4 to 10 cycles after the start. A record that the spec reaches later can, however short the record is: the compiler counts the shortest way to it (Data table, rule 24, and 24c for other start and recover locations).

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
After a `start` the registers and flags read 0 in operation 0; after a recovery they hold what they held at the violation. The compiler counts the `start` and the recovery as an edge into the record: age (F2.7), table distance (F2.9, for the locations it may lead to: Data table, rule 24c).
Both ways are tested, with one and two contexts.

**Status and small points.** `in_entry` is 1 during the operations, as in FETCH. With `pre_entry` a chain of compute records and the location after it is one load. A computed byte in `tx_sr` leaves `tx_last` as it is.

**F2.15 Language.**

    compute "check" [ r1 := r1 + rx; r2 := r2 xor rx; cmp r0 len ] ~if_zero:"done" ~otherwise:"next_byte"

The text format gets the same words. The compiler prints per record: operations, cycles added, age used of 15.

**Limits to say in the datasheet.** A computed byte can go to `tx_sr`, `cnt`, `tbl_ptr` or a wire, **not to the RX FIFO and not into the table**. There is no multiply, no left shift by itself (`r + r` does it), no call and return. The FIFOs hold 16 bytes: a longer burst needs a host that refills or empties them while it runs, or packet mode; a frame longer than 16 bytes cannot be committed (`rx_commit`); an RX watermark
above 16 never fires, and the host library refuses 17 to 30 (31 is "off").

**Demos.** The host is idle from `start` on.

| Demo | What v3 cannot do alone |
|---|---|
| LIN frame, both directions | the inverted sum with end-around carry; v3's sum unit is modulo 256 and only compares |
| I2C sensor, 16-bit registers, PEC sent | register number times 2 as the table address, and sending a PEC. v3 can already take a 16-bit *byte* address and check a PEC, so the demo must use the scaled address and send the PEC |
| Length-prefixed UART frame, checked and answered | the length comes from the data |
| Checker of the LIN checksum in Check role | logs a wrong checksum itself; v3 leaves it to the host |

**Planted bugs** (at least two per rule; these come first; `mutation/mutate.py`, `F2_*`): carry not kept; flags set without "set flags"; borrow inverted; an operation skipped; `last` ignored; the branch uses the flags from before the last operation; the branch
inverted; registers shared between contexts; registers not cleared by `start`; cleared by `recover`; a change lost in an operation cycle; the age stops at 7; the table read asked for after the first pointer write;
`tbl_late` not set; a pin action during an operation; coverage of the false branch counted as true;
a write of an operation survives a `start` in its cycle (one bug each for register, flag, pointer and wire); the clock macro off by one at a carry.

**Proofs, each with a vacuity check:** a record takes n + 3 cycles for every content; one context's operations change nothing of the other's; a change on a pin in any cycle is in `changed` at the next EVAL with the right age;
with no policy 3 in the store the chip equals stage 1.

## More pins, and wires between the specs (version 4, F3)

*Approved 2026-12-27 (V4_RULES.md), built 2026-12-28.* A spec keeps 8 **logical pins**. Settings say what each one reads and what else it drives. All are 0 at reset, and then the chip equals the one before F3 (proved: `formal/off_equiv.sh`, SELF=5).

**F3.1 Registers** (written while both are Idle, else ignored with `host_err` cause 1; read back at any time; unused bits read 0)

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

`ui[3..7]` pass the same kind of two flip-flops as `uio`, so they are 2 clocks old in the same way. Everything a spec does with a pin uses the logical pin: guards, watch, changes, RX shifts, the RX pin map, the lanes' data and clock
(with the `alt` of the lane's owner). The **trace records `uio`**, as today. The host library warns when the trace is on and a loaded spec uses an `alt` pin or a wire: the trace does not show it.

**The violation log's 8 pins are the context's logical pins**, as it sees them through its `alt` in that cycle. So a fault on `ui[3..7]` or on a wire is visible in the entry. The host library's text names them so. Test: a violation caused by a `ui` pin
and one caused by a wire, each with `uio` at the opposite level.

**F3.3 `alt` never makes a change.** A context compares the pins now with the pins one of its slots ago, **both seen through the present `alt`**. So a write of `alt` in Idle cannot look like a change, whatever the levels are.
Example: `uio[2]` = 1, `ui[5]` = 0, `alt_a[2]` goes 0 to 1 in clock 50, `start` in 51. In the first EVAL logical pin 2 reads 0 and its past sample also reads 0: no change.

**F3.4 Reading one pin and driving another.** `alt` moves only the input. The output of logical pin p stays at `uio[p]`, if the context owns it. So with `alt_a[0]` = 1 a full-duplex UART reads `ui[3]` and drives `uio[0]`.
**Such a pin does not see its own output**, so an open-drain bus needs `alt` = 0; the loader refuses it otherwise.

**F3.5 Outputs.** A 4-bit code per output `uo[4 + k]`: bit 3 on, bit 2 context, bits 1:0 logical pin 0 to 3. Off: debug nibble bit k. On: the value of that context's logical pin, **after its pin source** (engine, lane, clock,
inverted), or 1 if the pin is released. With `dual` = 0 a code that names B shows 1. The open-drain setting does not act here. The output is never released, so the loader refuses it for a pin with open drain and warns if the spec ever releases it.

**F3.6 Ownership.** `own` still says which context drives each `uio`. New: **a logical pin 0 to 3 that an output shows keeps its value also when the context does not own `uio[p]`**, so an SPI controller of A can drive `uo[4..6]` while B owns
`uio[0..2]`. An output is one more place for the pin: a context that owns `uio[p]` drives that too. The joint compiler gives `uio[p]` of a pin that only an output shows to the other context if that one uses it. A pin that the context neither owns nor shows stays as before: an action on it does nothing. `own_err` for a pin is set only if the context owns neither `uio[p]` nor an output that shows the pin.
**A limit:** pin sources (CSRs of `pin_src`) are one per pin number for the whole chip. If A and B both drive logical pin p, on different chip pins, they have the same source. The joint compiler refuses the pair when they need
different ones.
An output cannot be read back inside the chip, so a spec that reads its own driven pin (`spi_controller_mode` reads SCK) does not work there without a board wire. **A checker sees `uo[4..7]` only through a board wire to an input**, or by a wire (F3.7) that carries something else. The datasheet says so.

**F3.7 Wires.** Three bits, 0 at reset; a clock in which both contexts are Idle sets them to 0 at its end, and their past samples too. So a run that starts from Idle begins with 0, and going back to 0 can never look like a change to a running spec.
A `start` during a run keeps them (clearing them there would be a change in the first load); the host library stops first. Operation destination 7 writes result bits 2:0 to the wires **the context owns** (with `dual` = 0 all three, whatever `wire_own` says); the others keep their value and nothing is reported.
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

**F3.8 What stays on `uio` only.** The falling-edge sampler (CSR for 10BASE-T). The loader refuses it for a lane whose data pin has `alt` = 1. The lanes' registers cannot be read back, so the host library remembers what it wrote to them, and the OCaml loader is told (`?lanes`). A lane's early sample is taken after the first flip-flop, for `ui` as for `uio`; for
a wire it is the wire. So a lane, which has one more flip-flop of its own, works with a chip pin 2 clocks and with a wire 1 clock after the change.

**F3.9 Single context.** `alt_a`, `out_sel` with context A and the wires work with `dual` = 0. The loader refuses a setting that names B.

**Demos.** (1) SPI controller on `uo[4..6]` and `ui`, with the FIFOs, beside an I2C device on `uio` with the table: no shared chip pin. (2) B tells A over a wire that the address matched. (3) full-duplex UART on one logical pin.

**Limits.** At most 8 logical pins per context, 3 of them wires, 5 of them `ui`. One pin source per logical pin number for both contexts. The outputs cannot be released, cannot be read inside the chip, and the trace does not show them, the `ui` inputs or the wires.

## Packet mode (WO-3.1, 2026-11-30; model 2026-12-01, RTL 2026-12-01)

The location store doubles as a packet buffer: a lane in packet mode takes its TX bytes
from the store and writes its RX bytes into the store, in place of the TX and RX FIFOs.
The engine reads the store only during FETCH, so lanes and the host use the idle cycles.
No new macro.

**Byte addresses.** The store is 4,096 bytes: byte address `a` (12 bits) is byte
`a[3:0]` of word `a[11:4]`, little-endian (byte 0 = bits 7:0), the same numbering as the
records space `{loc 6, beat 2, byte 4}`. Byte writes use the macros' bit write mask (the
IHP model: `memory = (memory & ~bm) | (din & bm)`); record writes keep all bits enabled.
A read returns its word the cycle after the read, and the output holds until the next
read [Source: IHP-Open-PDK 2bbec755, `RM_IHPSG13_1P_core_behavioral_bm_bist.v`].

**Spec region.** CSR `spec_locs` (0x1E, read/write, 7 bits, 1..64; 0 acts as 64; reset
64) gives the number of locations the spec uses, locations 0 .. `spec_locs` − 1, so the
spec region is bytes 0 .. 64 × `spec_locs` − 1. Everything above it can be packet
space: a 20-location spec leaves 2,816 bytes. The register is in the core; a write
(values above 64 also act as 64) is accepted only while Idle (else ignored, `host_err`
cause 1), clears `image_valid`, aborts a running sweep like a `crc_expect` write, and
sets the length of the image check sweep (Image validation). A `start` with `start_loc` or `recover_loc` ≥
`spec_locs` is refused like a start with an invalid image (`host_err` cause 4).

**Lane CSRs** (lane configuration bytes 24..27, written under the lane rules): `pkt_en`
(byte 27 bit 7), `pkt_start` (12 bits, bytes 24-25) and `pkt_len` (12 bits, bytes
26-27 bits 11:0; 0 means no bytes). Read-only status `pkt_cnt` (12 bits, CSRs 0x25-0x26
lane 0, 0x27-0x28 lane 1, little-endian): the bytes the lane has moved since its last GO.
A region is accepted only if it lies above the spec region and inside the store
(`64 × spec_locs ≤ pkt_start` and `pkt_start + pkt_len ≤ 4096`); the loader and the
compiler reject anything else, and the hardware refuses lane accesses outside it (below).

**TX lane with `pkt_en`.** GO sets the lane's pointer `p = 0`, empties its one-byte head
register (discarding a read in flight) and **arms** the lane (mode Armed, also with
`clk_pin_en`). While the lane is Armed or Run, its head is empty, no read is in flight
and byte `pkt_start + p` is in its region (`p < pkt_len`, and the address is in the store
and above the spec region), the lane requests a read of that byte. In the cycle the read
is granted `p += 1`; the store returns the word in the next cycle, and the byte is in the
head register at the end of that cycle. An Armed packet TX lane goes to Run in the first
cycle in which its head is full or no read can be made; with the divider that cycle is
its first bit start (as an RX lane's first edge), with `clk_pin_en` the first clock edge
from then on is. **A one-byte region sends 0xFF**: after its only read no other can be
made, so the lane starts a cycle before the byte arrives (BUGS N39; in the frozen chip too).
Give a sending lane a region of at least 2 bytes. So a frame starts at least 3 cycles after GO (7 when the GO edge's
location change makes the engine FETCH first [Measured: test_packet.ml]). The lane's
FIFO load (step 2 of TX) takes the head instead of the TX FIFO's head: a byte if the head
is full (the head empties at the end of the cycle), 0xFF if it is empty (as an empty
FIFO). The TX FIFO is not touched by this lane. END, the reset command and `stop` end the
lane's reads (head emptied, a read in flight discarded) until the next GO. The head is a
register, so the lane's byte never comes straight from the macro output.

**RX lane with `pkt_en`.** GO sets `p = 0`. Each byte the lane pushes (a full byte, or
END's partial byte) goes, instead of the RX FIFO arbitration, into the lane's one-byte
write register together with its address `pkt_start + p`, and `p += 1`; from the next
cycle the register requests a write, and in the cycle it is granted the byte is written. A push is taken if the register is empty or is written in the
same cycle; otherwise, or if
the address is outside the region (`p == pkt_len`, past the store, or inside the spec
region), the byte is dropped, counted in that lane's RX drop counter, and sets
`rx_overflow`. A push in a GO cycle takes the pointer from before the GO (GO's `p = 0`
comes after). GO, END, the reset command and `stop` leave the write register alone: a
byte taken is always written, except that a `spec_locs` write (Idle only) discards it. The RX FIFO takes no byte from this lane (the bridge bit
does not apply to it either). `pkt_cnt` is `p`: bytes taken since GO for RX, bytes read
into the head since GO for TX (one more than sent while the head holds the next byte).

**Host access** (new space 7, packet bytes, read/write, address = byte address, auto-
increment). Allowed Idle and Running. Core port: a request (`pkt_req` with `pkt_we`,
12-bit `pkt_addr`, `pkt_wdata`) enters a one-entry request register at the end of its
cycle and competes for the store from the next cycle; `pkt_busy` is high while a request
waits or its read is in flight; a read's byte is in `pkt_rdata` (held until the next
read) at the end of the cycle after its grant. So with a free store port a write frees
the port 2 cycles after the request and a read 3 cycles after
[Measured: test_packet.ml].
Refused, setting `host_err`: any request during the image check sweep (cause 5); a
request while `pkt_busy`, or a write to a byte inside the spec region (cause 7). A refused
write does not change the store or `image_valid`; a write above the spec region never
clears `image_valid`. The SPI port issues one request per data byte. A read's first data
byte is a dummy 0, then come the bytes from the address on: the first read is requested
when the address is complete, and each next one once MISO has loaded the byte before
it, so each read has a whole SPI byte to be served (below): 64 cycles at SCK's limit of clk / 8, of which up to 60 may pass before the
grant. And a
new read never overwrites `pkt_rdata` before MISO has taken it [Measured: test_spi_host
"packet mode through SPI only": 00 5a a5 3c 42 for 4 bytes written]. The records space (1) is Idle only; each byte is written by itself, and each
clears `image_valid`.

**Byte writes take one cycle** (version 3; up to version 2 they were read-modify-writes in two cycles). A granted write (lane or host) drives its byte on
all 16 places with a one-hot byte mask and is done in its grant cycle. Rules and limits: One-cycle byte writes, at the end.

**Arbitration of the store port**, one access per cycle, in this order:
1. the engine: FETCH reads and the image check sweep (never delayed);
2. lane 0, then lane 1 (a TX read request or an RX write request);
3. the host (space 7).
A record write (Idle only) counts as the engine. A request waits, unchanged, until it
is granted. The sweep reads the store in every cycle, so a lane still running while the
engine is Idle (after a halt) gets no access during a sweep and its RX bytes are dropped
and counted; `stop` first. FETCH reads at most 4 cycles in a row
and is followed by at least 2 cycles without an engine read (the last FETCH cycle and the
first EVAL cycle). A host `start` in the fourth read cycle restarts FETCH: 8 reads in a row (corrected 2026-12-25; this section said 7).
How long a request waits, and when a byte can be dropped: rules 7 to 10 of One-cycle byte writes.

**Formal (formal/spex_props.sv; for version 3, 2026-12-25).** P13 = (a): in a FETCH read cycle the store port reads, does not write, and its address is
`{cur_loc, beat}` (PDR). P14 = (b): in the cycle of a lane's write the store writes the word at the address computed at acceptance, with the mask bit of that
byte alone and the accepted byte in its place; that address is below 4096, at or above `spec_locs · 64` and inside `[pkt_start, pkt_start + pkt_len)` as
all three stood **at acceptance** (the props snapshot them) (k-induction, K = 12). P15 = (c): accepted bytes minus written bytes equals the write register's
valid bit, a pushed byte is accepted exactly when it is in the region and the register is empty or written in that cycle, else dropped, and a dropped byte sets `rx_overflow` and raises its lane's drop counter by one (PDR). P35: never a
read and a write in one cycle, and a write sets exactly one mask bit. P36: the engine reads in FETCH beats 0 to 3 and in no other cycle, in that order unless a
start or stop comes. P34: every limit of rule 8 below except the host's 41, on this RTL, with the engine's read replaced by one or two contexts that read as P36 says, each with at
most one restart. The two-context rows are proofs about the port alone: this version has one context. In P14, P15 and P34 the lanes' RX pushes, their bytes and the TX
read requests are free inputs. Each limit made one cycle tighter gives a counterexample, so none is vacuous or larger than needed. The host's 41 (two contexts, both
restart, second requests) is not proved: undecided at 1500 s, no longer wait in 45 cycles from reset, and the exhaustive search gives 41. Planted bugs:
`formal/vacuity.py`. P1 to P12 leave the store data free.

**A byte in flight across a configuration change.** A `spec_locs` write (Idle only)
discards a byte waiting in either lane's write register and a waiting host request (their
addresses were checked against the old spec region); the discarded lane byte is not
counted as a drop. A change of a lane's `pkt_start` / `pkt_len` does not: the waiting byte
lands at the address computed when it was accepted (normally within 8 cycles; longer only
if `pkt_en` is cleared with the byte waiting). So nothing is ever written inside the spec
region while the engine runs (formal P8, A8d).

**Loader (2026-12-02, image format version 2).** The image holds the spec region only:
header byte 12 = `spec_locs` (default: the spec's own location count), then
`spec_locs` x 64 bytes and their CRC-32. The loader writes stop, SPEC_LOCS, the spec
region, `crc_expect`, `verify`; it never writes the packet area. `Spec.store_image`
refuses a spec with more locations than `spec_locs`; jump targets are resolved by name,
so they are always below the spec's own location count. `Loader.packet_regions` refuses
an empty region, one starting inside the spec region, one past byte 4095, and two that
overlap; `set_packet_regions` writes lane bytes 24..27 only after the check.

**Open points.** 10BASE-T receive also needs WO-3.3 or a different Manchester receive rule
(WO-3.0: no jitter tolerance at divider 4); transmit does not.

## 10BASE-T transmit (WO-3.2, 2026-12-03)

No new hardware: a spec (`Protocols.eth10_tx`) on lane 0 in packet mode, with the
engine for the line states the lane cannot make. Receive is in the next section (WO-3.3:
the 2026-12-03 decision for transmit only was reversed on 2026-12-04).

**Clock.** 40 MHz, lane divider 4: a bit is 4 cycles (100 ns), each Manchester half 2
cycles, with no fractional divider and so no added jitter. Other clocks give 4 or 5
cycle bits; do not use them for Ethernet.

**Pins.** TD+ uses source "lane 0 AND engine" and TD- uses "NOT lane 0 AND engine", both
push-pull. The engine pin value is the transmit enable: engine 0 drives both low, zero
differential (idle); engine 1 gives TD+ = `out` and TD- = NOT `out`. The lane's Manchester
line is `out = NOT bit` in the first half of a bit and `out = bit` in the second
(ENGINE.md, Bit lanes), which is 802.3's Manchester with a 1 positive (TD+ high) in the
second half.

**Frame.** The host writes the whole frame into the lane's packet region (preamble
7 x 0x55, SFD 0xD5, destination, source, type or length, data padded to 46 bytes)
without the FCS. It sets `frame_bits` to 8 x the byte count and pushes any byte into the
TX FIFO as a doorbell. Lane 0 configuration:
- Manchester, `lsb_first`, no stuffing;
- `poly` 0x04C11DB7, `crc_width` 32, `crc_inv` 1;
- `init` = the register value the 8 preamble and SFD bytes bring to all ones
  (`Protocols.eth10_crc_init`, the CRC step run backwards as for USB's SYNC and PID),
  so the CRC covers destination to data as 802.3's FCS does.

The lane sends the FCS from `crc[31]` on, inverted: 802.3's x^31 coefficient first,
complemented.

**Spec locations.**
- **idle** (prescale /512, accepting; entry: both pins zero). The doorbell edge pops the
  TX FIFO, sends lane 0 GO and goes to **arm**. After `nlp` clock ticks (16 ms at
  40 MHz, 1250 x 512 cycles) with no doorbell, it goes to **nlp**.
- **nlp**: a positive link pulse: nlp's entry action sets the enable (the lane is Idle,
  so `out = 1`), a self-loop edge at clock `lpw` clears it (no fetch), and the next edge
  (`after lpw`) returns to idle. Idle's edge resets the clock, which counts through the
  FETCH; `lpw` 6 gives 100 ns [Measured: test_eth10.ml]. The period measured
  15.974 ms [Measured: test_eth10.ml].
- **arm**: the doorbell edge resets clock 0. At `at 4` (the clock counts through the
  FETCH) the enable turns on in the cycle the lane's first cell starts, 7 cycles after
  GO, so nothing positive shows before the preamble [Measured: at 5 clips the first half
  bit]. This relies on no other store access delaying lane 0's first read (lane 1 idle;
  the host has finished writing the frame before the doorbell). It also arms the CRC and
  goes to **frame**.
- **frame**: a self-loop on the lane's done flag. From the cycle `done` sets, `out` is 1
  (TD+ high).
- **tp_idl**: hold the positive level for at least 250 ns after the last bit (802.3
  TP_IDL [Memory: clause 14.3.1.2.1, at least 250 ns]), then enable 0 and go back to
  idle. Measured: 300 ns after a last bit 0, 350 ns after a last bit 1.

## 10BASE-T receive (WO-3.3, 2026-12-04; owner decision: receive is needed)

The lane's Manchester phase tracker (Bit lanes) tolerates +-12.5 ns of edge jitter at
divider 4. Framing and the FCS check are the host's: the preamble may lose bits on the way
(the receiver locks on part of it), so the lane receives everything from its first edge and
the host finds the SFD in the bits.

**Pin.** RD: the receive pair through an external line receiver, 1 for a positive
differential. Idle (no differential) must read 1, so TP_IDL's positive level and the idle
that follows are one quiet high level [Estimate: a receiver with offset or squelch to the
high side; to check on the board]. A link pulse on an idle-high line makes no change.

**Lane** (lane 0 in packet mode, RX):
- Manchester, divider 4, `lsb_first`, no stuffing, no CRC (`crc_width` 0, `crc_resid` 0);
- `skip` 0 and `frame_bits` 65535: END ends the frame;
- region `pkt_len` >= 1,530 bytes (preamble, SFD, frame and FCS, plus a few bytes for line
  noise after TP_IDL).

**Spec locations** (`Protocols.eth10_rx`):
- **arm**: a self-loop decrements the counter to 0; at 0, GO for lane 0 (Armed) and go to
  **rx**.
- **rx**: any change on RD resets clock 0 and loads the counter with 8 (a self-loop, so no
  FETCH while the frame comes in). Eight cycles with no change, with the counter not 0,
  send END and go to **eof**: two bit times of silence is TP_IDL.
- **eof** (IRQ on entry, accepting): the frame is in the region and `pkt_cnt` holds its byte
  count. The host reads it, then pushes any byte into the TX FIFO as an acknowledgement. The
  edge pops it and goes to **arm**.

A frame that starts during the FETCH into **rx** (5 cycles after GO) can see more than one
RD change before the first EVAL (AMBIGUOUS). Frames are at least 9.6 us apart (the
interframe gap), so this happens only for a frame already under way when the spec
starts.

**Host.**
1. Read `pkt_cnt` bytes from the region.
2. Find the SFD: the first `1 1` after alternating bits, LSB first. Realign the bits after
   it into octets.
3. Check the FCS (CRC-32 over destination to data). Drop frames shorter than 64 octets.

**Not done.**
- The host side of ARP and ping: there is no new-arch MicroPython library yet (WO-2.2).
- Collision detection and full duplex: a half-duplex station would need the receiver's
  activity during its own transmit; not specified.
- The analog shape (802.3 templates after the transmit filter and magnetics) is not
  checked: the tests read the digital pins only.

**Limits.**
- Frame length up to `frame_bits` = 65,535 bits (8,191 bytes); 802.3 needs at most 1,526
  with the preamble.
- The packet region must hold the frame: for a 1,526-byte frame `pkt_len` >= 1,526, so
  `spec_locs` <= 40.
- The host writes the next frame while the engine is in idle. A doorbell during a frame
  waits in the TX FIFO.

## One-cycle byte writes (version 3, T0.3; rules approved by the owner 2026-12-25 with corrections, built on branch v3)

**Why.** A byte write takes two back-to-back port cycles today (Packet mode: read the word, write it back). With two contexts (F2) taking turns,
each context's FETCH reads for 4 of its own cycles and then leaves at least 2. At 2 of the 6 possible offsets between two such
contexts no two free cycles are adjacent [calculated]: the second cycle is always taken and the write is retried for ever (example 4).

**Rules.** They replace "Byte writes are read-modify-writes" and the first two words of "whole words, Idle only" for the records space.

1. The store's write port has a mask bit per byte. Every write drives one byte on all 16 places and sets exactly one mask bit.
2. A granted byte write (lane 0, lane 1, host) is done in its grant cycle: byte `a[3:0]` of word `a[11:4]` changes at the end of that cycle and
   the write register or host request is free from the next cycle. There is no write-back cycle, nothing is abandoned and the port can be granted
   again in the next cycle.
3. Order of grants, region checks, drop counts and the discard of a waiting byte by a `spec_locs` write do not change.
4. A write leaves the store's read register alone, so a read granted the cycle before still returns its word.
5. **Records space (SPI space 1).** Each byte is written by itself as it arrives, with the same Idle rule and `image_valid` cleared by each one. The
   128-bit collection register is gone. Before, the bytes of a beat were lost unless byte 15 followed; now each byte sent is written. The
   loader always sends whole records, so images load as before.
6. **The read enable is low in every write cycle** (`rec_re` = 0 when `rec_we` = 1), and the write enable is low in every read cycle. A read in cycle t
   followed by a write in t+1 still delivers its word at the end of t. [Assertion P35; tests on the macro's own model and the FPGA memory.]
7. **Reads in a row.** One context: 4. A `start` in the fourth read cycle restarts FETCH: 8 (`.RRRRRRRR`). Two contexts, taking turns: 8, and 16 if both
   restart. A START command takes at least 64 cycles over SPI, so there is at most one restart of each context in any wait.
8. **Latest cycle in which a request is granted** (1 = the first cycle it is up). A lane's bytes are 16 cycles or more apart (8 bits, 2 cycles each on an
   external clock). First number: only such bytes. Second number, an upper bound: each byte may be followed by one more request 2 cycles later (END's
   partial byte, a TX lane's second read). [Exhaustive search over all states of the port, `stop` included; proved on the RTL in P34, except the host's 41: searched, not proved]
   "Restart" = one `start` per context during the wait.

   **The host's restart numbers (15, 21, 29 and 41) cannot occur on the chip.** A `start` reaches the engine only through the SPI port, as the data byte
of a command of its own: 32 rising SCK edges after the last byte that asked for the packet port. At the fastest allowed SCK, clk / 8, that is at least
   252 cycles. A request is granted within 21 cycles if no `start` comes, so none is waiting then. The next request comes at least 192 cycles after a `start`, when its
   FETCHes are over. [Proved: S6 in `formal/spi_props.sv`, with P34. `HALF=4 SLOW=1 GAP=252 GAPR=192`: SCK at clk / 8 or slower. The default run allows any SCK the pins can carry,
   up to clk / 2, far outside the limit: there it is 63 and 48, and both are exact.] **The host's
   real limits: 11 cycles, 17 with a second request, for one context; 11 and 21 for two.** The lanes' restart numbers stay: a lane's byte can meet a `start`.

   | | Lane 0 | Lane 1 | Host |
   |---|---|---|---|
   | One context | 5 | 6 / 11 | 11 / 17 |
   | One context, a restart | 9 | 10 / 15 | 15 / 21 |
   | Two contexts | 9 | 10 / 11 | 11 / 21 |
   | Two contexts, both restart | 17 | 19 / 20 | 29 / 41 |
   | Reads in every other cycle, without end | 2 | 4 / 6 | 6 / 10 |

   Not covered: a spec that gives GO to a TX lane again and again within one byte (each GO asks for a read), and the image check sweep, during which
   nothing is granted: a lane's byte is then dropped and counted. **These limits are before the table**: with it only the host's change (Data table, rule 22).
9. **Whole bytes that can be dropped.** A byte is dropped only if the next one is pushed before it is granted: never with one context (at most 15 cycles
   against at least 16 per byte). With two contexts that both restart: below 17 cycles per byte on lane 0 and 20 on lane 1 (19 if lane 0 has no second
   request), so only on an external clock of 2 cycles per bit (lane 1: below 2.5). The divider (at least 4: 32 cycles per byte) never drops one.
   The host's bytes are at least 64 cycles apart.
10. **END's partial byte** is pushed in the cycle after the END; a whole byte completed one bit time before may still wait in the register. The partial
   byte is taken if the register is empty or is written in that cycle. Otherwise it is dropped, sets `rx_overflow` and counts one in the lane's drop
   counter; the whole byte is kept. A lane command comes only from an edge, so in an EVAL cycle, in which the port is free: lane 0 gets its grant there
   and never loses a partial byte. Lane 1 loses it only if lane 0 takes that cycle [exhaustive search, bit times 2 to 29; with and without restarts]:

   | | Lane 1 can lose its partial byte at |
   |---|---|
   | One context | 2 cycles per bit (an external clock at half the chip clock); no divider setting |
   | Two contexts | up to 3 cycles per bit; up to 5 if lane 0 runs at 2 cycles per bit and ends at the same time |

   A spec that needs lane 1's last bits at such speeds puts that receiver on lane 0. The compiler warns when an END on lane 1 meets an external clock below
   3 cycles per bit (`Spec.Host.pkt_rx_clock`; an average between 2 and 3 has bits of 2). The chip has no register for that speed, so the user must give it.

**Worked examples** (R = a FETCH read, W = the write, . = free; the byte's request is up from cycle 0)

| | Cycles 0, 1, 2 ... | Today | Proposed |
|---|---|---|---|
| 1. Port free | `. . .` | read in 0, write in 1, register free in 2 | write in 0, free in 1 |
| 2. FETCH starts in cycle 1 | `. R R R R . .` | read in 0, abandoned in 1; read in 5, write in 6 | write in 0 |
| 3. Lane 0 and lane 1 both waiting | `. . . .` | lane 0 in 0-1, lane 1 in 2-3 | lane 0 in 0, lane 1 in 1 |
| 4. Two contexts in locations of 6 turns, B 3 turns after A | A reads in 0 2 4 6 12 14 16 18, B in 1 7 9 11 13 19 21 23 | free cycles 3 5 8 10 15 17 20 22: no two are adjacent, so the write never ends | write in 3 |

**Cost to the user:** none known. A host write to the packet space frees the port 2 cycles after the request instead of 3.
**Risk:** layout only. Byte masks failed global routing in WO-3.1, and `pd/f1-bytemask` ended with hold -0.034 ns, 101 slew and 1 capacitance violation.
**Fallback, if the layout does not close (a rule for the owner):** a byte write that has waited a fixed time goes before FETCH. Entry time then varies.

## Violation log of 4 entries (version 3; approved by the owner 2026-12-25)

1. The log holds 4 entries instead of 8. Entry format, pop, timestamps, overflow flag and the drop counter do not change.
2. Example: 5 violations in cycles 10 to 14 of one visit, no pop: the first 4 are logged, the 5th sets `vlog_overflow` in FLAGS and adds 1 to the
   drop counter. With 8 entries all 5 were logged.

## Data table (version 3, F1; rules approved by the owner 2026-12-25 with corrections, phase 1 built on branch v3)

A spec that plays a device (an EEPROM, a sensor) needs bytes to send back. Today the host must push each one in time. The table is a block of bytes in the
location store that the spec itself reads and writes. Marks: [checked] = checked in the code or by a search, [design] = a choice that can still change.

**T1.1 Where it lives**

1. The table is in the location store, above the spec region (`64 x spec_locs` bytes). Coverage keeps its own store and works in the same run.
2. Its address is `tbl_base x 16 | (tbl_ptr mod size)`. The size is a power of two, 16 to 2,048. The base is a multiple of the size, so no adder is needed.
   The pointer wraps inside the table. The spec region is at least 64 bytes, so a table of 4,096 could never be aligned above it.

   | Spec locations | up to 32 | 33 to 48 | 49 to 56 | 57 to 60 | 61 or 62 | 63 | 64 |
   |---|---|---|---|---|---|---|---|
   | Largest table, no packet region | 2,048 | 1,024 | 512 | 256 | 128 | 64 | none |

   A packet region must fit beside the table, so with one the largest table can be smaller.
3. The loader refuses a table that is misaligned, starts inside the spec region, passes byte 4,095 or overlaps a lane's packet region. The image CRC
   does not cover the table, so the loader reads it back and compares.
4. The hardware refuses a table write below `64 x spec_locs`, whatever the settings are. **A refused write changes no byte, adds 1 to `tbl_drops` and sets
   `tbl_late`**, so it is never silent; the pointer still moves. The check is made in the cycle of the store. Table reads are not checked: a wrong base sends wrong bytes and harms nothing.

**T1.2 State and settings**

| Item | Bits | Meaning |
|---|---|---|
| `tbl_ptr` | 11 | current byte (2,048 needs no more; it was 12 in the proposal) |
| `tbl_q`, `tbl_ok` | 8 + 1 | the byte at the pointer, read ahead, and whether it has arrived |
| `tbl_rv`, `tbl_infl` | 1 + 1 | a read is wanted; a read was granted in the last cycle |
| `tbl_w`, `tbl_wa`, `tbl_wv` | 8 + 12 + 1 | one waiting write |
| `tbl_late`, `tbl_drops` | 1 + 4 | sticky: a load came too early, or a store was dropped (rule 18) or refused (rule 4); how many stores, stops at 15 |
| CSR 0x48 `tbl_base` | 8 | start of the table / 16 |
| CSR 0x49 `{tbl_en, tbl_ro, 0, 0, tbl_size}` | 6 | on, read only, log2 of the size. 0 to 3 act as 4, 12 to 15 as 11 |
| CSR 0x4A, read only | - | `{tbl_late, 0, 0, 0, tbl_drops}` |

That is 62 flip-flops with the settings. 0x40 to 0x47 stay free for the parked overflow records (`main_locs`).

5. **A full address decode** (approved). The port decodes only bits 5:0 of a CSR address today, so a write to 0x41 also writes 0x01, and a burst that runs past
   0x3F writes CTRL [checked: `host_spi.ml`]. From phase 1 every CSR read and write checks all 16 address bits. An address with no register reads 0 and ignores
   writes, also the unused ones below 0x40. This is the only change a host can see with the table off. Tests: write and read back every address from 0x0000 to 0xFFFF
   in simulation, and a proof that a write changes no register but the one at its address.
6. `start` sets `tbl_ptr` to 0, clears `tbl_ok`, `tbl_late` and `tbl_drops`, and asks for byte 0. A store that waits is still written.
   **`stop` and a halt cancel the table read that waits or is on its way** (example 7); a waiting store is still written. A `spec_locs` write discards it, as for packets.
   The settings can be written only while Idle; a write while running is ignored and sets `host_err`, cause 1.

**T1.3 Operations** (edges only; at most one per edge)

| Operation | Effect | Encoding (with `tbl_en`) |
|---|---|---|
| `tbl_home` | `tbl_ptr` = 0 | `rx_op` none, no `send_bit`, `rx_pin[1:0]` = 1 |
| `tbl_addr` | `tbl_ptr` = `{tbl_ptr[2:0], rx_sr}` | the same, 2 |
| `tbl_load`, `tbl_load_rev` | `tx_sr` = `tbl_q` (or reversed), then `tbl_ptr` + 1. The TX FIFO is not popped, `tx_underrun` not set, `tx_last` cleared; the byte CRC unit counts it as a TX load | the same, 3, with `tx_op` load or load_rev |
| `tbl_store` | `rx_sr` is written at `tbl_ptr`, then `tbl_ptr` + 1 | `rx_op` push, `rx_pin[2]` = 1 |

7. **The encodings are free** (approved, subject to this scan). [checked] A recorder in the compiler noted every spec that these programs compile: the whole test suite
   (418 tests, held-out rounds 2 and 3 included), the 37 host tests with their learned specs, the named images that the examples load, the reachability check, the WS2812 figure
   and the test vector generators. **817 different named specs under 231 names: none uses either combination.** The 870 random specs of the lockstep tests
   are apart: they are compiled with the checks off and use both on purpose (846 and 582 of them). With `tbl_en` = 0 they must behave as today, and phase 1 must
   run them with it on as well. In the sources only five helpers write `rx_pin`; none sets bit 2 on a push, and `tx_width` is always used with a `send_bit`.
8. **With `tbl_en` = 0 they do what they do today:** a plain push; nothing, or a wider shift, for `rx_pin[1:0]`.
9. **Shift width.** `a_tw` is `rx_pin[1:0]` on every edge with no RX op, also without a `send_bit` [checked]. So `tbl_home` with a TX shift would shift
   by 2. The compiler refuses a TX shift on an edge with a table operation, and code 3 without a load (in the hardware that is no table operation). The hardware is not changed: that path is long.
   With the table on it also refuses a `tx_width` without a `send_bit`, which would be a table operation, and with the table off any table operation.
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
    later read (rules 16 and 17). Proved on the RTL (P39): after an accepted store to P, every later load from P that has a byte gives that byte until P is written again. Exceptions, both
    visible: a store dropped by rule 18 (`tbl_late`, `tbl_drops`), and a table with `tbl_ro`. A write refused by rule 4 is a dropped one.
20. **Priority:** FETCH, lane 0, lane 1, table (write, then read), host.
21. **The lanes' limits do not change:** the table is below them. [checked: same search]
22. **New limits**, one context, 1 = the first cycle the request is up [exhaustive search over all states of the port; proofs below]:

    | Lanes in packet mode | Table read | Store: its write | Read after a store | Host, no table | Host with the table |
    |---|---|---|---|---|---|
    | None | 5 | 5 | 6 | 5 | 11 |
    | One | 6 / 11 | 6 / 11 | 11 / 12 | 6 / 11 | 12 / 17 |
    | Two | 11 / 17 | 11 / 17 | 12 / 18 | 11 / 17 | 23 / 53 |

    Second number: a lane may ask again 2 cycles later (rule 8 of One-cycle byte writes). A `start` during the wait does not lengthen a read's: it
    begins a new request. **It makes a store that already waits wait 4 cycles more** (a second FETCH): 9, 10 / 15 and 15 / 21. The byte is still written, and the read that the `start` asked for
    comes after it: within 6, 11 / 12 and 12 / **29** cycles. [Correction 2026-12-25: the text first said that no wait gets longer.]
23. **Least distance between two table operations** (approved), in the spec's own cycles. "Host with the table" above holds only with it:

    | Lanes in packet mode | After home, addr or load | After a store | After a `start` |
    |---|---|---|---|
    | None | 7 | 8 | 8 |
    | One | 13 | 14 | 14 |
    | Two | 25 | 25 | **31** |

    None and one are the limit + 2 (rule 15). Two lanes would need 19 and 20, but then the host could wait 71 cycles, longer than the 64 between its bytes at the fastest
    allowed SCK. 25 is the smallest distance that keeps it at 53 (24 still gives 71). **`start` counts as a store** (byte 0 is asked for, and a store of the run before may still wait).
    **With two lanes it needs 31, not the 25 approved at first** [found by a proof, then by exhaustive search, 2026-12-25]: the waiting store and the read are both served late
    because the lanes ask again before them, 29 cycles and 2 more. Only a `start` during a run, within 21 cycles of a store, can cause it. The chip does not change, only the compiler.
24. **How the compiler counts:** over all paths from one table operation to the next, the shortest one, in cycles. An edge that stays takes 1, a change of location 6.
    - **Clock windows.** An edge with a lower limit `lo` on a clock that was reset on the path cannot fire before that clock reads `lo`. The clock starts at 0, **or at up to 5 if the
      edge that reset it waits on a pin change** (R1b: it starts at the change's age), so 5 are taken off such a window. A clock not reset on the path gives nothing.
      Upper limits and pins give nothing. With a prescaler a tick is counted as 1 cycle, which is on the safe side.
    - **`start` is a table operation** that resets all clocks, at location 0. So the first load too needs the full distance, along the way the spec really goes.
    - **Recovery.** From a location with the recover policy the path also goes to `recover_loc`, in the time of a change of location, with no clock reset. The compiler takes location 0.
    - **24c. Another start or recover location** (a host setting). Until stage 3 of version 4 the compiler assumed that the host may name any location, and refused a spec if any of them was too close to a table operation,
      also one that no path reaches so early. Now it works out for each location with how many packet lanes a start, and a recovery, may lead there, and writes this into the image (bytes 20 to 83, 4 bits per main record).
      **The loader refuses to start** with a location that is too close for the lanes in use, and refuses to switch on a lane that would make it so. A host program that goes round the library gets 0xFF and `tbl_late`.
      Example: `a` waits for a pin, `b` waits 20 cycles, compute record `c` adds the table's byte, `d` stores. From a start in `a` the first operation of `c` comes at least 32 cycles later; 12 are needed: taken. A start in `c` itself would read the byte after 4 cycles:
      the loader refuses that start, and only that. If `a` had a second edge that goes straight to `c`, the operation could come after 8 cycles, and the compiler refuses the spec and names the start, the operation, 8 and 12.
    - A window on the load's own edge, on a clock that the operation before it resets, satisfies all of this.
    - **It assumes two packet lanes** unless the spec's host options say none or one. It refuses a spec that can be too fast and names the two edges.
    - **The image carries the result.** The format version goes from 3 to 4, so older chips and loaders refuse the image and this chip refuses older images. Header byte 14: bits 1:0 what the spec is
      safe for (0 no table operation, 1 no packet lane, 2 one, 3 two); **bit 4 the distance rule: 0 one context (rule 23), 1 two contexts (Two contexts, rule 24)**; the other bits 0. A loader refuses
      an image with another bit set. The rule must match `dual` (Two contexts, rule 24a).
    - **The loader refuses** to start a spec when the host has switched on more packet lanes than that, and refuses to switch on a lane that would. It checks at both
      moments, because lanes can be set before or after the image. A host program that goes round the library gets 0xFF and `tbl_late`, never an old byte; its own port
      requests can then wait without limit. The lanes are not affected.

25. and 26. (two contexts: the waits and the least distances) are now rules 25 and 24 of Two contexts, for turns that always alternate. What stood here was for the plan's first turns.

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
(the host port alone, 20 bytes): a byte that is ready in cycle 64 is read correctly, one in 65 is wrong.] With two contexts the longest host wait is 35 clocks (Two contexts, rule 25), so there is more room.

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
| 10. `start` in 0 | `. R R R R T . .` | byte 0 is read in 5, ready in 7. The first EVAL is 6: a load there gives 0xFF. The compiler asks for 8 |
| 11. A pin changes in 2, on the way into location L; L's edge waits on it and fires in its first EVAL, 6, with `tbl_addr` and a clock reset | `. T . .` after 6 | the clock reads 4 in 7, not 0. A load at "clock >= 6" comes in 9, 3 cycles after `tbl_addr`, not 7; the largest age, 5, is a change in 1. The window must be 11 |
| 12. A store in 0 to a byte below `64 x spec_locs` | `. T .` | nothing is written; `tbl_drops` + 1, `tbl_late`; the next byte is read in 1 |

### How fast an SPI flash device can be

**Correction:** the first version of this section said "about 1 MHz" for a read. That counted a change of location for the address and for the load. Neither needs one.

Plain read (03h), mode 0, no packet lanes, as first planned, with a half period of 9 cycles:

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

**Measured on the real device** (`Devices.spi_flash`, test_table_devices.ml) [simulated: RTL and model in lockstep, half periods 2 to 24 cycles, 4 phases each]:

| | Half period | SCK at 40 MHz |
|---|---|---|
| Read (03h) and read ID (9Fh), no packet lanes | 10 cycles | **2.00 MHz** |
| **Fast read (0Bh)**, no packet lanes | 5 | **4.00 MHz** |

**Second correction:** this section predicted 9 cycles (2.22 MHz) for a read, as in the table above. The device needs 10: its data location can also be the start location, and a
load after a `start` needs 8 cycles, not 7 (rule 24). So the window in that location is 8 for every load.

A read that is too fast is never silent: in all 76 runs below the limits the device logged a violation (it watches SCK and checks its level), and none gave wrong bytes without one.

With packet lanes there is no measurement on the device. A stand-in on the old RTL (the TX FIFO in place of the table, the distance as a window) needed 15 cycles (1.33 MHz) with
one packet lane and 27 (0.74 MHz) with two. The device should need one more, 16 and 28 [estimated].

**Fast read** has 8 dummy clocks between the address and the first data bit, so the table never limits it. Its limit is the command decode (two changes of location before the second
address bit) and the time MISO needs. Real flash chips run far faster than both. I2C at 400 kHz has 52 cycles of SCL low, more than the 25 that two packet lanes need.

### What is proved, and what is only simulated

[Proved, unbounded, unless a line says otherwise; `hardcaml/spex/formal/RESULTS.md`]

- Rules 6 to 16 (which edge does what, the pointer, the byte a load takes): P37. Rules 2, 4, 12, 18, 20 and 21 (a store is taken and written once, or counted): P38.
- Rule 19, never an old byte: P39. A load that has a byte gives the last one written to that address; only a write by the host or a lane after the read ahead can be missed.
- Rules 22 and 23: P40, with a `start` at any time. Each limit fails one cycle tighter.
- Rule 5, no other CSR address reaches a register: S7, and every address tried in simulation (`test_csr_decode.ml`).
- Rules 1 and 8, table off: all outputs of the core equal those of the core before the table (`formal/off_equiv.sh`; registers start at 0). The replay vectors of group 1 are the same, byte for byte.
- Rules 3, 9, 13 and 24 are the compiler's and the loader's: tests only. That the compiler's paths cover every run of a spec is argued, not proved.
- The four devices of `src/devices.ml` ran in lockstep with the model, the host port idle for the whole run and coverage on: right bytes, `tbl_late` 0, no store lost.
  Sigrok's decoders read the same waveforms. On the flash the coverage counters overran (edges closer than their update), so its counts can be low.

**The finder (phase 3)** is a program on the host, `host/spex_margin.py` (T3.0). **An on-chip version was considered and rejected** (owner, 2026-12-26). The plan asked for at least 10 times more trials per second, or trials with no host at all.
Without any host traffic a trial would be at most 2.3 times faster on UART (369 us, of which 209 us are SPI frames), 2.2 times on I2C (269 us, 149 us) and 1.7 times on 1-Wire (1,142 us, 472 us) [simulated: 2 runs a value, 100 us
pause between runs, 6.7 MHz SCK without gaps between frames; the bound is time / (time - frames), so a real on-chip finder would gain less]. The rest is the transfer itself and the pause the device needs. A real host leaves gaps between its frames, so there the
gain would be larger; that is not measured (no board). Trials with no host at all are therefore not offered. No chip area is reserved for it.

## Two contexts (version 3, phase 2; rules approved by the owner 2026-12-26 with corrections, built on branch v3)

Two specs at the same time on one chip. Covers T2.2 to T2.4 of the version 3 plan. Labels: *searched* = exhaustive search over all states of a model of the store port; *simulated* and *proved, prototype* =
on a throwaway prototype's RTL, which is not the chip; *measured* = synthesis or timing analysis; *estimated* = arithmetic.

A **context** is one running spec: A or B. A **slot** is a clock in which a context is evaluated. "Clock" is always the chip's clock, 25 ns at 40 MHz.

**Turns**

1. **`dual` is a mode, written only while both contexts are Idle.** With `dual` = 0 the chip is the phase 1 chip, cycle for cycle; A is the only context.
2. **With `dual` = 1 the turns always alternate:** A, B, A, B. A context that is Idle leaves its slots unused; the other does not get them.
   This replaces T2.1's "with one running, it has every cycle" (owner, D1). With that rule a spec's clocks would count twice as fast from the moment the other stops: a UART would change its bit
   time in the middle of a byte, and a halt in B would break A.
   **One spec alone runs at full speed only with `dual` = 0.** With `dual` = 1 it runs at half speed even if the other context is halted or has nothing to do. The spec guide, the datasheet and the host
   library's text say so.

2a. **State per context.** Each context has its own copy of everything a spec can see change by its own doing:
    - location, phase and FETCH beat, role, recover location, the record registers (the store's word is held one clock longer in one shared register, so that each context finds its own);
    - **the previous pin sample** and what follows from it: `changed`, `multi`, `kept`, the age of each pin's change in slots and in ticks, the age of its second change;
    - the three clocks, the prescaler counter, the clocks reset by the edge that began this FETCH, the edges' age-adjusted limits;
    - `tx_sr`, `tx_last`, `rx_sr`, `rx_n`, the last shift's direction, the last pushed byte (byte compares), `cnt`, the running parity;
    - "timeout already logged", `halted_viol`, and the pin values and enables.

    Shared: pin synchroniser, FIFOs, lanes, table, byte CRC, log, coverage, trace, digest, LFSR, timestamp, `irq_flag`, the overflow flags, the drop counters.
    CSR 0x29 (`cnt`) and 0x07 (`CUR_LOC`) show A's.

    A write that changes `dual` (both Idle) moves no state on purpose: from 0 to 1 both contexts begin with what the one context held, from 1 to 0 the one context begins with what the context of the last
    slot held. A `start` clears what it clears today. The rest (`tx_sr`, `rx_sr`, `rx_n`, `cnt`, `tx_last`) a spec must set before it reads it, as after any `start`.
2b. **Short pulses.** With `dual` = 1 a context looks at the pins every second clock.
    - **A context is sure to see a pulse longer than 2 clocks (50 ns at 40 MHz).** With one context it is 1 clock (25 ns).
    - A pulse of 1 to 2 clocks is always seen by at least one context; **the other may miss it**. The one that misses it sees no change: no edge, no UNEXPECTED, nothing in the log.
    - A pulse shorter than 1 clock can be missed by both, as today. The bit lanes look every clock and are not affected.
    - So a pair can disagree about a glitch. "B logged nothing" means "nothing longer than 50 ns".
2c. **Stress.** The LFSR is one for the chip and moves every clock, as today, also when nothing runs. A looks at its bits [3:0], as today; **B at bits [15:12] XOR [7:4]**. That is the same sequence
    33,091 clocks away (of a period of 65,535), so B repeats a choice of A at the earliest 32,444 clocks (0.8 ms) later.
    With both in Stress, "fire now" comes in A's slot and in B's next slot together in 255 of 65,535 states: 1 in 257, as for two independent draws of 1 in 16 [computed over the whole period].
    With the same bits for both it would be 2,047, 1 in 32: half of A's choices repeated by B one clock later. Stress at `lo` or `hi` is no draw: there two equal specs do the same, as written.
3. **Each spec behaves as on a chip with half the clock:** 20 MHz, resolution 50 ns. Every window, prescaler and divider of the engine counts slots. The bit lanes, the table unit, the host port
   and the pins' synchroniser keep the full clock. The compiler takes the chip's clock and `dual`, and halves the clock itself.

   *Example 1: a change of location (6 slots, as today).*

   | Clock | 100 | 101 | 102 | 103 | ... | 110 | 111 | 112 |
   |---|---|---|---|---|---|---|---|---|
   | Turn | A | B | A | B | | A | B | A |
   | A | edge fires | - | loads the new location | - | | last loading slot | - | first evaluation |
   | B | - | evaluates | - | evaluates | | - | evaluates | - |

   A is away for 12 clocks (300 ns) instead of 6. B is not disturbed.

**Pins**

4. **`own` mask, 8 bits:** pin p belongs to A (0) or B (1). Written only while Idle.
5. In Drive and Stress an action on a pin the context does not own changes nothing, also not in the hidden register, and sets `own_err` (rule 9). Both contexts read all pins.
   **In Check, pin actions are not a use of the pin.** They do nothing, as today, and never set `own_err`, whoever owns it. **This does not make a controller spec a checker**: see rule 9a.
6. Values and enables are held in one register per context. A pin shows its owner's register in every clock, so it never moves with the turns.
7. A pin driven by a lane, or by "lane AND engine", must belong to the context that owns the lane. The loader checks this.

   *Example 2.* `own` = 0b00000100. In clock 200 A sets pin 0 low: pin 0 falls after clock 200, as today, and stays low in B's slots. In clock 201 B's action sets pin 0 high:
   pin 0 stays low, `own_err` = 1.

**Shared parts**

8. Each part has one owner bit, written only while Idle. What the other context gets:

   | Part | Not the owner, Drive or Stress | Not the owner, **Check** |
   |---|---|---|
   | TX FIFO | a load takes no byte and gives 0xFF; `tx_empty` reads 1; `own_err` | the same, with `own_err` |
   | RX FIFO | a push goes nowhere and is not counted as a drop; **`rx_full` reads 0**; `own_err` | the same, but no `own_err` |
   | Lane 0, lane 1 (a bit each) | the command is ignored, the lane's four flags read 0; `own_err` | the same, with `own_err` |
   | Data table | no operation, a load gives 0xFF; `own_err` | the same, with `own_err` |
   | Byte CRC | no update, `crc_good` reads 0; no `own_err` | the same |

   - A push in Check still ends the byte: `rx_n` goes to 0 and the last-byte compare takes it. If the context owns the byte CRC, the CRC takes it too, whoever owns the RX FIFO.
   - Lanes and table act on a bus or change state for the other context, so Check needs to own them, like Drive.
   - `reset both lanes` reaches the lanes the context owns; it sets `own_err` only if it owns neither.
   - **A lane belongs with its FIFO.** A lane whose owner does not own the FIFO it needs finds the TX FIFO empty (0xFF, `tx_underrun`) and its received bytes go nowhere; `own_err` is set for the lane's
     owner. The loader refuses it. With `rx_to_tx` the received bytes need the TX FIFO.

   Shared by both without an owner: the violation log, coverage, the trace, the digest, the 64 locations.
9. **The loader refuses** a pair in which a spec uses a part or a pin it does not own, **looking at the role as well as the spec**: in Check it ignores pin actions and pushes. It also refuses lanes that share a strobe (`samp_lane`) but not an owner, a lane without its FIFO, and a flag of a part that is not owned.
   If a host program goes round the library, the hardware does as in rule 8 and sets the sticky bit `own_err`, with the context and the part of the first case: 0 pin, 1 TX FIFO, 2 RX FIFO, 3 lane 0,
   4 lane 1, 5 table (in one clock: the spec's own case first, lowest number first, then lane 0's, then lane 1's). `err_clear` clears it. Reading a flag never sets it.
9a. **A checker needs a spec that listens.** In Check a pin action does nothing, so a spec that drives a pin and goes on by its own timer does not notice that the pin never moved. The I2C controller's
    write spec in Check ends 3 bytes with 3 ACKs, a STOP and 0 violations while SCL never moves [simulated; the owner's test, 2026-12-26].
    - **The compiler warns**, for a context in Check, about every edge and entry action that changes a pin and from which the spec can reach that pin's next change, or go round for ever, without an edge that
      confirms the change. An edge confirms it if it tests the pin at the level it was set to; after a `send_bit` or a `release` the level is not known, and any test of the pin counts. The line names
      the place and the pin: "in Check this spec does not check pin 0 there". An outgoing bit that is tested at any level is not warned about, though the test may not depend on the bit.
    - **32 of the 45 images for one context get the warning**, every one that changes a pin; the other 13 change none [computed].
    - The image carries the result (header byte 14, bit 5 for the spec or A, bit 6 for B), and the loader and the host library warn when a context starts in Check with its bit set.
    - `src/checkers.ml` has three specs that listen: I2C, SPI mode 0 and a UART receiver. Every step waits for a change on the pins, and a clock line that stands still is a TIMEOUT after a time the user sets
      (I2C and SPI have no such limit of their own). The UART has no clock line, so it counts the bits after a start edge by the bit time and checks where each further edge falls.
    - What they do not check: SDA's set-up time, times below 6 turns in the I2C checker, and a wrong change in the same turn as a right one. The I2C checker logs the first violation of a transfer
      and waits for the next START; the SPI checker logs all.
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

**Start, stop, halt**

12. **One `start` command starts both, one `stop` stops both** (owner, D5). There is no way to start or stop one of them alone. The `start` takes effect in A's next slot, so 0 or 1 clock later than today. B's first slot is the clock after A's.
    The chip's flags, the digest and the trace start with A; the table and the byte CRC with their owner. **A `start` is refused (`host_err` cause 4) if any of the four locations is outside the store:**
    A's start and recover location as today and, with `dual` = 1, B's.
13. A `start` while they run restarts both (today's rule for one). It drops nothing that waits: a table store that waits is still written.
14. **`stop`** stops both: the context of that clock in its slot, the other in the next clock. Lanes are reset in both clocks, so a command in the last slot does not start one.
    A `stop` 2 clocks after a `start` would meet B's own start and lose. The host port cannot do that: its commands are at least 64 clocks apart (P45 assumes 4).
15. **A halt is per context and does not stop the other.** The halted context goes Idle, its flag is set, its pins do what a halt does today, and its table read is cancelled if it owns the table. The other context is not touched.
    With `halt_both` = 1 the other one stops in its next slot, as by a `stop`; only the first has `halted_viol`.
15a. **What the halted context leaves behind** (`dual` = 1; with `dual` = 0 a halt does what it does today, also to a lane that runs):
    - **Its lanes are reset in the clock after the halt**, as by a `stop`: a lane that sends stops in the middle of its bit and its output goes to 1, the idle level; one that receives drops a partial byte and counts it.
      The other context's lanes run on. In a push-pull pin the idle level stays driven, like every pin of a halted context today. The host sees the halt by IRQ, `halted_viol` and the log.
    - **TX FIFO:** its bytes stay; nobody takes them until the next `start`.
    - **RX FIFO:** a byte pushed in or before the halting slot still arrives, and the host can read all of them. With `rx_commit` a violation drops the uncommitted bytes **only if the RX FIFO's
      owner had it**; a violation of the other context does not touch them.
    - **A waiting coverage update is still written**, and so is a waiting table store. Its table read is cancelled.

    *Example 3: start and halt.*

    | Clock | 301 (B's slot) | 302 (A) | 303 (B) | ... | 351 (B) | 352 (A) | 353 (B) | 354 (A) |
    |---|---|---|---|---|---|---|---|---|
    | A | the `start` comes | loads its first location | | | | evaluates | | evaluates |
    | B | | | loads its first location | | violation, policy halt | | Idle | |

    A runs on as if B had never been there.
    With `halt_both`, A evaluates in 352 for the last time.

**Log, trace, status**

16. **Log times stay in clocks.** The time is the clock of the slot minus the age of the change; ages count slots, so they are doubled. A change that arrives in the other context's slot is seen
    one clock later, so **a time can be up to 1 clock (25 ns) late**. It is never early.
17. A and B never log in the same clock. The log's 4 entries and its drop counter are shared; the location number says which context it was.

    *Example 4.* A watched pin's change comes out of the synchroniser in clock 405, B's slot, while B loads a location. B's first evaluation is clock 411: 3 slots later, age 3.
    Logged time: 411 - 2 x 3 = 405. Without the doubling it would be 408. The same change in clock 404 (A's slot) is first seen by B in 405 and logged as 405.
18. **Trace** records the pins in every clock, not every slot. Trace and coverage still share one memory: one or the other.
19. **Status.** All new settings are 0 at reset. STATUS and CUR_LOC keep their meaning for A, except `irq`, `rx_avail`, `vlog_avail` and `tx_full`, which are the chip's. New CSRs (free addresses in v3):

    | Address | Content |
    |---|---|
    | 0x50 (read/write, Idle) | {`dual` 7, `halt_both` 6, `cov_wait` 5 (rule 21), 0, 0, 0, role of B 1:0} |
    | 0x51 (read/write, Idle) | `own`, pin mask |
    | 0x52 (read/write, Idle) | owners {0, 0, CRC, table, lane 1, lane 0, RX, TX} |
    | 0x53 / 0x54 (read/write) | start / recover location of B |
    | 0x55 (read) | B: {running, `halted_viol`, accepting, `in_entry`, 0, 0, 0, 0} |
    | 0x56 (read) | current location of B |
    | 0x57 (read) | {`own_err`, context, 0, 0, 0, part 3} |

    A write to 0x50 to 0x52 while a context runs is refused with `host_err` cause 1, like the table's settings. 0x53 and 0x54 behave like 0x02 and 0x03.

    **Outputs:** IRQ is for the chip (also when B halts); VIOL pulses for a violation of either context; ENTRY follows A only. The debug nibble shows A, except `taken`, the edge number and the kind of violation,
    which are of either.
19a. **Flags of a lane last at least 2 clocks**, so a context, which looks every second clock, cannot miss one. [proved: L10, for CRC widths other than 1, `crc_ok` without `crc_resid`]
    `done`, `sync_hit` and `error`, once 1, stay until a command of the owner or a `stop`; `crc_ok` too, except with `crc_resid`, where every byte gives a new result, at least 8 bit times later. A command
    comes in the owner's slot, so a flag that rises in the other's slot has been looked at once before the owner can clear it.

**Coverage (T2.3)**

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
    - **`cov_wait` = 0 and `dual` = 0: the chip equals phase 1.** [proved for the whole core, `formal/off_equiv.sh` with `TWO=1`; for the coverage part alone also P48]
    - An update takes the memory if it is free, else it merges with the update that is being read (same location and edge, as today), else it takes the register if that is empty or is just being
      emptied, else it is lost and counted.
    - **No update is lost if neither context fires on two of its own turns in a row** [proved, P47, every other fire pattern and address free]. The same holds for one
      context with `dual` = 0. Without the condition, and with the bit at 0, the same proof fails.
    - **Every loss is counted** [proved, P46 and P49, no condition on the fires]: every fire is written, still on its way, or counted as lost, and it is written to its own address.
      Two planted bugs (a full register overwritten; a waiting update forgotten when another fires) break this proof.
    - Up to 3 fires in 3 neighbouring clocks are kept in any case; a 4th is lost and counted.
    - The host's coverage writes are refused while the register is full, as they are today while an update is under way.
    - **The host library turns `cov_wait` on whenever it sets `dual` = 1**, unless the caller says otherwise.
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

**Memory port (T2.4)**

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

    They replace the numbers for the plan's turns (7/8, 13/20, 27/38).
    They are shorter than the distances for one context (Data table, rule 23), so:
24a. **Every image says for how many contexts it was compiled**, with or without a table: header byte 13 is 1 or 2. **The loader refuses an image marked 2 with `dual` = 0, one marked 1 with `dual` = 1, and one
    without a mark (0).** Byte 14 bit 4 (the distance rule) must agree. Byte 15 is B's first location in an image for two, else 0. A spec compiled for one context would run at half speed with `dual` = 1.
25. **Longest waits in clocks** [searched, fixed turns, with a `start` of either context; the host's without one within 63 clocks, because a host request never meets a `start`, proof S6]:

    | Lanes in packet mode | Table read | Read after a store | Host |
    |---|---|---|---|
    | None | 10 | 12 | 11 |
    | One | 17 | 22 | 21 |
    | Two | 34 | 41 | 35 |

    All are below the 53 cycles after which a host read would come too late.
26. **Lanes** (the table is below them, so it changes nothing): a byte is never dropped if lane 0's bytes are 17 clocks apart and lane 1's 20 [proved for the port alone, P34]. The divider gives at least 32.
26a. **The start of a packet can be a few clocks later than with one context.** A sending packet lane waits after GO until its first byte has come from the memory, and that read goes behind the FETCH of
    both contexts. If the other context changes location just then, the first bit leaves some clocks later; every later bit keeps its distance. A spec that needs an exact time from an edge to a
    packet's first bit uses the TX FIFO instead. [found by the random pairs, 2026-12-26]

    | Clocks from GO's turn to the lane's first bit [simulated over every phase] | Lane 0 | Lane 1 |
    |---|---|---|
    | One context (`dual` = 0): GO stays in its location / changes it | 3 / 7 | 3 to 4 / 7 to 8 |
    | Two contexts, the other one changes no location | 3 | 3 |
    | Two contexts, the other one changes location as often as it can; GO stays / changes | 3 to 4 / 3 to 11 | 3 to 6 / 3 to 12 |

    **The largest delay is 8 clocks (200 ns) on lane 0 and 10 clocks (250 ns) on lane 1**: P34 proves that the read is granted at the latest in its 9th and 11th clock, and the first bit comes 2 clocks after
    the grant, so 11 and 13 clocks after GO, against 3 without waiting. On lane 1 the longest seen is 12.
27. **10BASE-T.** With one context (`dual` = 0) nothing changes. With two, the lane's bytes are 32 clocks apart, so the port is fast enough [estimated from rule 26]. Whether its specs keep up at half the clock is
    **not tested, so it is not claimed**; T2.5 has to run it.

**Timing**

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

**What was checked, and how** (branch `v3`, 2026-12-26; none of it on hardware)

- *Off is off:* with `dual` = 0, `cov_wait` = 0 and no write to CSRs 0x50 to 0x52, all 54 outputs of the core equal those of phase 1 for every input [proved, unbounded]. The new CSRs are new: they read back what is written.
- *Model and RTL:* 400 random pairs of 3,000 clocks, every output in every clock, with the table, packets, lanes and all settings of this section at random [simulated].
- *Each context against itself alone:* 120 random pairs of 3,000 clocks against one-context runs at half the clock, and 100 of 2,500 clocks with lanes, packets, FIFOs, byte CRC and table, each against its owner alone [simulated].
  The only difference is rule 26a.
- *Rules 2, 5, 6, 12, 14:* P43, P44a, P44b, P45. *Rules 21, 22:* P46 to P49. *Rule 24:* P41. *Rule 19:* S8. *Rule 19a:* L10. Each fails on planted bugs (`formal/vacuity.py`).
- *Everything else* by the tests in `test/test_two.ml`, `test/test_two_faults.ml`, `test/test_two_random.ml` and `host/test_host.py`, with planted bugs "two: ..." in `mutation/mutate.py`.

**What a proof assumes.** Each holds for every input, except:

| Proof | Assumes | Why that is so on the chip, or what is left open |
|---|---|---|
| Off is off | `dual` and `cov_wait` 0, no write to CSRs 0x50 to 0x52, table off; all registers start equal | reset values; the table's own proof is `off_equiv.sh` without `TWO` |
| P43 to P49, P41 | `dual` changes only while both are Idle; P43, P44: `own` too; P41 all settings | S8 and S7: these CSRs take no write while a context runs |
| P45 (stop) | no `stop` in the 3 clocks after a `start` | the host port keeps commands at least 64 clocks apart |
| P47 (no update lost) | `cov_wait` = 1 and no context takes edges on two of its turns in a row | the compiler warns where a spec could; every loss is counted anyway (P46, P49, without this assumption) |
| P48 | `cov_wait` = 0 | that is the case it describes |
| P46 to P49 | the edges taken and their addresses are any sequence | more than the chip can do, nothing left open |
| P34, P40, P41 (waits, distances) | a FETCH reads 4 words in a row of its turns, then two turns without a read (P36 proves it); a lane asks once in 16 clocks and once more 2 to 14 clocks later (P41: 15); one `start` in the time looked at, and none for the host's limit (S6: no host request waits at a `start`); no image check, record write or `spec_locs` write while running; the number of packet lanes given; table operations no closer than the compiler allows | the compiler refuses closer ones; more than one `start` in 50 clocks cannot come over the host port |
| P44, `CHECK_ROLE` | the role is Check | that is the case it describes |
| S7, S8 | the host port alone; "running" is a free input | nothing left open |
| L10 (flags last 2 clocks) | strobes 4 or more clocks apart; CRC width not 1; for `crc_ok` a residual is set | the divider gives 4 or more. **Left open:** an outside clock with less than 4 clocks a bit, a 1-bit CRC, `crc_ok` without a residual |
| All | the memory gives back what was written; one clock, no metastability | the memory's own model; the synchroniser is not part of the proofs |

**The demo pairs.** B in Check, coverage on [simulated]. "Listens": every step of B waits for a change on the pins (rule 9a).

| Pair | B's spec | How B goes on | Updates | Lost, `cov_wait` = 0 | Lost, `cov_wait` = 1 | Violations |
|---|---|---|---|---|---|---|
| I2C controller 385 kHz | `Checkers.i2c` | listens | 261 | 0 | **0** | 0 |
| SPI controller 2.5 MHz | `Checkers.spi` | listens | 246 | 30 | **0** | 0 |
| I2C EEPROM, outside controller 400 kHz | `Checkers.i2c` | listens | 357 | 105 | **0** | 0 |
| I2C controller 385 kHz + UART line 115200 baud | `Checkers.uart` | listens; between two edges it counts bit times | 203 | 3 | **0** | 0 |
| I2C sensor, outside controller 400 kHz | `Checkers.i2c` | listens | 361 | 107 | **0** | 0 |

Before 2026-12-26 the fourth pair had `Protocols.uart_rx` as B, which samples by its own timer after the start edge and does not look at the edges in between; it was replaced. The first I2C checker did listen, but did not
watch SCL, so an edge of SCL that came too early was not logged (BUGS 53).

**Faults, B listening** (`test/test_two_faults.ml`) [simulated]. What B has to log comes from a second monitor on the pads, written from UM10204 and the SPI mode 0 rules. In every run B logged exactly the monitor's
violations, **1 or 2 clocks after the pads**, and A's pins were the same in every clock as with a B that does nothing.

| Fault | I2C (385 kHz, Fast-mode limits): B logs | SPI (1 MHz): B logs, all in `xfer` |
|---|---|---|
| The device answers late | ACK 1.1 us after SCL falls: UNEXPECTED in `ack_lo` | MISO 350 ns after SCK falls, 200 allowed: UNEXPECTED, SCK low |
| A drives the clock low too short | 1.0 us, 1.3 needed, before the ACK: UNEXPECTED in `ack_lo`; before bit 8: in `lo` | 300 ns, 500 needed: UNEXPECTED, SCK high, once a bit |
| A changes data while the clock is high | SDA falls or rises in bit 8: UNEXPECTED in `hi` | MOSI rises: UNEXPECTED, SCK high |
| The clock never moves | SCL high for ever: TIMEOUT in `start`; if SDA moves first, UNEXPECTED in `start`. Low for ever from the 13th fall: TIMEOUT in `lo` | TIMEOUT |
| A in Stress, random legal times | none: 664 SCL low times, 40 different, 1.35 to 4.4 us | none: 512 SCK low times, 42 different, 0.5 to 3.35 us |

**Decisions (owner, 2026-12-26)**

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

## Clock gates (version 3; layout only, no rule of the engine changes)

`synth/clock_gate/gate.sh` writes a second version of the chip: every enabled register of 8 bits or more becomes a plain register behind the PDK's gate
cell `sg13cmos5l_lgcp_1` (a latch and an AND). The generated Verilog with clock enables stays the source for simulation, proofs and FPGA.

- `check.sh SOURCE GATED` proves them equal. First one register: a gated register is an enabled register, for any data, enable and reset at any time
  (unbounded; it uses a Verilog model of the cell). Then the whole chip: the gates are folded back into enables, both chips are cut at every register
  bit and SRAM, and ABC compares the clock, reset, reset value and next value of each one and all outputs.
- `replay.sh GATED [VECTORS]` replays chip vectors with the PDK's own model of the cell.
- [Measured 2026-12-25, on the v3 base, 204 gates] equal; both vector sets pass (224,957 and 176,000 cycles); 6 of 6 planted bugs fail the check (wrong
  enable, inverted enable, gate always on, register on the wrong gate, changed reset value, cell without its latch).
- `mask_buf.py` and `out_buf.py`, called by `gate.sh`, put 16 `sg13cmos5l_buf_8` on the byte masks and one `sg13cmos5l_buf_4` on each of the 160 memory outputs
  (layout D had a memory output over its capacitance limit). `check.sh` covers them: exchanging two of the 160 fails it.
- `final.sh GATED SYNTH FINAL` proves the netlist of a **finished layout** equal to the gated chip, so with `check.sh` equal to the RTL. Both sides are cut at every
  register bit, clock gate and memory; ABC compares next value, clock, reset and reset value of each, every memory input and every pin, with the cell functions of the
  library's liberty file. The clock and reset trees and all hold cells are therefore part of the proof. What synthesis changed in the registers (duplicates merged, one bit
  that is always 0 dropped, in version 4 also 112 bits that nothing reads, two state machines stored one-hot, values that reset to 1 stored inverted) is stated as a claim and proved with the rest.
  It does not look at time: setup, hold and the glitch-free gate are the sign-off's.
  [Measured 2026-12-26, on layout C, the prototype] equal: 19,914 signals, 4,639 flip-flops. `BUGS=1` plants six bugs in the netlist (another cell, two next values, two clocks, two
  gate enables exchanged, a register without reset, two memory inputs exchanged): the comparison finds all six.
  [Measured 2026-12-26, on layout E, the frozen RTL] equal: 20,462 signals, 4,781 flip-flops; the six planted bugs are found again.
- The library marks the cell `dont_use` and has one size of it. Tools do not pick it by themselves; the netlist names it. Hold, skew and the gate's own
  setup check are met in layout E at 25 ns (`docs/area-timing.md`).
