# SPDX-License-Identifier: Apache-2.0
"""10BASE-T: send an ARP request from the packet store, then receive the reply. See README.md."""
import spex_eth as eth
import spex_setup

ME, PEER = bytes([2, 0, 0, 0, 0, 10]), bytes([2, 0, 0, 0, 0, 11])
MY_IP, PEER_IP = bytes([192, 168, 1, 10]), bytes([192, 168, 1, 11])
ARP = bytes.fromhex("0806" "0001" "0800" "0604")
REQUEST = b"\xff" * 6 + ME + ARP + b"\x00\x01" + ME + MY_IP + bytes(6) + PEER_IP
REPLY = ME + PEER + ARP + b"\x00\x02" + PEER + PEER_IP + ME + MY_IP


def run(s, io):
    """s: spex_host.Spex. io: the board or simulation adapter. Returns (ok, detail)."""
    io.idle_lines()
    spex_setup.load(s, "eth10_tx", io.image("eth10_tx"), run=False)  # every register back to a known value
    tx = eth.Transmitter(s, io.image("eth10_tx"))
    io.record()
    tx.send(REQUEST)
    io.wait(32 * (eth.MIN_FRAME + 12) + 2000)
    sent = io.eth_seen()  # the frame on the wire in simulation, None on a board

    spex_setup.load(s, "eth10_rx", io.image("eth10_rx"), run=False)
    rx = eth.Receiver(s, io.image("eth10_rx"))
    reply = eth.pad(REPLY)
    io.eth_send(reply)
    io.wait(32 * (len(reply) + 12) + 2000)
    got = rx.read() if rx.ready() else None
    ok = sent in (None, eth.pad(REQUEST)) and got == reply
    return ok, "request on the wire %s, reply received %s" % (None if sent is None else len(sent), got is not None)


if __name__ == "__main__":
    import board
    ok, detail = run(board.chip(), board.io())
    print("PASS" if ok else "FAIL", detail)
