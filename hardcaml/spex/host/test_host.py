# SPDX-License-Identifier: Apache-2.0
"""Host library against the Hardcaml simulation (musts plan 4.4, 2026-12-09).

Each test drives the RTL (engine + host SPI port) through host/bridge/bridge.exe with the
frames spex_host.py sends to a board. Expected values come from the register map in
host_spi.ml and ENGINE.md, not from the library. Planted bugs (each must fail a test):
see MUTANTS at the end; run `python3 host/test_host.py --mutants`.

Build first: dune build host/bridge/bridge.exe   (from hardcaml/spex)
Run:         python3 -B -m pytest -q host/test_host.py
"""
import concurrent.futures
import json
import os
import random
import re
import subprocess
import sys
import tempfile
import types
import zlib

HERE = os.path.dirname(os.path.abspath(__file__))
SPEX_DIR = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import capture  # noqa: E402
import spex_eth as eth  # noqa: E402
import spex_spi  # noqa: E402
import spex_host as sh  # noqa: E402
import spex_margin as sm  # noqa: E402
import spex_run  # noqa: E402
import spex_sim  # noqa: E402
from spex_sim import Bridge, SimIO as ExampleIO  # noqa: E402
import spex_setup  # noqa: E402

IMAGES = os.path.join(SPEX_DIR, "examples", "images")


def new():
    b = Bridge()
    return b, sh.Spex(b)


def test_identity_and_reset_values():
    b, s = new()
    assert s.chip() == {"format_version": 5, "lanes": 2, "edges": 4, "record16": 32, "locations": 64}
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
    s.clear_coverage(records=3)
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
    assert s.read_coverage(1, 0)["lost"] == 0
    assert s.coverage_report([(0, 0)])[0] == "0 coverage updates lost"
    b.close()


def i2c_write_bus(b, addr, quarter, data):
    """An outside I2C controller on pins 0 and 1 of an open-drain bus writes [data] to [addr], 4 x [quarter] cycles a bit."""
    steps = [(1, 1), (1, 0), (0, 0)]
    for v in [addr << 1] + data:
        for bit in [v >> (7 - k) & 1 for k in range(8)] + [1]:
            steps += [(0, bit), (1, bit), (1, bit), (0, bit)]
    steps += [(0, 0), (1, 0), (1, 1)]
    b.cmd("OD 0xff " + " ".join("%d 0x%02x" % ((k + 1) * quarter, 0xFC | sda << 1 | scl) for k, (scl, sda) in enumerate(steps)))
    b.ticks((len(steps) + 2) * quarter)


def test_two_contexts_over_the_host_port():
    b, s = new()
    pair, single = b.image("i2c_eeprom_check"), b.image("uart_tx")
    assert (pair.contexts, single.contexts, single.base_b, single.main_b) == (2, 1, 0, 0) and pair.main_a < pair.base_b < pair.records
    # an image runs only with the number of contexts it was compiled for
    assert "compiled for 2" in refused(lambda: s.load(pair, polls=10000))
    s.set_contexts(True)
    assert s.read_csr(sh.TWO) == 0xA0  # cov_wait comes with dual
    assert "compiled for 1" in refused(lambda: s.load(single, polls=10000))
    s.set_contexts(True, cov_wait=False)
    assert s.read_csr(sh.TWO) == 0x80
    for k, v in ((13, 0), (13, 3), (14, 0), (15, 0), (15, 65), (17, 0), (18, 16), (19, 1)):
        bad = sh.Image(pair.header[:k] + bytes([v]) + pair.header[k + 1:] + pair.store)
        assert "header byte" in refused(lambda: s.check_image(bad))
    # the records of A and B may not overlap, and nothing may lie between or after them
    for k, v, why in ((16, pair.base_b - 1, "context B starts"), (16, pair.base_b + 1, "context B starts"), (15, pair.main_a - 1, "context B starts"),
                      (17, pair.main_b + 1, "the region has"), (17, pair.main_b - 1, "the region has")):
        bad = sh.Image(pair.header[:k] + bytes([v]) + pair.header[k + 1:] + pair.store)
        assert why in refused(lambda: s.check_image(bad)), (k, v)
    unmarked = sh.Image(single.header[:13] + bytes(1) + single.header[14:] + single.store)
    assert "does not say for how many contexts" in refused(lambda: s.check_image(unmarked))
    # the pair with coverage on, an outside controller at 200 kHz
    for wait in (True, False):
        spex_setup.load(s, "i2c_eeprom_check", pair, run=False, table=bytes(16))
        s.set_contexts(True, cov_wait=wait, role_b=sh.CHECK)
        b.cmd("OD 0xff")
        s.clear_coverage()
        spex_setup.start(s, "i2c_eeprom_check", cover=True)
        assert s.status() & sh.ST_RUNNING and s.status_b()["running"]
        assert "only while" in refused(lambda: s.write_csr(sh.OWN, 1) or _raise_if_refused(s))
        i2c_write_bus(b, 0x50, 50, [0x00, 0xA5])
        s.stop()
        edges = pair.edges("A") + pair.edges("B")
        text = s.coverage_report(edges)
        lost = s.read_coverage(0, 0)["lost"]
        assert lost == s.drops()[4] and (lost == 0) == wait
        assert text[0] == ("0 coverage updates lost" if wait else "%d coverage updates lost: counts, least and greatest times are bounds only" % lost)
        assert sum(s.read_coverage(*e)["count"] for e in pair.edges("B")) > 20
        if wait:  # without it nearly all of A's are lost here: B takes the same pin change one turn later
            assert sum(s.read_coverage(*e)["count"] for e in pair.edges("A")) > 20
        assert sum(e[1] >= 2 and s.read_coverage(*e)["count"] > 0 for e in edges) > 0  # an edge of an overflow record
        if wait:  # A's location 1 takes the eight address bits by edge 2, in its overflow record, and the byte's end by edge 3; edges 0 and 1 are for a stop and a new start
            assert [s.read_coverage(1, k, "A")["count"] for k in range(4)] == [0, 0, 8, 1]
        assert s.own_err() is None and s.read_log() == []
    # the same controller too fast. At 500 kHz tLOW is 1 us (1.3 us needed): logged by B, with a location of its own, and A still follows. At 1 MHz the pins
    # change every 10 clocks, and A's record needs up to 12 with two contexts: A must say AMBIGUOUS and not go on wrongly
    for quarter, want in ((25, []), (20, [("B", 2, "UNEXPECTED")]), (10, [("B", 2, "UNEXPECTED"), ("A", 3, "AMBIGUOUS")])):
        s.set_contexts(True, role_b=sh.CHECK)
        spex_setup.start(s, "i2c_eeprom_check", cover=False)
        i2c_write_bus(b, 0x50, quarter, [0x00])
        s.stop()
        log = s.read_log()
        assert [(e["ctx"], e["loc"], e["kind"]) for e in log] == want and all(e["ts"] < 1 << 30 for e in log), (quarter, log)
    # the stress modes of the image, byte 18, reach their registers; the role of B beside them stays
    for a, m in ((1, 2), (2, 3), (3, 0)):
        s.load(sh.Image(pair.header[:18] + bytes([a | m << 2]) + pair.header[19:] + pair.store), polls=10000)
        s.start()
        assert (s.read_csr(sh.START_LOC) >> 6, s.read_csr(sh.TWO) >> 2 & 3, s.read_csr(sh.TWO) & 3) == (a, m, sh.CHECK)
        s.stop()
    # another version's image is refused before anything is written
    for v in (3, 4, 6):
        assert "image of format version %d" % v in refused(lambda: sh.Image(pair.header[:4] + bytes([v]) + pair.header[5:] + pair.store))
    # both start and stop together; own_err names the first use of what a context does not own
    s.set_contexts(True, role_b=sh.CHECK, own=0xFF)
    pair = b.image("spi_ctrl_check")
    s.load(pair, polls=10000)
    s.err_clear()
    s.push_tx(b"\x01")
    s.start()
    b.ticks(100)
    assert s.own_err() == ("A", "pin") and s.status_b()["loc"] == 0
    s.stop()
    assert not s.status_b()["running"] and not s.status() & sh.ST_RUNNING
    s.err_clear()
    assert s.own_err() is None
    # B's own start and recover locations, not those of A and not 0, which is also the value after reset; without them B is back at 0
    for loc, recover in ((1, 0), (0, 1), (0, 0)):
        s.start(loc_b=loc, recover_b=recover)
        assert s.read_csr(sh.START_LOC_B, 2) == bytes([loc, recover]) and s.status_b()["loc"] == loc and s.read_csr(sh.START_LOC, 2) == bytes(2)
        s.stop()
    b.close()


def _raise_if_refused(s):
    f = s.flags()
    s.err_clear()
    if f["host_err"] and f["host_err_cause"] == 1:
        raise sh.SpexError("written only while Idle")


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


def digest_of(events):
    """ENGINE.md, Execution digest: (taken, viol, kind, edge, loc, pins) per event, one bit at a time."""
    d = 0
    for taken, viol, kind, edge, loc, pins in events:
        w = taken << 19 | viol << 18 | kind << 16 | edge << 14 | loc << 8 | pins
        for k in range(19, -1, -1):  # serial form: the word's MSB first
            top = (d >> 31) ^ (w >> k & 1)
            d = (d << 1) & 0xFFFFFFFF
            if top:
                d ^= 0x00400007
    return d


def test_batch4_digest_underrun_options_and_map():
    b, s = new()
    assert s.read_csr(sh.RX_MAP, 8) == bytes(range(8)) and s.digest() == 0 and s.tripwires() == []
    s.set_rx_map(3, 4, 4)
    assert s.read_csr(sh.RX_MAP, 8) == bytes([0, 1, 2, 2 << 3 | 4, 4, 5, 6, 7])
    assert "(not refused)" not in (refused(lambda: s.set_rx_map(0, 4, 5)), refused(lambda: s.set_rx_map(0, 3, 0)))
    s.set_keep_chg(True)
    s.set_options(rx_inv=True, pre_entry=True)
    assert s.read_csr(sh.CONFIG2) == 0b10101
    s.set_options(rx_inv=False, par_run=True)
    assert s.read_csr(sh.CONFIG2) == 0b11001
    s.set_options(par_run=False, pre_entry=False)
    s.set_keep_chg(False)
    # the timeout spec takes no edge: one TIMEOUT at location 0, then it halts
    s.load(b.image("timeout"), polls=10000)
    for _ in range(2):  # a start clears the digest; the same run gives the same one
        s.start(loc=0, role=sh.CHECK)
        b.ticks(200)
        (e,) = s.read_log()
        assert s.digest() == digest_of([(0, 1, 2, 0, e["loc"], e["pins"])])
        s.irq_ack()
    assert s.tripwires() == [] and not s.tx_underrun()
    b.close()


