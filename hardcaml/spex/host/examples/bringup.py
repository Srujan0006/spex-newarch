# SPDX-License-Identifier: Apache-2.0
"""Board bring-up for SPEX on an FPGA (fpga/spex_fpga_top.v) or the chip, from an RP2040 or RP2350
(MicroPython).

The same checks as host/test_host.py, with the same expected values, run against the board. host/test_host.py
also runs these functions against the Hardcaml simulation (test_bringup_against_the_simulation), so the
script is checked before it meets hardware. Prints one PASS / FAIL line per check and a summary.

Files on the Pico: spex_host.py, board.py (and board_tt.py for the demo board), bringup.py, and the images
from `fpga/make_images.sh` (every *.img in the current directory is loaded and verified on chip).

Wiring of a Pico (Pico -> SPEX), besides the host SPI of board.py (SCK GP2, MOSI GP3, MISO GP4, CS GP5):
    chip pin 0 -> GP1 (UART0 RX: reads the uart_tx image's output)
    chip pin 1 <- GP7, chip pin 3 <- GP6 (driven by the Pico: held high, then both fall in one write)
    chip rst_n <- a button or GP8; common ground; 3.3 V I/O.
CLK_HZ is the engine clock (40 MHz in the specs); the uart_tx image sends 16 clocks per bit.
Run: import bringup; bringup.main()
On the Tiny Tapeout demo board (RP2350) nothing is wired: import bringup, board_tt; bringup.main(board_tt)
"""
import spex_host as sh

CLK_HZ = 40_000_000


# ---- the checks: each takes the Spex object and an io adapter, returns (ok, detail) ----

def check_identity(s, io):
    c = s.chip()
    want = {"format_version": 4, "lanes": 2, "edges": 4, "record16": 32, "locations": 64}
    ok = c == want and s.read_csr(sh.CNT_A, 2) == bytes([7, 8]) and s.read_csr(sh.CONFIG2) == 0
    return ok, str(c)


def check_csrs(s, io):
    s.set_counter_loads(a=0x21, b=0x42)
    s.set_crc(sh.CRC16_MODBUS, sh.CRC_SRC_TX)
    s.set_rx_group(4, 2)
    s.set_keep_chg(True)
    c = s.configure(role=sh.CHECK, rx_commit=True, cnt_updown=True, dbg_sel=2)
    got = (s.read_csr(sh.CNT_A, 2), s.read_csr(sh.CRC_CFG), s.read_csr(sh.RX_GROUP), s.read_csr(sh.CONFIG2),
           s.read_csr(sh.CONFIG))
    want = (bytes([0x21, 0x42]), 0b110, (2 << 3) | 2, 1, 0x80 | 0x40 | 0x20 | 0x01)
    # back to the reset values the later images expect (the counter loads are their bit counts)
    s.set_counter_loads(a=7, b=8)
    s.set_keep_chg(False)
    s.configure(role=sh.DRIVE, rx_commit=False, cnt_updown=False, dbg_sel=0)
    s.set_crc(0)
    s.set_rx_group(1, 0)
    return got == want and c == want[4], str(got)


def check_corrupt_image_rejected(s, io):
    img = io.image("uart_tx")
    bad = sh.Image(img.header + bytes([img.store[0] ^ 1]) + img.store[1:])
    try:
        s.load(bad)
        return False, "corrupt image accepted"
    except sh.SpexError as e:
        return "CRC" in str(e), str(e)


def check_all_images_load(s, io):
    names = io.image_names()
    bad = []
    for n in names:
        try:
            img = io.image(n)
            s.set_contexts(img.contexts == 2)
            s.load(img, polls=10000)
            if not s.image_valid():
                bad.append(n)
        except sh.SpexError as e:
            bad.append("%s (%s)" % (n, e))
    s.set_contexts(False)
    return bool(names) and not bad, "%d images, failed: %s" % (len(names), bad)


