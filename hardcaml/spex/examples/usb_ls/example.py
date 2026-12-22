# SPDX-License-Identifier: Apache-2.0
"""USB low speed packets at 1.5 Mbit/s: send a DATA0 packet, then receive a DATA1 packet. See README.md."""
import spex_setup

TX_DATA = b"\x12\x34\x56\x78"
RX_DATA = b"\xa5\x00\xff\x7e"
BIT = 27  # cycles a bit at 40 MHz, rounded up


def run(s, io):
    """s: spex_host.Spex. io: the board or simulation adapter. Returns (ok, detail)."""
    io.idle_lines()
    spex_setup.load(s, "usb_ls_tx", io.image("usb_ls_tx"))
    packet = spex_setup.usb_packet(s, spex_setup.USB_DATA0, TX_DATA)
    io.record()
    s.push_tx(packet)
    io.wait(100 * BIT + 1000)
    done = s.lane_status(0)["done"]
    sent = io.usb_seen()  # (pid, data, crc_ok) in simulation, None on a board

    spex_setup.load(s, "usb_ls_rx", io.image("usb_ls_rx"))
    io.usb_send(spex_setup.USB_DATA1, RX_DATA)
    io.wait(100 * BIT + 1000)
    got = s.read_rx(8)  # PID, data, CRC
    want = bytes([spex_setup.USB_DATA1]) + RX_DATA
    ok = done and sent in (None, (spex_setup.USB_DATA0, TX_DATA, True)) and got[:len(want)] == want
    return ok and not s.read_log(), "sent %s, received %s" % (sent, got.hex())


if __name__ == "__main__":
    import board
    ok, detail = run(board.chip(), board.io())
    print("PASS" if ok else "FAIL", detail)
