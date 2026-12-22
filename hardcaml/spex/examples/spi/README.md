# SPI controller, mode 0, with a loopback wire

The chip sends four bytes at 1 MHz SCK and reads the same bytes back through a wire from MOSI to MISO.

**Clock:** 40 MHz. **Images:** `spi_ctrl_m0.img`.

## Wiring

| Chip pin | Connects to |
|---|---|
| `uio[0]` | CS |
| `uio[1]` | SCK |
| `uio[2]` | MOSI, wired to `uio[3]` |
| `uio[3]` | MISO |

**External parts:** one wire.

## How to run

In simulation (no hardware):

```bash
python3 host/spex_run.py run spi --sim
```

Build the bridge once first: `dune build host/bridge/bridge.exe` (from `hardcaml/spex`).

On a board (not tested on hardware): copy `host/spex_host.py`, `host/spex_eth.py`, `host/spex_setup.py`,
`host/examples/board.py`, this `example.py` and `spi_ctrl_m0.img` from `examples/images/` to the board.

- **RP2040 or RP2350 (Pico) wired to an FPGA:** wire the host SPI as in `board.py`, then run `example.py`.
- **RP2350 (Tiny Tapeout demo board):** also copy `host/examples/board_tt.py`, then run
  `import board_tt, example; print(example.run(board_tt.chip(), board_tt.io()))`.

## Expected output

```
PASS sent 9f00a5ff, read back 9f00a5ff
```

## Limits

- A wire is not a device: it does not test a device's MISO delay (see the datasheet's table of `hp`).
- Modes 1 to 3 have their own images, `spi_ctrl_m1` to `spi_ctrl_m3`.
- The RX FIFO holds 8 bytes.
