#!/bin/bash
# Writes the clock-gated version of a chip: the same Verilog with the library's gate cell in front of every enabled register of 8 bits or more.
# The input (clock enables) stays the source, for simulation, proofs and FPGA. usage: gate.sh IN.v OUT.v [TOP] [MIN]
set -eu
D=$(cd "$(dirname "$0")" && pwd)
yosys -q -p "read_verilog $1; hierarchy -top ${3:-spex_chip}; proc; opt_expr; opt_merge; opt_clean; opt_dff; opt_clean
  techmap -D MIN=${4:-8} -map $D/map.v; opt_clean; write_verilog -noattr $2"
echo "$2: $(grep -c 'sg13cmos5l_lgcp_1' "$2") clock gates"
