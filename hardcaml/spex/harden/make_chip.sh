#!/bin/bash
# The chip that is built: out/spex_chip.v with its clock gates, byte-mask buffers and memory output buffers (synth/clock_gate/gate.sh), written to
# harden/src/spex_chip.v. Its first line holds the SHA-256 of the source and of the rest of the file; sync_root.py compares both, without Yosys.
# usage: make_chip.sh           write it, after the proof that it equals the source (check.sh)
#        make_chip.sh --check   build it again and compare (needs the same Yosys version, 0.33 for this file)
set -euo pipefail
H=$(cd "$(dirname "$0")" && pwd); S=$(dirname "$H"); T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
"$S/synth/clock_gate/gate.sh" "$S/out/spex_chip.v" "$T/body.v"
h() { sha256sum "$1" | cut -d' ' -f1; }
{ echo "// Clock-gated by harden/make_chip.sh. source $(h "$S/out/spex_chip.v") rest $(h "$T/body.v")"; cat "$T/body.v"; } > "$T/chip.v"
if [ "${1:-}" = --check ]; then
  cmp -s "$T/chip.v" "$H/src/spex_chip.v" || { echo "harden/src/spex_chip.v is not what make_chip.sh writes from out/spex_chip.v"; exit 1; }
  echo "harden/src/spex_chip.v = the gated out/spex_chip.v"
else
  "$S/synth/clock_gate/check.sh" "$S/out/spex_chip.v" "$T/body.v" | tee "$T/check.log"
  grep -q '^PASS' "$T/check.log"
  cp "$T/chip.v" "$H/src/spex_chip.v"
fi
