#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
"""Run an example in simulation.

  python3 host/spex_run.py list
  python3 host/spex_run.py info <name>       the example's README
  python3 host/spex_run.py run <name> --sim

Build first: dune build host/bridge/bridge.exe   (from hardcaml/spex)
On a board, run examples/<name>/example.py under MicroPython instead.
"""
import importlib.util
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import spex_host as sh  # noqa: E402
import spex_sim  # noqa: E402

EXAMPLES = os.path.join(spex_sim.SPEX_DIR, "examples")


def names():
    return sorted(n for n in os.listdir(EXAMPLES) if os.path.isfile(os.path.join(EXAMPLES, n, "example.py")))


def load(name):
    spec = importlib.util.spec_from_file_location("example_" + name, os.path.join(EXAMPLES, name, "example.py"))
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def run_sim(name):
    b = spex_sim.Bridge()
    try:
        return load(name).run(sh.Spex(b), spex_sim.SimIO(b))
    finally:
        b.close()


def main(argv):
    if argv == ["list"]:
        for n in names():
            print("%-9s %s" % (n, load(n).__doc__.split(" See ")[0]))
        return 0
    if len(argv) == 2 and argv[0] == "info" and argv[1] in names():
        with open(os.path.join(EXAMPLES, argv[1], "README.md")) as f:
            print(f.read())
        return 0
    if len(argv) == 3 and argv[0] == "run" and argv[2] == "--sim" and argv[1] in names():
        if not os.path.exists(spex_sim.BRIDGE):
            print("build first: dune build host/bridge/bridge.exe")
            return 2
        ok, detail = run_sim(argv[1])
        print("PASS" if ok else "FAIL", detail)
        return 0 if ok else 1
    print(__doc__)
    return 2


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