def refused(f):
    try:
        f()
    except sh.SpexError as e:
        return str(e)
    return "(not refused)"  # a text, so that a test fails by its assertion and not by a TypeError


# ---- 10BASE-T through the packet store (host/spex_eth.py) ----
def decode_10baset(pins):
    """An 802.3 receiver for the two transmit pads, from the standard: 4 cycles per bit at 40 MHz, a bit's
    second half is its value (IEEE 802.3 7.3.1.1). Returns (octets from the SFD on, cycles of TP_IDL)."""
    diff = [(p & 1) - (p >> 1 & 1) for p in pins]
    i = next(k for k, d in enumerate(diff) if d)  # the first half bit of the preamble
    bits = []
    while diff[i] and diff[i + 2] and diff[i] != diff[i + 2]:
        bits.append(1 if diff[i + 3] > 0 else 0)
        i += 4
    idl = 0
    while diff[i + idl] > 0:
        idl += 1
    sfd = next(k for k in range(1, len(bits)) if bits[k - 1] and bits[k]) + 1
    data = bits[sfd:]
    assert len(data) % 8 == 0 and sfd == 64, (len(data), sfd)
    return bytes(sum(b << k for k, b in enumerate(data[j:j + 8])) for j in range(0, len(data), 8)), idl


def eth_frames():
    me, you = bytes([2, 0, 0, 0, 0, 10]), bytes([2, 0, 0, 0, 0, 11])
    arp = b"\xff" * 6 + me + bytes.fromhex("0806" "0001" "0800" "0604" "0001") + me + bytes([192, 168, 1, 10]) + bytes(6) + bytes([192, 168, 1, 11])
    longest = you + me + b"\x88\xb5" + bytes((37 * k) & 0xFF for k in range(1500))  # a full data field
    return [arp, longest]


def test_10baset_arp_and_a_1518_byte_frame_out_and_in():
    b, s = new()
    tx = eth.Transmitter(s, b.image("eth10_tx"))
    b2, s2 = new()
    b2.cmd("EV 0xff")
    rx = eth.Receiver(s2, b2.image("eth10_rx"))
    for frame in eth_frames():
        sent = eth.pad(frame)
        tx.send(frame)
        b.ticks(32 * (len(sent) + 12) + 600)
        b.cmd("REC")
        tx.s.push_tx(b"\x00")  # the frame again, recorded: no other host traffic, the store feeds the line
        b.ticks(32 * (len(sent) + 12) + 600)
        pins = bytes.fromhex(b.cmd("GET"))
        got, idl = decode_10baset(pins)
        assert got[:-4] == sent and zlib.crc32(sent).to_bytes(4, "little") == got[-4:]
        assert idl * 25 >= 250  # ns; the last bit 1 adds its own half
        # the same waveform into a second chip's receive pin (the positive level, idle 1)
        line = [0 if p == 2 else 1 for p in pins]
        ev = [(k, v) for k, v in enumerate(line) if k and v != line[k - 1]]
        b2.cmd("EV 0xff " + " ".join("%d %d" % (k + 100, 0xFF if v else 0xFB) for k, v in ev))
        b2.ticks(len(pins) + 200)
        assert rx.ready()
        assert rx.read() == sent
        # one damaged bit: the frame is refused
    k = len(ev) // 2
    ev = ev[:k] + ev[k + 2:]
    b2.cmd("EV 0xff " + " ".join("%d %d" % (k + 100, 0xFF if v else 0xFB) for k, v in ev))
    b2.ticks(len(pins) + 200)
    assert rx.ready() and rx.read() is None
    assert "maximum" in refused(lambda: tx.send(bytes(1515)))
    b.close()
    b2.close()


# ---- capture an unknown bus and write its spec (host/capture.py, bin/learn.exe) ----
def strobe_bus(frames, seed, bad=None):
    """A made-up bus: clock on pin 4, strobe on pin 5 high for every third clock. (cycle, pins) list."""
    r, t, out = random.Random(seed), 2000, []
    for f in range(frames):
        for k in range(3):
            for level in ((1, 0) if k < 2 else (3, 2, 0)):
                out.append((t, 0xCF | level << 4))
                w = 900 if not (bad == (f, k) and level & 1) else 300
                t += w * r.randint(96, 104) // 100
            t += 900
    return out


# ---- 10BASE-T receive with the lanes in align mode (V4) ----
def manchester(octets):
    """The receive pin's level per half bit (IEEE 802.3 7.3.1.1): a bit's second half is its value."""
    out = []
    for o in octets:
        for k in range(8):
            out += [1 - (o >> k & 1), o >> k & 1]
    return out


def on_wire(frame, damage=None):
    body = bytearray(eth.pad(frame))
    body += zlib.crc32(body).to_bytes(4, "little")
    if damage is not None:
        body[damage >> 3] ^= 1 << (damage & 7)
    return manchester(b"\x55" * 7 + b"\xd5" + body)


def drive(b, halves):
    """The half bits on pin 2, 2 cycles each at 40 MHz."""
    ev, last = [], 1
    for k, v in enumerate(list(halves) + [1]):
        if v != last:
            ev.append("%d %d" % (100 + 2 * k, 0xFF if v else 0xFB))
            last = v
    b.cmd("EV 0xff " + " ".join(ev))
    b.ticks(2 * len(halves) + 200)


def test_10baset_align_receiver():
    gap = [1] * 192  # 9.6 us
    b, s = new()
    b.cmd("EV 0xff")
    rx = eth.AlignReceiver(s, b.image("eth10_rx_v2"))
    arp, longest = eth_frames()
    assert rx.ready() == 0 and rx.read() is None
    # 5.5 bits of the preamble lost, then the longest frame at the minimum gap
    drive(b, on_wire(arp)[11:] + gap + on_wire(longest))
    assert rx.ready() == 2 and s.status() & sh.ST_IRQ
    assert [rx.read(), rx.read(), rx.read()] == [eth.pad(arp), longest, None]
    assert rx.bad_frames() == 0
    # damaged frames are counted and not reported; the regions stay in turn
    drive(b, on_wire(arp, damage=77) + gap + on_wire(arp, damage=300) + gap + on_wire(arp[:-1] + b"\x07"))
    assert rx.ready() == 1 and rx.read() == eth.pad(arp[:-1] + b"\x07")
    assert (rx.bad_frames(), rx.bad_frames()) == (2, 0)
    # a good FCS but not an Ethernet length: refused, and the next frame still comes through
    short = manchester(b"\x55" * 7 + b"\xd5" + bytes(4))
    drive(b, short + gap + on_wire(longest[:200]))
    assert rx.ready() == 2 and [rx.read(), rx.read()] == [None, longest[:200]]
    assert not s.flags()["host_err"] and s.tripwires() == []
    b.close()


def test_align_settings():
    b, s = new()
    for bad in (dict(dir=0), dict(stuff=1), dict(sync_mask=0)):
        assert "receiving lane" in refused(lambda: s.set_lane(0, **dict(eth.ALIGN_LANE, **bad)))
    for bad in (dict(poly=0x80050000), dict(init=0), dict(crc_width=32), dict(len_pos=1)):
        assert "CRC-32 only" in refused(lambda: s.set_lane(0, **dict(eth.ALIGN_LANE, **bad)))
    (a0, n0), (a1, n1) = eth.REGIONS[0], eth.REGIONS[1]
    assert a0 >= 64 * 16 and a0 + n0 <= a1 and a1 + n1 <= 4096 and min(n0, n1) >= eth.MAX_FRAME + 4
    b.close()


def test_capture_to_spec():
    d = tempfile.mkdtemp()
    b, s = new()
    ev = strobe_bus(6, 1)
    b.cmd("EV 0xcf")
    img = b.image("capture")
    n = [0]

    def done():
        if n[0] == 0:
            b.cmd("EV 0xcf " + " ".join("%d %d" % e for e in ev))
        n[0] += 1
        return n[0] > 1200

    got = capture.record(s, img, done)
    b.close()
    assert [p for _, p in got] == [p for _, p in ev]
    assert len({a - e for (a, _), (e, _) in zip(got, ev)}) == 1  # one constant offset: cycle exact
    capture.write(d + "/cap.txt", 0xCF, got)
    learn = os.path.join(SPEX_DIR, "_build", "default", "bin", "learn.exe")
    subprocess.run([learn, "check", d + "/cap.txt", "15000", d + "/check.img"], check=True, capture_output=True)
    for bad in (None, (2, 1)):
        b, s = new()
        b.cmd("EV 0xcf")
        s.load(sh.Image.from_file(d + "/check.img"), polls=10000)
        s.set_options(pre_entry=True)
        s.start(loc=0, role=sh.CHECK)
        ev = strobe_bus(4, 9, bad)
        b.cmd("EV 0xcf " + " ".join("%d %d" % e for e in ev))
        b.ticks(ev[-1][0] + 100)
        log = s.read_log()
        assert (log == []) if bad is None else (log[0]["kind"] == "UNEXPECTED"), (bad, log)
        b.close()


