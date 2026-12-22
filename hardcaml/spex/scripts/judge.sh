#!/bin/sh
# One command for a reviewer: rebuild the chip RTL from the Hardcaml source, check that it is the
# RTL in this repository's Tiny Tapeout project (what the gds workflow hardened), print the hashes
# of every file that went into the chip, and replay the recorded cycles through the chip's pins.
#
# usage: hardcaml/spex/scripts/judge.sh [--gates NETLIST] [--formal]      (from anywhere)
#   --gates NETLIST  also replay through a gate-level netlist (the gds workflow's
#                    gate_level_netlist.v artifact; Tiny Tapeout's GATES=yes run)
#   --formal         also run the formal proofs (about 30 minutes)
# Needs OCaml 5.2 with Hardcaml v0.17 (opam), Icarus Verilog 12, cocotb, and for --formal Yosys
# with yosys-abc, yosys-smtbmc and yices. Exits 1 on the first failed step.
set -e
ROOT=$(cd "$(dirname "$0")/../../.." && pwd)
SPEX="$ROOT/hardcaml/spex"
GATES=; FORMAL=
while [ $# -gt 0 ]; do
  case $1 in --gates) GATES=$(cd "$(dirname "$2")" && pwd)/$(basename "$2"); shift 2 ;; --formal) FORMAL=1; shift ;;
    *) echo "unknown argument $1"; exit 2 ;; esac
done
step() { printf '\n== %s\n' "$1"; }
fail() { echo "FAIL: $1"; exit 1; }

step "commit and tools"
(cd "$ROOT" && git log -1 --format='%H %cd' --date=iso && git status --short | sed 's/^/  modified: /')
ocaml -version 2>/dev/null || true; iverilog -V 2>/dev/null | head -1 || true; yosys -V 2>/dev/null || true

step "rebuild the RTL from the Hardcaml source"
cd "$SPEX"
dune build 2>&1 | tail -20
dune exec bin/gen.exe -- out
./_build/default/test/vectors/vectors.exe "$PWD/out" >/dev/null

step "the generated RTL and vectors are the Tiny Tapeout project's (src/, test/)"
# without the IHP PDK its three SRAM models cannot be compared; the script then says "not checked"
SPEX_ALLOW_STALE=1 python3 harden/sync_root.py --check || fail "the root project differs from what the source generates"
cmp -s out/spex_chip.v harden/src/spex_chip.v || fail "harden/src/spex_chip.v is not the generated out/spex_chip.v"
echo "out/spex_chip.v = harden/src/spex_chip.v, and the root matches"

step "hashes (SHA-256) of the files the chip was built and checked from"
cd "$ROOT"
sha256sum info.yaml src/*.v src/*.sdc src/config.json src/pdn_cfg.tcl test/vectors_chip.txt test/tb.v test/test.py | sed 's/^/  /'
if [ -f test/SHA256SUMS ]; then sha256sum -c --quiet test/SHA256SUMS || fail "a file differs from test/SHA256SUMS"; echo "  all match test/SHA256SUMS"; fi

step "replay through the chip's pins (RTL)"
cd "$ROOT/test"
rm -f results.xml
make -B > replay_rtl.log 2>&1 || { tail -30 replay_rtl.log; fail "RTL replay"; }
grep -E "TESTS=|PASS=|FAIL=" replay_rtl.log | tail -3
grep -q 'failures="0"' results.xml 2>/dev/null || ! grep -q '<failure' results.xml || fail "RTL replay has failures"

if [ -n "$GATES" ]; then
  step "replay through the gate-level netlist"
  cp "$GATES" gate_level_netlist.v
  rm -f results.xml
  make -B GATES=yes > replay_gl.log 2>&1 || { tail -30 replay_gl.log; fail "gate-level replay"; }
  grep -E "TESTS=|PASS=|FAIL=" replay_gl.log | tail -3
  ! grep -q '<failure' results.xml || fail "gate-level replay has failures"
fi

if [ -n "$FORMAL" ]; then
  step "formal proofs"
  cd "$SPEX"
  formal/prove.sh && formal/prove_lanes.sh && formal/prove_spi.sh
fi
printf '\nALL STEPS PASSED\n'
