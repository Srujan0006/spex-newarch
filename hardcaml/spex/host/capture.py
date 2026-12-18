# SPDX-License-Identifier: Apache-2.0
"""Record an unknown bus with the chip and write a capture file (2026-12-18).

The image "capture" is one location that watches all 8 pins and takes no edge: in the Check role
every pin change becomes a violation-log entry with its cycle. [record] drains the log (8 entries
deep) until [done]() is true. Then, on a PC:

    dune exec bin/learn.exe -- check CAPTURE IDLE checker.img    (what this bus may do)
    dune exec bin/learn.exe -- play CAPTURE PINS player.img      (drive it back)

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


def write(path, first, changes):
    with open(path, "w") as f:
        f.write("# SPEX capture: cycle, pins\nfirst 0x%02x\n" % first)
        for at, pins in changes:
            f.write("%d 0x%02x\n" % (at, pins))