def test_capture_with_trace():
    b, s = new()
    # 30 changes 7 cycles apart: far faster than the log can be read
    ev = [(100 + 7 * k, 0xCF | ((k * 5 + 1) % 4) << 4) for k in range(30)]
    n = [0]

    def done():
        if n[0] == 0:
            b.cmd("EV 0xcf " + " ".join("%d %d" % e for e in ev))
            b.ticks(1000)
        n[0] += 1
        return n[0] > 1

    b.cmd("EV 0xcf")
    s.configure(cover=True)
    first, got = capture.record_trace(s, b.image("capture"), done)
    want = [(t, p) for (t, p), (_, q) in zip(ev, [(0, 0xCF)] + ev) if p != q]
    assert first == 0xCF and [p for _, p in got] == [p for _, p in want]
    assert len({a - e for (a, _), (e, _) in zip(got, want)}) == 1
    assert s.read_csr(sh.CONFIG2) == 0 and s.flags()["host_err"] is False
    # only pin 4, newest 256 of 300 entries
    ev = [(100 + 7 * k, 0xCF | (k + 1) % 2 << 4 | (k // 3 % 2) << 5) for k in range(300)]
    n[0] = 0

    def done2():
        n[0] += 1
        if n[0] == 1:
            b.cmd("EV 0xcf " + " ".join("%d %d" % e for e in ev))
            b.ticks(3000)
        return n[0] > 1

    first, got = capture.record_trace(s, b.image("capture"), done2, wrap=True, mask=0x10)
    assert first == ev[-256][1] and [p for _, p in got] == [p for _, p in ev[-255:]]
    assert s.read_csr(sh.TRACE_MASK) == 0x10
    n[0] = 0
    try:
        capture.record_trace(s, b.image("capture"), done2, mask=0x10)
        assert False, "a full store must raise"
    except sh.SpexError as e:
        assert "lost" in str(e)
    b.close()


def test_trace_marker_is_not_a_change():
    assert capture.changes([(0, 1), (0xFFFFFF, 1), (5, 0), (0xFFFFFF, 1)]) == (1, [(0x1000004, 0), (0x2000003, 1)])


class SimIO:
    """host/examples/bringup.py's io adapter on the simulation: pins through the bridge's DEV and
    SAMPLE commands, waits in engine cycles, images from src/images.ml."""

    def __init__(self, b):
        self.b = b

    def image_names(self):
        return ["uart_tx", "timeout", "keep", "quadrature", "modbus_rx", "qspi_read", "smbus", "dht22",
                "lpc_monitor", "a429_monitor", "cec_monitor"]

    def image(self, name):
        return self.b.image(name)

    def wait(self, cycles):
        self.b.ticks(cycles)

    def drive(self, levels):
        assert levels == 0xFF
        self.b.cmd("DEV high")

    def fall_together(self, mask):
        self.b.cmd("DEV fall 0 %d" % mask)

    def uart_open(self, baud):
        assert baud == bringup.CLK_HZ // 16

    def uart_read(self, n, cycles):
        return uart_bytes("1" + self.b.cmd("SAMPLE 0 %d" % cycles))[:n]


sys.path.insert(0, os.path.join(HERE, "examples"))
import bringup  # noqa: E402


def test_bringup_against_the_simulation():
    """The board bring-up script passes every check on the simulation, so a FAIL on a board is the
    board's (or the wiring's), not the script's."""
    b, s = new()
    assert bringup.run(s, SimIO(b))
    b.close()


# ---- named images (examples/images) and their host setup (spex_setup.py) ----
def image_files():
    return sorted(n[:-4] for n in os.listdir(IMAGES) if n.endswith(".img"))


def file_image(name):
    return sh.Image.from_file(os.path.join(IMAGES, name + ".img"))


def reference_text():
    with open(os.path.join(SPEX_DIR, "test", "test_images.ml")) as f:
        return f.read()


def test_spi_controller_on_the_lanes():
    """V2: all four modes at 10 MHz against a device written from the bus definition (test_clock.ml)."""
    for mode in range(4):
        b, s = new()
        bus = spex_spi.Controller(s, b.image("spi_lane"), mode=mode, div=4, delay=4)
        for n in (1, 2, 40, 300):
            back = bytes((7 * k + 3 * mode + n) & 0xFF for k in range(n))
            out = bytes((k * k + mode) & 0xFF for k in range(n))
            b.cmd("DEV spi %d %d 3 %s" % (mode >> 1, mode & 1, back.hex()))
            assert bus.transfer(out) == back, (mode, n)
            got, edges = b.cmd("DEVLOG").split("|")
            assert bytes.fromhex(got) == out and int(edges) == 16 * n
        assert not s.flags()["host_err"] and not s.tx_underrun()
        b.close()


def test_setup_sets_and_clears_the_fourth_pin_source_bit():
    b, s = new()
    spex_setup.apply(s, "spi_lane")
    assert s.read_csr(sh.PIN_SRC_HI) == spex_spi.PIN_SRC_HI
    spex_setup.apply(s, "uart_tx_115200")
    assert s.read_csr(sh.PIN_SRC_HI) == 0
    b.close()


def test_match_settings():
    b, s = new()
    regs = (sh.MATCH_ADDR, sh.MATCH_B, sh.MATCH_MASK, sh.CONFIG2)
    assert [s.read_csr(r) for r in regs] == [0, 0, 0xFF, 0]
    s.set_options(pre_entry=True)
    s.set_match(True, a=0xA1, b=0x0A, mask=0xDF)
    assert [s.read_csr(r) for r in regs] == [0xA1, 0x0A, 0xDF, 0x90]
    s.set_options(pre_entry=False)
    s.set_trace(True, wrap=True)
    assert s.read_csr(sh.CONFIG2) == 0xE0  # the other options leave match8 on
    s.set_trace(False)
    s.set_match(False)
    assert [s.read_csr(r) for r in regs] == [0xA1, 0, 0xFF, 0]
    for bad in (dict(a=0x100), dict(b=-1), dict(mask=0), dict(mask=0x100)):
        assert "a mask that is not 0" in refused(lambda: s.set_match(True, **bad))
    assert s.read_csr(sh.CONFIG2) == 0
    s.set_match(True, a=1, b=2, mask=3)
    spex_setup.apply(s, "uart_tx_115200")  # nothing of it stays for the next image
    assert [s.read_csr(r) for r in regs] == [0, 0, 0xFF, 0]
    b.close()


# ---- the data table (version 3) ----
def test_table_registers_and_refusals():
    b, s = new()
    img = file_image("i2c_sensor")  # 10 locations or so: the spec region ends below 1024
    s.load(img)
    end = sh.RECORD * img.records
    data = bytes(range(100, 120))
    s.load_table(0x800, data)  # 20 bytes: a table of 32
    assert s.read_csr(sh.TBL_BASE, 3) == bytes([0x80, 0x85, 0])
    assert s.packet_read(0x800, 20) == data
    s.load_table(0xFF0, data[:16], read_only=True)
    assert s.read_csr(sh.TBL_BASE, 3) == bytes([0xFF, 0xC4, 0])
    s.load_table(0x800, b"", size=2048)
    assert s.read_csr(sh.TBL_BASE, 2) == bytes([0x80, 0x8B])
    for bad in (dict(base=0x808, data=data), dict(base=0x800, data=data, size=16), dict(base=0x800, data=data, size=48),
                dict(base=0, data=data), dict(base=(end - 1) & ~15, data=b"", size=16), dict(base=4096, data=b"", size=16),
                dict(base=0x800, data=b"", size=4096), dict(base=0x800, data=b"", size=8)):
        assert "table" in refused(lambda: s.load_table(**bad)), bad
    s.set_packet_region(0, 0x900, 0x20)
    assert "overlaps lane 0" in refused(lambda: s.load_table(0x800, b"", size=512))
    s.load_table(0x800, b"", size=256)
    s.set_packet_region(0, 0, 0, enable=False)
    s.load_table(0x800, b"", size=512)
    # settings while running: refused by the chip, and the library says so
    s.start()
    assert "only while Idle" in refused(lambda: s.load_table(0x800, b"", size=16))
    assert s.flags()["host_err"] and s.flags()["host_err_cause"] == 1
    s.stop()
    s.table_off()
    assert s.read_csr(sh.TBL_CTL) == 0
    assert s.table_status() == {"late": False, "drops": 0}
    b.close()


def test_table_read_back_is_compared():
    b, s = new()
    s.load(file_image("i2c_sensor"))
    write = s.packet_write
    s.packet_write = lambda addr, data: write(addr, data[:-1] + bytes([data[-1] ^ 1]))
    assert "read back" in refused(lambda: s.load_table(0x800, bytes(16)))
    assert s.read_csr(sh.TBL_CTL) == 0  # and the table stays off
    b.close()


def test_packet_lanes_and_table_spacing():
    b, s = new()
    img = file_image("spi_flash")  # spaced for no packet lane
    assert (img.max_packet_lanes, file_image("i2c_eeprom").max_packet_lanes, file_image("uart_tx").max_packet_lanes) == (0, 2, 2)
    s.load(img)
    assert "at most 0 packet lanes, 1 would be on" in refused(lambda: s.set_packet_region(0, 0x700, 16))
    assert s.read(sh.LANES, 24, 4) == bytes(4)  # nothing was written
    # a lane switched on before the image: found at the start
    s.load(file_image("uart_tx"))
    s.set_packet_region(1, 0x700, 16)
    s.load(img)
    assert "1 would be on" in refused(s.start)
    assert not s.status() & sh.ST_RUNNING
    s.set_packet_region(1, 0, 0, enable=False)
    s.start()
    assert s.status() & sh.ST_RUNNING
    s.stop()
    for byte14 in (0x04, 0x81, 0x08, 0x40):  # 0x40 is for two contexts only
        other = sh.Image(img.header[:14] + bytes([byte14]) + img.header[15:] + img.store)
        assert "byte 14" in refused(lambda: s.load(other)), byte14
    # bit 4, the distances for two contexts, must agree with the image's mark (Two contexts, rule 24a; before phase 2 it was accepted alone)
    other = sh.Image(img.header[:14] + bytes([0x11]) + img.header[15:] + img.store)
    assert "do not agree" in refused(lambda: s.load(other))
    old = b"".join([img.header[:4], b"\x04", img.header[5:], img.store])
    assert "format version 4" in refused(lambda: sh.Image(old))
    b.close()


def test_start_and_recover_locations_that_are_too_close():
    """Data table, rule 24c: bytes 20 to 83 of the header, written by the compiler; the same rule as in src/loader.ml."""
    b, s = new()
    img = file_image("spi_flash")
    assert all(img.entry_lanes(k)[0] >= 0 for k in range(img.main_a))
    # location 3 may not be a start location, location 4 only without a packet lane, location 5 no recover location
    h = bytearray(img.header)
    h[21] &= 0x0F | 0xC0
    h[22] = 0x3D
    s.load(sh.Image(bytes(h) + img.store))
    assert s._image.entry_lanes(3)[0] == -1 and s._image.entry_lanes(4) == (0, 2) and s._image.entry_lanes(5) == (2, -1)
    assert "location 3 as start location" in refused(lambda: s.start(loc=3))
    assert "location 5 as recover location" in refused(lambda: s.start(recover=5))
    assert not s.status() & sh.ST_RUNNING
    s.start(loc=4)
    assert s.status() & sh.ST_RUNNING
    s._image.max_packet_lanes = 2  # so that only the start location stands in the way
    assert "location 4 as start location" in refused(lambda: s.set_packet_region(0, 0x700, 16))
    assert s.read(sh.LANES, 24, 4) == bytes(4)  # nothing was written
    s.stop()
    # two contexts: B's locations are looked up from its first record
    i = object.__new__(sh.Image)
    i.contexts, i.main_a, i.base_b, i.main_b, i.header = 2, 3, 4, 2, bytes(20) + bytes([0xFF, 0x0F, 0xF1]) + bytes(61)
    assert i.entry_lanes(0, "B") == (0, -1) and i.entry_lanes(1, "B") == (2, 2) and i.entry_lanes(0, "A") == (2, 2)
    b.close()


def test_compute_records_refused_field_by_field():
    """F2.13: the same record, the same single changes and the same answers as test/test_compute.ml, "the loader's refusals"."""
    rec = bytes(
        [0, 0, 0x80, 1, 0, 0, 6, 0, 0x10, 0, 2, 0xE0, 0xC1] + [0] * 15 + [0xF1, 0xF7, 0, 0])
    assert len(rec) == 32
    pins = "a watch mask, an invariant or an overflow record"
    cases = [
        ("as compiled", [], None),
        ("reserved bit", [(247, 1, 1)], "reserved bits are set"),
        ("condition 7", [(224, 4, 7)], "an unknown condition"),
        ("condition 9", [(224, 4, 9)], "an unknown condition"),
        ("a watch mask", [(41, 8, 4)], pins),
        ("an invariant", [(23, 2, 0)], pins),
        ("ovf", [(55, 1, 1)], pins),
        ("the true target", [(228, 6, 63 - 3)], "a target outside the spec"),
        ("the false target", [(234, 6, 63 - 40)], "a target outside the spec"),
        ("an operation after the last", [(104, 24, 6)], "operations after the last one"),
        ("no last", [(103, 1, 0)], None),
        ("carry on an add", [(59, 1, 1)], "operation 0: carry on an operation that has none"),
        ("constant bits without a use", [(71, 1, 1)], "operation 0: a constant without a use"),
        ("the clock's byte without the clock", [(70, 1, 1)], "operation 0: a constant without a use"),
        ("the clock's high byte", [(70, 1, 1), (66, 3, 7)], None),
        ("a shift with a constant", [(80, 3, 7)], "operation 1: a constant without a use"),
        ("the wires", [(60, 3, 7)], None),
    ]
    for name, sets, want in cases:
        x = int.from_bytes(rec, "little")
        for at, n, v in sets:
            x = x & ~(((1 << n) - 1) << at) | v << at
        assert sh.compute_fault(x.to_bytes(32, "little"), 3) == want, name
    # and through the loader: record 1 of a one-context image of 3 locations
    img = file_image("uart_tx")
    bad = bytearray(img.store)
    bad[32:64] = (int.from_bytes(rec, "little") | 1 << 247).to_bytes(32, "little")
    hdr = bytearray(img.header)
    hdr[8:12] = sh.crc32(bytes(bad)).to_bytes(4, "little")
    b, s = new()
    assert "compute record 1: reserved bits are set" in refused(lambda: s.load(sh.Image(bytes(hdr) + bytes(bad))))
    b.close()


def one_record(ops, releases=()):
    """uart_tx's image with record 1 made a compute record with these operations, and with these pins released by record 0's edge 0."""
    img = file_image("uart_tx")
    store = bytearray(img.store)
    x = 3 << 49 | 3 << 23 | (63 - 1) << 228 | (63 - 1) << 234 | 6 << 224
    for k, o in enumerate(ops):
        x |= (o | (1 << 23 if k == len(ops) - 1 else 0)) << (56 + 24 * k if k < 3 else 128 + 24 * (k - 3))
    store[32:64] = x.to_bytes(32, "little")
    y = int.from_bytes(store[:32], "little")
    for p in releases:
        y |= 3 << (118 + 2 * p)
    store[:32] = y.to_bytes(32, "little")
    hdr = bytearray(img.header)
    hdr[8:12] = sh.crc32(bytes(store)).to_bytes(4, "little")
    return sh.Image(bytes(hdr) + bytes(store))


def test_more_pins_settings():
    """F3 (docs/ENGINE.md, More pins): the registers, and the refusals of test/test_loader.ml, "the settings the loader refuses"."""
    b, s = new()
    s.set_pins(alt_a=0x21, outputs=[(4, "A", 0), (6, "A", 1)])
    assert s.read_csr(sh.ALT_A, 5) == bytes([0x21, 0, 0x08, 0x09, 0])
    for kw, why in ((dict(outputs=[(4, "A", 0), (4, "A", 1)]), "uo[4] shows two pins"), (dict(outputs=[(3, "A", 0)]), "cannot show"), (dict(outputs=[(4, "A", 4)]), "cannot show"),
                    (dict(alt_a=0x100), "mask"), (dict(wire_own=8), "mask"),
                    (dict(alt_b=1), "alt_b is set and there is one context"), (dict(wire_own=4), "wire_own gives a wire to B"), (dict(outputs=[(5, "B", 1)]), "uo[5] shows a pin of B")):
        assert why in refused(lambda: s.set_pins(**kw)), kw
    assert s.read_csr(sh.ALT_A, 5) == bytes([0x21, 0, 0x08, 0x09, 0])  # a refused setting changes nothing
    s.set_pins()
    # open drain: the spec would not see its own bus
    s.set_open_drain(3)
    assert "pins 0x02 are open drain" in refused(lambda: s.set_pins(alt_a=2))
    assert "uo[6] shows pin 1, which is open drain" in refused(lambda: s.set_pins(outputs=[(6, "A", 1)]))
    # with two contexts it counts who owns the pin
    s.set_contexts(True, own=3)
    s.set_pins(alt_a=2, outputs=[(6, "A", 1), (5, "B", 3)], wire_own=4)
    assert s.read_csr(sh.ALT_A, 5) == bytes([2, 0, 0xF0, 0x09, 4])
    assert "B: pins 0x02" in refused(lambda: s.set_pins(alt_b=2))
    assert "B: uo[6] shows pin 1" in refused(lambda: s.set_pins(outputs=[(6, "B", 1)]))
    s.set_open_drain(0)
    # Manchester by the lane's own clock samples uio on the falling edge too
    s.set_contexts(True, owners=sh.OWN_LANE1)
    s.set_lane(1, div_int=4, dir=1, code=2, data_pin=2)
    s.set_pins(alt_a=4)
    assert "B: lane 1 receives Manchester" in refused(lambda: s.set_pins(alt_b=4))
    s.set_pins(alt_b=2)
    for kw in (dict(dir=0, code=2), dict(dir=1, code=0), dict(dir=1, code=2, clk_pin_en=1)):
        s.set_lane(1, div_int=4, data_pin=2, **kw)
        s.set_pins(alt_b=4)
    b.close()


def test_more_pins_at_start(capsys):
    """start looks at the settings again, and says what an output and the trace do not show; none of it can change while running."""
    b, s = new()
    mov_wires = 7 << 4 | 1 << 13 | 1 << 14
    code = next(c for c in range(8) if sh.compute_fault((3 << 49 | 3 << 23 | 63 << 228 | 63 << 234 | 6 << 224 | (mov_wires | c | 1 << 23) << 56).to_bytes(32, "little"), 1) is None and c not in (2, 7))
    img = one_record([mov_wires | code], releases=(1,))
    assert img.writes_wires() and img.releases() & 2 and not file_image("uart_tx").writes_wires() and not file_image("uart_tx").releases()
    assert not one_record([mov_wires | 2, code | 1 << 13]).writes_wires()  # a compare writes nothing
    assert file_image("i2c_eeprom").releases() & 3
    s.set_pins(outputs=[(6, "A", 1)])
    s.load(img)
    s.start()
    assert "releases pin 1, and uo[6] shows it" in capsys.readouterr().out
    s.write_csr(sh.ALT_A, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF)
    assert s.read_csr(sh.ALT_A, 5) == bytes([0, 0, 0, 0x09, 0])
    s.stop()
    s.set_pins()
    s.start()
    assert capsys.readouterr().out == ""
    s.stop()
    s.set_trace(True)
    s.start()
    assert "the trace records uio only" in capsys.readouterr().out  # the wires
    s.stop()
    s.load(file_image("uart_tx"))
    s.start()
    assert capsys.readouterr().out == ""
    s.stop()
    s.set_pins(alt_a=1)
    s.start()
    assert "the trace records uio only" in capsys.readouterr().out  # the input
    s.stop()
    s.set_open_drain(1)
    assert "open drain" in refused(lambda: s.start())
    assert not s.status() & sh.ST_RUNNING
    b.close()


def test_rx_watermark_above_the_fifo():
    """The FIFOs hold 16 bytes since version 4 (32 before): a level that never comes is refused, 31 is `off`."""
    b, s = new()
    for level in (0, 16, 31):
        s.set_watermarks(rx=level)
        assert s.read_csr(sh.WATERMARK) & 0x1F == level
    for level in (17, 30):
        assert "never fires" in refused(lambda: s.set_watermarks(rx=level))
    b.close()


def test_flash_image_answers_with_the_host_away():
    """spi_flash.img as a board would use it; the controller here is written from the flash command set."""
    content = bytearray((k * 29 ^ k >> 8) & 0xFF for k in range(2048))
    content[:256] = b"\xff" * 256
    content[0x9F:0xA2] = b"\xef\x40\x15"
    b, s = new()
    spex_setup.load(s, "spi_flash", file_image("spi_flash"), table=bytes(content))
    half = 10

    def flash(out, n):
        ev, at, reads = [], 200, []
        ev.append((at, 0b0000))
        for i in range(8 * (len(out) + n)):
            bit = out[i // 8] >> (7 - i % 8) & 1 if i < 8 * len(out) else 0
            ev.append((at, bit << 2))
            ev.append((at + half, bit << 2 | 0b0010))
            if i >= 8 * len(out):
                reads.append(at + half)
            at += 2 * half
        ev += [(at, 0), (at + half, 1)]
        b.cmd("REC")
        b.cmd("EV 1 " + " ".join("%d %d" % e for e in ev))
        b.ticks(at + 100)
        pads = bytes.fromhex(b.cmd("GET"))
        bits = [pads[r] >> 3 & 1 for r in reads]
        return bytes(sum(v << (7 - k) for k, v in enumerate(bits[j:j + 8])) for j in range(0, len(bits), 8))

    assert flash([0x9F], 3) == b"\xef\x40\x15"
    assert flash([0x03, 0, 1, 0x23], 5) == bytes(content[0x123:0x128])
    assert flash([0x0B, 0, 7, 0xFE, 0], 4) == bytes(content[0x7FE:]) + bytes(content[:2])
    assert s.table_status() == {"late": False, "drops": 0} and s.read_log() == []
    assert "needs table" in refused(lambda: spex_setup.apply(s, "spi_flash"))
    assert "no data table" in refused(lambda: spex_setup.apply(s, "uart_tx", table=b"x"))
    spex_setup.load(s, "uart_tx", file_image("uart_tx"))  # nothing of it stays
    assert s.read_csr(sh.TBL_CTL) & 0x80 == 0
    b.close()


def test_two_fast_packet_lanes_are_refused():
    """ENGINE.md F1.10: below 20 clocks per byte on two packet lanes the host's packet access can wait for ever.
    Planted bugs: mutation/mutate.py, "F1.10: two packet lanes"."""
    b, s = new()
    s.load(file_image("uart_tx"))
    outside = dict(dir=1, clk_pin_en=1, clk_pin=0, data_pin=2, frame_bits=0xFFFF)
    s.set_lane(0, **outside)
    s.set_lane(1, **dict(outside, data_pin=3))
    s.set_packet_region(0, 0x800, 16)  # one lane alone may be as fast as it likes
    before = s.read(sh.LANES, 32 + 24, 4)
    assert "give clocks_per_byte" in refused(lambda: s.set_packet_region(1, 0x900, 16, clocks_per_byte=20))  # lane 0's is still missing
    s.set_packet_region(0, 0x800, 16, clocks_per_byte=20)
    assert "lane 1 takes 19 clocks" in refused(lambda: s.set_packet_region(1, 0x900, 16, clocks_per_byte=19))
    assert s.read(sh.LANES, 32 + 24, 4) == before  # nothing was written
    s.set_packet_region(1, 0x900, 16, clocks_per_byte=20)
    s.start()
    s.stop()
    s.set_lane(1, **dict(outside, clk_pin_en=0, samp_lane=1))  # it samples by lane 0's clock
    assert "lane 1 takes 19 clocks" in refused(lambda: s.set_packet_region(1, 0x900, 16, clocks_per_byte=19))
    s.set_packet_region(1, 0x900, 16, clocks_per_byte=20)
    s.start()
    s.stop()
    s.set_lane(0, **dict(outside, clk_pin_en=0, div_int=2))  # an own divider changed afterwards: found at the start
    assert "takes 16 clocks" in refused(s.start)
    assert not s.status() & sh.ST_RUNNING
    s.set_lane(0, **dict(outside, clk_pin_en=0, div_int=4))
    s.start()
    b.close()


def test_spi_controller_refuses_bad_settings():
    b, s = new()
    for bad in (dict(mode=4), dict(div=3), dict(delay=0), dict(delay=9)):
        assert "mode 0 to 3" in refused(lambda: spex_spi.Controller(s, b.image("spi_lane"), **bad))
    bus = spex_spi.Controller(s, b.image("spi_lane"))
    assert "1 to 1887" in refused(lambda: bus.transfer(b""))
    assert "1 to 1887" in refused(lambda: bus.transfer(bytes(1888)))
    b.close()


def test_setup_table_matches_the_test_settings():
    """The expected output in test/test_images.ml is built from the protocol tests' settings (dune
    test holds it to them); the table must say the same, line for line."""
    lines = [line.strip() for line in reference_text().splitlines()]
    printed = dict(line.split(": ", 1) for line in lines if line.split(": ", 1)[0] in spex_setup.SETUP and ": " in line)
    assert len(printed) == 12
    for name, want in printed.items():
        got = spex_setup.describe(name).split(": ", 1)[1]
        assert sorted(got.split()) == sorted(want.split()), name
    for name in ("uart_tx_115200", "uart_rx_115200", "spi_ctrl_m0", "spi_target_m3", "jtag_host", "swd_host"):
        assert spex_setup.describe(name) == name + ": reset values"
    # the on-chip checks each image was compiled for (Images.host, printed by the first test there)
    for name, host in re.findall(r"^    (\w+) +\d+ locations.*host: (.+)$", reference_text(), re.M):
        cfg = spex_setup.SETUP[name]
        for item in [] if host == "-" else host.split(", "):
            word = item.split()
            if word[0] in ("two", "role", "own", "owners", "B"):
                continue  # checked below
            if word[0] == "rx_group":
                assert cfg["rx_group"] == (int(word[1]), int(word[-1])), name
            elif word[0] == "table":
                assert "table" in cfg, name
            elif word[0] == "at":
                # with two contexts the header gives what the distances allow, the setting what the pair needs
                got = file_image(name).max_packet_lanes
                assert got >= int(word[2]) if "two" in cfg else got == int(word[2]), name
            elif word[0] == "match8":
                assert cfg["match8"] == (int(word[2], 16), int(word[4], 16)) and word[6] == "0xff", name
            else:
                assert cfg[word[0]] == (int(word[1]) if len(word) > 1 else True), (name, item)
    # two contexts: what the joint compiler said, against the table
    pairs = re.findall(r"^    (\w+) .*two contexts, role of B (\d), own 0x(\w+), owners 0x(\w+), B from (\d+)", reference_text(), re.M)
    assert len(pairs) == 4 == sum("two" in c for c in spex_setup.SETUP.values())
    for name, role, own, owners, first in pairs:
        two = spex_setup.SETUP[name]["two"]
        assert (two.get("role_b", 0), two.get("own", 0), two.get("owners", 0)) == (int(role), int(own, 16), int(owners, 16)), name
        assert file_image(name).main_a == int(first), name
    crc = re.search(r"usb crc init DATA0 (\d+), DATA1 (\d+); sync (\d+)", reference_text())
    assert [int(x) for x in crc.groups()] == [spex_setup.USB_CRC16_INIT[0xC3], spex_setup.USB_CRC16_INIT[0x4B], spex_setup.USB_SYNC]
    bits, fifo = re.search(r"CAN id 123 data deadbeef: (\d+) bits, FIFO ([0-9a-f ]+)", reference_text()).groups()
    assert len(spex_setup.can_bits(0x123, b"\xde\xad\xbe\xef")) == int(bits)
    assert spex_setup.can_tx_bytes(0x123, b"\xde\xad\xbe\xef") == bytes.fromhex(fifo)


def test_every_image_file_loads_sets_up_and_runs():
    assert image_files() == sorted(spex_setup.SETUP)
    b, s = new()
    for name in image_files():  # one chip, one image after another, as a user would
        spex_setup.load(s, name, file_image(name), table=bytes(16) if "table" in spex_setup.SETUP[name] else None)
        assert s.image_valid(), name
        assert bool(s.read_csr(sh.TBL_CTL) & 0x80) == ("table" in spex_setup.SETUP[name]), name
        if name == "timeout":  # nothing drives pin 3: it must time out
            b.ticks(100)
            assert s.status() & sh.ST_HALTED and [e["kind"] for e in s.read_log()] == ["TIMEOUT"]
        else:
            assert s.status() & sh.ST_RUNNING and not s.status() & sh.ST_HALTED, name
        assert s.tripwires() == [] and not s.flags()["host_err"], name
        s.stop()
    b.close()


def test_uart_115200_from_the_image_file():
    b, s = new()
    spex_setup.load(s, "uart_tx_115200", file_image("uart_tx_115200"))
    b.cmd("REC")
    s.push_tx(b"Hi")
    b.ticks(2 * 10 * 347 + 1000)
    levels = "1" + "".join(str(v & 1) for v in bytes.fromhex(b.cmd("GET")))
    assert bytes(uart_bytes(levels, n=347)) == b"Hi"
    b.close()


# ---- the examples (examples/<name>/example.py): what each device model saw and what the chip received,
# against values taken from the protocol, not from the example's own verdict ----
class Spy(ExampleIO):
    def __init__(self, b):
        ExampleIO.__init__(self, b)
        self.seen = []


def _spy(name):
    def method(self, *args):
        r = getattr(ExampleIO, name)(self, *args)
        self.seen.append(r)
        return r
    return method


for _n in ("uart_seen", "spi_seen", "i2c_seen", "can_seen", "usb_seen", "debug_seen", "eth_seen"):
    setattr(Spy, _n, _spy(_n))


def run_example(name):
    b, s = new()
    rx, read_rx = [], s.read_rx

    def record_rx(*a):
        rx.append(read_rx(*a))
        return rx[-1]

    s.read_rx = record_rx
    io = Spy(b)
    ok, detail = spex_run.load(name).run(s, io)
    b.close()
    return ok, detail, io.seen, rx


def test_example_uart():
    ok, detail, seen, rx = run_example("uart")
    assert ok, detail
    assert seen == [b"hello"] and rx == [b"ok"]


def test_example_spi():
    ok, detail, seen, rx = run_example("spi")
    assert ok, detail
    assert seen == [[b"\x9f\x00\xa5\xff"]] and rx == [b"\x9f\x00\xa5\xff"]


def test_example_i2c():
    ok, detail, seen, rx = run_example("i2c")
    assert ok, detail  # address 0x50: 0xA0 to write, 0xA1 to read; + is ACK, - is NACK
    assert seen == [["START", "A:a0+", "00+", "12+", "34+", "STOP"], ["START", "A:a1+", "c3+", "5a-", "STOP"]]
    assert rx == [b"\xc3\x5a"]


def test_example_can():
    ok, detail, seen, rx = run_example("can")
    assert ok, detail
    assert seen[0] == ["received 123 deadbe"] and seen[1] == ["acked true", "sent 456 010203"]
    # SOF 0, id 0x456, RTR IDE r0 0, DLC 3, data 01 02 03: 43 bits
    bits = "0" + format(0x456, "011b") + "000" + "0011" + "000000010000001000000011"
    assert len(rx) == 1 and len(rx[0]) == 6 and rx[0][:5] == bytes(int(bits[k:k + 8], 2) for k in range(0, 40, 8))
    assert rx[0][5] & 7 == int(bits[40:], 2)  # the last 3 bits, right-aligned; the bits above are not data


def test_example_usb_ls():
    ok, detail, seen, rx = run_example("usb_ls")
    assert ok, detail
    assert seen == [(0xC3, b"\x12\x34\x56\x78", True)]
    data = b"\xa5\x00\xff\x7e"
    assert rx == [b"\x4b" + data + spex_sim.usb_crc16(data).to_bytes(2, "little")]


def test_example_jtag():
    ok, detail, seen, rx = run_example("jtag")
    assert ok, detail  # IR capture 0101 then 4 of the bits shifted in (0); IDCODE LSB first
    assert seen == [["IR 2", "DR updates 1"]] and rx == [bytes([0x05, 0x79, 0x56, 0x34, 0x12])]


def test_example_swd():
    ok, detail, seen, rx = run_example("swd")
    assert ok, detail
    assert "read DP 0x0 = 2ba01477" in seen[0] and rx[0][:4] == bytes.fromhex("7714a02b")


def test_example_ethernet():
    ok, detail, seen, rx = run_example("ethernet")
    assert ok, detail
    frame = seen[0]
    assert len(frame) == 60 and frame[:6] == b"\xff" * 6 and frame[12:14] == b"\x08\x06" and frame[38:42] == bytes([192, 168, 1, 11])


def test_spex_run_lists_and_runs():
    def run(*args):
        return subprocess.run([sys.executable, "-B", os.path.join(HERE, "spex_run.py")] + list(args), capture_output=True, text=True)

    names = [line.split()[0] for line in run("list").stdout.splitlines()]
    assert names == ["can", "ethernet", "i2c", "jtag", "spi", "swd", "uart", "usb_ls"]
    assert "115,200" in run("info", "uart").stdout
    r = run("run", "uart", "--sim")
    assert r.returncode == 0 and r.stdout.startswith("PASS"), r.stdout


# ---- docs/SPEC_GUIDE.md: its samples are the tested ones ----
def guide_blocks(lang):
    with open(os.path.join(SPEX_DIR, "..", "..", "docs", "SPEC_GUIDE.md")) as f:
        return re.findall(r"^```%s\n(.*?)^```$" % lang, f.read(), re.M | re.S)


def lines(text):
    return "\n" + "".join(line.strip() + "\n" for line in text.splitlines() if line.strip())


def test_spec_guide_samples_are_the_tested_ones():
    with open(os.path.join(SPEX_DIR, "test", "test_spec_guide.ml")) as f:
        tested = lines(f.read())
    blocks = guide_blocks("ocaml")
    assert len(blocks) == 10
    for block in blocks:
        assert lines(block) in tested, block[:80]


def test_spec_guide_host_sample_runs():
    (command,), (code, _) = guide_blocks("bash"), guide_blocks("python")
    words = command.split()
    assert words[:4] == ["dune", "exec", "bin/image.exe", "--"]
    with tempfile.TemporaryDirectory() as d:
        image = os.path.join(d, words[-1])
        exe = os.path.join(SPEX_DIR, "_build", "default", "bin", "image.exe")
        subprocess.run([exe, words[4], image], check=True, capture_output=True)
        b, s = new()
        exec(code.replace('"my.img"', repr(image)), {"s": s, "sh": sh})
        assert s.status() & sh.ST_RUNNING
        b.close()


def test_spec_guide_pair_sample_runs(capsys):
    _, code = guide_blocks("python")
    b, s = new()
    s.set_open_drain(3)
    b.cmd("DEV i2c_write 0x50")
    exec(code.replace('"i2c_ctrl_check.img"', repr(os.path.join(IMAGES, "i2c_ctrl_check.img"))), {"s": s, "sh": sh})
    assert s.status() & sh.ST_RUNNING and s.status_b()["running"]
    out = capsys.readouterr().out.splitlines()
    assert out[0] == "[]" and out[1] == "0 coverage updates lost" and out[2].startswith("B: location 0 edge 0: count ") and out[3].startswith("B: location 1 edge 0: count ")
    b.close()


# ---- the board files, against stand-ins for MicroPython's `machine` and the demo board's `ttboard`.
# Pin numbers: tt-micropython-firmware gpio_map_dbv3.py; registers: pico-sdk hardware/regs/sio.h (read 2026-12-22).
def with_fake_board(monkeypatch, sys_hz=80_000_000):
    calls = []

    class Pin:
        IN, OUT = "in", "out"

        def __init__(self, n, mode=None, pull=None, value=None):
            self.n = n
            calls.append(("pin", n, mode))

        def value(self, v):
            pass

    def soft_spi(**k):
        calls.append(("spi", k["sck"].n, k["mosi"].n, k["miso"].n, k["polarity"], k["phase"], k["baudrate"]))

    machine = types.SimpleNamespace(Pin=Pin, SPI=None, SoftSPI=soft_spi, freq=lambda: sys_hz, mem32={})
    names = dict({"UI_IN%d" % k: 17 + k for k in range(8)}, **{"UIO%d" % k: 25 + k for k in range(8)}, UO_OUT0=33)
    project = types.SimpleNamespace(enable=lambda: calls.append("enable"))
    tt = types.SimpleNamespace(shuttle=types.SimpleNamespace(tt_um_srujan0006_newarch=project), auto_clocking_freq=40_000_000,
                               reset_project=lambda on: calls.append("reset" if on else "run"),
                               clock_project_PWM=lambda hz: calls.append(("clock", hz)))
    for name, module in (("machine", machine), ("ttboard", types.ModuleType("ttboard")), ("ttboard.pins", types.ModuleType("p")),
                         ("ttboard.demoboard", types.SimpleNamespace(DemoBoard=types.SimpleNamespace(get=lambda: tt))),
                         ("ttboard.pins.gpio_map", types.SimpleNamespace(GPIOMap=types.SimpleNamespace(**names)))):
        monkeypatch.setitem(sys.modules, name, module)
    for name in ("board", "board_tt"):
        monkeypatch.delitem(sys.modules, name, raising=False)
    import board_tt
    return board_tt, machine, calls


def test_no_expect_test_accepts_an_exception():
    """A guard in an expect test (H.reached, H.drain_vlog) raises; promoting that output would switch the guard off (BUGS.md 37)."""
    import glob
    files = glob.glob(os.path.join(SPEX_DIR, "test", "*.ml"))
    assert len(files) > 50
    assert [os.path.basename(f) for f in files if "expect.uncaught_exn" in open(f).read()] == []


def test_demo_board_setup(monkeypatch):
    board_tt, machine, calls = with_fake_board(monkeypatch)
    board_tt.chip()
    steps = [c for c in calls if isinstance(c, str) or c[0] == "clock"]
    assert steps == ["enable", "reset", ("clock", 40_000_000), "run"]
    (spi,) = [c for c in calls if c[0] == "spi"]
    assert spi[1:6] == (18, 19, 33, 0, 0) and spi[6] <= 40_000_000 // 8
    assert ("pin", 17, "out") in calls
    assert not [c for c in calls if c[0] == "pin" and c[1] in range(25, 33) and c[2] != "in"]  # the chip's pins stay inputs
    assert (board_tt.PIN1, board_tt.PIN3, board_tt.UART[2]) == (26, 28, 25)


def test_demo_board_refuses_an_uneven_clock(monkeypatch):
    board_tt, _, _ = with_fake_board(monkeypatch, sys_hz=120_000_000)
    assert "120000000" in refused(board_tt.chip)


def test_two_pins_fall_through_the_right_register(monkeypatch):
    board_tt, machine, _ = with_fake_board(monkeypatch)
    pico = sys.modules["board"]
    for name, board, address, bits in (("Tiny Tapeout board with RP2350", board_tt, 0xD0000020, 1 << 26 | 1 << 28),
                                       ("Raspberry Pi Pico with RP2040", pico, 0xD0000018, 1 << 7 | 1 << 6),
                                       ("Raspberry Pi Pico2 with RP2350", pico, 0xD0000020, 1 << 7 | 1 << 6)):
        machine.mem32.clear()
        monkeypatch.setattr(os, "uname", lambda: types.SimpleNamespace(machine=name))
        bringup.PicoIO(board).fall_together(1 << 1 | 1 << 3)
        assert machine.mem32 == {address: bits}, name


def test_check_role_warning_from_the_image(capsys):
    """A spec that drives pins and does not read them back is no checker: start() in Check says so, for each context (rule 9a)."""
    def said(name, dual, **k):
        b, s = new()
        img = b.image(name)
        if dual:
            s.set_contexts(True, role_b=k.pop("role_b"))
        s.load(img)
        s.start(**k)
        s.stop()
        b.close()
        return [x[9:17] for x in capsys.readouterr().out.splitlines() if x.startswith("warning: ") and "Check role" in x]
    assert said("i2c_write_100k", False, role=sh.DRIVE) == []
    assert said("i2c_write_100k", False, role=sh.CHECK) == ["in the C"]
    assert said("uart_rx_115200", False, role=sh.CHECK) == []
    assert said("i2c_ctrl_check", True, role_b=sh.CHECK) == []
    assert said("i2c_ctrl_check", True, role_b=sh.CHECK, role=sh.CHECK) == ["A: in th"]


# ---- planted bugs: each is a source edit of spex_host.py that some test must catch ----
# ---- the margin finder (plan v3, T3.0 and T3.4): a device with a planted breaking point the tool does not know ----
MARGIN_SEED = 20261226
MARGIN_SWEEPS = {"uart": dict(first=341, last=332), "i2c": dict(first=33, last=24), "onewire": dict(first=19199 - 400, last=19199 - 4000)}


def margin(bus, model, reps=2, **more):
    """One sweep. The planted times come from the seed; returns (result, report, x and y in ns)."""
    rng = random.Random("%d %s %s" % (MARGIN_SEED, bus, model))
    b, s = new()
    p = sm.PROBES[bus]
    f = p.finder(s, image=file_image(p.image), delay_us=lambda us: b.ticks(40 * us), reps=reps, rest_us=20, **dict(MARGIN_SWEEPS[bus], **more))
    steps = f.values[0] - f.values[1]
    x = f.values[min(rng.randrange(3, 7), len(f.values) - 1)] + f.offset - rng.randrange(0, abs(steps))  # clocks; between two swept values, or on one
    y = {"random": 2 * steps, "band": x + steps * rng.randrange(1, 3)}.get(model, 0)
    b.cmd("DEV margin %s %s %d %d %d" % (bus, model, x, y, rng.randrange(1 << 20)))
    r = f.run()
    assert s.own_err() is None and not s.flags()["host_err"]
    b.close()
    return r, sm.report(r), 25 * x, 25 * y


def each_bus(check):
    with concurrent.futures.ThreadPoolExecutor(3) as pool:  # each sweep has its own simulation
        list(pool.map(check, os.environ.get("MARGIN_BUSES", " ".join(sm.PROBES)).split()))


def test_margin_device_breaks_at_exactly_x():
    def check(bus):
        r, text, x, _ = margin(bus, "exact")
        f = r.f
        good, bad = f.ns(r.last_good()), f.ns(r.first_bad())
        assert r.verdict() == "edge" and good >= x > bad and good - bad == f.step * 25, (bus, x, text)
        assert "Always works up to:   %d ns" % good in text and "Starts to fail at:    %d ns" % bad in text
        sweep = MARGIN_SWEEPS[bus]
        assert (len(r.rows), r.rows[0][0], r.rows[-1][0]) == (10, sweep["first"], sweep["last"])  # all of it, also after the first failure
        if f.limit_ns:
            assert "Margin:               %d ns" % (f.limit_ns - good) in text
        else:
            assert "none given" in text and "Margin" not in text
    each_bus(check)


def test_margin_device_breaks_at_a_random_point():
    def check(bus):
        r, text, x, y = margin(bus, "random", reps=4)
        assert r.verdict() == "range" and "Fails only sometimes: from" in text, (bus, x, y, text)
        assert x + y > r.f.ns(r.first_bad()) >= r.f.ns(r.last_mixed()) >= x - y, (bus, x, y, text)
        assert any(good and bad for _, good, bad in r.rows)
    each_bus(check)


def test_margin_device_never_breaks():
    def check(bus):
        r, text, _, _ = margin(bus, "never")
        assert r.verdict() == "no failure found" and "No failure found between" in text and "not a limit" in text, (bus, text)
        assert "Always works" not in text and "Margin" not in text
    each_bus(check)


def test_margin_device_always_fails():
    def check(bus):
        r, text, _, _ = margin(bus, "always")
        assert r.verdict() == "fails at nominal" and r.rows == [] and "Margin" not in text and "fails at nominal" in text, (bus, text)
    each_bus(check)


def test_margin_device_gets_stuck():
    def check(bus):
        r, text, x, _ = margin(bus, "stuck")
        cause = next(v for v in r.f.values if r.f.ns(v) < x)
        assert r.verdict() == "STUCK" and r.stuck == cause == r.rows[-1][0], (bus, x, text)
        assert "STUCK: after %d ns" % r.f.ns(cause) in text and "Margin" not in text
    each_bus(check)


def test_margin_device_works_fails_and_works_again():
    def check(bus):
        r, text, x, y = margin(bus, "band")
        assert r.verdict() == "not a single edge" and "Not a single edge" in text, (bus, x, y, text)
        assert "Starts to fail" not in text and "Margin" not in text
        assert [v for v, good, _ in r.rows if not good] == [v for v in r.f.values if x <= r.f.ns(v) <= y]
    each_bus(check)


def test_margin_a_longer_time_is_the_devices_failure_not_the_specs():
    """Swept upwards: the location's own time limit must move along, or the spec times out by itself and the device is blamed."""
    r, text, _, _ = margin("uart", "never", reps=1, first=350, last=360, step=5)
    assert r.rows == [(350, 1, 0), (355, 1, 0), (360, 1, 0)], text
    f = r.f
    loc = f.locs[2].with_windows([0, 1], 360)
    assert loc.window(0) == loc.window(1) == (360, 360) and sm._bits(loc.rec, sm.INV_HI, 16) == 360
    assert f.locs[2].with_windows([0], 300).window(1) == (346, 346)  # and no other edge


def test_margin_refusals():
    b, s = new()
    f = lambda name, **more: sm.PROBES[name].finder(s, image=file_image(sm.PROBES[name].image), **more)
    assert "the chip can do 4" in (refused(lambda: f("i2c", last=3)) or "")  # the chip itself misses a window under 4 cycles
    assert "one and the same" in (refused(lambda: f("i2c", edges=[(3, 0), (2, 0)])) or "")  # two different times
    assert "one and the same" in (refused(lambda: f("i2c", edges=[(4, 0)])) or "")  # a window, not one time
    assert "no edge 1" in (refused(lambda: f("i2c", edges=[(3, 1)])) or "")  # no such edge
    assert "0x01" in (refused(lambda: f("onewire", open_drain=0)) or "")  # drives and releases a push-pull pin
    f("onewire", open_drain=0, allow_shared=True)
    quad = file_image("qspi_read")
    fixed = next((l, e) for l in range(quad.main_a) for e in range(4) for w in [sm.Location(quad.location(l))]
                 if w.valid(e) and w.window(e)[0] == w.window(e)[1])
    assert "push-pull" in (refused(lambda: sm.Finder(s, quad, [fixed], 0, 1, 1, 20, 10)) or "")  # IO0-3 turn around
    two = file_image("i2c_ctrl_check")
    assert "one context" in (refused(lambda: sm.Finder(s, two, [(1, 0)], 0, 1, 1, 20, 10)) or "")
    b.close()


MUTANTS = [
    ("rule 24c: the start location is not looked at", "                if n > most:", "                if what == 'recover' and n > most:", "spex_host.py"),
    ("rule 24c: the recover location is not looked at", "                if n > most:", "                if what == 'start' and n > most:", "spex_host.py"),
    ("rule 24c: a lane switched on during a run is not looked at", "            self._check_entry(n)  # the locations of the last start", "            pass", "spex_host.py"),
    ("rule 24c: B's locations are looked up as A's", "n = self.part(ctx)[0] + loc", "n = loc", "spex_host.py"),
    ("F1.10: two packet lanes, the limit one clock lower", "MIN_BYTE_CLOCKS = 20", "MIN_BYTE_CLOCKS = 19", "spex_host.py"),
    ("F1.10: a lane on an outside clock is not asked for its speed", "            if clocks is None:\n                raise", "            if clocks is None:\n                continue\n                raise", "spex_host.py"),
    ("F1.10: a clock changed after the region is not looked at", "self._check_packet_lanes(len(self._regions), at_start=True)", "pass", "spex_host.py"),
    ("F1.10: a lane that samples by the other one's clock is not looked at", 'self._lane_clock.get(1 - lane, "not set yet") if own == "other"', '(1 << 30) if own == "other"', "spex_host.py"),
    ("margin: the edge's window is not written", "self.at(e, LO), 15, value >> k)", "self.at(e, LO), 15, old >> k)", "spex_margin.py"),
    ("margin: only the first of the swept edges", "for k, e in self.edges if k == l], value)", "for k, e in self.edges[:1] if k == l] or [0], value)", "spex_margin.py"),
    ("margin: the location's limit stays", "if _bits(rec, INV_CLK, 2) != 3 and value > old:", "if False:", "spex_margin.py"),
    ("margin: the last value is skipped", "range(first, last - 1, -abs(step))", "range(first, last, -abs(step))", "spex_margin.py"),
    ("margin: no control trial", "                if not self.trial():\n                    r.stuck = value\n                    return r", "                pass", "spex_margin.py"),
    ("margin: the control trial runs at the swept value", "                self.set_value(self.nominal)\n", "", "spex_margin.py"),
    ("margin: a trial that ends in fail counts as passed", "if halted or at == self.failed:\n                break", "if halted or at == self.failed:\n                good = True\n                break", "spex_margin.py"),
    ("margin: the nominal value is not tried first", "all([self.trial() for _ in range(self.reps)])", "True", "spex_margin.py"),
    ("margin: pass, fail, pass is called an edge", 'if "fail" in kinds and "pass" in kinds[kinds.index("fail"):]:', "if False:", "spex_margin.py"),
    ("margin: a range is called an edge", 'return "range" if "both" in kinds else "edge"', 'return "edge"', "spex_margin.py"),
    ("margin: no failure gives a limit", "No failure found between %d and %d ns. This is not a limit of the device.", "Starts to fail between %d and %d ns.", "spex_margin.py"),
    ("margin: the offset is left out", "return (value + self.offset) * self.unit_ns", "return value * self.unit_ns", "spex_margin.py"),
    ("margin: shared push-pull pins are not refused", "if self.shared and not allow_shared:", "if False:", "spex_margin.py"),
    ("margin: a value the chip cannot do is accepted", "if min(self.values) < least or", "if min(self.values) < 0 or", "spex_margin.py"),
    ("margin: two contexts accepted", "if image.contexts != 1:", "if False:", "spex_margin.py"),
    ("V4: align bit not written", " | align << 7]))", "]))"),
    ("V4: align accepted on a sending lane", "if align and (not dir or stuff", "if align and (stuff"),
    ("V4: align accepted with another CRC", "if align and crc_resid and (poly,", "if False and (poly,"),
    ("V4: regions not taken in turn", "        self.next ^= 1\n", "", "spex_eth.py"),
    ("V4: a frame of any length accepted", "if MIN_FRAME + 4 <= n <= MAX_FRAME + 4 else None", "if True else None", "spex_eth.py"),
    ("V4: the region not given back", "        self.s.push_tx(b\"\\x00\")\n        self.waiting -= 1", "        self.waiting -= 1", "spex_eth.py"),
    ("V4: the bad-frame count not taken as a difference", "        self.bad_seen = now\n", "", "spex_eth.py"),
    ("V4: the regions overlap", "1: (2560, 1536)}", "1: (2048, 1536)}", "spex_eth.py"),
    ("V4: the setup table leaves out the counter direction", "dict(cnt_updown=True, rx_wm=31, lanes={0: eth", "dict(rx_wm=31, lanes={0: eth", "spex_setup.py"),
    ("V3: match_b and the mask at each other's address", "0x2E, 0x2F, 0x3D, 0x3F", "0x2E, 0x2F, 0x3F, 0x3D"),
    ("V3: match8 off leaves the mask", "self.write_csr(MATCH_MASK, mask if on else 0xFF)", "self.write_csr(MATCH_MASK, 0x0F if not on else mask)"),
    ("V3: match8 clears the other options", "(self.read_csr(CONFIG2) & 0x7F) | (0x80", "0 | (0x80"),
    ("V3: mask 0 accepted", "0 < mask <= 0xFF", "0 <= mask <= 0xFF"),
    ("V3: setup leaves match8", "    s.set_match(False)\n", "", "spex_setup.py"),
    ("V2: cpol and cpha swapped in byte 28", "cpol << 1 | cpha << 2", "cpha << 1 | cpol << 2"),
    ("V2: the fourth pin source bit not written", "        self.write_csr(PIN_SRC_HI, hi)\n", ""),
    ("V2: sample delay one cycle long", "samp_dly=delay - 1", "samp_dly=delay", "spex_spi.py"),
    ("V2: the sending region no longer than the frame allowed", "MAX = ROOM - 1", "MAX = ROOM", "spex_spi.py"),
    ("V2: setup leaves the fourth pin source bit", 'cfg.get("pin_src_hi", 0))', "0)", "spex_setup.py"),
    ("V1: trace entry's delta read one byte early", "(_of_le(raw[k + 1:k + 4]), raw[k])", "(_of_le(raw[k:k + 3]), raw[k])"),
    ("V1: a wrapped trace not put in order", "return e[ptr:] + e[:ptr] if st & 0x80 else e", "return e"),
    ("V1: trace turned on with coverage left on", "            self.configure(cover=False)\n", ""),
    ("V1: a marker taken for a change", "        if (pins ^ last) & mask:\n", "        if True:\n", "capture.py"),
    ("V1: a marker's time not added", "        at += delta\n        if (pins ^ last) & mask:\n            out.append((at, pins))",
     "        if (pins ^ last) & mask:\n            at += delta\n            out.append((at, pins))", "capture.py"),
    ("CONFIG2 address off by one", "CONFIG2 = 0x2D", "CONFIG2 = 0x2E"),
    ("rx group code from width - 1", "self.write_csr(RX_GROUP, codes[width] << 3 | base)",
     "self.write_csr(RX_GROUP, (width - 1) << 3 | base)"),
    ("crc src in bit 3", "self.write_csr(CRC_CFG, (src & 1) << 2 | (mode & 3))",
     "self.write_csr(CRC_CFG, (src & 1) << 3 | (mode & 3))"),
    ("configure drops other fields", "        c = self.read_csr(CONFIG)\n", "        c = 0\n"),
    ("load skips verify", "        self.ctrl(CTRL_VERIFY)\n", ""),
    ("log kind field shifted", '"kind": KINDS[(w >> 8) & 3]', '"kind": KINDS[(w >> 9) & 3]'),
    ("coverage count field shifted", '{"count": w >> 24', '{"count": w >> 23'),
    ("rx map entry's base and width swapped", "self.write_csr(RX_MAP + rx_pin, codes[width] << 3 | base)", "self.write_csr(RX_MAP + rx_pin, base << 3 | codes[width])"),
    ("options clear keep_chg", "                c = (c & ~bit) | (bit if v else 0)", "                c = (c & ~(bit | 1)) | (bit if v else 0)"),
    ("digest read big-endian", "return _of_le(self.read_csr(DIGEST, 4))", "return _of_le(self.read_csr(DIGEST, 4)[::-1])"),
    ("table: not read back", "            if self.packet_read(base, len(data)) != data:", "            if False:"),
    ("table: read only bit lost", "(0x40 if read_only else 0)", "0"),
    ("table: inside the spec region accepted", "base < end or ", ""),
    ("table: region overlap not checked", "if base < start + length and start < base + size:", "if False:"),
    ("table: settings not checked", "if self.read_csr(TBL_BASE, 2) != bytes([base >> 4, ctl]):", "if False:"),
    ("table: packet lanes not checked at start", "        self._check_packet_lanes(len(self._regions), at_start=True)\n", ""),
    ("table: packet lanes not checked when one is switched on", "            self._check_packet_lanes(len(regions))\n", ""),
    ("two: cov_wait not turned on with dual", "            cov_wait = dual\n", "            cov_wait = False\n"),
    ("two: a mismatch with dual is loaded", "        self.check_mode(img)\n        self.ctrl(CTRL_STOP)", "        self.ctrl(CTRL_STOP)"),
    ("two: no mark accepted", "        if h[13] not in (1, 2):", "        if h[13] > 2:"),
    ("two: B's start location not written", "                self.write_csr(START_LOC_B, loc_b or 0, recover_b or 0)\n", ""),
    ("format 5: records that overlap accepted", "        if two and img.region_end(\"A\") != h[16]:", "        if False:"),
    ("format 5: a wrong end accepted", "        if last != h[12]:", "        if False:"),
    ("format 5: base_b and main_b not written", "[img.main_a, img.base_b, img.main_b] if img.contexts == 2 else [img.main_a]", "[img.main_a]"),
    ("format 5: coverage of edges 2 and 3 read at the main record", "(main if edge >= 2 else 0)", "0"),
    ("format 5: the log's context bit left in the time", "ts=w >> 16 & 0x7FFFFFFF", "ts=w >> 16"),
    ("two: a report without the line on lost updates", "        return [first] + [", "        return ["),
    ("two: lost read from another drop counter", '"lost": self.drops()[4]}', '"lost": self.drops()[3]}'),
    ("two: the own error's context swapped", '("B" if v & 0x40 else "A"', '("A" if v & 0x40 else "B"'),
    ("two: setup leaves two contexts on", "    s.set_contexts(two is not None, **(two or {}))\n", "    if two is not None:\n        s.set_contexts(True, **two)\n", "spex_setup.py"),
    ("check: the warning ignores the role", "if role == CHECK and rule & bit]", "if rule & bit]"),
    ("check: no warning for a driving spec in Check", "if role == CHECK and rule & bit]", "if False]"),
    ("check: A's and B's warning bits swapped", '"", 0x20, self.read_csr(CONFIG) & 3)] + ([("B: ", 0x40,', '"", 0x40, self.read_csr(CONFIG) & 3)] + ([("B: ", 0x20,'),
    ("an RX watermark above the FIFO accepted", "if rx is not None and 16 < rx < 31:", "if rx is not None and 20 < rx < 31:"),
    ("F2.13: reserved bits accepted", "    if x >> 240:\n", "    if False:\n"),
    ("F2.13: condition 7 accepted", "if (x >> 224) & 15 > 6:", "if (x >> 224) & 15 > 7:"),
    ("F2.13: the false way's target not checked", " or 63 - ((x >> 234) & 63) >= main:", ":"),
    ("F2.13: operations after the last one accepted", "    if any(ops[last + 1:]):", "    if False:"),
    ("F2.13: only operation 0 checked", "enumerate(ops[:last + 1]):", "enumerate(ops[:1]):"),
    ("F2.13: the image's compute records are not looked at", "if (rec[6] >> 1) & 3 == 3 else None", "if False else None"),
    ("F3: a setting for B with one context accepted", "        if not dual:\n            if v[1]:", "        if False:\n            if v[1]:"),
    ("F3: an open-drain pin may read another input", "            m = drain & mine[c] & alt[c]\n", "            m = 0\n"),
    ("F3: open drain looked at whoever owns the pin", "            if (drain & mine[c]) >> p & 1:", "            if drain >> p & 1:"),
    ("F3: the lane is judged by A's alt", "c = \"B\" if dual and owners >> (2 + lane) & 1 else \"A\"", "c = \"A\""),
    ("F3: Manchester with a clock pin refused too", "if b[3] & 1 and not b[3] & 2 and", "if b[3] & 1 and"),
    ("F3: two pins on one output accepted", "            if sel >> 4 * (uo - 4) & 8:", "            if False:"),
    ("F3: B's code without its bit", "(8 | (4 if ctx == \"B\" else 0) | pin)", "(8 | pin)"),
    ("F3: start does not look at the pins again", "        self._check_pins(self.read_csr(ALT_A, 5))\n", ""),
    ("F3: a compare counts as a write of the wires", "any(o & 7 != 2 and (o >> 4) & 7 == 7", "any((o >> 4) & 7 == 7"),
    ("F3: releases on edges not seen", "else [118, 218])", "else [])"),
    ("F3: no warning for the trace beside other inputs", "for c in cs if trace and (v[\"AB\".index(c)] or", "for c in cs if trace and (0 or"),
    ("table: unknown byte 14 accepted", "if h[14] & ~0x73 or (h[14] & 0x40 and h[13] != 2):", "if False:"),
    ("setup: the table stays on for the next image", "    s.table_off()\n", "", "spex_setup.py"),
    ("image CRC not checked", "        if crc32(img.store) != _of_le(h[8:12]):", "        if False:"),
    # a fourth field names the file to edit (default spex_host.py)
    ("board: RP2040 register on the RP2350", "return 0xD0000020", "return 0xD0000018", "examples/bringup.py"),
    ("board: MISO on the wrong pin", "miso=Pin(GPIOMap.UO_OUT0)", "miso=Pin(GPIOMap.UI_IN3)", "examples/board_tt.py"),
    ("board: uneven clock accepted", "machine.freq() % (2 * CLK_HZ)", "machine.freq() % CLK_HZ", "examples/board_tt.py"),
    ("setup: bridge length clip differs", "len_pos=18, len_max=8", "len_pos=18, len_max=7", "spex_setup.py"),
    ("setup: I2C read recovers elsewhere", '"i2c_read_100k": dict(_I2C, recover=21)', '"i2c_read_100k": dict(_I2C, recover=12)', "spex_setup.py"),
    ("setup: monitor without its CRC", "crc_mode=sh.CRC16_MODBUS", "crc_mode=sh.CRC_OFF", "spex_setup.py"),
    ("setup: CAN bytes packed LSB first", "b << (7 - k)", "b << k", "spex_setup.py"),
    ("setup: UART image left out", '    "uart_rx_115200": {},\n', "", "spex_setup.py"),
    ('example uart: wrong baud rate', 'BAUD = 115200', 'BAUD = 57600', "../examples/uart/example.py"),
    ('example spi: SCK wired to MISO', 'io.loopback(2, 3)', 'io.loopback(1, 3)', "../examples/spi/example.py"),
    ('example i2c: wrong address', 's.push_tx(bytes([ADDR << 1]) + WRITE)', 's.push_tx(bytes([(ADDR + 1) << 1]) + WRITE)', "../examples/i2c/example.py"),
    ("example can: receiver started before its frame length is set",
     'io.image("can_rx_500k"), run=False)', 'io.image("can_rx_500k"))', "../examples/can/example.py"),
    ("guide: a sample differs from the tested code", "window 10 50) nop", "window 10 60) nop", "../../../docs/SPEC_GUIDE.md"),
    ('example can: frame length one byte short', '"can_rx_500k", len(RX_DATA))', '"can_rx_500k", len(RX_DATA) - 1)', "../examples/can/example.py"),
    ('example usb_ls: last data byte not pushed', 's.push_tx(packet)', 's.push_tx(packet[:-1])', "../examples/usb_ls/example.py"),
    ('example jtag: BYPASS instead of IDCODE', 'IDCODE_IR = 0x20', 'IDCODE_IR = 0xF0', "../examples/jtag/example.py"),
    ('example swd: reads CTRL/STAT instead', 'READ_DPIDR = [0x01, 0xA5]', 'READ_DPIDR = [0x01, 0x8D]', "../examples/swd/example.py"),
    ('example ethernet: asks for the wrong address', 'MY_IP + bytes(6) + PEER_IP', 'MY_IP + bytes(6) + MY_IP', "../examples/ethernet/example.py"),
]


def run_mutants():
    """KILLED: the test that mutation/expected.json names passes on the library as it is and fails, by name, with the planted bug."""
    ok = True
    with open(os.path.join(SPEX_DIR, "mutation", "expected.json")) as f:
        expected = json.load(f)
    good = {}

    def one(test):
        r = subprocess.run([sys.executable, "-B", "-m", "pytest", "-q", __file__ + "::" + test], capture_output=True, text=True)
        if r.returncode == 0:
            return "passes"
        return "fails" if r.returncode == 1 and re.search(r"^FAILED \S+::%s\b(?!.*(SyntaxError|ImportError|NameError))" % test, r.stdout, re.M) else "no result"

    def run(name):
        test = expected.get("host: " + name)
        if not test:
            return "NO TEST"
        if good[test] != "passes":
            return "CONTROL"
        return {"passes": "SURVIVED", "fails": "KILLED"}.get(one(test), "CRASHED")

    for name, *_ in MUTANTS:
        test = expected.get("host: " + name)
        if test and test not in good:
            good[test] = one(test)
    for name, old, new_, *where in MUTANTS:
        src = os.path.join(HERE, where[0] if where else "spex_host.py")
        orig = open(src).read()
        try:
            if orig.count(old) != 1:
                print("PATTERN NOT FOUND ONCE", name)
                ok = False
                continue
            open(src, "w").write(orig.replace(old, new_))
            res = run(name)
            ok &= res == "KILLED"
            print("%-9s %s" % (res, name), flush=True)
        finally:
            open(src, "w").write(orig)
    return 0 if ok else 1


if __name__ == "__main__" and "--mutants" in sys.argv:
    sys.exit(run_mutants())
