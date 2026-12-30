#!/usr/bin/env python3
"""Decodes a VCD file (vcd.ml) with sigrok's own decoders.

usage: sigrok.py FILE.vcd NS "decoder:options,stacked decoder" ["annotation filter"]     prints one annotation per line; NS = ns per sample
       sigrok.py --selftest FILE.vcd                                                       the file of try_tools.exe: 48 69 55, and a wrong baud rate must not give that
"""
import subprocess, sys


def decode(vcd, ns, decoder, filt=None):
    # the VCD is in ps; sigrok's downsample counts the file's time units
    r = subprocess.run(["sigrok-cli", "-I", f"vcd:downsample={int(ns) * 1000}", "-i", vcd, "-P", decoder] + (["-A", filt] if filt else []),
                       capture_output=True, text=True, timeout=300)
    if r.returncode or "rror" in r.stderr:
        sys.exit(f"sigrok-cli: exit {r.returncode}: {r.stderr.strip()}")
    return [l.split(": ", 1)[-1] for l in r.stdout.splitlines()]


if __name__ == "__main__":
    a = sys.argv[1:]
    if len(a) == 2 and a[0] == "--selftest":
        good, wrong = (decode(a[1], 25, f"uart:rx=p0:baudrate={b}", "uart=rx-data") for b in (115273, 57600))
        print("right rate:", good, "wrong rate:", wrong)
        sys.exit(good != ["48", "69", "55"] or wrong == good)
    if len(a) not in (3, 4):
        sys.exit(__doc__)
    print("\n".join(decode(*a)))
