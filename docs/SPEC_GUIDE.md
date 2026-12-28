# How to write a SPEX spec

A spec describes a protocol as a timed automaton, written in OCaml with the functions of `hardcaml/spex/src/spec.ml`. The
compiler turns it into one record per location and the chip executes the records. Every code sample on this page is compiled
and run by `hardcaml/spex/test/test_spec_guide.ml` or `hardcaml/spex/host/test_host.py`. All of it is simulation.

## 1. The five words

- **Location:** a state. A spec has up to 64, and the engine is in one of them.
- **Clock:** a 16-bit counter of system cycles since it was last reset. There are three. At 40 MHz a cycle is 25 ns.
- **Window:** the clock values at which something may happen, for example 10 to 50.
- **Guard:** what must be true for an edge to fire: pins, a window, a data flag.
- **Action:** what the edge does: drive a pin, move a bit, reset a clock.

A location has up to 4 **edges**. Each has a guard, an action and a target location. All guards are checked every cycle and the
first true edge in the list fires.

## 2. UART transmit, one location at a time

A UART line idles high. A byte is a low start bit, 8 data bits with the lowest first, and a high stop bit. `n` is the number of
cycles a bit lasts.

**The start bit.** `idle` holds the pin high on entry. When the TX FIFO has a byte, its edge pulls the pin low, takes the byte,
loads the bit counter with 8 and resets clock 0. `data` is empty for now: a `goto` must name a location that exists.

```ocaml
let tx_step1 ~pin =
  { name = "tx_step1"
  ; locs =
      [ loc "idle" ~entry:(nop |> set pin true)
          [ edge ~goto:"data" (always |> not_flag Flag.tx_empty)
              (nop |> set pin false |> tx Tx_op.load |> cnt Cnt_op.load8 |> reset 0) ]
      ; loc "data" []
      ]
  }
```

**The data bits.** `data` waits until a bit time has passed, then puts out the next bit. It is a **self-loop**: the edge goes
back to the same location, which costs no time. When the counter reads zero all 8 bits are out, so the first edge takes over and
raises the pin for the stop bit. It must be first, because both guards are true then.

```ocaml
let data_loc ~pin ~n =
  loc "data"
    [ edge ~goto:"stop" (always |> at (n - 1) |> flag Flag.cnt_zero) (nop |> set pin true |> reset 0)
    ; edge ~goto:"data" (always |> at (n - 1))
        (nop |> send_bit pin |> tx Tx_op.shift |> cnt Cnt_op.dec |> reset 0)
    ]
```

**The stop bit.** After one bit time, start the next byte if there is one, else go back to `idle`. `~accepting:true` marks a
location where a run may end.

```ocaml
let stop_loc ~pin ~n =
  loc "stop" ~accepting:true
    [ edge ~goto:"data" (always |> at (n - 1) |> not_flag Flag.tx_empty)
        (nop |> set pin false |> tx Tx_op.load |> cnt Cnt_op.load8 |> reset 0)
    ; edge ~goto:"idle" (always |> at (n - 1)) nop
    ]

let my_uart_tx ~pin ~n =
  let idle = List.hd_exn (tx_step1 ~pin).locs in
  { name = "my_uart_tx"; locs = [ idle; data_loc ~pin ~n; stop_loc ~pin ~n ] }
```

## 3. Timing rules that catch people

**`at n` means n + 1 cycles.** A clock reads 0 in the first cycle after its reset. An edge that resets a clock and the next edge
`at (n - 1)` are `n` cycles apart. That is why the guards above say `n - 1`.

**Entering another location takes 3 cycles, and 5 for edges 2 and 3.** The engine has to read the new record, and no edge fires meanwhile. Pin
changes are kept and judged against the clock as it was when they arrived. So an interval that ends in another location needs at least
4 cycles; put anything faster in one location as a self-loop. A location with three or four edges keeps the last two in a second record,
which arrives two cycles later: put the edge that must be quick first or second. The compiler warns when a window closes before its edge
can count, and says which order would fit. (Version 3: 5 cycles for every edge.)

**Edge order is priority.** The first true edge wins (in the first two cycles of a location with three or four edges: the first of edges 0 and 1). Put the special case, such as "last bit", above the general one.

**Pins are seen late.** An input passes a two-flop synchroniser: the engine sees a change 2 cycles after the pad does.

**A prescaler changes the unit.** `~prescale` makes the clocks count every 8, 64 or 512 cycles in that location, for long waits.
Then `at k` is about k ticks, not k + 1, and a self-loop on an `at` window fires on every cycle of the tick unless it resets the
clock. Reset the clock in the location's entry action so the first tick is at the new rate. This holds 1 ms:

