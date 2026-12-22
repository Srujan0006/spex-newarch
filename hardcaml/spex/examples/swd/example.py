# SPDX-License-Identifier: Apache-2.0
"""SWD host at 2.5 MHz: switch a target from JTAG to SWD and read DPIDR. See README.md."""
import spex_setup

SIM_DPIDR = 0x2BA01477
LINE_RESET = [0x00, 0xFF] * 7  # command 0x00: send one raw byte
CONNECT = LINE_RESET + [0x00, 0x9E, 0x00, 0xE7] + LINE_RESET + [0x00, 0x00]
READ_DPIDR = [0x01, 0xA5]  # command 0x01: a read; 0xA5 is the request byte (DP, read, address 0)


def run(s, io):
    """s: spex_host.Spex. io: the board or simulation adapter. Returns (ok, detail)."""
    io.swd_target()
    spex_setup.load(s, "swd_host", io.image("swd_host"))
    cmds = CONNECT + READ_DPIDR
    for k in range(0, len(cmds), 8):  # the FIFO holds 8 bytes: whole commands, one piece at a time
        s.push_tx(bytes(cmds[k:k + 8]))
        io.wait(3000)
    got = s.read_rx(8)  # DPIDR, LSB first, then the parity byte
    dpidr = int.from_bytes(got[:4], "little")
    seen = io.debug_seen()
    ok = len(got) == 5 and dpidr & 1 == 1 and not s.read_log() and (seen is None or dpidr == SIM_DPIDR)
    return ok, "DPIDR 0x%08x %s" % (dpidr, seen or "")


if __name__ == "__main__":
    import board
    ok, detail = run(board.chip(), board.io())
    print("PASS" if ok else "FAIL", detail)
