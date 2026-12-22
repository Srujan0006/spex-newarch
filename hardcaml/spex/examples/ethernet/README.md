# 10BASE-T: ARP request and reply

The chip sends an ARP request from its packet store (Manchester, FCS), then stores a reply; the host finds the frame and checks its FCS.

**Clock:** 40 MHz. **Images:** `eth10_tx.img` and `eth10_rx.img`.

## Wiring

| Chip pin | Connects to |
|---|---|
| `uio[0]` | TD+ |
| `uio[1]` | TD- |
| `uio[2]` | RD (1 for a positive differential) |

**External parts:** a line driver, a receiver and a transformer. None is designed or tried here.

## How to run

In simulation (no hardware):

```bash
python3 host/spex_run.py run ethernet --sim
```

Build the bridge once first: `dune build host/bridge/bridge.exe` (from `hardcaml/spex`).

On a board (not tested on hardware): copy `host/spex_host.py`, `host/spex_eth.py`, `host/spex_setup.py`,
`host/examples/board.py`, this `example.py` and `eth10_tx.img` and `eth10_rx.img` from `examples/images/` to the board.

- **RP2040 or RP2350 (Pico) wired to an FPGA:** wire the host SPI as in `board.py`, then run `example.py`.
- **RP2350 (Tiny Tapeout demo board):** also copy `host/examples/board_tt.py`, then run
  `import board_tt, example; print(example.run(board_tt.chip(), board_tt.io()))`.

## Expected output

```
PASS request on the wire 60, reply received True
```

## Limits

- Never connect the chip's pins to a cable directly.
- One direction at a time.
- Run with fetch-ahead off.
- No ARP logic in the chip: the host builds the frames.
