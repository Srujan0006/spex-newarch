#!/usr/bin/env python3
"""Refuse stale generated files (musts plan 1.2/1.3, 2026-12-09).

usage: scripts/fresh.py OUT [OUT ...]     (paths relative to hardcaml/spex or absolute)

Exits 1, naming the file, if an OUT is missing or older than any source it is generated
from: src/*.ml, bin/*.ml, test/vectors/*.ml (the generator and the vector recorder) and
harden/src/project.v. A proof, a replay or a root sync on such a file checks old RTL.
Fix: dune exec bin/gen.exe -- out (and test/vectors/vectors.exe for the vectors).
Used by formal/prove.sh, formal/prove_lanes.sh, formal/vacuity.py, harden/sync_root.py
and scripts/regress.sh. Set SPEX_ALLOW_STALE=1 to skip (never in a reported run).
"""
import glob, os, sys

HERE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DEPS = ["src/*.ml", "bin/*.ml", "test/vectors/*.ml", "harden/src/project.v"]


def stale(outs):
    deps = [f for g in DEPS for f in glob.glob(os.path.join(HERE, g))]
    newest = max(deps, key=os.path.getmtime)
    t = os.path.getmtime(newest)
    bad = []
    for o in outs:
        p = o if os.path.isabs(o) else os.path.join(HERE, o)
        if not os.path.exists(p):
            bad.append(f"{o}: missing")
        elif os.path.getmtime(p) < t:
            bad.append(f"{o}: older than {os.path.relpath(newest, HERE)}")
    return bad


if __name__ == "__main__":
    if os.environ.get("SPEX_ALLOW_STALE") == "1":
        sys.exit(0)
    bad = stale(sys.argv[1:])
    for b in bad:
        print(f"STALE {b}; run: dune exec bin/gen.exe -- out (and test/vectors/vectors.exe out)", file=sys.stderr)
    sys.exit(1 if bad else 0)
