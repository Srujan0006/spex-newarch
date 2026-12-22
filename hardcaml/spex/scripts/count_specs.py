#!/usr/bin/env python3
"""Count the protocol specs and how full their locations are: python3 scripts/count_specs.py   (from hardcaml/spex)

Named specs: the different spec names in src/protocols.ml, one per variant (SPI modes, UART parities, SIRC lengths).
A reworked `_v2` spec is not counted again, nor is a spec with a lane receiver added (`with_uart_rx`). Families: the names grouped by protocol (FAMILY).

Edges: from test/coverage.json, the full test run's coverage, for every spec it holds and then for the named
protocol specs alone (the file also holds small specs that only tests use, and planted copies). Versions of one
protocol count separately, locations without edges are not counted, and the file predates held-out round 3 and
the SPI controller for modes 0 to 3.
Exits 1 if a name has no family, or if docs/facts.json disagrees.
"""
import collections
import json
import re
import sys

FAMILY = """a429 can cec dali dht22 dmx dshot em4100 eth10 gpib hd44780 hdlc i2c i2s i3c iso7816 j1850 joybus jtag knx lin
lpc m1553 mdio midi modbus mw nec onewire ppm ps2 qspi quad rc5 rmii10 sd sdi12 sent sirc smbus spacewire spi ssi step
swd uart unio usb_ls usb_pd wiegand ws2812""".split()


def names(src):
    """Every spec's name, with the variants of the ones that build it from parameters."""
    out = set()
    for m in re.finditer(r"\{ name\s*=\s*([^;]*?)\s*; locs|\{ (name)\s*; locs", src):
        x = m[1] or m[2]
        if "sirc%d" in x:
            out |= {"sirc%d_%s%s" % (b, "tx" if "_tx" in x else "monitor", v) for b in (12, 15, 20) for v in ("", "_v2")}
        elif "spi_ctrl_m%d" in x:
            out |= {"spi_ctrl_m%d" % m for m in range(4)}
        elif "qspi_read" in x:
            out |= {"qspi_read_%s%s" % (m, v) for m in ("114", "144") for v in ("", "_v2")}
        elif x.startswith("spec.name ^"):  # with_uart_rx: a spec already counted
            pass
        elif x == "name":  # spi_target
            out |= {"spi_target_mode%d" % m for m in range(4)}
        else:
            found = re.findall(r'"(\w+)"', x)
            assert found, "cannot read the name " + x
            out |= set(found)
    return out


def edges(title, specs):
    per = [collections.Counter(k.split(".")[0] for k in s["counts"]) for s in specs.values()]
    locs, total = sum(map(len, per)), sum(sum(c.values()) for c in per)
    small = sum(1 for c in per for v in c.values() if v <= 2)
    print("%s: %d specs, %d locations with an edge, %.2f edges per location, %.1f %% have one or two, %d specs use at most 32"
          % (title, len(per), locs, total / locs, 100 * small / locs, sum(len(c) <= 32 for c in per)))


def main():
    full = names(open("src/protocols.ml").read())
    base = {re.sub(r"_v2$", "", n) for n in full}
    family = {n: next((f for f in sorted(FAMILY, key=len, reverse=True) if n.startswith(f)), None) for n in base}
    lost = [n for n, f in family.items() if f is None]
    used = set(family.values())
    print("%d protocol families, %d named specs" % (len(used), len(base)))
    cover = json.load(open("test/coverage.json"))["specs"]
    edges("all of coverage.json", cover)
    edges("named protocol specs", {n: s for n, s in cover.items() if n in full})
    facts = json.load(open("../../docs/facts.json"))
    bad = lost or used != set(FAMILY) or (str(len(used)), str(len(base))) != (
        facts["protocol_families"]["value"], facts["named_specs"]["value"])
    if bad:
        print("MISMATCH: no family %s, families without a spec %s, docs/facts.json %s / %s" % (
            lost, sorted(set(FAMILY) - used), facts["protocol_families"]["value"], facts["named_specs"]["value"]))
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
