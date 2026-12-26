# SPDX-License-Identifier: Apache-2.0
"""Margin finder: how far can one time of a protocol go before the device stops answering? (version 3, plan T3.0)

The host does all of it: it writes one time into the spec image, runs the spec once, reads where it ended, and repeats. The spec does one
transfer and ends in a "pass" or a "fail" location (src/probes.ml).

    import spex_host as sh, spex_margin as sm
    result = sm.PROBES["i2c"].finder(sh.Spex(transport), delay_us=time.sleep_us).run()
    print(sm.report(result))

What a result means:
- The step is one engine cycle, 25 ns at 40 MHz. Limits of a few ns (I2C or SPI data set-up) cannot be measured.
- The times are those of the chip's registers. Pads, wires and the chip's synchroniser add delay, and an open-drain line rises slowly.
- It holds for one device, at one voltage and one temperature.
- A time at which both sides could drive the same push-pull wire must not be swept; the tool refuses unless told [allow_shared].

Runs on CPython and MicroPython. Tested in RTL simulation only.
"""
import spex_host as sh

LO, HI = 26, 42  # an edge's window in its 112 bits (src/layout.ml)
MIN_VALUE = 6  # cycles a change of location needs: an earlier window is missed by the chip, not by the device
PRESCALE = (1, 8, 64, 512)


def _bits(rec, at, n):
    return (int.from_bytes(rec, "little") >> at) & ((1 << n) - 1)


def _put(rec, at, n, v):
    x = int.from_bytes(rec, "little")
    return (x & ~(((1 << n) - 1) << at) | v << at).to_bytes(len(rec), "little")


class Location:
    """One location's 64 bytes: the fields the finder needs (src/layout.ml: header 64 bits, then 4 edges of 112)."""

    def __init__(self, rec):
        self.rec = bytes(rec)

    def window(self, e):
        return _bits(self.rec, 64 + 112 * e + LO, 16), _bits(self.rec, 64 + 112 * e + HI, 16)

    def valid(self, e):
        return bool(_bits(self.rec, 64 + 112 * e + 111, 1))

    def prescale(self):
        return PRESCALE[_bits(self.rec, 62, 2)]

    def drives(self):
        """(pins driven, pins released) by the entry action and the edges."""
        on = off = 0
        for at in [0] + [64 + 112 * e + 63 for e in range(4) if self.valid(e)]:
            mask, oe = _bits(self.rec, at, 8), _bits(self.rec, at + 16, 8)
            on, off = on | (mask & oe), off | (mask & ~oe)
        for at in [64 + 112 * e + 87 for e in range(4) if self.valid(e)]:  # an edge that sends a bit
            if _bits(self.rec, at, 1):
                on |= 1 << _bits(self.rec, at + 1, 3)
        return on, off

    def with_windows(self, edges, value):
        """The edges fire exactly at [value]; the location's own time limit moves with them, so that the spec does not time out by itself."""
        old, rec = self.window(edges[0])[1], self.rec
        for e in edges:
            rec = _put(_put(rec, 64 + 112 * e + LO, 16, value), 64 + 112 * e + HI, 16, value)
        if _bits(rec, 31, 1) and value > old:
            rec = _put(rec, 34, 16, min(0xFFFF, _bits(rec, 34, 16) + value - old))
        return Location(rec)


class Result:
    """rows: [value, passed, failed]; stuck: the value after which the nominal value failed too."""

    def __init__(self, finder):
        self.f, self.nominal_ok, self.rows, self.stuck = finder, None, [], None

    def verdict(self):
        if not self.nominal_ok:
            return "fails at nominal"
        if self.stuck is not None:
            return "STUCK"
        kinds = ["pass" if not bad else "fail" if not good else "both" for _, good, bad in self.rows]
        if "fail" in kinds and "pass" in kinds[kinds.index("fail"):]:
            return "not a single edge"
        if all(k == "pass" for k in kinds):
            return "no failure found"
        return "range" if "both" in kinds else "edge"

    def last_good(self):
        """The last value before the first failure, or None."""
        good = None
        for v, _, bad in self.rows:
            if bad:
                break
            good = v
        return good

    def first_bad(self):
        return next((v for v, _, bad in self.rows if bad), None)

    def last_mixed(self):
        """The last value that still passed at least once."""
        return ([v for v, good, _ in self.rows if good] or [None])[-1]