```ocaml
let one_ms_pulse =
  { name = "one_ms_pulse"
  ; locs =
      [ loc "idle" [ edge ~goto:"high" (always |> not_flag Flag.tx_empty) (nop |> tx Tx_op.load) ]
      ; loc "high" ~prescale:Prescale.div64 ~entry:(nop |> set 0 true |> reset 0)
          [ edge ~goto:"done" (always |> at 625) (nop |> set 0 false) ]
      ; loc "done" ~accepting:true []
      ]
  }
```

**Table reads need a gap.** `tbl_home`, `tbl_addr`, `tbl_load`, `tbl_load_rev` and `tbl_store` use the data table (ENGINE.md, Data table). The next
byte is read ahead after each of them and after `start`, so two of them must be some cycles apart: 7 without packet lanes, 17 with one, 31 with two. After a
store it is 12, 22 and 36, and after a `start` too if the spec stores anything (ENGINE.md, F1.10, also for two contexts). The compiler counts every path and refuses a spec that can be faster; it assumes two lanes
unless `Spec.Host.pkt_lanes` says less. Put a window (`after n`) on the edge that loads. A clock that was reset by an edge waiting on a pin change can start at
3 (at 5 in a location with three or four edges), so allow that much more there. `src/devices.ml` has four examples.

## 4. Compile, load, run, read a violation

A spec that only watches is where violations come from. This one says: after REQ rises, ACK must rise 10 to 50 cycles later, and
REQ must stay high until then.

```ocaml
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

`~watch` lists the pins whose changes must all be accounted for. `~policy:Policy.recover` sends the engine to the host's recover
location after a violation instead of halting. Because every edge of `wait` has a closed window, the compiler adds the upper
bound as a deadline.

The test harness compiles the spec, loads it, and runs the chip's RTL and the reference model side by side, stopping at the
first difference. `t.device` plays the outside world. Here it raises REQ, and perhaps ACK:

```ocaml
let check_handshake ~ack_after =
  let t = H.create () in
  H.load t handshake;
  let now = ref 0 in
  t.device <-
    (fun ~out:_ ~oe:_ ->
      Int.incr now;
      let r = if !now > 20 then 1 else 0 in
      let a = match ack_after with Some d when !now > 20 + d -> 1 | _ -> 0 in
      0xFC lor (a lsl ack) lor (r lsl req));
  H.start t ~role:Role.check ();
  H.cycles t 200;
  List.map (H.drain_vlog t) ~f:(fun v -> H.kind_name v.kind)
```

| ACK comes | Violation log |
|---|---|
| 30 cycles after REQ | empty |
| 5 cycles after REQ | `UNEXPECTED`: a watched pin changed and no edge took it |
| never | `TIMEOUT`: the deadline passed |

A third kind, `AMBIGUOUS`, means a pin the location cares about changed more than once before the engine could look, so it
cannot tell what happened. Each log entry holds the
cycle, the location, the kind and the pins.

To run a spec on a chip, add it to `hardcaml/spex/src/images.ml` and write its image. From `hardcaml/spex`:

```bash
dune exec bin/image.exe -- uart_rx_115200 my.img
```

Then, with `s` a `spex_host.Spex` connected to the chip:

```python
s.load(sh.Image.from_file("my.img"))
s.start(role=sh.CHECK, recover=0)
for entry in s.read_log():
    print(entry["ts"], entry["kind"], "in location", entry["loc"])
```

## 5. The same spec as Check and Stress

The host picks the **role** when it starts the engine.

| Role | What changes |
|---|---|
| Drive | an edge fires as soon as its guard holds |
| Check | the same automaton, and the chip never drives a pin |
| Stress | each edge picks its own moment inside its window |
| Cover | added to any role: per edge, a count and the earliest and latest clock value it fired at |

If the host reports that coverage updates were lost (`cov_overrun`), read the counts as lower bounds.

**Check** needs a spec that waits for what the other side does. A UART receiver is also a UART monitor. A transmitter is not a
monitor: it decides the moments itself.

**Stress** needs edges with room to move. Replace `at` with a window, and give each edge `~stress`: `at_lo`, `at_hi` or
`random`. Here each data bit may last 15 to 17 cycles:

```ocaml
let swept_bit ~pin ~n =
  loc "data"
    [ edge ~stress:Stress.at_hi ~goto:"stop"
        (always |> window (n - 2) n |> flag Flag.cnt_zero) (nop |> set pin true |> reset 0)
    ; edge ~stress:Stress.at_hi ~goto:"data" (always |> window (n - 2) n)
        (nop |> send_bit pin |> tx Tx_op.shift |> cnt Cnt_op.dec |> reset 0)
    ]
