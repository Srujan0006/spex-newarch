# SPDX-License-Identifier: Apache-2.0
"""Host library against the Hardcaml simulation (musts plan 4.4, 2026-12-09).

Each test drives the RTL (engine + host SPI port) through host/bridge/bridge.exe with the
frames spex_host.py sends to a board. Expected values come from the register map in
host_spi.ml and ENGINE.md, not from the library. Planted bugs (each must fail a test):
see MUTANTS at the end; run `python3 host/test_host.py --mutants`.

Build first: dune build host/bridge/bridge.exe   (from hardcaml/spex)
Run:         python3 -B -m pytest -q host/test_host.py
"""
import os
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
SPEX_DIR = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import spex_host as sh  # noqa: E402

BRIDGE = os.path.join(SPEX_DIR, "_build", "default", "host", "bridge", "bridge.exe")


class Bridge:
    def __init__(self):
        self.p = subprocess.Popen([BRIDGE], stdin=subprocess.PIPE, stdout=subprocess.PIPE, text=True)

    def cmd(self, line):
        self.p.stdin.write(line + "\n")
        self.p.stdin.flush()
        r = self.p.stdout.readline().strip()
        assert not r.startswith("error"), r
        return r

    def xfer(self, data):
        return bytes.fromhex(self.cmd("F " + bytes(data).hex()))

    def ticks(self, n):
        self.cmd("T %d" % n)

    def image(self, name):
        return sh.Image(bytes.fromhex(self.cmd("IMAGE " + name)))

    def close(self):
        self.p.stdin.close()
        self.p.wait()


def new():
    b = Bridge()
    return b, sh.Spex(b)


def test_identity_and_reset_values():
    b, s = new()
    assert s.chip() == {"format_version": 2, "lanes": 2, "edges": 4, "record16": 32, "locations": 64}
    assert s.read_csr(sh.CNT_A, 2) == bytes([7, 8])  # R6 reset values
    assert s.read_csr(sh.CONFIG2) == 0 and s.read_csr(sh.RX_GROUP) == 0 and s.read_csr(sh.CRC_CFG) == 0
    b.close()


def test_new_csrs_write_and_read_back():
    b, s = new()
    s.set_counter_loads(a=0x21, b=0x42)
    s.set_crc(sh.CRC16_MODBUS, sh.CRC_SRC_TX)
    s.set_rx_group(4, 2)
    s.set_keep_chg(True)
    c = s.configure(role=sh.CHECK, rx_commit=True, cnt_updown=True, dbg_sel=2)
    assert s.read_csr(sh.CNT_A, 2) == bytes([0x21, 0x42])
    assert s.read_csr(sh.CRC_CFG) == 0b110
    assert s.read_csr(sh.RX_GROUP) == (2 << 3) | 2
    assert s.read_csr(sh.CONFIG2) == 1
    assert s.read_csr(sh.CONFIG) == c == 0x80 | 0x40 | 0x20 | 0x01
    s.configure(role=sh.DRIVE)  # other fields kept
    assert s.read_csr(sh.CONFIG) == 0x80 | 0x40 | 0x20
    for bad in ((3, 0), (4, 6)):
        try:
            s.set_rx_group(*bad)
            assert False, bad
        except sh.SpexError:
            pass
    b.close()


def test_load_rejects_a_corrupt_image_and_loads_a_good_one():
    b, s = new()
    img = b.image("uart_tx")
    bad = sh.Image(img.header + bytes([img.store[0] ^ 1]) + img.store[1:])
    try:
        s.load(bad)
        assert False
    except sh.SpexError as e:
        assert "CRC" in str(e)
    s.load(img, polls=10000)
    assert s.image_valid()
    b.close()


