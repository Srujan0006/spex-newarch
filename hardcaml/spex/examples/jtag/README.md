# JTAG: read an IDCODE

The host resets the TAP and scans the IR and 32 DR bits.

**Clock:** 40 MHz. **Images:** `jtag_host.img`.

## Wiring

| Chip pin | Connects to |
|---|---|
| `uio[0]` | TCK |
| `uio[1]` | TMS |
| `uio[2]` | TDI |
| `uio[3]` | TDO |

**External parts:** one JTAG target with 3.3 V signals.

## How to run

In simulation (no hardware):

```bash
python3 host/spex_run.py run jtag --sim
```

Build the bridge once first: `dune build host/bridge/bridge.exe` (from `hardcaml/spex`).

On a board (not tested on hardware): copy `host/spex_host.py`, `host/spex_eth.py`, `host/spex_setup.py`,
`host/examples/board.py`, this `example.py` and `jtag_host.img` from `examples/images/` to the board.

- **RP2040 or RP2350 (Pico) wired to an FPGA:** wire the host SPI as in `board.py`, then run `example.py`.
- **RP2350 (Tiny Tapeout demo board):** also copy `host/examples/board_tt.py`, then run
  `import board_tt, example; print(example.run(board_tt.chip(), board_tt.io()))`.

## Expected output

```
PASS IDCODE 0x12345679 ['IR 2', 'DR updates 1']
```

## Limits

- A single TAP with a 4-bit instruction register and IDCODE at 0010; other devices need another first byte.
- A real target gives its own IDCODE; the device list is `None`.
