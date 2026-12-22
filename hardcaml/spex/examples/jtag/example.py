# SPDX-License-Identifier: Apache-2.0
"""JTAG host at 2.5 MHz: read the IDCODE of a single TAP. See README.md."""
import spex_setup

IDCODE_IR = 0x20  # a 4-bit IR, instruction 0010, in the upper bits of the first byte
SIM_IDCODE = 0x12345679


def run(s, io):
    """s: spex_host.Spex. io: the board or simulation adapter. Returns (ok, detail)."""
    io.jtag_tap()
    spex_setup.load(s, "jtag_host", io.image("jtag_host"))
    s.push_tx(bytes([IDCODE_IR, 0, 0, 0, 0]))  # the IR byte, then 32 DR bits
    io.wait(6000)
    got = s.read_rx(8)  # the IR capture, then the DR bits, LSB first
    idcode = int.from_bytes(got[1:5], "little")
    seen = io.debug_seen()
    # IEEE 1149.1: a device's IDCODE has bit 0 set
    ok = len(got) == 5 and idcode & 1 == 1 and (seen is None or idcode == SIM_IDCODE)
    return ok, "IDCODE 0x%08x %s" % (idcode, seen or "")


if __name__ == "__main__":
    import board
    ok, detail = run(board.chip(), board.io())
    print("PASS" if ok else "FAIL", detail)
