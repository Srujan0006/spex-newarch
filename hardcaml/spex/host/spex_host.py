# SPDX-License-Identifier: Apache-2.0
"""SPEX host library (musts plan 4.3, 2026-12-09): drives the chip over its host SPI port.

Runs on CPython and MicroPython (RP2040 or RP2350): no dataclasses, no typing, bytes and
lists only. Written from the register map in hardcaml/spex/src/host_spi.ml and the image
format in hardcaml/spex/src/loader.ml; tested against the Hardcaml simulation through the
same SPI frames (host/test_host.py with test/spi_bridge.exe), so it cannot drift from the
RTL unnoticed.

A transport sends one CS_n-low frame and returns the MISO bytes, one per byte sent:

    class MyTransport:
        def xfer(self, data):  # bytes -> bytes of the same length
            ...

`MachineSPI` wraps MicroPython's machine.SPI (mode 0, SCK <= clk / 8: at clk / 6 MISO has no margin in the worst phase) and a CS pin.

Frame: command byte {bit 7 read, bits 2:0 space}, 16-bit address MSB first, then data
with auto-increment. MISO gives STATUS during the command byte.

Two contexts (version 3; docs/ENGINE.md, Two contexts): set_contexts(dual=True, ...) lets two specs, A and B, run on alternate
clocks. An image for two is made by the joint compiler (src/pair.ml). With dual on EACH CONTEXT RUNS AT HALF THE CLOCK, also when
the other one is halted or has nothing to do: one spec alone runs at full speed only with dual off.
"""

# address spaces
CSR, RECORDS, COVERAGE, VLOG, TX, RX, LANES, PACKET = range(8)
MIN_BYTE_CLOCKS = 20  # two packet lanes: from 20 clocks per byte on the host waits at most 25 clocks for the store, 29 with two contexts (formal/port)

# CSRs
CTRL, CONFIG, START_LOC, RECOVER_LOC, OPEN_DRAIN, MATCH_ADDR, FLAGS, CUR_LOC = range(8)
TIMESTAMP = 0x08
LANE0_STATUS, LANE1_STATUS = 0x0C, 0x0D
CNT_A, CNT_B = 0x0E, 0x0F
PIN_SRC = 0x10
PIN_SRC_HI = 0x3E  # version 2: the fourth source bit of each pin
IMAGE = 0x13
FORMAT, CAPS, RECORD16, LOCATIONS = 0x14, 0x15, 0x16, 0x17
CRC_EXPECT = 0x18
WATERMARK, TX_WM, SPEC_LOCS, CRC_CFG = 0x1C, 0x1D, 0x1E, 0x1F  # SPEC_LOCS: records of 32 bytes in the spec region (version 4)
MAIN_A, BASE_B, MAIN_B = 0x40, 0x41, 0x42  # version 4: main records of A, B's first record, main records of B
DROPS = 0x20
PKT_CNT = 0x25
CNT = 0x29
CRC_VALUE = 0x2A
RX_GROUP = 0x2C
CONFIG2 = 0x2D
TRACE_MASK, TRACE_PTR, MATCH_B, MATCH_MASK = 0x2E, 0x2F, 0x3D, 0x3F  # version 2
RX_MAP = 0x30
DIGEST = 0x38
ALT_A, ALT_B, OUT_SEL, WIRE_OWN = 0x43, 0x44, 0x45, 0x47  # version 4: other inputs, outputs on uo[4..7], who owns the wires
TBL_BASE, TBL_CTL, TBL_STATUS = 0x48, 0x49, 0x4A  # version 3: the data table
TWO, OWN, OWNERS, START_LOC_B, RECOVER_LOC_B, STATUS_B, CUR_LOC_B, OWN_ERR = range(0x50, 0x58)  # version 3: two contexts
TRIPWIRES = TRACE_STATUS = 0x3C  # bits 3:0 the tripwires, bits 7 and 6 the trace's full and wrapped

# CTRL pulses
CTRL_START, CTRL_STOP, CTRL_IRQ_ACK, CTRL_ERR_CLEAR, CTRL_VERIFY, CTRL_DROP_CLEAR = (
    0x01, 0x02, 0x04, 0x08, 0x10, 0x20)

# roles
DRIVE, CHECK, STRESS = 0, 1, 2

# STATUS bits (MSB first: running, halted_viol, irq, accepting, rx_avail, vlog_avail,
# tx_full, in_entry)
ST_RUNNING, ST_HALTED, ST_IRQ, ST_ACCEPTING = 0x80, 0x40, 0x20, 0x10
ST_RX_AVAIL, ST_VLOG_AVAIL, ST_TX_FULL, ST_IN_ENTRY = 0x08, 0x04, 0x02, 0x01

KINDS = ("AMBIGUOUS", "UNEXPECTED", "TIMEOUT", "UNEXPECTED+TIMEOUT")

# byte CRC unit modes (R7)
CRC_OFF, CRC8, CRC16_MODBUS, SUM8 = 0, 1, 2, 3
CRC_SRC_RX, CRC_SRC_TX = 0, 1

# the owner bits (CSR 0x52), 1 = context B's; a pin's bit is in CSR 0x51
OWN_TX, OWN_RX, OWN_LANE0, OWN_LANE1, OWN_TABLE, OWN_CRC = 1, 2, 4, 8, 16, 32
PARTS = ("pin", "TX FIFO", "RX FIFO", "lane 0", "lane 1", "data table")

FORMAT_VERSION = 5  # version 4 of the chip (records of 32 bytes); 4 version 3, 3 version 2, the frozen chip has 2
ENTRY_AT, HEADER_LEN = 20, 84
RECORD = 32  # bytes; a location has a main record, and an overflow record if it has more than two edges


class SpexError(Exception):
    pass


