# UART hello at 115,200 baud

The chip sends `hello` as 8N1, then receives two bytes.

**Clock:** 40 MHz. **Images:** `uart_tx_115200.img` and `uart_rx_115200.img`.

## Wiring

| Chip pin | Connects to |
|---|---|
| `uio[0]` | receiver of your terminal adapter (TX from the chip) |
| `uio[1]` | transmitter of your terminal adapter (RX into the chip) |

**External parts:** a 3.3 V USB-UART adapter; common ground.

## How to run

In simulation (no hardware):

```bash
python3 host/spex_run.py run uart --sim
```

Build the bridge once first: `dune build host/bridge/bridge.exe` (from `hardcaml/spex`).

On a board (not tested on hardware): copy `host/spex_host.py`, `host/spex_eth.py`, `host/spex_setup.py`,
`host/examples/board.py`, this `example.py` and `uart_tx_115200.img` and `uart_rx_115200.img` from `examples/images/` to the board.

- **RP2040 or RP2350 (Pico) wired to an FPGA:** wire the host SPI as in `board.py`, then run `example.py`.
- **RP2350 (Tiny Tapeout demo board):** also copy `host/examples/board_tt.py`, then run
  `import board_tt, example; print(example.run(board_tt.chip(), board_tt.io()))`.

## Expected output

```
PASS sent b'hello', received b'ok', violations 0
```

## Limits

- The bit time is 347 cycles: 115,274 baud, 0.06 % fast.
- One image at a time: the chip does not send and receive at once here.
- On a board `sent` is `None`: read `hello` on your terminal. Type `ok` when asked.
