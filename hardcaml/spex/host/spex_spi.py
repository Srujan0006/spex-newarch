# SPDX-License-Identifier: Apache-2.0
"""SPI controller on the two bit lanes (version 2; the frozen chip has no clock output): the host side
of the image spi_lane. Lane 0 sends MOSI and makes SCK, lane 1 reads MISO, the engine moves CS.

Both lanes run from the packet store, so the bus runs at up to 10 MHz (clock 40 MHz, [div] 4) while the
host's own SPI port, at most clock / 8, is idle. Pins: uio[0] CS, [1] SCK, [2] MOSI, [3] MISO.

[delay] is the sample delay D, 1 to 8 cycles (docs/ENGINE.md, Lane clock output, has the table). At
[div] 4 use 3 for a device that answers within 2 cycles of the clock edge at the pins, 4 for up to 3.
Tested in RTL simulation only; nothing has been measured on a wire.
"""
import spex_host as sh

ROOM = 1888  # bytes for each direction, above the spec's 5 locations
TX, RX = 320, 320 + ROOM
REGIONS = {0: (TX, ROOM), 1: (RX, ROOM)}
MAX = ROOM - 1  # the sending region stays one byte longer than the frame: a one-byte region sends 0xFF
PIN_SRC, PIN_SRC_HI = 0 << 3 | 1 << 6, 1 << 1  # SCK: 8, lane 0's clock; MOSI: 1, lane 0's data


def lanes(mode=0, div=4, delay=3, div_frac=0, bits=8, lsb_first=0):
    """The settings of both lanes."""
    if not (4 <= div <= 0xFFFF and 1 <= delay <= 8 and 0 <= mode <= 3):
        raise sh.SpexError("mode 0 to 3, div from 4, delay 1 to 8")
    both = dict(div_int=div, div_frac=div_frac, frame_bits=bits, lsb_first=lsb_first)
    return {0: dict(both, data_pin=2, ck_en=1, cpol=mode >> 1, cpha=mode & 1),
            1: dict(both, dir=1, data_pin=3, samp_lane=1, samp_dly=delay - 1)}


class Controller:
    """Image spi_lane, role DRIVE."""

    def __init__(self, chip, image, polls=10000, **settings):
        self.s, self.settings, self.polls = chip, settings, polls
        chip.load(image, polls=polls)
        self._lanes(1)  # before the start: SCK idles at the mode's level when the pin is first driven
        chip.set_pin_src(PIN_SRC, PIN_SRC_HI)
        for lane, (start, length) in REGIONS.items():
            chip.set_packet_region(lane, start, length)
        chip.start(loc=0, role=sh.DRIVE)

    def _lanes(self, n):
        for lane, cfg in lanes(bits=8 * n, **self.settings).items():
            self.s.set_lane(lane, **cfg)

    def transfer(self, data):
        """One CS-low transfer; returns as many bytes as it sends."""
        data = bytes(data)
        if not 1 <= len(data) <= MAX:
            raise sh.SpexError("1 to %d bytes" % MAX)
        self.s.packet_write(TX, data)
        self._lanes(len(data))
        self.s.push_tx(b"\x00")  # the doorbell
        for _ in range(self.polls):
            if self.s.read_rx(1):
                return self.s.packet_read(RX, len(data))
        raise sh.SpexError("the transfer did not end")
