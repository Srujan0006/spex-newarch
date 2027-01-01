#!/bin/bash
# Runs the tests of the drawn protocols (d_*.ml) with every cycle replayed on the engine's RTL (fast.ml says how). usage: replay.sh [dune arguments]
set -eu
cd "$(dirname "$0")/.."
B=${SPEX_REPLAY_DIR:-$PWD/_build/replay}; mkdir -p "$B"
dune build ./draw/replay_gen.exe; ./_build/default/draw/replay_gen.exe "$B"
if ! cat "$B/engine_top.v" "$B/ports.h" draw/replay.cpp | sha256sum | cmp -s - "$B/built"; then
  (cd "$B" && verilator --cc --exe --build -O3 -CFLAGS "-O2 -I$B" -Wno-fatal -Wno-lint --top-module engine_top --Mdir "$B/obj" engine_top.v "$OLDPWD/draw/replay.cpp" -o replay > "$B/verilator.log" 2>&1) || { tail "$B/verilator.log"; exit 1; }
  cat "$B/engine_top.v" "$B/ports.h" draw/replay.cpp | sha256sum > "$B/built"
fi
rm -f "$B/cycles"; export SPEX_REPLAY_BIN=$B/obj/replay SPEX_REPLAY_LOG=$B/cycles
dune build @draw/runtest --force "$@" && awk '{ n++; c += $1 } END { printf "replayed on the RTL: %d runs, %d cycles, no difference\n", n, c }' "$B/cycles"
