# I2C write and read at 400 kHz

The controller writes three bytes to address 0x50, then reads two.

**Clock:** 40 MHz. **Images:** `i2c_write_400k.img` and `i2c_read_400k.img`.

## Wiring

| Chip pin | Connects to |
|---|---|
| `uio[0]` | SCL |
| `uio[1]` | SDA |

**External parts:** an I2C device at 0x50 (for example a small EEPROM); pull-ups on both lines to 3.3 V.

## How to run

In simulation (no hardware):

```bash
python3 host/spex_run.py run i2c --sim
```

Build the bridge once first: `dune build host/bridge/bridge.exe` (from `hardcaml/spex`).

On a board (not tested on hardware): copy `host/spex_host.py`, `host/spex_eth.py`, `host/spex_setup.py`,
`host/examples/board.py`, this `example.py` and `i2c_write_400k.img` and `i2c_read_400k.img` from `examples/images/` to the board.

- **RP2040 or RP2350 (Pico) wired to an FPGA:** wire the host SPI as in `board.py`, then run `example.py`.
- **RP2350 (Tiny Tapeout demo board):** also copy `host/examples/board_tt.py`, then run
  `import board_tt, example; print(example.run(board_tt.chip(), board_tt.io()))`.

## Expected output

```
PASS write ['START', 'A:a0+', '00+', '12+', '34+', 'STOP'], read c35a, violations 0
```

## Limits

- The write changes a real device's memory at address 0: use one you can overwrite.
- A real device returns its own two bytes, and the list of bus events is `None`.
- A NACK is logged as a violation and the example fails.
- Controller only; a second controller on the bus is not handled.
