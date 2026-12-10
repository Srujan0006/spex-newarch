#!/bin/bash
# M2: reset synchronizer test on harden/src/project.v, then its planted bugs (each must FAIL).
set -u
HERE=$(cd "$(dirname "$0")/../.." && pwd); T=$HERE/../../test; W=$(mktemp -d)
sim() { iverilog -g2012 -DFUNCTIONAL -o "$W/s" "$HERE/synth/reset_sync/tb_reset.v" "$1" "$HERE/out/spex_chip.v" \
  "$T/RM_IHPSG13_1P_256x64_c2_bm_bist.v" "$T/RM_IHPSG13_1P_256x32_c2_bm_bist.v" "$T/RM_IHPSG13_1P_core_behavioral_bm_bist.v" 2>/dev/null \
  && vvp -n "$W/s" | grep -E '^(PASS|FAIL: [0-9])' || echo "FAIL: does not build"; }
P=$HERE/harden/src/project.v
echo -n "project.v: "; r=$(sim "$P"); echo "$r"; ok=0; [[ $r == PASS* ]] || ok=1
mut() { sed -e "$2" "$P" > "$W/m.v"; cmp -s "$P" "$W/m.v" && { echo "$1: PATTERN NOT FOUND"; ok=1; return; }
  r=$(sim "$W/m.v"); echo "$1: $r"; [[ $r == FAIL* ]] || ok=1; }
mut "mutant one flop"            's/wire rst_n_s = rst_sync\[1\];/wire rst_n_s = rst_sync[0];/'
mut "mutant synchronous assert"  's/always @(posedge clk or negedge rst_n)/always @(posedge clk)/'
mut "mutant clear from rst_n"    's/\.clear(~rst_n_s)/.clear(~rst_n)/'
mut "mutant pins_hn not reset"   's/pins_hn <= rst_n_s ? uio_in : 8.h00;/pins_hn <= uio_in;/'
rm -rf "$W"; exit $ok
