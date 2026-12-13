# SPDX-License-Identifier: Apache-2.0
"""Shared setup for the examples: the RP2040 demo board's SPI wiring (MicroPython).
SPI0 SCK GP2 -> ui[1], MOSI GP3 -> ui[2], MISO GP4 <- uo[0], CS GP5 -> ui[0]; SCK <= clk / 8 (6 MHz at 48 MHz)."""
from machine import SPI, Pin
import spex_host as sh


def chip(baud=4_000_000):
    spi = SPI(0, baudrate=baud, polarity=0, phase=0, sck=Pin(2), mosi=Pin(3), miso=Pin(4))
    return sh.Spex(sh.MachineSPI(spi, Pin(5, Pin.OUT)))
