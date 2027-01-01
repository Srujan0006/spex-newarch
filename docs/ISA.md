# The instruction set on two pages

SPEX has no instructions in the usual sense. Its "program" is a list of **locations**, and the engine is always in one of them. This page describes what one
location can say and how long it takes. The exact rules are in [ENGINE.md](ENGINE.md); how to write a spec is in the [spec guide](SPEC_GUIDE.md).

## State

Per spec: the current location (0 to 63), three 16-bit clocks, an 8-bit counter `cnt`, two 8-bit shift registers `tx_sr` and `rx_sr`, four 8-bit registers
`r0` to `r3` with flags Z, C and N, and the level and direction of 8 pins. Shared: 16-byte TX and RX FIFOs, two bit lanes, a 4-entry violation log, 4 kB of
store for 128 records, coverage counters.

## The record

A location is one record of 256 bits: a header and two edges. With three or four edges it takes a second record, whose header is zero. Bit 0 comes first.

| Header bits | Field | Edge bits, from 56 (edges 0, 2) and 156 (1, 3) | Field |
|---|---|---|---|
| 0-15 | entry action: 2 bits a pin: keep, drive 0, drive 1, release | 0-7 | wait for a change on any of these pins |
| 16-18 | clocks to reset | 8-22, 23-37, 38 | window `lo`, `hi` (all ones: no limit), both doubled |
| 19-20, 21-22 | TX and counter operation | 39-46, 47-54 | pins to compare, their levels |
| 23-24, 25-40 | invariant: clock (3: none) and its limit | 55-56 | the window's clock |
| 41-48 | watched pins | 57-60, 61 | data flag, inverted |
| 49-50 | on a violation: halt, continue, recover; 3: compute record | 62-77 | pin action, 2 bits a pin |
| 51, 52 | a run may end here; interrupt the host | 78, 79-81 | send a bit, on this pin (else a lane command) |
| 53-54 | clocks count every 1, 8, 64 or 512 cycles | 82-84 | clocks to reset |
| 55 | has a second record | 85-86, 87-88, 89-90 | TX, RX and counter operation |
| | | 91-93, 94-99 | RX pin; target, inverted (0: no edge) |

## What an edge does

An edge **fires** when everything in its guard is true in the same cycle: the change, the levels, `lo <= clock <= hi`, and the flag. All edges are tested in every cycle, and
the lowest one that is true wins. Its action and its jump then happen together.

| Part | Choices |
|---|---|
| Data flag | always; `cnt` is 0; lowest bit of `tx_sr` or `rx_sr`; TX FIFO empty; RX FIFO full; parity of `rx_sr`; `rx_sr` matches an address or a byte; byte CRC good; for each lane: done, CRC good, sync seen, error; last byte of a frame |
| TX operation | load a byte, load it bit-reversed, shift |
| RX operation | shift a pin in from the top or the bottom, push the byte to the FIFO. Groups of 2, 4 or 8 pins are possible both ways |
| Counter | down by one (or up, by a setting), load one of two values |
| Lane command | go, end the frame, take the CRC, reset |

## What counts as a violation

| Kind | When |
|---|---|
| UNEXPECTED | a watched pin changed and no edge took the change |
| TIMEOUT | the invariant's clock passed its limit and no edge fired |
| AMBIGUOUS | a pin that matters changed twice while the location was still loading |

The log entry holds the cycle, the location, the kind and the pins. In the Check role the pin actions do nothing, so a listener can never disturb the bus (proved for every spec).

## Time

For an edge that fires in cycle t, at 25 ns a cycle:

| Cycle | What happens |
|---|---|
| t + 1, t + 2 | the next location's record is read |
| t + 3 | its entry action |
| t + 4 | its edges 0 and 1 can fire |
| t + 6 | its edges 2 and 3 can fire, if it has them |

- The clocks run on meanwhile. One reset in t reads 0 in t + 1, so a wait of k cycles is written `at (k - 1)`.
- A pin change during the load is kept and judged by the clock value at the moment it was seen, not by the later one.
- An edge back to the same location loads nothing and can fire again in the next cycle.
- A pin change is seen 2 or 3 cycles after it reaches the pad.
- With two specs on the chip every step takes two clocks instead of one.

## Compute records

Policy 3 makes a location a list of 1 to 7 byte operations instead of edges, followed by a branch. It adds n + 3 cycles for n operations, whichever way it goes, and pin changes
are kept meanwhile.

| | |
|---|---|
| Operations | add, add with carry, subtract (with borrow), compare, and, xor, move, shift right (through carry) |
| Sources | `r0` to `r3`, `rx_sr`, a byte of the data table, `cnt`, clock 0, or an 8-bit constant |
| Destinations | `r0` to `r3`, `tx_sr`, `cnt`, the table pointer, the three wires to the other spec |
| Branch | always, or on Z, C or N, set or not set |

## One record, decoded

Location `data` of the UART transmitter for 115,200 baud on pin 0, from the shipped image `uart_tx_115200.img`:

```
00 00 00 b4 02 00 00 00 5a 01 ad 00 00 00 82 00 00 04 40 0f a0 15 d0 0a 00 00 00 00 00 44 26 f8
```

| Field | Value | Meaning |
|---|---|---|
| invariant | clock 0, limit 346 | a bit that lasts longer is a TIMEOUT |
| edge 0, guard | 346 to 346 on clock 0, flag 1 | the bit time is over and `cnt` is 0 |
| edge 0, action, target | pin 0 high, reset clock 0; location 2 | begin the stop bit |
| edge 1, guard | 346 to 346 on clock 0, flag 0 | the bit time is over |
| edge 1, action, target | send a bit on pin 0, shift, `cnt` down, reset clock 0; location 1 | the next bit, without leaving |

Edge 0 is first because both are true after the last bit, and the lower one wins.

## What it cannot say

One edge tests one clock window and one data flag. It cannot compare a clock with a value from the data; only a compute record can, with
clock 0. There are no subroutines. Eight pins is the most a spec can see. Two changes of one pin within a load of 3 cycles are AMBIGUOUS, so pulses that short
must be handled inside one location or by a bit lane.
