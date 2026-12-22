# SPDX-License-Identifier: Apache-2.0
"""The simulation side of the examples: the Hardcaml RTL of the chip behind host/bridge/bridge.exe,
and SimIO, the adapter an example's `run(s, io)` talks to. host/examples/board.py has the same
methods for a real board. CPython only.

Build first: dune build host/bridge/bridge.exe   (from hardcaml/spex)
"""
import os
import subprocess
import zlib

import spex_host as sh

HERE = os.path.dirname(os.path.abspath(__file__))
SPEX_DIR = os.path.dirname(HERE)
IMAGES = os.path.join(SPEX_DIR, "examples", "images")
BRIDGE = os.path.join(SPEX_DIR, "_build", "default", "host", "bridge", "bridge.exe")
CLK_HZ = 40_000_000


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


# ---- decoders, each written from its protocol's rules ----
def uart_decode(levels, n):
    """8N1 at n cycles a bit: the start bit's fall, then each bit sampled mid-bit."""
    out, i = [], 0
    while True:
        i = levels.find("10", i)
        if i < 0 or i + 1 + int(9.5 * n) >= len(levels):
            return bytes(out)
        start = i + 1
        v = sum(int(levels[start + n * (k + 1) + n // 2]) << k for k in range(8))
        if levels[start + int(9.5 * n)] == "1":  # a low stop bit is not a byte
            out.append(v)
        i = start + int(9.5 * n)


def usb_crc16(data):
    r = 0xFFFF
    for b in data:
        for k in range(8):
            fb = (r ^ (b >> k)) & 1
            r >>= 1
            if fb:
                r ^= 0xA001
    return r ^ 0xFFFF


def usb_ls_decode(pads):
    """The first low-speed packet on D- (bit 0) and D+ (bit 1) at 40 MHz: (pid, data, crc_ok), or None."""
    period = CLK_HZ / 1.5e6
    state = [(p & 1, p >> 1 & 1) for p in pads]
    j, k = (1, 0), (0, 1)
    start = next((i for i in range(1, len(state)) if state[i] == k and state[i - 1] == j), None)
    if start is None:
        return None
    bits, prev, ones, n = [], j, 0, 0
    while True:
        i = int(start + (n + 0.5) * period)
        n += 1
        if i >= len(state) or state[i] == (0, 0):
            break
        bit = 1 if state[i] == prev else 0  # NRZI: no change is a 1
        prev = state[i]
        if ones == 6:  # the stuffed 0
            ones = 0
            continue
        ones = ones + 1 if bit else 0
        bits.append(bit)
    by = [sum(bits[m + x] << x for x in range(8)) for m in range(0, len(bits) - 7, 8)]
    if len(by) < 4 or by[0] != 0x80:
        return None
    data, crc = bytes(by[2:-2]), by[-2] | by[-1] << 8
    return by[1], data, crc == usb_crc16(data)


def eth_decode(pads):
    """A 10BASE-T frame on TD+ (bit 0) and TD- (bit 1) at 40 MHz (IEEE 802.3: 4 cycles a bit, the second half
    is the bit's value, LSB first): the frame without its FCS, or None."""
    diff = [(p & 1) - (p >> 1 & 1) for p in pads]
    i = next((k for k, d in enumerate(diff) if d), None)
    if i is None:
        return None
    bits = []
    while i + 3 < len(diff) and diff[i] and diff[i + 2] and diff[i] != diff[i + 2]:
        bits.append(1 if diff[i + 3] > 0 else 0)
        i += 4
    if len(bits) < 64 + 8 * 64:
        return None
    data = bits[64:]
    by = bytes(sum(b << k for k, b in enumerate(data[j:j + 8])) for j in range(0, len(data) - 7, 8))
    return by[:-4] if zlib.crc32(by[:-4]).to_bytes(4, "little") == by[-4:] else None


def eth_wave(frame):
    """The receive pin's level at each cycle for [frame]: preamble, SFD, frame, FCS, then idle 1."""
    wire = b"\x55" * 7 + b"\xd5" + frame + zlib.crc32(frame).to_bytes(4, "little")
    out = []
    for byte in wire:
        for k in range(8):
            b = byte >> k & 1
            out += [1 - b, 1 - b, b, b]
    return out + [1] * 40


def spi_mode0_decode(pads):
    """SPI mode 0 on CS (bit 0), SCK (bit 1), MOSI (bit 2): the bytes of each CS-low window, sampled on the rise."""
    out, bits, prev = [], None, 1 << 0
    for p in pads:
        cs, sck = p & 1, p >> 1 & 1
        if prev & 1 and not cs:
            bits = []
        elif bits is not None and not cs and sck and not prev >> 1 & 1:
            bits.append(p >> 2 & 1)
        elif bits is not None and cs:
            out.append(bytes(sum(b << (7 - k) for k, b in enumerate(bits[i:i + 8])) for i in range(0, len(bits), 8)))
            bits = None
        prev = p
    return out


class SimIO:
    """What an example needs from the world around the chip, played by the simulation. `seen` methods
    return what the device model observed; on a board they return None."""

    def __init__(self, b):
        self.b = b

    def image(self, name):
        with open(os.path.join(IMAGES, name + ".img"), "rb") as f:
            return sh.Image(f.read())

    def wait(self, cycles):
        self.b.ticks(cycles)

    def devlog(self):
        r = self.b.cmd("DEVLOG")
        return r.split("|") if r else []

    def record(self):
        self.b.cmd("REC")

    def _pads(self):
        return bytes.fromhex(self.b.cmd("GET"))

    # wires and UART
    def idle_lines(self):
        self.b.cmd("DEV pullup")

    def loopback(self, out, pin):
        self.b.cmd("DEV loop %d %d" % (out, pin))

    def uart_source(self, pin, baud, data):
        """A UART sender on [pin] starts shortly."""
        n = round(CLK_HZ / baud)
        levels = [1] * 100
        for b in data:
            for v in [0] + [(b >> k) & 1 for k in range(8)] + [1, 1]:
                levels += [v] * n
        self._play(pin, levels + [1] * n)

    def _play(self, pin, levels):
        words = [0xFF if v else 0xFF & ~(1 << pin) for v in levels]
        ev = [(k, w) for k, w in enumerate(words) if k and w != words[k - 1]]
        self.b.cmd("EV %d %s" % (words[0], " ".join("%d %d" % (k, w) for k, w in ev)))

    def uart_seen(self, pin, baud):
        levels = "1" + "".join(str(p >> pin & 1) for p in self._pads())
        return uart_decode(levels, round(CLK_HZ / baud))

    def spi_seen(self):
        return spi_mode0_decode(self._pads())

    # I2C
    def i2c_device(self, addr):
        self.b.cmd("DEV i2c_write %d" % addr)

    def i2c_source(self, addr, data):
        self.b.cmd("DEV i2c_read %d %s" % (addr, bytes(data).hex()))

    def i2c_seen(self):
        return self.devlog()

    # CAN
    def can_node(self, n):
        self.b.cmd("DEV can %d" % n)

    def can_send(self, ident, data):
        self.b.cmd("DEV cansend %d %s" % (ident, bytes(data).hex()))

    def can_seen(self):
        return self.devlog()

    # USB low speed
    def usb_send(self, pid, data):
        self.b.cmd("DEV usbpkt %d %s" % (pid, bytes(data).hex()))

    def usb_seen(self):
        return usb_ls_decode(self._pads())

    # debug ports
    def jtag_tap(self):
        self.b.cmd("DEV jtag")

    def swd_target(self):
        self.b.cmd("DEV swd")

    def debug_seen(self):
        return self.devlog()

    # 10BASE-T
    def eth_send(self, frame):
        self._play(2, [1] * 100 + eth_wave(frame))

    def eth_seen(self):
        return eth_decode(self._pads())
