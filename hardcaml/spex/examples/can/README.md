# CAN 2.0A at 500 kbit/s

The chip sends a frame and checks that another node ACKed it, then receives a frame and ACKs it.

**Clock:** 40 MHz. **Images:** `can_tx_500k.img` and `can_rx_500k.img`.

## Wiring

| Chip pin | Connects to |
|---|---|
| `uio[0]` | the bus: open drain, low is dominant |

**External parts:** a second CAN node, and a way to join the one-pin bus to it (see Limits).

## How to run

In simulation (no hardware):

```bash
python3 host/spex_run.py run can --sim
```

Build the bridge once first: `dune build host/bridge/bridge.exe` (from `hardcaml/spex`).

On a board (not tested on hardware): copy `host/spex_host.py`, `host/spex_eth.py`, `host/spex_setup.py`,
`host/examples/board.py`, this `example.py` and `can_tx_500k.img` and `can_rx_500k.img` from `examples/images/` to the board.

- **RP2040 or RP2350 (Pico) wired to an FPGA:** wire the host SPI as in `board.py`, then run `example.py`.
- **RP2350 (Tiny Tapeout demo board):** also copy `host/examples/board_tt.py`, then run
  `import board_tt, example; print(example.run(board_tt.chip(), board_tt.io()))`.

## Expected output

```
PASS sent ACKed True ['received 123 deadbe']; received id 0x456 data 010203 ['acked true', 'sent 456 010203']
```

## Limits

- The simulation is a wired-AND bus on one pin. Do not tie that pin to both TXD and RXD of a transceiver: it locks the bus dominant. The datasheet's external hardware section says what to connect instead.
- The host must know the data length before a frame (it sets the lane's frame length).
- The last byte of a received frame holds its bits right-aligned; the bits above are left over, not data.
- Standard 11-bit identifiers only in these two images.