class Finder:
    """[edges]: the swept edges as (location, edge) numbers; they get the same value. [offset]: the time is (value + offset) cycles.
    The sweep goes from [first] to [last] in steps of [step] (its sign is taken from them), [reps] runs a value."""

    def __init__(self, spex, image, edges, passed, failed, offset, first, last, step=1, reps=4, data=b"\x55", open_drain=0, rest_us=100,
                 limit_us=2000, delay_us=None, allow_shared=False, protocol_limit_ns=None, source=None, cycle_ns=25):
        if image.contexts != 1:
            raise sh.SpexError("margin: only for an image with one context")
        self.s, self.image, self.edges, self.passed, self.failed, self.offset = spex, image, list(edges), passed, failed, offset
        self.reps, self.data, self.open_drain, self.rest_us, self.limit_us = reps, data, open_drain, rest_us, limit_us
        self.delay_us = delay_us or (lambda us: None)
        self.limit_ns, self.source, self.trials = protocol_limit_ns, source, 0
        self.locs = [Location(image.store[64 * k:64 * k + 64]) for k in range(image.spec_locs)]
        windows, scales = set(), set()
        for l, e in self.edges:
            if l >= len(self.locs) or not self.locs[l].valid(e):
                raise sh.SpexError("margin: location %d has no edge %d" % (l, e))
            windows.add(self.locs[l].window(e))
            scales.add(self.locs[l].prescale())
        if len(windows) != 1 or len(scales) != 1 or len(set(list(windows)[0])) != 1:
            raise sh.SpexError("margin: the swept edges must all fire at one and the same clock value")
        self.nominal, self.unit_ns = list(windows)[0][0], list(scales)[0] * cycle_ns
        self.values = list(range(first, last + 1, abs(step))) if last >= first else list(range(first, last - 1, -abs(step)))
        self.step = abs(step)
        if min(self.values) < MIN_VALUE or max(self.values) > 0xFFFE:
            raise sh.SpexError("margin: values %d to %d; the chip can do %d to 65534" % (min(self.values), max(self.values), MIN_VALUE))
        on = off = 0
        for loc in self.locs:
            a, b = loc.drives()
            on, off = on | a, off | b
        self.shared = on & off & ~open_drain & 0xFF
        if self.shared and not allow_shared:
            raise sh.SpexError("margin: the spec both drives and releases push-pull pin(s) 0x%02x: with a changed time two chips may drive the same wire. "
                               "Allow it only if that cannot happen (allow_shared)" % self.shared)

    def ns(self, value):
        return (value + self.offset) * self.unit_ns

    def set_value(self, value):
        """Write only the locations that change, then have the chip check the whole image against its new CRC."""
        s, store = self.s, bytearray(self.image.store)
        for l in sorted(set(l for l, _ in self.edges)):
            loc = self.locs[l].with_windows([e for k, e in self.edges if k == l], value)
            store[64 * l:64 * l + 64] = loc.rec
            s.write(sh.RECORDS, l << 6, loc.rec)
        s.write(sh.CSR, sh.CRC_EXPECT, sh.crc32(bytes(store)).to_bytes(4, "little"))
        s.ctrl(sh.CTRL_VERIFY)
        for _ in range(1000):
            v = s.read_csr(sh.IMAGE)
            if not v & 0x40:
                if not v & 0x80:
                    raise sh.SpexError("margin: the chip refused the changed image")
                return
        raise sh.SpexError("verify did not finish")

    def trial(self):
        """One run: True if it ended in the pass location. A violation, the fail location or no end within the limit is a failure."""
        s = self.s
        self.trials += 1
        s.push_tx(self.data)
        s.start()
        good, left = False, self.limit_us
        while left > 0:
            self.delay_us(10)
            left -= 10
            halted = s.status() & sh.ST_HALTED
            at = s.cur_loc()
            if halted or at == self.failed:
                break
            if at == self.passed:
                good = True
                break
        s.stop()  # releases the pins and empties the FIFOs
        self.delay_us(self.rest_us)
        return good

    def run(self, progress=None):
        r = Result(self)
        self.s.load(self.image)
        self.s.set_open_drain(self.open_drain)
        r.nominal_ok = all([self.trial() for _ in range(self.reps)])
        if not r.nominal_ok:
            return r
        for value in self.values:
            self.set_value(value)
            good = sum(self.trial() for _ in range(self.reps))
            r.rows.append((value, good, self.reps - good))
            if progress:
                progress(r.rows[-1])
            if good < self.reps:  # does it still work at the nominal value?
                self.set_value(self.nominal)
                if not self.trial():
                    r.stuck = value
                    return r
        return r


