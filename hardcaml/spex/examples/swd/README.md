# SWD: read DPIDR

The host sends a line reset and the JTAG-to-SWD sequence, then reads the debug port's ID register.

**Clock:** 40 MHz. **Images:** `swd_host.img`.

## Wiring

| Chip pin | Connects to |
|---|---|
| `uio[0]` | SWCLK |
| `uio[1]` | SWDIO |

**External parts:** one SWD target with 3.3 V signals.

## How to run

In simulation (no hardware):

```bash
python3 host/spex_run.py run swd --sim
```

Build the bridge once first: `dune build host/bridge/bridge.exe` (from `hardcaml/spex`).

On a board (not tested on hardware): copy `host/spex_host.py`, `host/spex_eth.py`, `host/spex_setup.py`,
`host/examples/board.py`, this `example.py` and `swd_host.img` from `examples/images/` to the board.

- **RP2040 or RP2350 (Pico) wired to an FPGA:** wire the host SPI as in `board.py`, then run `example.py`.
- **RP2350 (Tiny Tapeout demo board):** also copy `host/examples/board_tt.py`, then run
  `import board_tt, example; print(example.run(board_tt.chip(), board_tt.io()))`.

## Expected output

```
PASS DPIDR 0x2ba01477 ['SWD selected', 'line reset', 'read DP 0x0 = 2ba01477']
```

## Limits

- Reads DPIDR only; it does not power up the debug port or touch memory.
- A WAIT or FAULT answer stops the engine.
- A real target gives its own DPIDR; the device list is `None`.
