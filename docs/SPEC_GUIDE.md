# How to write a SPEX spec

A spec describes one protocol as a timed automaton, in OCaml, with the functions in `hardcaml/spex/src/spec.ml`. The compiler
turns it into one 512-bit record per location, and the chip executes the records. The same spec runs in Drive, Check and
Stress; Cover can be added to any of them. Working examples: `hardcaml/spex/src/protocols.ml`.

## 1. The model

- A spec has up to 64 **locations**. The engine is in one location at a time.
- Three 16-bit **clocks** (0 to 2) count system cycles (40 MHz: 25 ns) since they were last reset, and stop at 65,535.
- A location has up to 4 **edges**. All four guards are checked every cycle. The first true edge in the list fires: its action
  runs and the engine moves to its target.
- An edge back to its own location costs no time. Entering another location takes 5 cycles (1 when fetch-ahead predicts it). No
  edge can fire during entry, but pin changes are remembered and judged against the clock as it was when they were seen.

## 2. A complete example

A monitor for a request/acknowledge pair: ACK must rise 10 to 50 cycles after REQ rises, and REQ must stay high until then.

```ocaml
open Spex
open Layout
open Spec

let req = 0 and ack = 1

let handshake =
  { name = "handshake"
  ; locs =
      [ loc "idle" ~policy:Policy.recover
          [ edge ~goto:"wait" (always |> rises req) (nop |> reset 0) ]
      ; loc "wait" ~watch:(bit req lor bit ack) ~policy:Policy.recover
          [ edge ~goto:"idle" (always |> rises ack |> window 10 50) nop ]
      ]
  }
```

What Check reports for it:

| On the wires | In the violation log |
|---|---|
| ACK 30 cycles after REQ | nothing |
| ACK 5 cycles after REQ | UNEXPECTED: a watched pin changed and no edge took it |
| no ACK | TIMEOUT, once clock 0 has passed 50 |
| REQ falls before ACK | UNEXPECTED |

The TIMEOUT comes from the compiler. When every edge of a location has a closed window on the same clock, it adds the largest
upper bound as the location's invariant, so a missed window is reported and cannot hang the engine.

## 3. Locations

`loc name ?entry ?inv ?watch ?policy ?accepting ?irq ?prescale edges`

| Argument | Meaning |
|---|---|
| `~entry` | action that runs on entry (pins, clock resets, TX load, counter; no `send_bit`, RX or lane command) |
| `~inv:(clock, hi)` | the location must be left before this clock passes `hi`, otherwise TIMEOUT |
| `~watch:mask` | a change on these pins that no edge takes is UNEXPECTED |
| `~policy` | after a violation: `halt` (default), `continue`, or `recover` (go to the host's `recover_loc`) |
| `~prescale` | clocks count every 1, 8, 64 or 512 cycles while in this location |
| `~irq:true` | raises the interrupt on entry |

## 4. Guards

Start from `always` and add conditions with `|>`. All of them must hold.

| Function | Holds when |
|---|---|
| `pin_hi p`, `pin_lo p` | the pin is at that level now |
| `rises p`, `falls p`, `changes p` | the pin changed (`rises` and `falls` also test the level) |
| `at n`, `window lo hi`, `after n` | clock 0 equals n, is in the closed window, is at least n; add `~clk:1` or `~clk:2` for another clock |
| `flag f`, `not_flag f` | a data flag: `cnt_zero`, `tx_bit`, `rx_bit0`, `tx_empty`, `rx_full`, `rx_parity`, `addr_match`, `crc_good`, or a lane's done, CRC, sync or error flag |

A guard has one window and one flag. Two `changes` conditions on different pins mean *either* pin changed.

## 5. Actions

Start from `nop`.

| Function | Effect |
|---|---|
| `set p v`, `release p` | drive the pin, or stop driving it; whether a pin is open-drain is a host setting |
| `send_bit p` | drive the pin with the next TX bit |
| `tx Tx_op.load`, `load_rev`, `shift` | take a byte from the TX FIFO (as is, or bit-reversed for MSB-first); move to the next bit |
| `rx ~pin Rx_op.shift_lsb`, `shift_msb`, `rx Rx_op.push` | sample a pin into the RX byte; push the byte to the RX FIFO |
| `cnt Cnt_op.load8`, `load7`, `dec` | the 8-bit loop counter, tested with `cnt_zero` |
| `reset c` | restart clock c |
| `lane (Lane_cmd.go 0)` and others | start, end or reset a bit lane (CAN, USB, HDLC, Ethernet framing) |

## 6. Timing rules

1. An edge that resets a clock and the next edge `at (n - 1)` on that clock are **n cycles** apart.
2. An interval that crosses into another location must be at least **6 cycles**. Put faster work in one location as a self-loop.
3. A pin change is seen two cycles after it reaches the pin (the synchroniser).
4. A window narrower than 6 cycles on a pin change, in a location entered from elsewhere, gets a compiler warning: the edge may fire
   up to 5 cycles after the change.
5. Waits over 65,535 cycles need `~prescale` or a counted loop.
6. Some specs rely on the 5-cycle entry, so fetch-ahead is refused unless this exact spec (pins and timing included) was tested with it.
   To approve one, add a case to `test/test_fetch_ahead_ok.ml`, run it, and copy the CRC it prints into `src/fetch_ahead.ml`.

## 7. Roles

| Role | What changes |
|---|---|
| Drive | edges fire as soon as their guard holds |
| Check | the same automaton, and the pins are never driven |
| Stress | each edge's `~stress` picks the moment in its window: `at_lo`, `at_hi` or `random` |
| Cover | on with any role: per edge, a count (to 255) and the smallest and largest clock value it fired at |

Coverage needs two cycles per update. If a different edge fires in the cycle between, its update is dropped, `cov_overrun` is set and the
coverage drop counter (CSR 0x24) adds one; the same edge firing again is merged and loses nothing. When either is non-zero, counts
are lower bounds. `start` clears `cov_overrun`; only the drop-clear command clears the counter.

A driver and a monitor of the same protocol are often two specs, because a monitor must observe what the driver decides.

## 8. Test and load it

1. Put the spec in `src/protocols.ml` and a test in `test/`. `H.load`, `H.start` and `H.cycles` from `test/harness.ml` run the RTL and
   the reference model together and stop at the first difference.
2. Write the device that answers the spec **from the protocol's standard**, never from the spec.
3. Add a planted bug to `mutation/mutate.py` (`PROTO_MUTANTS`) and check that the test fails on it.
4. To run it on a chip, add it to `src/images.ml` and write the image with `dune exec bin/image.exe -- NAME FILE`. The host library is
   `hardcaml/spex/host/spex_host.py`.

## 9. Compile errors

| Message | Cause |
|---|---|
| `too many edges`, `too many locations` | over 4 edges in a location, or over 64 locations |
| `unknown location`, `duplicate location name` | a wrong or repeated name in `~goto` or `loc` |
| `field out of range` | often a window above 65,535 cycles |
| `an edge cannot send_bit and command a lane` | they share a field: use two edges |
| `rx after tx_width or crc_init` | these need an edge with no RX operation |
| `TX FIFO collision` | the engine loads a TX byte while a lane may be taking bytes; the message gives the path |
