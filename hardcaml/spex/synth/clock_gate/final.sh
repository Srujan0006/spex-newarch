#!/bin/bash
# Proves the netlist of a finished layout equal to the clock-gated chip that went in (check.sh proves that one equal to the RTL). Both sides are cut at
# every register bit, clock gate and SRAM; next value, clock, reset and reset value of each, every SRAM input and every pin are compared by ABC. Cell
# functions come from the library's liberty file. usage: [BUGS=1] final.sh GATED.v SYNTH.nl.v FINAL.nl.v [LIBERTY]
set -eu
D=$(cd "$(dirname "$0")" && pwd); W=$(mktemp -d); trap 'rm -rf $W' EXIT
G=$(realpath "$1"); S=$(realpath "$2"); F=$(realpath "$3")
LIB=${4:-$HOME/pdk/ihp/ihp-sg13cmos5l/libs.ref/sg13cmos5l_stdcell/lib/sg13cmos5l_stdcell_typ_1p20V_25C.lib}
CUT='expose -evert t:CUTREG t:sg13cmos5l_lgcp_1 t:RM_IHPSG13_*; opt_clean; select -assert-none t:CUTREG t:sg13cmos5l_* t:RM_IHPSG13_* t:$*ff* t:$_*DFF* t:$*latch*; techmap; opt -fast; abc -g AND; opt_clean; splitnets -ports -format __; rename tt_um_srujan0006_newarch x'
cat > "$W/cut.v" <<'V'
module \$_DFF_PP0_ (input D, C, R, output Q); CUTREG _TECHMAP_REPLACE_ (.C(C), .R(R), .V(1'b0), .D(D), .Q(Q)); endmodule
module \$_DFF_PP1_ (input D, C, R, output Q); CUTREG _TECHMAP_REPLACE_ (.C(C), .R(R), .V(1'b1), .D(D), .Q(Q)); endmodule
module \$_DFF_PN0_ (input D, C, R, output Q); CUTREG _TECHMAP_REPLACE_ (.C(C), .R(~R), .V(1'b0), .D(D), .Q(Q)); endmodule
module \$_DFF_PN1_ (input D, C, R, output Q); CUTREG _TECHMAP_REPLACE_ (.C(C), .R(~R), .V(1'b1), .D(D), .Q(Q)); endmodule
module \$_DFF_P_ (input D, C, output Q); CUTREG _TECHMAP_REPLACE_ (.C(C), .R(1'b0), .V(1'b0), .D(D), .Q(Q)); endmodule
module \$_DFF_N_ (input D, C, output Q); CUTREG _TECHMAP_REPLACE_ (.C(~C), .R(1'b0), .V(1'b0), .D(D), .Q(Q)); endmodule
V
echo '(* blackbox, keep *) module CUTREG (input C, R, V, D, output Q); endmodule' > "$W/box.v"
SR="$D/../../../../test"; SRAM=; for m in RM_IHPSG13_1P_256x64_c2_bm_bist RM_IHPSG13_1P_256x32_c2_bm_bist; do SRAM="$SRAM $SR/$m.v"; done
T=tt_um_srujan0006_newarch
LIBS="read_verilog -lib -DFUNCTIONAL $SRAM; read_liberty -overwrite -ignore_miss_func -ignore_miss_dir $LIB; delete sg13cmos5l_lgcp_1; read_verilog -lib $D/cellbox.v $W/box.v"
SRC="read_verilog $D/../../harden/src/project.v $G"
run() { yosys -p "$2" > "$W/$1.log" 2>&1 || { echo "FAIL: yosys, $1"; grep -B3 ERROR "$W/$1.log"; return 1; }; }
run gold "$LIBS; $SRC; hierarchy -top $T; proc; flatten; hierarchy -purge_lib -top $T; opt_expr; opt_merge; opt_clean; opt_dff; opt_clean; opt -full; dffunmap
  simplemap t:\$*ff*; splitnets; opt_clean; rename -wire t:\$_*DFF*; write_json $W/gold.json; techmap -map $W/cut.v; read_verilog -lib $W/box.v; $CUT; write_blif $W/gold.blif" & a=$!
run hint "$LIBS; $SRC; synth -flatten -nofsm -top $T -run begin:map_gates; techmap; opt -fast -full; write_json $W/hint.json" & b=$!
wait $a; wait $b
compare() { # NETLIST DIR
  mkdir -p "$2"; ln -s "$W"/{gold,hint}.json "$W"/gold.blif "$2"; python3 "$D/final_cut.py" gate "$S" "$1" "$2" || return 1
  yosys -p "$LIBS; read_verilog $2/gate.v; hierarchy -top $T; flatten; hierarchy -purge_lib -top $T; opt_clean; $CUT; write_blif $2/gate.blif" > "$2/log" 2>&1 || { grep ERROR "$2/log"; return 1; }
  python3 "$D/final_cut.py" blif "$2" || return 1
  yosys-abc -c "cec $2/gold2.blif $2/gate2.blif" > "$2/cec" 2>&1; grep -E 'quivalent|EQUIV|Verification failed' "$2/cec" | cut -c1-200; grep -q 'Networks are equivalent' "$2/cec"; }
compare "$F" "$W/ok" || { echo "FAIL: the layout's netlist differs from the chip"; exit 1; }
echo "PASS: the layout's netlist equals the clock-gated chip"
[ -n "${BUGS:-}" ] || exit 0
# BUGS=1 (all) or their names (final_bug.py lists them): planted bugs, two at a time; the comparison itself must find each (another error does not count)
bug() { python3 "$D/final_bug.py" "$F" "$1" "$W/$1.v" > "$W/$1.what"; compare "$W/$1.v" "$W/$1" > "$W/$1.out" 2>&1 || true
  if grep -q 'NOT EQUIVALENT' "$W/$1/cec"; then echo "caught: $(cat "$W/$1.what")"; else echo "NOT CAUGHT: $(cat "$W/$1.what") $(tail -1 "$W/$1.out")"; fi; }
[ "$BUGS" = 1 ] && BUGS=$(python3 "$D/final_bug.py"); L=($BUGS); for ((k = 0; k < ${#L[@]}; k += 2)); do for b in "${L[@]:k:2}"; do bug "$b" & done; wait; done | tee "$W/bugs"
[ "$(grep -c '^caught' "$W/bugs")" = ${#L[@]} ] || { echo 'FAIL: not every planted bug was caught'; exit 1; }
