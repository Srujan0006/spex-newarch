# SPDX-License-Identifier: Apache-2.0
"""UART at 115,200 baud: send "hello", then receive two bytes. See README.md."""
import spex_setup

BAUD = 115200
BIT = 347  # cycles a bit at 40 MHz


def run(s, io):
    """s: spex_host.Spex. io: the board or simulation adapter. Returns (ok, detail)."""
    spex_setup.load(s, "uart_tx_115200", io.image("uart_tx_115200"))
    io.record()
    s.push_tx(b"hello")  # the engine sends each byte as soon as it is in the FIFO
    io.wait(5 * 10 * BIT + 2000)
    sent = io.uart_seen(0, BAUD)  # None on a board: look at your terminal

    io.idle_lines()
    spex_setup.load(s, "uart_rx_115200", io.image("uart_rx_115200"))
    io.uart_source(1, BAUD, b"ok")
    io.wait(2 * 11 * BIT + 1000)
    got = s.read_rx(8)
    log = s.read_log()
    ok = got == b"ok" and not log and sent in (None, b"hello")
    return ok, "sent %r, received %r, violations %d" % (sent, got, len(log))


if __name__ == "__main__":
    import board
    ok, detail = run(board.chip(), board.io())
    print("PASS" if ok else "FAIL", detail)