```

In the Drive role this fires at the window's low end, so every bit lasts 15 cycles, 6 % fast, and the error adds up over a byte:
use a window like this to stress a receiver, not for normal sending. In the Stress role `at_hi` makes the bits 17 cycles. The
harness picks the role:

```ocaml
let run_tx spec ~role ~cycles =
  let t = H.create () in
  H.load t spec;
  let levels = ref [] in
  t.trace <- Some (fun pins -> levels := (pins land 1) :: !levels);
  H.start t ~role ();
  H.push_tx t [ 0x55; 0xA3 ];
  H.cycles t cycles;
  List.rev !levels, H.drain_vlog t
```

## 6. Two specs on one chip

Version 3 can run two specs, A and B, at once: for example your controller as A and a checker for its bus as B. They take turns, clock by clock.

**Full speed is only for one spec with `dual` = 0.** With `dual` = 1 each spec runs at half the clock, also when the other one has halted. So for a pair:

- Compute every time from 20 MHz, not 40 MHz. A change of location still needs 4 cycles, which is now 200 ns.
- **A pulse is sure to be seen only if it is longer than 50 ns.** One context can see a shorter one that the other misses.
- A time between two edges can come out one step (50 ns) short. Give a checker's limit one step of room.
- **A checker must listen: each step waits for a change on a pin.** A controller spec in the Check role drives nothing and goes on by its own timers, so it reports nothing even if the clock line never moves. The compiler
  warns: "in Check this spec does not check pin 0 there". Take a checker from `src/checkers.ml` (I2C, SPI mode 0, UART) or write one: watch every line, and give a line that may stand still a longest time (`~inv`).
- A checker takes one edge per pin change. If an edge back to its own location can be followed by another edge in the very next turn, a coverage update can be lost. The compiler warns about it.

The joint compiler (`src/pair.ml`) puts both into one image. It refuses only what cannot work: two specs that need different values of the same setting, a pin or part that both must own, or more than 64 locations together.

```ocaml
let pair =
  Pair.join
    (Pair.side ~gap:2 (Protocols.i2c_controller_write ~scl:0 ~sda:1 ~q:13))
    (Pair.side ~role:Layout.Role.check ~gap:2 (Checkers.i2c ~scl:0 ~sda:1 ~tlow:26 ~thigh:12 ~tmax:2000 ()))
