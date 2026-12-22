# SPDX-License-Identifier: Apache-2.0
"""SPI controller, mode 0 at 1 MHz, with MOSI wired back to MISO. See README.md."""
import spex_setup

DATA = b"\x9f\x00\xa5\xff"


def run(s, io):
    """s: spex_host.Spex. io: the board or simulation adapter. Returns (ok, detail)."""
    io.loopback(2, 3)  # MOSI -> MISO
    spex_setup.load(s, "spi_ctrl_m0", io.image("spi_ctrl_m0"))
    io.record()
    s.push_tx(DATA)
    io.wait(len(DATA) * 8 * 40 + 1000)
    got = s.read_rx(8)
    wire = io.spi_seen()  # the bytes of each CS-low window on the wire in simulation, None on a board
    ok = got == DATA and wire in (None, [DATA]) and not s.read_log()
    return ok, "sent %s, read back %s" % (DATA.hex(), got.hex())


if __name__ == "__main__":
    import board
    ok, detail = run(board.chip(), board.io())
    print("PASS" if ok else "FAIL", detail)
