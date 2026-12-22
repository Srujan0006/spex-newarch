# SPDX-License-Identifier: Apache-2.0
"""I2C controller at 400 kHz: write to a device at 0x50, then read two bytes. See README.md."""
import spex_setup

ADDR = 0x50
WRITE = b"\x00\x12\x34"
READ = b"\xc3\x5a"  # what the simulated device answers; a real one answers its own data


def run(s, io):
    """s: spex_host.Spex. io: the board or simulation adapter. Returns (ok, detail)."""
    io.i2c_device(ADDR)
    spex_setup.load(s, "i2c_write_400k", io.image("i2c_write_400k"))
    s.push_tx(bytes([ADDR << 1]) + WRITE)
    io.wait(20000)
    seen_write = io.i2c_seen()
    bad = s.read_log()  # a NACK is logged as a violation

    io.i2c_source(ADDR, READ)
    spex_setup.load(s, "i2c_read_400k", io.image("i2c_read_400k"))
    s.push_tx(bytes([(ADDR << 1) | 1]) + bytes(len(READ)))  # one byte in the FIFO for each byte to read
    io.wait(20000)
    got = s.read_rx(8)
    bad += s.read_log()
    seen_read = io.i2c_seen()
    ok = not bad and len(got) == len(READ) and (seen_read is None or got == READ)
    return ok, "write %s, read %s, violations %d" % (seen_write, got.hex(), len(bad))


if __name__ == "__main__":
    import board
    ok, detail = run(board.chip(), board.io())
    print("PASS" if ok else "FAIL", detail)