```

`~gap:2` says that the pins do not change on two turns in a row. On the host, set the mode before you load:

```python
s.set_contexts(True, role_b=sh.CHECK)   # also turns cov_wait on
s.load(sh.Image.from_file("i2c_ctrl_check.img"))
s.start(recover=12, cover=True)
print(s.read_log())                     # each entry says "ctx": "A" or "B"
print("\n".join(s.coverage_report([(0, 0, "B"), (1, 0, "B")])))  # B's own locations; the first line: how many updates were lost
```

Four pairs are ready in `examples/images/` (`i2c_ctrl_check`, `spi_ctrl_check`, `i2c_eeprom_check`, `i2c_sensor_check`); `spex_setup.load` sets everything for them.

### More pins and wires (version 4)

A spec keeps pins 0 to 7, but each can read another input, and pins 0 to 3 can also come out on `uo[4..7]`:

```ocaml
let spi = Pair.side ~alt:0x08 ~outputs:[ 4, 0; 5, 1; 6, 2 ] (Protocols.spi_controller ~cs:0 ~sck:1 ~mosi:2 ~miso:3 ~hp:4)
```

Here pin 3 reads `ui[6]` (`alt` bit p: pin 0 to 4 reads `ui[3 + p]`, pin 5 to 7 reads wire p - 5), and `uo[4]`, `uo[5]`, `uo[6]` show pins 0, 1, 2. The other spec can then have all of `uio`. On the host: `s.set_pins(alt_a=0x08, outputs=[(4, "A", 0), (5, "A", 1), (6, "A", 2)])`,
after the open-drain mask and the lanes.

- **`uo` cannot be read back.** Use a spec that keeps its own time: `spi_controller` works there, `spi_controller_mode` reads SCK from the pin and does not.
- **`uo` is 1 when the spec releases the pin**, before its first drive and after a stop. No open drain.
- **A wire** is set by an operation, `Op.mov Wires (Const 1)`, and read as a pin: `rises 5` with `alt` bit 5 on. The other spec sees it 1 clock later. A wire keeps its level if its owner halts, so put a limit on the wait.
- `uart_tx_on` and `i2c_address_watch` in `src/compute_specs.ml` are a pair that uses one.

## 7. How far can a time go? The margin finder

`host/spex_margin.py` makes one time of a transfer shorter or longer, step by step, until the device stops answering. The host does all of it: it changes the time in the image, runs the spec, reads where it ended, and repeats.

```text
import time, spex_margin
f = spex_margin.PROBES["i2c"].finder(s, delay_us=time.sleep_us)   # "uart", "i2c" (SCL low time) or "onewire" (reset pulse)
print(spex_margin.report(f.run()))
```

It prints a table of passes and failures, the last value that always worked, the first that failed, the step and, if one is known, the margin to the protocol's limit. After every failure it tries the nominal value again; if that fails too,
it stops and says `STUCK`. If the device fails and then works again it says "not a single edge" and gives no limit. For your own protocol, write a spec that does one transfer and ends in a "pass" or a "fail" location, as in `src/probes.ml`.

What a result does not say:

- **The step is 25 ns** at 40 MHz. Limits of a few ns, such as I2C or SPI data set-up, cannot be measured.
- The times are at the chip's registers, not at the device's pin: pads, wires and the synchroniser add delay, and an open-drain line rises slowly.
- It holds for one device, at one voltage and one temperature.
- Do not sweep a time at which both sides could drive the same push-pull wire. The tool refuses a spec that drives and releases such a pin unless you say `allow_shared=True`. It does not see pins that a bit lane drives.
- Images with two contexts are refused.

[Simulated, no board: six kinds of device with a breaking point chosen from a seed, on I2C, 1-Wire and UART. A trial takes 0.27 ms (I2C), 0.37 ms (UART) or 1.14 ms (1-Wire) with 2 runs a value and a 100 us pause; SPI frames take 55 %, 57 % and
41 % of it at 6.7 MHz SCK without gaps between frames. A real host is slower.]

## 8. Compute records (version 4)

A `compute` location does up to 7 operations, one a cycle, on `r0` to `r3`, the received byte, `cnt`, clock 0 and constants, then goes to one of two locations. Use it for a checksum, a length that comes from the data, an address that must be computed.
It has no edges, no watch and no invariant. Operations: add, add with carry, subtract (also with borrow), compare, and, xor, move, shift right. The result goes to a register, `tx_sr`, `cnt` or the table's pointer.
Four finished specs are in `hardcaml/spex/src/compute_specs.ml`: a LIN responder, a LIN checksum checker, a UART frame with its length first, and an I2C sensor that sends a PEC.

- **It costs n + 3 cycles** for n operations, whichever way it goes. Pins hold meanwhile. The compiler prints this and the age of a pin change after it; that age may be 15 at most, so two records in a row have 6 operations together, 4 before a location with
  more than two edges. A longer sum goes into two records with a plain location between them.
- **A pin change during a record is not lost**, the next location judges it. If that location does not watch the pin, nobody does, and the compiler warns.
- **The registers are 0 after a `start` and stay over a recovery.** Clear a sum where a frame begins, not where the last one ended.
- **To compare with a computed value, branch.** The flags are only set by operations that say so; the branch sees the flags of the last operation.
- **A checker reports by a location with a telling name,** no edges and invariant 0: `wrong_checksum` then appears in the log as a TIMEOUT there.
- **A table byte as an operand must have been read.** In a spec that also stores, the byte is ready 12 cycles after a start (with two contexts 10 of the spec's own turns); a load or a store has its own distance. The compiler counts every path to the record; after a wait of that length the byte is there. It names a path that is too short.
- **The clock in 16 bits** takes 3 operations (high byte, low byte, low minus 1) and no prescaler; `0xFFFE` and above mean "too long".
- What it cannot do: write the RX FIFO or the table, multiply, or call.

The FIFOs hold 16 bytes in version 4. A longer message needs a host that refills or empties them while it runs, or packet mode.

## 9. Checklist for a new protocol

1. Read the standard. Note every time limit, and which side drives each line when.
2. Count the pins (8 at most) and the clocks (3 at most). Decide which pins are open drain: that is a host setting.
3. Write the locations: one per wait. Loop on bits inside one location.
4. Turn each time into cycles at your clock. Check every interval that crosses locations is at least 4 cycles, 6 if it ends on edge 2 or 3.
5. Order the edges of each location by priority.
6. In a monitor, set `~watch` on every line that must not glitch, and choose `~policy`.
7. Write the device that answers the spec **from the standard, never from the spec**, and run it in the harness.
8. Add a planted bug to `hardcaml/spex/mutation/mutate.py` and check that your test fails on it.
9. Compile and read the warnings.
10. Say what you did not test.

Compile errors you may meet:

| Message | Cause |
|---|---|
| `too many edges`, `too many locations` | over 4 edges in a location, or over 64 locations. The chip also has only 128 records of 32 bytes: a location with three or four edges takes two |
| `unknown location` | a `~goto` to a name no `loc` has |
| `field out of range` | often a window above 65,535: use a prescaler |
| `TX FIFO collision` | the engine loads a byte while a bit lane may be taking one |

The full rules are in [ENGINE.md](ENGINE.md), and many finished specs in `hardcaml/spex/src/protocols.ml`.
