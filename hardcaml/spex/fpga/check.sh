#!/bin/sh
# usage: fpga/check.sh   (from anywhere) checks the FPGA build before it goes on a board:
#  1. the chip vectors (out/vectors_chip.txt, recorded from the Hardcaml simulation through the chip's
#     pins) replay on harden/src/project.v + out/spex_chip.v with fpga/sram_fpga.v in place of the IHP
#     SRAM models: the block-RAM stand-ins behave like the macros, cycle for cycle;
#     and fpga/tb_store.v: a read followed directly by a byte write, on both memories, with two planted faults;
#  2. yosys synthesises fpga/spex_fpga_top.v for the common FPGA families and must map the three
#     memories to block RAM; prints the logic and RAM use of each (pick a board with room to spare).
# FAMILIES (default "xilinx ecp5 gowin ice40") picks the synth targets; SYNTH=0 skips step 2.
set -e
HERE=$(cd "$(dirname "$0")/.." && pwd)
W=${WORK:-/tmp/spex_fpga}; mkdir -p "$W"
cd "$HERE"
python3 scripts/fresh.py out/tb_chip.v out/spex_chip.v out/vectors_chip.txt || exit 2
SRC="harden/src/project.v out/spex_chip.v fpga/sram_fpga.v"
iverilog -g2012 -o "$W/simv_fpga" out/tb_chip.v $SRC
(cd out && vvp -n "$W/simv_fpga") | tee "$W/replay.log" | grep -E '^(PASS|FAIL)'
grep -q '^PASS' "$W/replay.log" || { echo "fpga/check.sh: replay FAILED ($W/replay.log)"; exit 1; }
# a read, a byte write in the next cycle and a read in the one after, on the IHP model and on the FPGA memory; then the two planted
# faults (read enable high in the write, whole word written), which both memories must show
M=../../test
for m in "ihp $M/RM_IHPSG13_1P_256x64_c2_bm_bist.v $M/RM_IHPSG13_1P_core_behavioral_bm_bist.v" "fpga fpga/sram_fpga.v"; do
  set -- $m; n=$1; shift
  iverilog -g2012 -DFUNCTIONAL -s tb_store -o "$W/store_$n" fpga/tb_store.v "$@"
  for f in "" +ren=1 +mask=1; do
    r=$(vvp -n "$W/store_$n" $f | grep -E '^(PASS|FAIL)'); echo "$n ${f:-as built}: $r"
    case "$f$r" in PASS*|+*FAIL*) ;; *) echo "fpga/check.sh: store port bench: unexpected result"; exit 1 ;; esac
  done
done
[ "${SYNTH:-1}" = 0 ] && exit 0
for f in ${FAMILIES:-xilinx ecp5 gowin ice40}; do
  yosys -q -l "$W/synth_$f.log" -p "read_verilog $SRC fpga/spex_fpga_top.v; synth_$f -top spex_fpga_top; tee -o $W/stat_$f.txt stat" >/dev/null 2>&1 || { echo "$f: synthesis FAILED ($W/synth_$f.log)"; exit 1; }
  python3 - "$f" "$W/stat_$f.txt" <<'P'
import re, sys
fam, path = sys.argv[1], sys.argv[2]
s = open(path).read()
top = s[s.rfind("=== spex_fpga_top ==="):] if "=== spex_fpga_top ===" in s else s
cells = dict((m.group(1), int(m.group(2))) for m in re.finditer(r"^\s+(\S+)\s+(\d+)\s*$", top, re.M))
ram = {k: v for k, v in cells.items() if re.search(r"RAMB|DP16KD|PDPW16KD|SP16KD|DPB|SDPB|SPX9|SB_RAM|BRAM|RAM", k)}
lut = sum(v for k, v in cells.items() if re.search(r"LUT|TRELLIS_SLICE|SB_LUT4", k))
ff = sum(v for k, v in cells.items() if re.search(r"FD|DFF|TRELLIS_FF|SB_DFF", k))
print(f"{fam:7s} LUTs {lut:6d}  FFs {ff:5d}  RAM {ram if ram else 'NONE (memories not mapped to block RAM)'}")
sys.exit(0 if ram else 1)
P
done
