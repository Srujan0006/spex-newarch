#!/usr/bin/env python3
"""Build every named image (src/images.ml) into examples/images/ with an index.

  python3 -B scripts/build_images.py           rewrite examples/images/
  python3 -B scripts/build_images.py --check   fail if examples/images/ differs from a rebuild

Run from hardcaml/spex after `dune build`.
"""
import hashlib
import os
import subprocess
import sys
import tempfile

SPEX = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(SPEX, "examples", "images")
EXE = os.path.join(SPEX, "_build", "default", "bin", "image.exe")
CLOCK = "40 MHz"


def build(d):
    """{file name: bytes} of a fresh build, the index included."""
    listing = subprocess.run([EXE, "all", d], check=True, capture_output=True, text=True).stdout
    files, rows = {}, []
    for line in listing.splitlines():
        name, locs, pins = line.split("\t")
        with open(os.path.join(d, name + ".img"), "rb") as f:
            data = f.read()
        files[name + ".img"] = data
        rows.append("| `%s.img` | %s | %s | %s | `%s` |" % (name, locs, CLOCK, pins, hashlib.sha256(data).hexdigest()))
    index = ["# Spec images", "",
             "Built by `scripts/build_images.py` from `src/images.ml`; do not edit by hand. An image holds the",
             "spec only. An image marked \"two contexts\" holds two specs that run on alternate clocks, 20 MHz each. Load it and set the chip up with `host/spex_setup.py`: `spex_setup.load(chip, name)`.",
             "Tested in simulation only.", "",
             "| Image | Locations | Clock | Pins (`uio`) | SHA-256 |", "|---|---|---|---|---|"] + rows
    files["INDEX.md"] = ("\n".join(index) + "\n").encode()
    return files


def current():
    if not os.path.isdir(OUT):
        return {}
    out = {}
    for n in os.listdir(OUT):
        with open(os.path.join(OUT, n), "rb") as f:
            out[n] = f.read()
    return out


def main(argv):
    with tempfile.TemporaryDirectory() as d:
        new = build(d)
    old = current()
    if "--check" in argv:
        bad = sorted(n for n in set(new) | set(old) if new.get(n) != old.get(n))
        for n in bad:
            print("differs: examples/images/%s (%s)" % (n, "missing" if n not in old else "extra" if n not in new else "content"))
        print("%d images, %d differences" % (len(new) - 1, len(bad)))
        return 1 if bad else 0
    os.makedirs(OUT, exist_ok=True)
    for n in set(old) - set(new):
        os.remove(os.path.join(OUT, n))
    for n, data in new.items():
        with open(os.path.join(OUT, n), "wb") as f:
            f.write(data)
    print("wrote %d images and INDEX.md" % (len(new) - 1))
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
