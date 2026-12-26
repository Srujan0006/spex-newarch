#!/bin/bash
# Replays the chip vectors on the clock-gated chip with the library's own models of the gate cell and the buffers. usage: replay.sh GATED.v [VECTORS]
set -eu
D=$(cd "$(dirname "$0")/../.." && pwd); T=$D/../../test; W=$(mktemp -d); trap 'rm -rf $W' EXIT
ST=$HOME/pdk/ihp/ihp-sg13cmos5l/libs.ref/sg13cmos5l_stdcell/verilog
python3 "$D/synth/gl_cells.py" "$ST/sg13cmos5l_stdcell.v" "$W/all.v" > /dev/null
awk '/^module sg13cmos5l_(lgcp_1|buf_4|buf_8) /{f=1} f{print} /^endmodule/{f=0}' "$W/all.v" > "$W/cells.v"
iverilog -g2012 -DFUNCTIONAL -DVEC="\"$(realpath "${2:-$D/out/vectors_chip.txt}")\"" -o "$W/sim" "$D/out/tb_chip.v" "$D/harden/src/project.v" "$1" "$W/cells.v" "$ST"/*udp*.v \
  "$T"/RM_IHPSG13_1P_256x{64,32}_c2_bm_bist.v "$T/RM_IHPSG13_1P_core_behavioral_bm_bist.v"
vvp -n "$W/sim" | grep -E '^(PASS|FAIL|cycle)' | tee "$W/r"; grep -q '^PASS' "$W/r"
