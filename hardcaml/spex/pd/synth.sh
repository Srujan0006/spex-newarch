#!/bin/bash
# usage: hardcaml/spex/pd/synth.sh <spex_chip.v> <tag>   (run from the repo root)
LIB=${LIB:-$PDK_ROOT/ihp-sg13cmos5l/libs.ref/sg13cmos5l_stdcell/lib/sg13cmos5l_stdcell_slow_1p08V_125C.lib}
yosys -q -l "$2.log" -p "
read_verilog -sv src/RM_IHPSG13_1P_256x64_c2_bm_bist.v src/RM_IHPSG13_1P_256x32_c2_bm_bist.v
blackbox RM_IHPSG13_1P_256x64_c2_bm_bist RM_IHPSG13_1P_256x32_c2_bm_bist
read_verilog -sv $1 src/project.v
synth -flatten -top tt_um_srujan0006_newarch
dfflibmap -liberty $LIB
opt_clean
abc -liberty $LIB
hilomap -hicell sg13cmos5l_tiehi L_HI -locell sg13cmos5l_tielo L_LO
opt_clean
write_json $2.json
tee -o $2.stat stat -liberty $LIB
"
grep -E "Chip area|tiehi|dfrbpq|Number of cells" "$2.stat"
