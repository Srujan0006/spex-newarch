#!/bin/sh
# usage: formal/prove_spi.sh [VERILOG]   prove the host SPI properties (spi_props.sv, groups
# S1-S9, F-06) with ABC (signal correspondence, then PDR) on ../out/spex_host_spi.v (or VERILOG). T = PDR limit per group
# in seconds; PROPS = the groups to run (default: all); BMC=<depth> searches for a
# counterexample only (formal/vacuity.py).
set -e
cd "$(dirname "$0")"
FAILED=
V=${1:-../out/spex_host_spi.v}
[ -n "${1:-}" ] || python3 ../scripts/fresh.py out/spex_host_spi.v || exit 2
for g in ${PROPS:-S1 S2 S3 S4 S5 S6 S7 S8 S9}; do
  rm -f model_spi.aig
  yosys -q -p "read_verilog -formal $V; read_verilog -sv -formal -D$g -DS6_MIN=${GAP:-63} -DS6_MIN_REQ=${GAPR:-48} -DS6_HALF=${HALF:-1} ${SLOW:+-DS6_SLOW} spi_props.sv; prep -top spi_props; flatten; async2sync; dffunmap; opt_clean; setundef -undriven -anyseq; opt -fast -nosdff -nodffe; techmap; opt -fast -nosdff -nodffe; dffunmap; abc -g AND; opt_clean; write_aiger -zinit model_spi.aig" 2> yosys_$g.err || true
  printf "%-11s " "$g"
  # a yosys error (a width mismatch, a syntax error) leaves no model: fail, never reuse an old one
  if grep -q "ERROR" yosys_$g.err || [ ! -s model_spi.aig ]; then echo "YOSYS ERROR: $(grep -m1 'ERROR' yosys_$g.err)"; FAILED="$FAILED $g"; continue; fi
  if [ -n "$BMC" ]; then
    b=$(yosys-abc -c "read_aiger model_spi.aig; fold; strash; bmc3 -F $BMC -T ${T:-900}" 2>&1 | grep -E "was asserted|No output asserted|Explored all reachable|Reached|timeout|failed" | tail -1)
    case "$b" in *"was asserted"*) r="counterexample: $b" ;; *"No output asserted"*) r="no counterexample to depth $BMC" ;;
      *"Explored all reachable"*) r="no counterexample: $b" ;; *) r="TIMED OUT before depth $BMC (${T:-900} s; last: $b)" ;; esac
  else
    r=$(yosys-abc -c "read_aiger model_spi.aig; fold; strash; scorr; dc2; pdr -T ${T:-900}" 2>&1 | grep -E "Property proved|asserted|Output .* was asserted|failed|UNDECIDED" | tail -1)
  fi
  echo "$r"
  case "$r" in *"Property proved"*) ;; *) FAILED="$FAILED $g" ;; esac
done
[ -z "$FAILED" ] || { echo "NOT PROVED:$FAILED"; exit 1; }