def report(r):
    f, v = r.f, r.verdict()
    out = ["Nominal: %d ns" % f.ns(f.nominal)]
    if v == "fails at nominal":
        return "\n".join(out + ["The device fails at nominal: no margin can be given."])
    out += ["%10s %8s %8s" % ("Value, ns", "Passed", "Failed")] + ["%10d %8d %8d" % (f.ns(a), b, c) for a, b, c in r.rows]
    good, bad = r.last_good(), r.first_bad()
    if v == "no failure found":
        out.append("No failure found between %d and %d ns. This is not a limit of the device." % (f.ns(f.values[0]), f.ns(f.values[-1])))
    elif v == "not a single edge":
        out.append("Not a single edge: it fails and then works again. See the table.")
    elif v == "STUCK":
        out.append("STUCK: after %d ns the device fails at nominal too. Reset it before another run." % f.ns(r.stuck))
    if v in ("edge", "range", "STUCK"):
        out.append("Always works up to:   %s" % ("no swept value" if good is None else "%d ns" % f.ns(good)))
        out.append("Starts to fail at:    %d ns" % f.ns(bad))
    if v == "range":
        out.append("Fails only sometimes: from %d to %d ns%s" % (f.ns(bad), f.ns(r.last_mixed()),
                                                                "" if r.rows[-1][1] == 0 else " (the sweep's end)"))
    out.append("Step size:            %d ns" % (f.step * f.unit_ns))
    out.append("Protocol limit:       %s" % ("none given" if f.limit_ns is None else "%d ns, %s" % (f.limit_ns, f.source)))
    if v in ("edge", "range") and good is not None and f.limit_ns is not None:
        shorter = f.values[-1] < f.values[0]
        out.append("Margin:               %d ns" % ((f.limit_ns - f.ns(good)) if shorter else (f.ns(good) - f.limit_ns)))
    out.append("At the chip's registers; one device, one voltage, one temperature.")
    return "\n".join(out)


class Probe:
    """A ready-made sweep: an image of examples/images/ and what to sweep in it. Every value can be overridden in finder()."""

    def __init__(self, image, **settings):
        self.image, self.settings = image, settings

    def finder(self, spex, image=None, folder="examples/images", **more):
        d = dict(self.settings)
        d.update(more)
        return Finder(spex, image or sh.Image.from_file("%s/%s.img" % (folder, self.image)), **d)


PROBES = {
    # the bit time of a byte sent at 115200 baud (347 cycles), down to 90 %; no standard sets a limit for a receiver
    "uart": Probe("margin_uart", edges=[(1, 0), (2, 0), (2, 1), (3, 0)], passed=5, failed=6, offset=1, first=345, last=312, step=1),
    # SCL's low time: 20 cycles to SDA's change and then the swept part
    "i2c": Probe("margin_i2c", edges=[(3, 0), (6, 0)], passed=14, failed=15, offset=21, first=37, last=7, step=1, data=b"\xA0", open_drain=0b11,
                 protocol_limit_ns=1300, source="UM10204 table 10, tLOW, Fast-mode"),
    # the reset pulse's low time
    "onewire": Probe("margin_onewire", edges=[(1, 0)], passed=5, failed=6, offset=1, first=19199 - 400, last=19199 - 8000, step=400, data=b"\x00", open_drain=1,
                     protocol_limit_ns=480000, source="DS18B20 data sheet, tRSTL"),
}