def crc32(data):
    """zlib's CRC-32 (reflected, poly 0xEDB88320), as the chip's image check."""
    c = 0xFFFFFFFF
    for b in data:
        c ^= b
        for _ in range(8):
            c = (c >> 1) ^ 0xEDB88320 if c & 1 else c >> 1
    return c ^ 0xFFFFFFFF


def _le(v, n):
    return bytes((v >> (8 * k)) & 0xFF for k in range(n))


def _of_le(b):
    v = 0
    for k, x in enumerate(b):
        v |= x << (8 * k)
    return v


def compute_fault(rec, main):
    """What is wrong with a compute record (docs/ENGINE.md, F2.13), or None. [main]: how many locations its context has."""
    x = _of_le(rec)
    ops = [(x >> (56 + 24 * k if k < 3 else 128 + 24 * (k - 3))) & 0xFFFFFF for k in range(7)]
    last = next((k for k, o in enumerate(ops) if o >> 23), 6)
    if x >> 240:
        return "reserved bits are set"
    if (x >> 224) & 15 > 6:
        return "an unknown condition"
    if (x >> 41) & 0xFF or (x >> 23) & 3 != 3 or (x >> 25) & 0xFFFF or (x >> 55) & 1:
        return "a watch mask, an invariant or an overflow record"
    if 63 - ((x >> 228) & 63) >= main or 63 - ((x >> 234) & 63) >= main:
        return "a target outside the spec"
    if any(ops[last + 1:]):
        return "operations after the last one"
    for k, o in enumerate(ops[:last + 1]):
        code, constant, value = o & 7, (o >> 13) & 1, (o >> 14) & 0xFF
        clock = (code != 6 and (o >> 7) & 7 == 7) or (code != 7 and not constant and (o >> 10) & 7 == 7)
        if o & 8 and code not in (1, 7):
            return "operation %d: carry on an operation that has none" % k
        if (constant and code == 7) or (not constant and value and not (clock and value == 1)):
            return "operation %d: a constant without a use" % k
    return None


