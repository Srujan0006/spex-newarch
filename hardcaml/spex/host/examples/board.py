# SPDX-License-Identifier: Apache-2.0
"""Shared setup for the examples: an RP2040 or RP2350 (Pico) wired to SPEX on an FPGA (MicroPython).
The Tiny Tapeout demo board has other pins: use board_tt.py there.
SPI0 SCK GP2 -> ui[1], MOSI GP3 -> ui[2], MISO GP4 <- uo[0], CS GP5 -> ui[0]; SCK <= clk / 8 (5 MHz at 40 MHz)."""
from machine import SPI, Pin
import time
import spex_host as sh

# for bringup.py: the Pico pins on chip pins 1 and 3, and (UART, tx, rx) with rx on chip pin 0
PIN1, PIN3 = 7, 6
UART = (0, 0, 1)


def chip(baud=4_000_000):
    spi = SPI(0, baudrate=baud, polarity=0, phase=0, sck=Pin(2), mosi=Pin(3), miso=Pin(4))
    return sh.Spex(sh.MachineSPI(spi, Pin(5, Pin.OUT)))


def io():
    return BoardIO()


class BoardIO:
    """The same methods as host/spex_sim.py's SimIO. The board cannot play the other end of a link, so each
    method that attaches a device says what to connect, and each `seen` method returns None (check with your
    own receiver or logic analyzer). Not yet run on hardware."""

    def image(self, name):
        return sh.Image.from_file(name + ".img")

    def wait(self, cycles):
        time.sleep(cycles / 40_000_000)

    def _say(self, text, seconds=5):
        print(text, "(continuing in %d s)" % seconds)
        time.sleep(seconds)

    def record(self):
        pass

    def idle_lines(self):
        pass

    def loopback(self, out, pin):
        self._say("Wire uio[%d] to uio[%d]." % (out, pin))

    def uart_source(self, pin, baud, data):
        self._say("Now send %r into uio[%d] at %d baud 8N1 (3.3 V)." % (bytes(data), pin, baud), 10)

    def uart_seen(self, pin, baud):
        return None

    def spi_seen(self):
        return None

    def i2c_device(self, addr):
        self._say("Connect an I2C device at address 0x%02x: SCL uio[0], SDA uio[1], with pull-ups." % addr)

    def i2c_source(self, addr, data):
        self.i2c_device(addr)

    def i2c_seen(self):
        return None

    def can_node(self, n):
        self._say("Connect a second CAN node through a transceiver at %d kbit/s on uio[0]." % (40_000 // n))

    def can_send(self, ident, data):
        self._say("Now send CAN id 0x%x data %s from that node." % (ident, bytes(data).hex()), 10)

    def can_seen(self):
        return None

    def usb_send(self, pid, data):
        self._say("Now send a low-speed packet, PID 0x%02x data %s, on D- uio[0] / D+ uio[1]." % (pid, bytes(data).hex()), 10)

    def usb_seen(self):
        return None

    def jtag_tap(self):
        self._say("Connect one JTAG TAP: TCK uio[0], TMS uio[1], TDI uio[2], TDO uio[3].")

    def swd_target(self):
        self._say("Connect one SWD target: SWCLK uio[0], SWDIO uio[1].")

    def debug_seen(self):
        return None

    def eth_send(self, frame):
        self._say("Now send that frame to the receive circuit on uio[2].", 10)

    def eth_seen(self):
        return None
