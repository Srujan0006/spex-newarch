# SPDX-License-Identifier: Apache-2.0
"""Record an unknown bus with the chip and write a capture file (2026-12-18).

The image "capture" is one location that watches all 8 pins and takes no edge: in the Check role
every pin change becomes a violation-log entry with its cycle. [record] drains the log (8 entries
deep) until [done]() is true. Then, on a PC:

    dune exec bin/learn.exe -- check CAPTURE IDLE checker.img    (what this bus may do)
    dune exec bin/learn.exe -- play CAPTURE PINS player.img      (drive it back)

On a version 2 chip use [record_trace] for a fast bus: the chip stores up to 256 entries itself, at any
speed. The log way has no limit on the length, but the host must keep up.

Load either with spex_host, call set_options(pre_entry=True), and start it as CHECK or DRIVE.
"""
import spex_host as sh


def record(chip, image, done, polls=10000):
    """Returns [(cycle, pins)]; raises if the host read too slowly and lost changes."""
    chip.load(image, polls=polls)
    chip.drop_clear()
    chip.start(loc=0, role=sh.CHECK)
    log = []
    while not done():
        log += chip.read_log()
    chip.stop()
    log += chip.read_log()
    if chip.drops()[3]:
        raise sh.SpexError("%d changes lost: the bus is faster than the host reads the log" % chip.drops()[3])
    return [(e["ts"], e["pins"]) for e in log]


def changes(entries, mask=0xFF):
    """A trace as (levels before the first change, [(cycle, pins)]). A marker only moves the time on."""
    at, last, out = 0, entries[0][1], []
    for delta, pins in entries[1:]:  # the oldest entry's own delta is not used
        at += delta
        if (pins ^ last) & mask:
            out.append((at, pins))
        last = pins
    return entries[0][1], out


def record_trace(chip, image, done, wrap=False, mask=0xFF, polls=10000):
    """Version 2: returns (first levels, [(cycle, pins)]). No SPI traffic until [done]() is true."""
    chip.load(image, polls=polls)
    chip.drop_clear()
    chip.set_trace(True, wrap, mask)
    chip.start(loc=0, role=sh.CHECK)
    while not done():
        pass
    chip.stop()
    entries = chip.read_trace()
    chip.set_trace(False)
    chip.read_log()  # the capture image logs the same changes; drop what is left
    return changes(entries, mask)


def write(path, first, changes):
    with open(path, "w") as f:
        f.write("# SPEX capture: cycle, pins\nfirst 0x%02x\n" % first)
        for at, pins in changes:
            f.write("%d 0x%02x\n" % (at, pins))
