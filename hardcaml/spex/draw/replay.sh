#!/bin/bash
# Runs the tests of the drawn protocols with every cycle replayed on the engine's RTL (fast.ml says how), each test in its own process.
# usage: replay.sh [d_pick ...]     (without a name: all of them)
set -eu
cd "$(dirname "$0")/.."; command -v dune > /dev/null || eval "$(opam env --switch=spex --set-switch)"
B=${SPEX_REPLAY_DIR:-$PWD/_build/replay}; mkdir -p "$B"
dune build ./draw/replay_gen.exe; ./_build/default/draw/replay_gen.exe "$B"
if ! cat "$B/engine_top.v" "$B/ports.h" draw/replay.cpp | sha256sum | cmp -s - "$B/built"; then
  (cd "$B" && verilator --cc --exe --build -O3 -CFLAGS "-O2 -I$B" -Wno-fatal -Wno-lint --top-module engine_top --Mdir "$B/obj" engine_top.v "$OLDPWD/draw/replay.cpp" -o replay > "$B/verilator.log" 2>&1) || { tail "$B/verilator.log"; exit 1; }
  cat "$B/engine_top.v" "$B/ports.h" draw/replay.cpp | sha256sum > "$B/built"
fi
rm -f "$B/cycles"; export SPEX_REPLAY_BIN=$B/obj/replay SPEX_REPLAY_LOG=$B/cycles
dune build draw/.spex_draw.inline-tests/inline-test-runner.exe
export RUNNER=$PWD/_build/default/draw/.spex_draw.inline-tests/inline-test-runner.exe SRC=$PWD/draw
one() { # a test passes if its process ends well and prints what the file expects
  T=$(mktemp -d); mkdir "$T/draw"; cp "$SRC/$1.ml" "$T/draw"; cd "$T/draw"
  if "$RUNNER" inline-test-runner spex_draw -partition "$1.ml" -only-test "$1.ml:$2" -source-tree-root .. -diff-cmd - > out 2>&1 && { [ ! -e "$1.ml.corrected" ] || cmp -s "$1.ml" "$1.ml.corrected"; }; then echo ok
  else echo "FAILED $1.ml:$2"; cat out; diff "$1.ml" "$1.ml.corrected" | grep '^[<>]' || true; fi
  rm -r "$T"
}
export -f one
[ $# -gt 0 ] || set -- $(cd draw; ls d_*.ml | sed 's/[.]ml$//')
R=$(for p in "$@"; do grep -n '^let%expect_test' "draw/$p.ml" | cut -d: -f1 | sed "s/^/$p /"; done | xargs -P 4 -L 1 bash -c 'one "$0" "$1"')
echo "$R" | grep -v '^ok$' && exit 1
awk -v n="$(echo "$R" | wc -l)" '{ r++; c += $1 } END { printf "%d tests passed; replayed on the RTL: %d runs, %d cycles, no difference\n", n, r, c }' "$B/cycles"
