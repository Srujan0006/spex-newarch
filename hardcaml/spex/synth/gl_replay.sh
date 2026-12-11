#!/bin/bash
# Zero-delay replay of chip vectors on a post-layout netlist (or the RTL), musts plan 1.4.
# usage: synth/gl_replay.sh NETLIST|rtl [VECTORS]   (VECTORS default out/vectors_chip.txt)
# Exits 1 unless the replay prints PASS (2026-12-11; before, a FAIL exited 0).
# NETLIST: a final/nl/*.nl.v (no power pins). Cells: the PDK's Verilog models made
# functional by gl_cells.py; SRAMs: the IHP behavioural models (FUNCTIONAL).
set -eu
HERE=$(cd "$(dirname "$0")/.." && pwd); T=$HERE/../../test
VEC=$(realpath "${2:-$HERE/out/vectors_chip.txt}")
W=$(mktemp -d); ST=$HOME/pdk/ihp/ihp-sg13cmos5l/libs.ref/sg13cmos5l_stdcell/verilog
SRAM="$T/RM_IHPSG13_1P_256x64_c2_bm_bist.v $T/RM_IHPSG13_1P_256x32_c2_bm_bist.v $T/RM_IHPSG13_1P_core_behavioral_bm_bist.v"
if [ "$1" = rtl ]; then
  DUT="$HERE/harden/src/project.v $HERE/out/spex_chip.v"
else
  python3 "$HERE/synth/gl_cells.py" "$ST/sg13cmos5l_stdcell.v" "$W/cells.v" > /dev/null
  DUT="$(realpath "$1") $W/cells.v $(ls "$ST"/*udp*.v 2>/dev/null | tr '\n' ' ')"
fi
iverilog -g2012 -DFUNCTIONAL -DVEC="\"$VEC\"" -o "$W/simv" "$HERE/out/tb_chip.v" $DUT $SRAM 2> "$W/iv.log" \
  || { cat "$W/iv.log" | head; exit 2; }
vvp -n "$W/simv" > "$W/replay.log"
grep -E '^(PASS|FAIL|cycle)' "$W/replay.log" || true
r=0; grep -q '^PASS' "$W/replay.log" || r=1
rm -rf "$W"
exit $r
