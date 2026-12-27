#!/bin/bash
# One regression run (musts plan 1.5, 2026-12-09), in order: build, dune test, generate,
# vectors (engine replay, chip replay, group 1's features), reset synchronizer test, root sync check, image folder check, document check, proofs
# (core and lanes), vacuity, mutation. padded: version 3's tests with version 3's entry time (scripts/padded_causes.txt); port_search: the store port's limits. Writes OUT/summary.txt (commit, one line per step)
# and each step's log in OUT; exits 1 if any step failed.
# usage: scripts/regress.sh [OUT]   (default results/<short commit>)
#   MUT_ONLY=<substring>  run only those mutants (the full run takes about 19 h)
#   SKIP="vacuity mutation"  leave steps out (they are listed as SKIPPED in the summary)
set -u
cd "$(dirname "$0")/.."
eval "$(opam env --switch=spex)"
C=$(git rev-parse --short HEAD); D=$(git diff --quiet HEAD -- . && echo "" || echo "+dirty")
O=${1:-results/$C}; mkdir -p "$O"; O=$(cd "$O" && pwd); S=$O/summary.txt; T=$PWD/../../test
echo "commit $C$D, $(date -u +%Y-%m-%dT%H:%MZ)" > "$S"; FAIL=0
step() {  # step NAME COMMAND... ; the step passes if the command exits 0
  local n=$1; shift
  if [[ " ${SKIP:-} " == *" $n "* ]]; then echo "SKIPPED $n" >> "$S"; return; fi
  local t0=$SECONDS; "$@" > "$O/$n.log" 2>&1; local r=$?
  if [ $r = 0 ]; then echo "PASS    $n ($((SECONDS - t0)) s)" >> "$S"; else echo "FAIL    $n (exit $r, $O/$n.log)" >> "$S"; FAIL=1; fi
}
chip_replay() (
  python3 scripts/fresh.py out/tb_chip.v out/spex_chip.v || return 1
  cd out && iverilog -g2012 -DFUNCTIONAL -o simv_chip tb_chip.v ../harden/src/project.v spex_chip.v \
    "$T/RM_IHPSG13_1P_256x64_c2_bm_bist.v" "$T/RM_IHPSG13_1P_256x32_c2_bm_bist.v" "$T/RM_IHPSG13_1P_core_behavioral_bm_bist.v" \
    && vvp -n simv_chip | tee /dev/stderr | grep -q '^PASS'
)
engine_replay() (
  python3 scripts/fresh.py out/tb.v out/spex_sim_top.v || return 1
  cd out && iverilog -g2012 -o simv tb.v spex_sim_top.v && vvp -n simv | tee /dev/stderr | grep -q '^PASS'
)
root_check() {
  cmp -s out/spex_chip.v harden/src/spex_chip.v || { echo "harden/src/spex_chip.v is not out/spex_chip.v"; return 1; }
  (cd ../.. && python3 hardcaml/spex/harden/sync_root.py --check)
}
step build       dune build
step test        timeout 3600 dune test
step padded      bash -c 'python3 -B scripts/padded.py --selftest && python3 -B scripts/padded.py'
step port_search formal/port/port_search.sh
step generate    dune exec bin/gen.exe -- out
step vectors     ./_build/default/test/vectors/vectors.exe "$PWD/out"
step engine_replay engine_replay
step chip_replay chip_replay
step g1_replay   bash -c './_build/default/test/vectors/vectors_g1.exe "$PWD/out" && synth/gl_replay.sh rtl out/vectors_g1.txt'
step pair_replay  bash -c './_build/default/test/vectors/vectors_pair.exe "$PWD/out" && synth/gl_replay.sh rtl out/vectors_pair.txt'
step reset_sync  synth/reset_sync/run.sh
step root_sync   root_check
step images      python3 -B scripts/build_images.py --check
step docs        bash -c 'python3 scripts/check_doc_links.py && python3 scripts/check_doc_links.py --selftest'
step prove       formal/prove.sh
step prove_lanes formal/prove_lanes.sh
step prove_spi   formal/prove_spi.sh
step vacuity     python3 formal/vacuity.py
step mutation    env ${MUT_ONLY:+ONLY=$MUT_ONLY} python3 mutation/mutate.py
# headline numbers
grep -h -oE '[0-9]+/[0-9]+ mutants killed' "$O/mutation.log" 2>/dev/null | sed 's/^/        mutation: /' >> "$S"
grep -c 'Property proved' "$O/prove.log" 2>/dev/null | sed 's/^/        core groups proved: /' >> "$S"
grep -c 'Property proved' "$O/prove_spi.log" 2>/dev/null | sed 's/^/        host SPI groups proved: /' >> "$S"
cat "$S"; exit $FAIL
