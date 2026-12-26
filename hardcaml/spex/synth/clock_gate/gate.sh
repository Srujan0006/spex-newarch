#!/bin/bash
# Writes the clock-gated version of a chip: the same Verilog with the library's gate cell in front of every enabled register of 8 bits or more,
# one gate for at most 32 bits (load.py prints each gate's load).
# The input (clock enables) stays the source, for simulation, proofs and FPGA. usage: gate.sh IN.v OUT.v [TOP] [MIN] [MAX]
set -eu
D=$(cd "$(dirname "$0")" && pwd)
yosys -q -p "read_verilog -lib $D/cellbox.v; read_verilog $1; hierarchy -top ${3:-spex_chip}; proc; opt_expr; opt_merge; opt_clean; opt_dff; opt_clean
  techmap -D MIN=${4:-8} -D MAX=${5:-32} -map $D/map.v; opt_clean; check -assert; write_verilog -noattr $2"
# parts of one register behind different gates: Verilator calls that several drivers. Every bit has one (check -assert above), so only this rule is off
sed -i '1i /* verilator lint_off MULTIDRIVEN */' "$2"
python3 "$D/mask_buf.py" "$2"
python3 "$D/out_buf.py" "$2"
echo "$2: $(grep -c 'sg13cmos5l_lgcp_1' "$2") clock gates"
