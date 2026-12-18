# SPDX-License-Identifier: Apache-2.0
"""10BASE-T frames through SPEX (2026-12-18): the host side of the specs eth10_tx and eth10_rx.

Clock 40 MHz, one direction at a time (one spec is loaded). The frame waits in the chip's packet
store, so a full 1518-byte frame needs no host traffic while it is on the wire. The chip sends
Manchester, the FCS, the link pulses (every 16 ms) and TP_IDL; on receive it stores the raw octets
from the first edge on, and [deframe] here finds the SFD and checks the FCS.

Run it with fetch-ahead off (the library refuses it for these two specs: their enable timing relies
on the 5-cycle entry). Tested in RTL simulation only; nothing has been measured on a wire.

Pins: transmit uio[0] = TD+, uio[1] = TD- ; receive uio[2] = RD (1 for a positive differential,
idle 1). The board needs a transformer and a line driver / receiver.
"""
import spex_host as sh

PREAMBLE = b"\x55" * 7 + b"\xd5"
POLY = 0x04C11DB7
REGION = 320  # the packet region starts above the 5 (or 3) locations of the spec
ROOM = 4096 - REGION
MIN_FRAME, MAX_FRAME = 60, 1514  # octets without the FCS


def fcs(data):
    """802.3's FCS (CRC-32), low octet first as it goes on the wire."""
    return sh._le(sh.crc32(data), 4)


def pad(frame):
    frame = bytes(frame)
    return frame + bytes(max(0, MIN_FRAME - len(frame)))


def crc_init():
    """The lane's CRC start value: the register that the preamble and SFD turn into all ones, so
    the FCS covers the frame only (a CRC register runs backwards as well as forwards)."""
    r = 0xFFFFFFFF
    for byte in reversed(PREAMBLE):
        for k in range(7, -1, -1):  # the wire sends bit 0 first
            fb = r & 1  # the polynomial's bit 0 is 1, so this is the feedback bit
            if fb:
                r ^= POLY
            r = (r >> 1) | ((fb ^ ((byte >> k) & 1)) << 31)
    return r


class Transmitter:
    """Image eth10_tx, role DRIVE."""

    def __init__(self, chip, image, polls=10000):
        self.s = chip
        chip.load(image, polls=polls)
        chip.set_pin_src(3 | 4 << 3)  # TD+ = lane 0 AND enable, TD- = NOT lane 0 AND enable
        chip.set_packet_region(0, REGION, ROOM)
        chip.start(loc=0, role=sh.DRIVE)

    def send(self, frame):
        """Destination address to data, without the FCS; short frames are padded to 60 octets."""
        frame = pad(frame)
        if len(frame) > MAX_FRAME:
            raise sh.SpexError("frame of %d octets, the maximum is %d" % (len(frame), MAX_FRAME))
        wire = PREAMBLE + frame
        self.s.packet_write(REGION, wire)
        self.s.set_lane(0, div_int=4, code=2, lsb_first=1, crc_inv=1, crc_width=32, poly=POLY,
                        init=crc_init(), frame_bits=8 * len(wire))
        self.s.push_tx(b"\x00")  # the doorbell


class Receiver:
    """Image eth10_rx, role DRIVE (it drives no pin)."""

    EOF = 2  # the location that holds a frame until the host acknowledges it

    def __init__(self, chip, image, polls=10000):
        self.s = chip
        chip.load(image, polls=polls)
        chip.set_packet_region(0, REGION, ROOM)
        chip.set_lane(0, dir=1, div_int=4, code=2, lsb_first=1, data_pin=2, frame_bits=0xFFFF)
        chip.start(loc=0, role=sh.DRIVE)

    def ready(self):
        """A frame is complete (the chip also raises IRQ)."""
        return self.s.cur_loc() == self.EOF

    def read(self):
        """The frame without its FCS, or None if it is damaged. Lets the chip take the next one."""
        raw = self.s.packet_read(REGION, self.s.packet_count(0))
        self.s.irq_ack()
        self.s.push_tx(b"\x00")
        return deframe(raw)


def deframe(raw):
    """Raw octets (bit 0 first on the wire) from an unknown bit offset: find the SFD, check the FCS."""
    n = 8 * len(raw)
    v = int.from_bytes(raw, "little")
    start = None
    for k in range(min(n - 8, 80)):  # ...10101011: the first two ones in a row end the SFD
        if (v >> k) & 3 == 3:
            start = k + 2
            break
    if start is None:
        return None
    octets = (n - start) // 8
    data = ((v >> start) & ((1 << (8 * octets)) - 1)).to_bytes(octets, "little")
    # after the last bit the line idles at 1 and the lane may store it: try the ends that fit
    for cut in range(0, 3):
        d = data[:len(data) - cut]
        if len(d) >= MIN_FRAME + 4 and fcs(d[:-4]) == d[-4:]:
            return d[:-4]
    return None
