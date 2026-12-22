# USB low speed packets

The chip sends a DATA0 packet with its CRC-16, then receives a DATA1 packet and checks its CRC.

**Clock:** 40 MHz. **Images:** `usb_ls_tx.img` and `usb_ls_rx.img`.

## Wiring

| Chip pin | Connects to |
|---|---|
| `uio[0]` | D- |
| `uio[1]` | D+ |

**External parts:** 3.3 V signalling on D- and D+; a logic analyzer or a second low-speed transceiver to see and make the packets.

## How to run

In simulation (no hardware):

```bash
python3 host/spex_run.py run usb_ls --sim
```

Build the bridge once first: `dune build host/bridge/bridge.exe` (from `hardcaml/spex`).

On a board (not yet run on hardware): copy `host/spex_host.py`, `host/spex_eth.py`, `host/spex_setup.py`,
`host/examples/board.py`, this `example.py` and `usb_ls_tx.img` and `usb_ls_rx.img` from `examples/images/` to the RP2040, then run `example.py`
under MicroPython. The host SPI wiring is in `host/examples/board.py`.

## Expected output

```
PASS sent (195, b'\x124Vx', True), received 4ba500ff7e1cc7
```

## Limits

- Packets only: no enumeration, no handshakes, no USB host or device stack. Do not plug it into a computer's USB port.
- DATA0 and DATA1 only; token packets (CRC-5) are not sent.
- 40 MHz gives 26 + 171/256 cycles a bit.