class Image:
    """A spec image file (format version 5, src/loader.ml): 84-byte header, then the spec region. Header byte 14 says how the
    spec's data table operations are spaced: bits 1:0 0 no table operation, 1 to 3 safe with at most 0 to 2 lanes in
    packet mode; bit 4 the distance rule (0 one context, 1 two); bit 5: the spec (A's) changes a pin that it does not
    read back, so in the Check role it does not check that pin; bit 6 the same for B's. Byte 12: records of 32 bytes; 13: compiled for 1 or 2 contexts;
    15 to 17: A's main records, B's first record, B's main records; 18: the stress modes, bits 1:0 A's, 3:2 B's; 19: 0.
    20 to 83: 4 bits per main record, whether the host may name it as start (1:0) and recover location (3:2) (see entry_lanes).
    Each context numbers its locations from 0. Location l of a context is record base + l, and its edges 2 and 3 are in the overflow
    record base + main + l."""

    def __init__(self, data):
        data = bytes(data)
        if len(data) < HEADER_LEN:
            raise SpexError("image shorter than its header")
        self.header = data[:HEADER_LEN]
        self.store = data[HEADER_LEN:]
        if self.header[:4] != b"SPEX":
            raise SpexError("not a SPEX image (magic)")
        if self.header[4] != FORMAT_VERSION:
            raise SpexError("image of format version %d, this library reads %d" % (self.header[4], FORMAT_VERSION))
        self.records = self.header[12]
        if len(self.store) != self.records * RECORD:
            raise SpexError("image is %d bytes, expected %d" % (len(data), HEADER_LEN + self.records * RECORD))
        self.contexts = self.header[13]
        self.main_a, self.base_b, self.main_b = self.header[15:18]
        self.stress_a, self.stress_b = self.header[18] & 3, self.header[18] >> 2 & 3
        level = self.header[14] & 3
        self.max_packet_lanes = level - 1 if level else 2

    def entry_lanes(self, loc, ctx="A"):
        """The most packet lanes with which the context may start in [loc] and recover into it, so that the first table operation
        after that is late enough (Data table, rule 24c); -1: not at all."""
        n = self.part(ctx)[0] + loc
        v = self.header[ENTRY_AT + n // 2] >> 4 * (n & 1)
        return (v & 3) - 1, (v >> 2 & 3) - 1

    def part(self, ctx="A"):
        """(first record, main records) of a context."""
        if ctx == "B" and self.contexts == 2:
            return self.base_b, self.main_b
        if ctx != "A":
            raise SpexError("the image has no context %s" % ctx)
        return 0, self.main_a

    def has_overflow(self, loc, ctx="A"):
        base, main = self.part(ctx)
        if not 0 <= loc < main:
            raise SpexError("context %s has locations 0 to %d, not %d" % (ctx, main - 1, loc))
        at = (base + loc) * RECORD + 6  # bit 55 of the record; a region that is too short has none
        return at < len(self.store) and bool(self.store[at] & 0x80)

    def region_end(self, ctx="A"):
        """The record after the last one the context can read."""
        base, main = self.part(ctx)
        return max([base + main] + [base + main + l + 1 for l in range(main) if self.has_overflow(l, ctx)])

    def location(self, loc, ctx="A"):
        """The main record and the overflow record (zeros if there is none), 64 bytes."""
        base, main = self.part(ctx)
        at, over = (base + loc) * RECORD, (base + main + loc) * RECORD
        return self.store[at:at + RECORD] + (self.store[over:over + RECORD] if self.has_overflow(loc, ctx) else bytes(RECORD))

    def record(self, loc, edge, ctx="A"):
        """The record that holds edge [edge] of location [loc]."""
        base, main = self.part(ctx)
        over = self.has_overflow(loc, ctx)
        if not 0 <= edge < (4 if over else 2):
            raise SpexError("location %d of context %s has no edge %d" % (loc, ctx, edge))
        return base + loc + (main if edge >= 2 else 0)

    def edges(self, ctx="A"):
        """Every place for an edge: (location, edge, context)."""
        return [(l, e, ctx) for l in range(self.part(ctx)[1]) for e in range(4 if self.has_overflow(l, ctx) else 2)]

    def _compute_ops(self, r):
        """The operations of record r up to the last one, or None if it is not a compute record."""
        x = _of_le(self.store[r * RECORD:(r + 1) * RECORD])
        if (x >> 49) & 3 != 3:
            return None
        ops = [(x >> (56 + 24 * k if k < 3 else 128 + 24 * (k - 3))) & 0xFFFFFF for k in range(7)]
        return ops[:next((k for k, o in enumerate(ops) if o >> 23), 6) + 1]

    def writes_wires(self, ctx="A"):
        """Whether an operation of the context has the wires as its destination."""
        base, main = self.part(ctx)
        return any(o & 7 != 2 and (o >> 4) & 7 == 7 for r in range(base, base + main) for o in self._compute_ops(r) or [])

    def releases(self, ctx="A"):
        """The pins that the context releases somewhere, one bit each."""
        base, main = self.part(ctx)
        m = 0
        for r in range(base, self.region_end(ctx)):
            x, first = _of_le(self.store[r * RECORD:(r + 1) * RECORD]), r < base + main
            at = ([0] if first else []) + ([] if first and self._compute_ops(r) is not None else [118, 218])
            m |= sum(1 << p for p in range(8) if any((x >> (a + 2 * p)) & 3 == 3 for a in at))
        return m

    @classmethod
    def from_file(cls, path):
        with open(path, "rb") as f:
            return cls(f.read())


class Spex:
    def __init__(self, transport):
        self.t = transport
        self._config = 0  # last CONFIG written (CONFIG is read/write; kept to update fields)
        self._image = None  # the image loaded last
        self._entry = []  # (context, start location, recover location) of the last start
        self._regions = {}  # lane: (start, length) of the packet regions switched on through this object
        self._lane_cfg = {}  # lane: the first 24 configuration bytes as written
        self._lane_clock = {}  # lane: clocks per byte from its own divider, "other" (samples by the other lane's clock) or None (an outside clock)
        self._byte_clocks = {}  # lane: clocks per byte as the user gave them (set_packet_region)

    # ---- frames ----
    def frame(self, data):
        r = self.t.xfer(bytes(data))
        if len(r) != len(data):
            raise SpexError("transport returned %d bytes for %d" % (len(r), len(data)))
        return bytes(r)

    def write(self, space, addr, data):
        self.frame(bytes([space, (addr >> 8) & 0xFF, addr & 0xFF]) + bytes(data))

    def read(self, space, addr, n):
        return self.frame(bytes([0x80 | space, (addr >> 8) & 0xFF, addr & 0xFF]) + bytes(n))[3:]

    def write_csr(self, addr, *values):
        self.write(CSR, addr, bytes(values))

    def read_csr(self, addr, n=1):
        r = self.read(CSR, addr, n)
        return r[0] if n == 1 else r

    def status(self):
        """STATUS, as MISO sends it during a command byte."""
        return self.frame(b"\x00")[0]

    def flags(self):
        """FLAGS {rx_overflow, vlog_overflow, cov_overrun, tx_empty, host_err, cause 3} as a dict."""
        f = self.read_csr(FLAGS)
        return {"rx_overflow": bool(f & 0x80), "vlog_overflow": bool(f & 0x40), "cov_overrun": bool(f & 0x20),
                "tx_empty": bool(f & 0x10), "host_err": bool(f & 0x08), "host_err_cause": f & 7}

    def ctrl(self, bits):
        self.write_csr(CTRL, bits)

    # ---- chip identity and image ----
    def chip(self):
        v, caps, r16, locs = self.read_csr(FORMAT, 4)
        return {"format_version": v, "lanes": caps >> 4, "edges": caps & 0xF, "record16": r16, "locations": locs}

    def check_image(self, img):
        """Every check that needs no write: own CRC, magic, header against the chip."""
        h = img.header
        c = self.chip()
        if h[:4] != b"SPEX":
            raise SpexError("not a SPEX image (magic)")
        if crc32(img.store) != _of_le(h[8:12]):
            raise SpexError("image CRC %08x does not match its header %08x" % (crc32(img.store), _of_le(h[8:12])))
        if h[4] != c["format_version"]:
            raise SpexError("format version %d, chip has %d" % (h[4], c["format_version"]))
        if h[5] != c["locations"]:
            raise SpexError("%d locations, chip has %d" % (h[5], c["locations"]))
        if not 1 <= h[12] <= 2 * c["locations"]:
            raise SpexError("%d records outside 1..%d" % (h[12], 2 * c["locations"]))
        if (h[6] & 0xF) != c["edges"] or h[7] != c["record16"]:
            raise SpexError("record layout differs from the chip's")
        if (h[6] >> 4) > c["lanes"]:
            raise SpexError("needs %d lanes, chip has %d" % (h[6] >> 4, c["lanes"]))
        if h[14] & ~0x73 or (h[14] & 0x40 and h[13] != 2):
            raise SpexError("header byte 14 is 0x%02x: a rule this library does not know" % h[14])
        if h[13] not in (1, 2):
            raise SpexError("header byte 13 is %d: the image does not say for how many contexts it was compiled" % h[13])
        two = h[13] == 2
        if (bool(h[14] & 0x10) != two or not 1 <= h[15] <= c["locations"] or h[18] > (15 if two else 3) or h[19]
                or not (1 <= h[17] <= c["locations"] if two else h[16] == h[17] == 0)):
            raise SpexError("header bytes 13 to 19 do not agree: %d contexts, table rule 0x%02x, main records %d, context B %d from %d, stress 0x%02x, %d"
                            % (h[13], h[14], h[15], h[17], h[16], h[18], h[19]))
        # the chip does not check where the overflow records lie, and the header has no CRC: nothing may be left between or after
        if two and img.region_end("A") != h[16]:
            raise SpexError("context A's records end at record %d, context B starts at %d" % (img.region_end("A"), h[16]))
        last = img.region_end("B" if two else "A")
        if last != h[12]:
            raise SpexError("the records end at record %d, the region has %d" % (last, h[12]))
        for who, base, main in (("A: ", 0, h[15]), ("B: ", h[16], h[17])) if two else (("", 0, h[15]),):
            for loc in range(main):
                rec = img.store[32 * (base + loc):32 * (base + loc) + 32]
                fault = compute_fault(rec, main) if (rec[6] >> 1) & 3 == 3 else None
                if fault:
                    raise SpexError("%scompute record %d: %s" % (who, loc, fault))

    def check_mode(self, img):
        """An image runs only with the number of contexts it was compiled for."""
        dual = bool(self.read_csr(TWO) & 0x80)
        if dual != (img.contexts == 2):
            raise SpexError("the image was compiled for %d context(s), the chip is set to %d: set_contexts" % (img.contexts, 1 + dual))

    def image_valid(self):
        return bool(self.read_csr(IMAGE) & 0x80)

    def load(self, img, polls=1000):
        """Check, stop, SPEC_LOCS and the main counts, write the spec region, crc_expect, verify; raises
        unless the chip reports image_valid after its sweep."""
        self.check_image(img)
        self.check_mode(img)
        self.ctrl(CTRL_STOP)
        self.write_csr(SPEC_LOCS, img.records)
        self.write_csr(MAIN_A, *([img.main_a, img.base_b, img.main_b] if img.contexts == 2 else [img.main_a]))
        for at in range(0, len(img.store), 64):
            self.write(RECORDS, at, img.store[at:at + 64])
        self.write(CSR, CRC_EXPECT, img.header[8:12])
        self.ctrl(CTRL_VERIFY)
        for _ in range(polls):
            s = self.read_csr(IMAGE)
            if not s & 0x40:  # verify_busy
                if not s & 0x80:
                    raise SpexError("image_valid is 0 after verify: the store does not match the image")
                self._image = img
                return
        raise SpexError("verify did not finish")

    # ---- configuration and run control ----
    def configure(self, role=None, cover=None, rx_to_tx=None, dbg_sel=None, rx_commit=None, cnt_updown=None):
        """Update CONFIG {cnt_updown 7, rx_commit 6, dbg_sel 5:4, rx_to_tx 3, cover_en 2,
        role 1:0}; fields left as None keep their value."""
        c = self.read_csr(CONFIG)
        for v, shift, width in ((role, 0, 2), (cover, 2, 1), (rx_to_tx, 3, 1), (dbg_sel, 4, 2),
                                (rx_commit, 6, 1), (cnt_updown, 7, 1)):
            if v is not None:
                m = ((1 << width) - 1) << shift
                c = (c & ~m) | ((int(v) << shift) & m)
        self.write_csr(CONFIG, c)
        return c

    def set_contexts(self, dual, role_b=DRIVE, own=0, owners=0, halt_both=False, cov_wait=None):
        """One context or two (stops the engine). [own]: a 1 gives that pin to B; [owners]: OWN_... bits give B a part; the joint compiler
        says both. [halt_both]: a halt in one stops the other. [cov_wait]: a coverage update that finds the memory busy waits; None: on
        with two contexts, off with one. Set it before load(): an image runs only with the number of contexts it was compiled for.
        With dual each context runs at half the clock, even alone."""
        if cov_wait is None:
            cov_wait = dual
        v = (0x80 if dual else 0) | (0x40 if halt_both else 0) | (0x20 if cov_wait else 0) | (role_b & 3)
        self.ctrl(CTRL_STOP)
        self.write_csr(TWO, v, own & 0xFF, owners & 0x3F)
        if self.read_csr(TWO, 3) != bytes([v, own & 0xFF, owners & 0x3F]):
            raise SpexError("two contexts: settings not taken (they can change only while Idle)")

    def status_b(self):
        """Context B's own status; STATUS and cur_loc() show A's."""
        v = self.read_csr(STATUS_B)
        return {"running": bool(v & 0x80), "halted": bool(v & 0x40), "accepting": bool(v & 0x20), "in_entry": bool(v & 0x10),
                "loc": self.read_csr(CUR_LOC_B)}

    def own_err(self):
        """None, or (context, part) of the first use of something the context does not own; err_clear clears it."""
        v = self.read_csr(OWN_ERR)
        return ("B" if v & 0x40 else "A", PARTS[v & 7]) if v & 0x80 else None

    def set_pins(self, alt_a=0, alt_b=0, outputs=(), wire_own=0):
        """Other inputs, outputs and wires (docs/ENGINE.md, More pins; stops the engine). [alt_a], [alt_b]: a 1 makes that logical pin
        of A or B read ui[3 + p] (pins 0 to 4) or wire p - 5 (5 to 7) in place of uio[p]. [outputs]: (uo, context, logical pin) for
        each of uo[4] to uo[7] that shows a logical pin 0 to 3. [wire_own]: a 1 gives that wire to B. All 0: off. Set it after
        set_contexts(), the open-drain mask and the lanes; start() looks at it again."""
        sel = 0
        for uo, ctx, pin in outputs:
            if not 4 <= uo <= 7 or not 0 <= pin <= 3 or ctx not in ("A", "B"):
                raise SpexError("uo[%s] cannot show logical pin %s of %s" % (uo, pin, ctx))
            if sel >> 4 * (uo - 4) & 8:
                raise SpexError("uo[%d] shows two pins" % uo)
            sel |= (8 | (4 if ctx == "B" else 0) | pin) << 4 * (uo - 4)
        if alt_a & ~0xFF or alt_b & ~0xFF or wire_own & ~7:
            raise SpexError("alt is a mask of 8 pins, wire_own one of 3 wires")
        v = bytes([alt_a, alt_b]) + _le(sel, 2) + bytes([wire_own])
        self._check_pins(v)
        self.ctrl(CTRL_STOP)
        self.write_csr(ALT_A, *v)
        if self.read_csr(ALT_A, 5) != v:
            raise SpexError("more pins: settings not taken (they can change only while Idle)")

    @staticmethod
    def _outputs(v):
        """(uo, context, logical pin) of the outputs that are on, from the five registers."""
        sel = _of_le(v[2:4])
        return [(4 + k, "B" if c & 4 else "A", c & 3) for k in range(4) for c in [sel >> 4 * k & 15] if c & 8]

    def _check_pins(self, v):
        """The refusals of src/loader.ml, pins_fault, with everything else as the chip has it now."""
        two, own, owners = self.read_csr(TWO, 3)
        dual, drain, out = two & 0x80, self.read_csr(OPEN_DRAIN), self._outputs(v)
        alt = {"A": v[0], "B": v[1]}
        mine = {"A": ~own & 0xFF, "B": own} if dual else {"A": 0xFF, "B": 0}
        who = (lambda c: c + ": ") if dual else (lambda c: "")
        if not dual:
            if v[1]:
                raise SpexError("alt_b is set and there is one context")
            if v[4]:
                raise SpexError("wire_own gives a wire to B and there is one context")
            for uo, c, _ in out:
                if c == "B":
                    raise SpexError("uo[%d] shows a pin of B and there is one context" % uo)
        for c in "AB":
            m = drain & mine[c] & alt[c]
            if m:
                raise SpexError("%spins 0x%02x are open drain and read another input: the spec would not see its own bus" % (who(c), m))
        for uo, c, p in out:
            if (drain & mine[c]) >> p & 1:
                raise SpexError("%suo[%d] shows pin %d, which is open drain: an output is never released" % (who(c), uo, p))
        for lane in (0, 1):
            b = self._lane_cfg.get(lane, bytes(5))  # the lanes' registers cannot be read back: what set_lane wrote last
            c = "B" if dual and owners >> (2 + lane) & 1 else "A"
            data = b[4] >> 3 & 7
            if b[3] & 1 and not b[3] & 2 and b[3] >> 3 & 3 == 2 and alt[c] >> data & 1:
                raise SpexError("%slane %d receives Manchester by its own clock, which samples uio on the falling edge too: its data pin %d reads another input"
                                % (who(c), lane, data))

    def pin_warnings(self):
        """What to know about the settings of set_pins and the image that is loaded, one line each; start() prints them."""
        if not self._image:
            return []
        v, two = self.read_csr(ALT_A, 5), self._image.contexts == 2
        cs, trace = "AB" if two else "A", self.read_csr(CONFIG2) & 0x20
        who = (lambda c: c + ": ") if two else (lambda c: "")
        return (["%sthe spec releases pin %d, and uo[%d] shows it: a released pin is 1 there" % (who(c), p, uo)
                 for uo, c, p in self._outputs(v) if c in cs and self._image.releases(c) >> p & 1]
                + ["%sthe trace records uio only: it does not show the ui inputs, the outputs uo and the wires that this spec uses" % who(c)
                   for c in cs if trace and (v["AB".index(c)] or self._image.writes_wires(c))])

    def check_role_warnings(self):
        """One line for each context that is set to Check and whose spec changes a pin without reading it back: it goes on by its
        own timers there and does not check that pin. A checker needs a spec that listens (src/checkers.ml)."""
        if not self._image:
            return []
        rule, two = self._image.header[14], self._image.contexts == 2
        roles = [("A: " if two else "", 0x20, self.read_csr(CONFIG) & 3)] + ([("B: ", 0x40, self.read_csr(TWO) & 3)] if two else [])
        return [who + "in the Check role this spec does not check every pin it changes: it goes on by its own timers there"
                for who, bit, role in roles if role == CHECK and rule & bit]

    def start(self, loc=0, recover=0, loc_b=None, recover_b=None, **config):
        """Optional CONFIG fields (see configure), START_LOC with the image's stress mode, RECOVER_LOC, then start. With two contexts
        both start; B at [loc_b] of its own locations, by default 0, where it also recovers unless [recover_b] says otherwise."""
        self._check_packet_lanes(len(self._regions), at_start=True)
        if self._image:
            self.check_mode(self._image)
            two = self._image.contexts == 2
            self._entry = [("A", loc, recover)] + ([("B", loc_b or 0, recover_b or 0)] if two else [])
            self._check_entry(len(self._regions))
            if two:
                self.write_csr(START_LOC_B, loc_b or 0, recover_b or 0)
                self.write_csr(TWO, (self.read_csr(TWO) & 0xF3) | self._image.stress_b << 2)
        self._check_pins(self.read_csr(ALT_A, 5))
        if config:
            self.configure(**config)
        for w in self.check_role_warnings() + self.pin_warnings():
            print("warning: " + w)
        self.write_csr(START_LOC, loc | (self._image.stress_a << 6 if self._image else 0), recover)
        self.ctrl(CTRL_START)

    def stop(self):
        self.ctrl(CTRL_STOP)

    def irq_ack(self):
        self.ctrl(CTRL_IRQ_ACK)

    def err_clear(self):
        """Clears host_err, tx_collision, tx_underrun and the tripwires."""
        self.ctrl(CTRL_ERR_CLEAR)

    def drop_clear(self):
        self.ctrl(CTRL_DROP_CLEAR)

    def cur_loc(self):
        return self.read_csr(CUR_LOC)

    def timestamp(self):
        """32-bit cycle counter (reading byte 0 latches bits 31:8)."""
        return _of_le(self.read_csr(TIMESTAMP, 4))

    def set_open_drain(self, mask):
        self.write_csr(OPEN_DRAIN, mask)

    def set_match_addr(self, a):
        self.write_csr(MATCH_ADDR, a)

    def set_pin_src(self, v, hi=0):
        """Pin source select, 3 bits per pin (pin 0 in bits 2:0). Version 2: [hi] holds a fourth, top bit
        per pin; source 8 is lane 0's clock, 9 lane 1's. The frozen chip ignores it."""
        self.write(CSR, PIN_SRC, _le(v, 3))
        self.write_csr(PIN_SRC_HI, hi)

    def set_watermarks(self, rx=None, tx=None):
        """RX watermark (0..16, or 31: no interrupt by the level) and TX watermark (enabled when given). The FIFOs hold 16 bytes."""
        if rx is not None and 16 < rx < 31:
            raise SpexError("an RX watermark of %d never fires: the FIFO holds 16 bytes (31 turns it off)" % rx)
        if rx is not None:
            self.write_csr(WATERMARK, ((0x80 if tx is not None else 0) | (rx & 0x1F)))
        if tx is not None:
            self.write_csr(TX_WM, tx & 0x1F)

    def drops(self):
        """Drop counters: RX lane 0, RX lane 1, RX engine, violation log, coverage."""
        return list(self.read_csr(DROPS, 5))

    # ---- batch 2 and 3 CSRs ----
    def set_counter_loads(self, a=None, b=None):
        """R6: what cnt_op 2 / 3 load (CNT_A reset 7, CNT_B reset 8)."""
        if a is not None:
            self.write_csr(CNT_A, a & 0xFF)
        if b is not None:
            self.write_csr(CNT_B, b & 0xFF)

    def counter(self):
        """R6: the bit counter."""
        return self.read_csr(CNT)

    def set_crc(self, mode, src=CRC_SRC_RX):
        """R7: the byte CRC unit; mode CRC_OFF, CRC8 (0x07), CRC16_MODBUS, SUM8; src RX pushes or TX loads."""
        self.write_csr(CRC_CFG, (src & 1) << 2 | (mode & 3))

    def crc(self):
        return _of_le(self.read_csr(CRC_VALUE, 2))

    def set_rx_group(self, width, base):
        """R8: an RX shift of pin [base] takes [width] pins (1, 2, 4 or 8)."""
        codes = {1: 0, 2: 1, 4: 2, 8: 3}
        if width not in codes or not 0 <= base <= 7:
            raise SpexError("rx group width must be 1, 2, 4 or 8 and base 0..7")
        if base + width > 8:
            raise SpexError("rx group runs past pin 7")
        self.write_csr(RX_GROUP, codes[width] << 3 | base)

    def set_rx_map(self, rx_pin, width, base):
        """G2: an RX shift whose edge names [rx_pin] takes [width] pins from [base] (reset: itself, 1 pin)."""
        codes = {1: 0, 2: 1, 4: 2, 8: 3}
        if width not in codes or not 0 <= rx_pin <= 7 or base < 0 or base + width > 8:
            raise SpexError("rx map: rx_pin 0..7, width 1, 2, 4 or 8, not past pin 7")
        self.write_csr(RX_MAP + rx_pin, codes[width] << 3 | base)

    def set_options(self, rx_inv=None, par_run=None, pre_entry=None):
        """CONFIG2 bits 2-4: RX shifts take inverted levels; flag 6 is the running parity; clocks
        reset on the way into a prescaled location count at its rate only. None keeps a bit."""
        c = self.read_csr(CONFIG2)
        for v, bit in ((rx_inv, 4), (par_run, 8), (pre_entry, 16)):
            if v is not None:
                c = (c & ~bit) | (bit if v else 0)
        self.write_csr(CONFIG2, c)

    def set_match(self, on, a=0, b=0, mask=0xFF):
        """Version 2: flags 7, 15 and 13 compare all 8 bits of the RX byte with [a], with [b] and with the
        inverse of the byte before it; only the bits that are 1 in [mask]. Only while Idle. Off: flag 7
        is the 7-bit address again (set_match_addr) and the others lane 1's."""
        if on and not (0 <= a <= 0xFF and 0 <= b <= 0xFF and 0 < mask <= 0xFF):
            raise SpexError("match: 8-bit values, and a mask that is not 0")
        if on:
            self.write_csr(MATCH_ADDR, a)
        self.write_csr(MATCH_B, b if on else 0)
        self.write_csr(MATCH_MASK, mask if on else 0xFF)
        self.write_csr(CONFIG2, (self.read_csr(CONFIG2) & 0x7F) | (0x80 if on else 0))

    def set_trace(self, on, wrap=False, mask=0xFF):
        """Version 2: record pin changes in the coverage store from the next start on (at most 256; [wrap]
        keeps the newest). Only while Idle. Turning it on turns coverage off: they share the store."""
        if on:
            self.configure(cover=False)
            self.write_csr(TRACE_MASK, mask)
        c = self.read_csr(CONFIG2) & ~0x60
        self.write_csr(CONFIG2, c | (0x20 if on else 0) | (0x40 if on and wrap else 0))

    def read_trace(self):
        """[(delta, pins)], oldest first (stopped engine). Raises if changes were lost to a full store."""
        st = self.read_csr(TRACE_STATUS)
        ptr = self.read_csr(TRACE_PTR)
        n = 256 if st & 0x80 else ptr
        raw = self.read(COVERAGE, 0, 4 * n)
        e = [(_of_le(raw[k + 1:k + 4]), raw[k]) for k in range(0, 4 * n, 4)]
        if self.drops()[4]:
            raise SpexError("%d changes lost: the trace store was full" % self.drops()[4])
        return e[ptr:] + e[:ptr] if st & 0x80 else e

    def digest(self):
        """Signature of every taken edge and violation since the start (read it while Idle)."""
        return _of_le(self.read_csr(DIGEST, 4))

    def tripwires(self):
        """Names of the tripped proof monitors; anything but [] means a hardware fault."""
        t = self.read_csr(TRIPWIRES) & 0x0F
        return [n for k, n in enumerate(("check_role_drives", "open_drain_high", "illegal_phase", "fifo_range")) if t >> k & 1]

    def tx_underrun(self):
        """A byte was due and the TX FIFO (or packet) had none; cleared by err_clear."""
        return bool(self.read_csr(IMAGE) & 0x10)

    def set_keep_chg(self, on):
        """M1: keep an unused unwatched pin change until an edge uses it (CONFIG2 bit 0)."""
        c = self.read_csr(CONFIG2)
        self.write_csr(CONFIG2, (c & ~1) | (1 if on else 0))

    # ---- FIFOs, log, coverage ----
    def push_tx(self, data):
        self.write(TX, 0, data)

    def push_frame(self, data):
        """R3: a frame's body at address 0, its last byte at 0x8000 (marked as the last)."""
        data = bytes(data)
        if not data:
            return
        if len(data) > 1:
            self.write(TX, 0, data[:-1])
        self.write(TX, 0x8000, data[-1:])

    def read_rx(self, max_bytes=32):
        """Pop up to [max_bytes] RX bytes while STATUS says one is available."""
        out = bytearray()
        while len(out) < max_bytes and self.status() & ST_RX_AVAIL:
            out += self.read(RX, 0, 1)
        return bytes(out)

    def read_log(self):
        """Pop every violation-log entry: dicts {ts, loc, kind, pins}, with two contexts also ctx, "A" or "B": the location is that
        context's own, and ts has 31 bits."""
        out, two = [], bool(self.read_csr(TWO) & 0x80)
        while self.status() & ST_VLOG_AVAIL:
            w = _of_le(self.read(VLOG, 0, 6))
            out.append({"ts": w >> 16, "loc": (w >> 10) & 0x3F, "kind": KINDS[(w >> 8) & 3], "pins": w & 0xFF})
            if two:
                out[-1].update(ts=w >> 16 & 0x7FFFFFFF, ctx="B" if w >> 47 else "A")
        return out

    def read_coverage(self, loc, edge, ctx="A"):
        """Coverage {count, min, max, lost} of edge [edge] of location [loc] of a context (engine idle; the image must have been loaded here,
        because the counter's place depends on it). [lost]: the updates of ANY edge that were
        lost since the counters were cleared (255 = 255 or more). Unless it is 0, count, min and max are bounds only."""
        if not self._image:
            raise SpexError("coverage: no image was loaded through this object, so the place of the counters is not known")
        w = _of_le(self.read(COVERAGE, self._image.record(loc, edge, ctx) << 3 | (edge & 1) << 2, 4))
        return {"count": w >> 24, "min": (w >> 12) & 0xFFF, "max": w & 0xFFF, "lost": self.drops()[4]}

    def coverage_report(self, edges):
        """Lines of text for [edges], a list of (location, edge) or (location, edge, context), as Image.edges gives them. The first line always says how many updates were lost."""
        rows = [(e, self.read_coverage(*e)) for e in edges]
        two = self._image and self._image.contexts == 2
        lost = self.drops()[4]
        first = "%s coverage updates lost" % ("255 or more" if lost == 255 else lost)
        if lost:
            first += ": counts, least and greatest times are bounds only"
        return [first] + ["%slocation %d edge %d: count %d, clock %d to %d" % ((e[2] if len(e) > 2 else "A") + ": " if two else "", e[0], e[1], c["count"], c["min"], c["max"])
                          for e, c in rows]

    def clear_coverage(self, records=128):
        """The counters of the first [records] records, two each, and the drop counters, so that [lost] belongs to them."""
        self.drop_clear()
        for entry in range(2 * records):
            self.write(COVERAGE, entry << 2, bytes(4))

    # ---- bit lanes and packet mode ----
    def set_lane(self, lane, div_int=0, div_frac=0, dir=0, clk_pin_en=0, clk_edge=0, code=0, lsb_first=0,
                 readback=0, crc_inv=0, clk_pin=0, data_pin=0, stuff=0, stuff_len=0, crc_width=0, skip=0,
                 len_en=0, crc_resid=0, poly=0, init=0, sync=0, sync_mask=0, frame_bits=0, len_pos=0, len_max=0,
                 ck_en=0, cpol=0, cpha=0, samp_lane=0, samp_dly=0, align=0):
        """Lane configuration bytes 0-23 and, in version 2, 28 (host_spi.ml, space 6). [align]: a receiving
        lane waits for [sync] first; with crc_resid it checks CRC-32 (docs/ENGINE.md, Ethernet align mode)."""
        if align and (not dir or stuff or not sync_mask):
            raise SpexError("align: a receiving lane, no bit stuffing, and a sync_mask that is not 0")
        if align and crc_resid and (poly, init, crc_width, len_pos) != (0x04C11DB7, 0xFFFFFFFF, 0, 0):
            raise SpexError("align with crc_resid checks CRC-32 only: poly 0x04C11DB7, init all ones, crc_width and len_pos 0")
        b = (_le(div_int, 2)
             + bytes([div_frac,
                      dir | clk_pin_en << 1 | clk_edge << 2 | code << 3 | lsb_first << 5 | readback << 6 | crc_inv << 7,
                      clk_pin | data_pin << 3, stuff | stuff_len << 2, crc_width,
                      skip | crc_resid << 6 | len_en << 7])
             + _le(poly, 4) + _le(init, 4) + _le(sync, 2) + _le(sync_mask, 2) + _le(frame_bits, 2)
             + bytes([len_pos, len_max]))
        self._lane_clock[lane] = None if clk_pin_en else "other" if samp_lane else 8 * div_int
        self.write(LANES, 32 * lane, b)
        self._lane_cfg[lane] = b
        self.write(LANES, 32 * lane + 28, bytes([ck_en | cpol << 1 | cpha << 2 | samp_lane << 3 | samp_dly << 4 | align << 7]))

    def lane_status(self, lane):
        s = self.read_csr(LANE0_STATUS + lane)
        return {"done": bool(s & 0x80), "crc_ok": bool(s & 0x40), "sync_hit": bool(s & 0x20),
                "error": bool(s & 0x10), "kind": s & 7}

    def _check_entry(self, n):
        """The start and recover locations in use, with [n] lanes in packet mode."""
        for ctx, loc, recover in self._entry:
            if max(loc, recover) >= self._image.part(ctx)[1]:
                continue  # the chip refuses it: host_err cause 4
            for what, l, most in zip(("start", "recover"), (loc, recover), (self._image.entry_lanes(loc, ctx)[0], self._image.entry_lanes(recover, ctx)[1])):
                if n > most:
                    raise SpexError("%slocation %d as %s location: a table operation can follow too soon with %d packet lanes"
                                    % (ctx + ": " if len(self._entry) == 2 else "", l, what, n))

    def _check_packet_lanes(self, n, at_start=False):
        """The loaded spec's data table operations are spaced for so many lanes in packet mode and no more."""
        if self._image and n > self._image.max_packet_lanes:
            raise SpexError("the spec's table operations are safe with at most %d packet lanes, %d would be on"
                            % (self._image.max_packet_lanes, n))
        if self._image and not at_start:
            self._check_entry(n)  # the locations of the last start
        for lane in (0, 1) if n == 2 else ():
            own = self._lane_clock.get(lane, "not set yet")
            own = self._lane_clock.get(1 - lane, "not set yet") if own == "other" else own
            if own == "not set yet":
                if at_start:
                    raise SpexError("two packet lanes: lane %d's clock is not known, call set_lane first" % lane)
                continue  # start() asks again
            clocks = self._byte_clocks.get(lane) if own is None else own
            if clocks is None:
                raise SpexError("lane %d in packet mode runs on an outside clock beside another packet lane: give clocks_per_byte, the fewest chip clocks one of its bytes takes" % lane)
            if clocks < MIN_BYTE_CLOCKS:
                raise SpexError("two packet lanes, and a byte on lane %d takes %g clocks: below %d the host can be kept out of the store for ever" % (lane, clocks, MIN_BYTE_CLOCKS))

    def set_packet_region(self, lane, start, length, enable=True, clocks_per_byte=None):
        """[clocks_per_byte]: for a lane on an outside clock, the fewest chip clocks one byte takes. Needed when both lanes are in packet mode:
        below 20 the host's own packet access can wait for ever (docs/ENGINE.md, F1.10), so that is refused."""
        regions = {k: v for k, v in self._regions.items() if k != lane}
        self._byte_clocks[lane] = clocks_per_byte
        if enable:
            regions[lane] = (start & 0xFFF, length & 0xFFF)
            self._check_packet_lanes(len(regions))
        self._regions = regions
        self.write(LANES, 32 * lane + 24, _le(start & 0xFFF, 2) + _le((length & 0xFFF) | (0x8000 if enable else 0), 2))

    def packet_write(self, addr, data):
        self.write(PACKET, addr & 0xFFF, data)

    def packet_read(self, addr, n):
        return self.read(PACKET, addr & 0xFFF, n + 1)[1:]  # a dummy byte first

    # ---- the data table (version 3; docs/ENGINE.md, Data table) ----
    def load_table(self, base, data, size=None, read_only=False):
        """Fill the table and switch it on, engine Idle: [size] bytes (a power of two, 16 to 2048; default: the smallest that
        holds [data]) from [base], a multiple of [size] above the spec region and beside the packet regions. The bytes are
        read back and compared, as the image check does not cover them."""
        data = bytes(data)
        if size is None:
            size = 16
            while size < len(data):
                size *= 2
        if size not in (16, 32, 64, 128, 256, 512, 1024, 2048) or len(data) > size:
            raise SpexError("table: %d bytes, size %d: a power of two from 16 to 2048" % (len(data), size))
        end = RECORD * self.read_csr(SPEC_LOCS)
        if base % size or base < end or base + size > 4096:
            raise SpexError("table: %d bytes at %d: a multiple of the size, from %d on, inside 4096" % (size, base, end))
        for lane, (start, length) in self._regions.items():
            if base < start + length and start < base + size:
                raise SpexError("table: overlaps lane %d's packet region" % lane)
        if data:
            self.packet_write(base, data)
            if self.packet_read(base, len(data)) != data:
                raise SpexError("table: read back differs from what was written")
        code = 4
        while 1 << code < size:
            code += 1
        ctl = 0x80 | (0x40 if read_only else 0) | code
        self.write_csr(TBL_BASE, base >> 4, ctl)
        if self.read_csr(TBL_BASE, 2) != bytes([base >> 4, ctl]):
            raise SpexError("table: settings not taken (they can change only while Idle)")

    def table_off(self):
        self.write_csr(TBL_CTL, 0)

    def table_status(self):
        """[late]: since the start a load came too early or a store was lost; [drops]: stores lost (15 = 15 or more)."""
        v = self.read_csr(TBL_STATUS)
        return {"late": bool(v & 0x80), "drops": v & 0x0F}

    def packet_count(self, lane):
        return _of_le(self.read_csr(PKT_CNT + 2 * lane, 2)) & 0xFFF


class MachineSPI:
    """MicroPython transport: machine.SPI(..., polarity=0, phase=0) and a CS pin."""

    def __init__(self, spi, cs):
        self.spi, self.cs = spi, cs
        cs.value(1)

    def xfer(self, data):
        buf = bytearray(len(data))
        self.cs.value(0)
        try:
            self.spi.write_readinto(data, buf)
        finally:
            self.cs.value(1)
        return bytes(buf)
