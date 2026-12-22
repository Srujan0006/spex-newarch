# SPDX-License-Identifier: Apache-2.0
"""The Tiny Tapeout demo board (RP2350) as the host: the same chip() and io() as board.py (Pico and FPGA).
Not tested on hardware. Needs the board's own MicroPython firmware (its `ttboard` package).

    import board_tt, example
    print(example.run(board_tt.chip(), board_tt.io()))

Pin numbers come from the firmware's map, so another board revision keeps working. On demo board v3
(tt-micropython-firmware, gpio_map_dbv3.py, read 2026-12-22): ui[0] CS GP17, ui[1] SCK GP18, ui[2] MOSI GP19,
uo[0] MISO GP33, uio[0..7] GP25-GP32. GP33 is not an SPI receive pin of the RP2350, so this uses SoftSPI.

A deselected design is powered down and loses its state: chip() selects and resets it, and every image must be
loaded again afterwards (spex_host.load verifies it).
"""
import machine
import time
from machine import Pin
import spex_host as sh
from board import BoardIO
from ttboard.demoboard import DemoBoard
from ttboard.pins.gpio_map import GPIOMap

PROJECT = "tt_um_srujan0006_newarch"
CLK_HZ = 40_000_000

# for bringup.main(board_tt): the board pins on chip pins 1 and 3, and (UART, tx, rx) with rx on chip pin 0.
# tx lands on ui[7], which the chip ignores.
PIN1, PIN3 = GPIOMap.UIO1, GPIOMap.UIO3
UART = (1, GPIOMap.UI_IN7, GPIOMap.UIO0)


def chip(baud=500_000):
    tt = DemoBoard.get()
    getattr(tt.shuttle, PROJECT).enable()
    tt.reset_project(True)
    tt.clock_project_PWM(CLK_HZ)
    # an even divider gives a 50 % duty cycle; 120 MHz / 3 would not, and the chip uses both clock edges
    if machine.freq() % (2 * CLK_HZ) or abs(tt.auto_clocking_freq - CLK_HZ) > 1:
        raise sh.SpexError("project clock is %d Hz from a %d Hz system clock" % (tt.auto_clocking_freq, machine.freq()))
    for n in range(8):  # the chip drives these; no pulls, so an open-drain bus sees only its own resistors
        Pin(getattr(GPIOMap, "UIO%d" % n), Pin.IN, None)
    cs = Pin(GPIOMap.UI_IN0, Pin.OUT, value=1)
    spi = machine.SoftSPI(baudrate=baud, polarity=0, phase=0, sck=Pin(GPIOMap.UI_IN1), mosi=Pin(GPIOMap.UI_IN2),
                          miso=Pin(GPIOMap.UO_OUT0))
    time.sleep(0.01)
    tt.reset_project(False)
    time.sleep(0.01)
    return sh.Spex(sh.MachineSPI(spi, cs))


def io():
    return BoardIO()
