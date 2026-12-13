#!/bin/sh
# Local pre-placement timing of spex_core at the slow corner (no wires, no clock tree):
# for comparing RTL changes against a baseline, not for sign-off. Two reports: OpenSTA on
# the raw yosys netlist (<TAG>.rpt; unbuffered, so high-fanout nets dominate), and
# OpenROAD after repair_design buffering (<TAG>.rsz.log; the one to compare). Some
# 128-load decode nets stay unbuffered even there; expect about +-1 ns of resynthesis noise.
# usage: synth/sta/run.sh [VERILOG] [TAG]   (writes synth/sta/<TAG>.rpt)
set -e
cd "$(dirname "$0")"
V=${1:-../../out/spex_core.v}; TAG=${2:-now}
LIB=${PDK_ROOT:-$HOME/pdk}/ihp/ihp-sg13cmos5l/libs.ref/sg13cmos5l_stdcell/lib/sg13cmos5l_stdcell_slow_1p08V_125C.lib
yosys -q -l $TAG.synth.log -p "read_verilog $V; synth -top spex_core -flatten; dfflibmap -liberty $LIB; abc -D 20800 -liberty $LIB; opt_clean; hilomap -hicell sg13cmos5l_tiehi L_HI -locell sg13cmos5l_tielo L_LO; write_verilog -noattr $TAG.v"
cat > $TAG.tcl <<T
read_liberty $LIB
read_verilog $TAG.v
link_design spex_core
create_clock -name clk -period 20.8 [get_ports clock]
set_input_delay 0 -clock clk [delete_from_list [all_inputs] [get_ports clock]]
set_output_delay 0 -clock clk [all_outputs]
report_checks -path_delay max -group_path_count 12 -format end > $TAG.rpt
report_checks -path_delay max -fields {input_pins} -digits 3 >> $TAG.rpt
report_wns >> $TAG.rpt
T
sta -no_splash -exit $TAG.tcl > $TAG.sta.log 2>&1
grep -E "wns|^ *[-0-9.]+ +slack" $TAG.rpt | head -3
TAG=$TAG openroad -no_init -exit rsz.tcl > $TAG.rsz.log 2>&1
echo "after buffering:"; grep -E "slack \(" $TAG.rsz.log | head -1
