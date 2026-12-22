# SPDX-License-Identifier: Apache-2.0
"""CAN 2.0A at 500 kbit/s: send a frame that another node ACKs, then receive one. See README.md."""
import spex_setup

BIT = 80  # cycles a bit at 40 MHz
TX_ID, TX_DATA = 0x123, b"\xde\xad\xbe"
RX_ID, RX_DATA = 0x456, b"\x01\x02\x03"


def unpack(rx, nbits):
    """The bits the lane put into the RX FIFO: whole bytes MSB first, the last one right-aligned
    (the bits above it are left over, not data)."""
    bits = []
    for k, b in enumerate(rx):
        have = min(8, nbits - 8 * k)
        bits += [(b >> (have - 1 - j)) & 1 for j in range(max(0, have))]
    return bits


def num(bits):
    return int("".join(map(str, bits)) or "0", 2)


def run(s, io):
    """s: spex_host.Spex. io: the board or simulation adapter. Returns (ok, detail)."""
    io.can_node(BIT)
    spex_setup.load(s, "can_tx_500k", io.image("can_tx_500k"))
    spex_setup.can_frame_bits(s, "can_tx_500k", len(TX_DATA))
    s.push_tx(spex_setup.can_tx_bytes(TX_ID, TX_DATA))
    io.wait(150 * BIT)
    sent_ok = s.cur_loc() == 0 and not s.read_log()  # back to idle: the ACK slot was dominant
    seen = io.can_seen()

    io.can_node(BIT)
    # the receiver arms its lane as soon as it starts: set the frame length first
    spex_setup.load(s, "can_rx_500k", io.image("can_rx_500k"), run=False)
    spex_setup.can_frame_bits(s, "can_rx_500k", len(RX_DATA))
    spex_setup.start(s, "can_rx_500k")
    io.can_send(RX_ID, RX_DATA)
    nbits = 19 + 8 * len(RX_DATA)
    io.wait(150 * BIT)
    bits = unpack(s.read_rx(8), nbits)
    ident = num(bits[1:12])
    data = bytes(num(bits[19 + 8 * k:27 + 8 * k]) for k in range(len(RX_DATA)))
    after = io.can_seen()  # the chip must have driven the ACK slot of the node's frame
    ok = sent_ok and len(bits) == nbits and ident == RX_ID and data == RX_DATA and (after is None or "acked true" in after)
    return ok, "sent ACKed %s %s; received id 0x%x data %s %s" % (sent_ok, seen, ident, data.hex(), after)


if __name__ == "__main__":
    import board
    ok, detail = run(board.chip(), board.io())
    print("PASS" if ok else "FAIL", detail)