def check_uart_tx(s, io):
    s.load(io.image("uart_tx"), polls=10000)
    io.uart_open(CLK_HZ // 16)
    s.push_tx(b"\x55\xa3")
    s.start(loc=0, role=sh.DRIVE)
    got = io.uart_read(2, cycles=600)
    running = bool(s.status() & sh.ST_RUNNING)
    s.stop()
    return got == [0x55, 0xA3] and running, "got %s" % got


def check_timeout_logged(s, io):
    io.drive(0xFF)  # pin 3 (and 1) high, never changing
    s.load(io.image("timeout"), polls=10000)
    s.start(loc=0, role=sh.CHECK)
    io.wait(200)
    log = s.read_log()
    st = s.status()
    ok = [(e["kind"], e["loc"]) for e in log] == [("TIMEOUT", 0)] and st & sh.ST_HALTED and not st & sh.ST_RUNNING
    s.err_clear()
    return ok, str(log)


def check_coverage(s, io):
    s.load(io.image("uart_tx"), polls=10000)
    s.clear_coverage(locations=3)
    s.start(loc=0, role=sh.DRIVE, cover=True)
    s.push_tx(b"\x01")
    io.wait(400)
    s.stop()
    io.wait(20)
    lost = s.coverage_report([])[0]
    got = (s.read_coverage(0, 0)["count"], s.read_coverage(1, 1)["count"], s.read_coverage(1, 0)["count"])
    s.configure(cover=False)
    return got == (1, 8, 1) and s.drops()[4] == 0, "%s; counts %s (want (1, 8, 1))" % (lost, got)


def check_keep_chg(s, io):
    res = []
    for keep, want in ((False, 0), (True, 1)):
        io.drive(0xFF)
        s.load(io.image("keep"), polls=10000)
        s.set_keep_chg(keep)
        s.start(loc=0)
        io.wait(50)
        io.fall_together((1 << 1) | (1 << 3))
        io.wait(200)
        res.append(s.cur_loc() == want)
        s.stop()
    s.set_keep_chg(False)
    return all(res), "keep off / on: %s" % res


CHECKS = [check_identity, check_csrs, check_corrupt_image_rejected, check_all_images_load, check_uart_tx,
          check_timeout_logged, check_coverage, check_keep_chg]


def run(s, io, checks=CHECKS):
    fails = 0
    for c in checks:
        try:
            ok, detail = c(s, io)
        except Exception as e:  # report and go on
            ok, detail = False, "%s: %s" % (type(e).__name__, e)
        fails += not ok
        print("%s %-32s %s" % ("PASS" if ok else "FAIL", c.__name__[6:], detail))
    print("bring-up: %d/%d checks passed" % (len(checks) - fails, len(checks)))
    return fails == 0


# ---- the RP2040 / RP2350 adapter (MicroPython) ----

def gpio_out_clr(machine_name):
    """SIO GPIO_OUT_CLR for GPIO 0-31. The RP2350 moved it: 0xD0000018 is GPIO_OUT_SET there (pico-sdk,
    hardware/regs/sio.h of each chip), so the RP2040 address would raise the pins."""
    if "RP2350" in machine_name:
        return 0xD0000020
    if "RP2040" in machine_name:
        return 0xD0000018
    raise ValueError("unknown board %r" % machine_name)


class PicoIO:
    """Pins and timing on the board. Wait is in engine cycles (rounded up to whole microseconds)."""

    def __init__(self, board):
        from machine import Pin
        self.board = board  # board.py or board_tt.py: PIN1, PIN3, UART
        self.p1 = Pin(board.PIN1, Pin.OUT, value=1)
        self.p3 = Pin(board.PIN3, Pin.OUT, value=1)
        self.uart = None

    def image_names(self):
        import os
        return sorted(f[:-4] for f in os.listdir() if f.endswith(".img"))

    def image(self, name):
        return sh.Image.from_file(name + ".img")

    def wait(self, cycles):
        import time
        time.sleep_us(cycles * 1_000_000 // CLK_HZ + 1)

    def drive(self, levels):
        self.p1.value((levels >> 1) & 1)
        self.p3.value((levels >> 3) & 1)

    def fall_together(self, mask):
        # one write to SIO GPIO_OUT_CLR, so both pins fall in the same cycle of the microcontroller
        import machine
        import os
        bits = (1 << self.board.PIN1 if mask & (1 << 1) else 0) | (1 << self.board.PIN3 if mask & (1 << 3) else 0)
        machine.mem32[gpio_out_clr(os.uname().machine)] = bits

    def uart_open(self, baud):
        from machine import UART, Pin
        n, tx, rx = self.board.UART
        self.uart = UART(n, baudrate=baud, bits=8, parity=None, stop=1, rx=Pin(rx), tx=Pin(tx))
        while self.uart.any():
            self.uart.read()

    def uart_read(self, n, cycles):
        import time
        t = time.ticks_ms()
        out = b""
        while len(out) < n and time.ticks_diff(time.ticks_ms(), t) < 100:
            if self.uart.any():
                out += self.uart.read(n - len(out))
        return list(out)


def main(board=None):
    if board is None:
        import board
    s = board.chip()
    return run(s, PicoIO(board))
