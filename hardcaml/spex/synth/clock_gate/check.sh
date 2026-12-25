#!/bin/bash
# Proves the clock-gated chip equal to its source. usage: check.sh SOURCE.v GATED.v
# 1. cell.sv: a gated register is an enabled register (SAT, unbounded by induction). 2. The gated chip with its gates folded back into enables
# (ungate.py) is the source: every register, output and SRAM input compared by ABC.
set -eu
D=$(cd "$(dirname "$0")" && pwd); W=$(mktemp -d); trap 'rm -rf $W' EXIT
SRC=$(realpath "$1"); python3 "$D/ungate.py" "$2" "$W/un.v"
cat > "$W/cell.sby" <<S
[tasks]
prove
cover
[options]
prove: mode prove
cover: mode cover
depth 6
multiclock on
[engines]
smtbmc ${SMT:-z3}
[script]
read -formal cell.sv
prep -top cell_eq
[files]
$D/cell.sv
S
(cd "$W" && sby -f cell.sby 2>&1 | grep -E 'DONE|Assert failed|Unreached' || true) | tee "$W/r"
[ "$(grep -c 'DONE (PASS' "$W/r")" = 2 ] || { echo "FAIL: cell"; exit 1; }
# registers and SRAMs become ports (same names on both sides), so equal logic in front of each one and equal reset values mean equal chips
for v in gold:$SRC gate:$W/un.v; do n=${v%%:*}
  yosys -p "read_verilog ${v#*:}; hierarchy -top spex_chip; rename -hide w:_*_ w:*.* %d; proc; opt_expr; opt_merge; opt_clean; opt_dff; opt_clean; dffunmap
    simplemap t:\$*ff*; splitnets; opt_clean; rename -wire t:\$_*DFF*; techmap -map $D/cut.v; read_verilog -lib $D/cutbox.v
    expose -evert t:CUTREG t:RM_IHPSG13_*; opt_clean; select -assert-none t:CUTREG t:RM_IHPSG13_* t:\$*ff* t:\$_*DFF*
    techmap; opt -fast; abc -g AND; opt_clean; splitnets -ports -format __; rename spex_chip x; write_blif $W/$n.blif" > "$W/$n.log" 2>&1 || tail -3 "$W/$n.log" &
done; wait
grep -h -o '^\.\(inputs\|outputs\).*' "$W/gold.blif" | wc -w | sed 's/$/ ports compared/'
yosys-abc -c "cec $W/gold.blif $W/gate.blif" 2>&1 | tail -3 | tee "$W/cec"
grep -q 'Networks are equivalent' "$W/cec" || { echo "FAIL: chip"; exit 1; }
echo "PASS: the gated chip equals its source"