def uart_bytes(levels, n=16):
    """Decode 8N1 at n cycles per bit from a level string (a standard UART receiver: the
    start bit's fall, then each bit sampled mid-bit)."""
    out, i = [], 0
    while True:
        i = levels.find("10", i)
        if i < 0 or i + 1 + int(9.5 * n) >= len(levels):
            return out
        start = i + 1
        v = 0
        for k in range(8):
            v |= int(levels[start + n * (k + 1) + n // 2]) << k
        assert levels[start + int(9.5 * n)] == "1", "stop bit"
        out.append(v)
        i = start + int(9.5 * n)


def test_uart_transmit_end_to_end():
    b, s = new()
    s.load(b.image("uart_tx"), polls=10000)
    # push before start: an SPI frame lasts over 100 engine cycles, and the line must be
    # sampled from the first start bit on
    s.push_tx(b"\x55\xa3")
    s.start(loc=0, role=sh.DRIVE)
    # the start bit begins in the start frame's last cycles: the line idled high before it
    levels = "1" + b.cmd("SAMPLE 0 600")
    assert s.status() & sh.ST_RUNNING
    assert uart_bytes(levels) == [0x55, 0xA3]
    b.close()


def test_timeout_logged_and_decoded():
    b, s = new()
    s.load(b.image("timeout"), polls=10000)
    s.start(loc=0, role=sh.CHECK)
    b.ticks(200)
    log = s.read_log()
    assert [(e["kind"], e["loc"]) for e in log] == [("TIMEOUT", 0)], log
    assert s.status() & sh.ST_HALTED and not s.status() & sh.ST_RUNNING
    b.close()


def test_coverage_counts_taken_edges():
    b, s = new()
    s.load(b.image("uart_tx"), polls=10000)
    s.clear_coverage(locations=3)
    s.start(loc=0, role=sh.DRIVE, cover=True)
    s.push_tx(b"\x01")
    b.ticks(400)
    s.stop()
    b.ticks(20)
    # idle -> data once (sends the start bit); data -> data once per data bit (8 shifts);
    # data -> stop once
    assert s.read_coverage(0, 0)["count"] == 1
    assert s.read_coverage(1, 1)["count"] == 8
    assert s.read_coverage(1, 0)["count"] == 1
    b.close()


def test_keep_chg_reaches_the_engine():
    for keep, want in ((False, 0), (True, 1)):
        b, s = new()
        s.load(b.image("keep"), polls=10000)
        s.set_keep_chg(keep)
        s.start(loc=0)
        b.cmd("DEV fall 50 %d" % ((1 << 1) | (1 << 3)))
        b.ticks(200)
        assert s.cur_loc() == want, keep
        b.close()


def refused(f):
    try:
        f()
    except sh.SpexError as e:
        return str(e)
    return None


def test_fetch_ahead_only_for_the_loaded_tested_image():
    b, s = new()
    uart, timeout = b.image("uart_tx"), b.image("timeout")  # 16 cycles per bit: in Fetch_ahead.tested; timeout is not
    assert uart.fetch_ahead_tested and not timeout.fetch_ahead_tested
    s.set_keep_chg(True)
    s.load(uart, polls=10000)
    assert "loaded" in refused(lambda: s.set_fetch_ahead(True))
    assert "loaded" in refused(lambda: s.set_fetch_ahead(True, timeout))
    assert s.read_csr(sh.CONFIG2) == 1
    s.set_fetch_ahead(True, uart)
    assert s.read_csr(sh.CONFIG2) == 3
    s.set_keep_chg(False)  # leaves fetch-ahead alone
    assert s.read_csr(sh.CONFIG2) == 2
    # the next spec does not inherit it
    s.load(timeout, polls=10000)
    assert s.read_csr(sh.CONFIG2) == 0
    assert "not tested" in refused(lambda: s.set_fetch_ahead(True, timeout))
    assert s.read_csr(sh.CONFIG2) == 0
    s.set_fetch_ahead(True, timeout, untested=True)
    assert s.read_csr(sh.CONFIG2) == 2
    s.set_fetch_ahead(False)
    assert s.read_csr(sh.CONFIG2) == 0
    b.close()


def test_fetch_ahead_on_a_chip_without_it():
    b, s = new()
    uart = b.image("uart_tx")
    s.load(uart, polls=10000)
    xfer = b.xfer
    # such a chip ignores CONFIG2 bit 1
    b.xfer = lambda d: xfer(bytes(d[:3]) + bytes([d[3] & ~2]) if bytes(d[:3]) == bytes([sh.CSR, 0, sh.CONFIG2]) else d)
    assert "no fetch-ahead" in refused(lambda: s.set_fetch_ahead(True, uart))
    b.close()


# ---- planted bugs: each is a source edit of spex_host.py that some test must catch ----
MUTANTS = [
    ("CONFIG2 address off by one", "CONFIG2 = 0x2D", "CONFIG2 = 0x2E"),
    ("rx group code from width - 1", "self.write_csr(RX_GROUP, codes[width] << 3 | base)",
     "self.write_csr(RX_GROUP, (width - 1) << 3 | base)"),
    ("crc src in bit 3", "self.write_csr(CRC_CFG, (src & 1) << 2 | (mode & 3))",
     "self.write_csr(CRC_CFG, (src & 1) << 3 | (mode & 3))"),
    ("configure drops other fields", "        c = self.read_csr(CONFIG)\n", "        c = 0\n"),
    ("load skips verify", "        self.ctrl(CTRL_VERIFY)\n", ""),
    ("log kind field shifted", '"kind": KINDS[(w >> 8) & 3]', '"kind": KINDS[(w >> 9) & 3]'),
    ("coverage count field shifted", '{"count": w >> 24', '{"count": w >> 23'),
    ("fetch-ahead kept across a load", "        self.set_fetch_ahead(False)  # an earlier spec's setting must not reach this one\n", ""),
    ("fetch-ahead allowed for an untested image", "        if not (img.fetch_ahead_tested or untested):", "        if False:"),
    ("fetch-ahead image not compared with the chip's", "        if img is None or self.read_csr(CRC_EXPECT, 4) != img.header[8:12]:", "        if img is None:"),
    ("keep_chg clears fetch-ahead", "self.write_csr(CONFIG2, (c & ~1) | (1 if on else 0))", "self.write_csr(CONFIG2, 1 if on else 0)"),
    ("fetch-ahead not read back", "        if not self.read_csr(CONFIG2) & 2:", "        if False:"),
    ("image CRC not checked", "        if crc32(img.store) != _of_le(h[8:12]):", "        if False:"),
]


def run_mutants():
    src = os.path.join(HERE, "spex_host.py")
    orig = open(src).read()
    ok = True
    try:
        for name, old, new_ in MUTANTS:
            if orig.count(old) != 1:
                print("PATTERN NOT FOUND ONCE", name)
                ok = False
                continue
            open(src, "w").write(orig.replace(old, new_))
            r = subprocess.run([sys.executable, "-B", "-m", "pytest", "-q", "-x", __file__], capture_output=True)
            res = "KILLED" if r.returncode != 0 else "SURVIVED"
            ok &= res == "KILLED"
            print("%-9s %s" % (res, name))
    finally:
        open(src, "w").write(orig)
    return 0 if ok else 1


if __name__ == "__main__" and "--mutants" in sys.argv:
    sys.exit(run_mutants())
