#!/bin/sh
# usage: formal/prove.sh [VERILOG]   prove every property with ABC PDR (unbounded) on
# ../out/spex_core.v (or VERILOG), one property group per run (each block in
# spex_props.sv is guarded by `ifdef P<n>`), so each proof sees only its own cone. P2 is
# the Check-role run (P2 takes about 7 minutes). T = PDR limit per group in seconds;
# PROPS = the groups to run (default: all). L1-L3 (one bit lane) are in prove_lanes.sh.
set -e
cd "$(dirname "$0")"
FAILED=
# the f_ names prove.sh cuts on purpose: free inputs
CUTS='^f_(cov_(fire|addr)|start_ok|tb_(home|addr|load|store)|sw_cnt|fetch_rd|lane[01]_(out|ck)|pkt_push[01]|pkt_pd[01]|pkt_tx_req[01])$'
V=${1:-../out/spex_core.v}
# the default file must be generated from the current sources (scripts/fresh.py)
[ -n "${1:-}" ] || python3 ../scripts/fresh.py out/spex_core.v || exit 2
# P40 (the data table's limits): lanes in packet mode 0, 1, 2; second numbers (a lane may ask again 2 cycles later); what
# is asserted: 0 read, 1 write, 2 read after a store, 3 host, 4 no store lost, 5 no load too early
P40="P40_00_0 P40_00_1 P40_00_2 P40_00_3 P40_00_4 P40_00_5 P40_10_0 P40_10_1 P40_10_2 P40_10_3 P40_11_0 P40_11_1 P40_11_2 P40_11_3 P40_11_4 P40_11_5 P40_20_0 P40_20_1 P40_20_2 P40_20_3 P40_21_0 P40_21_1 P40_21_2 P40_21_3 P40_21_4 P40_21_5"
# P41 (two contexts, rule 24): the same names; 3 host, 4 no store lost, 5 no load too early
P41="P41_00_3 P41_00_4 P41_00_5 P41_10_3 P41_10_4 P41_10_5 P41_11_3 P41_11_4 P41_11_5 P41_20_3 P41_20_4 P41_20_5 P41_21_3 P41_21_4 P41_21_5"
# P41_21_3 (the host's 35 clocks, two lanes) needs K = 64 (the step fails at 48 and 56) and more than an hour: use T=7000 (2026-12-26)
for g in ${PROPS:-P1 P3 P4 P5 P6 P7 P8 P9 P10 P11 P12 P13 P14 P15 P16 P17 P18 P19 P20 P21 P22 P23 P24 P25 P26 P27 P28 P29 P30 P31 P32 P33 P34a P34b P34c P34d P34e0 P34e1 P34e2 P34f P34g P34h P34i0 P34i1 P34i2 P34j0 P34j1 P35 P36 P37 P38 P39 $P40 P43 P44a P44b P45 P46 P47 P48 P49 $P41 L4 CHECK_ROLE}; do
  # P31 (V1): a check of the netlist's wiring, not a model: trace mode reaches no output but its own
  if [ $g = P31 ]; then
    if r=$(./trace_cone.sh "$V" 2>&1); then echo "P31         Property proved (wiring).  $r"; else echo "P31         asserted: $r"; FAILED="$FAILED $g"; fi
    continue
  fi
  # Outside P10/P11 the image-check sweep counter is cut to a free input: the sweep may
  # end on any cycle. This only adds behaviours, so a proof still holds for the design,
  # and counterexamples need not first run the 4097-cycle sweep.
  case $g in P10|P11) CUT= ;; *) CUT="expose -cut spex_core/f_sw_cnt;" ;; esac
  # L4: both lanes' data outputs and clocks (V2) become free inputs at the pin stage
  [ $g = L4 ] && CUT="$CUT expose -input spex_core/f_lane0_out spex_core/f_lane1_out spex_core/f_lane0_ck spex_core/f_lane1_ck;"
  # P14/P15: the lanes' RX pushes and bytes and the TX read requests become free inputs
  # (the props assume a TX request only on a packet TX lane, as tx_req is built)
  case $g in P14|P15) CUT="$CUT expose -cut spex_core/f_pkt_push0 spex_core/f_pkt_push1 spex_core/f_pkt_pd0 spex_core/f_pkt_pd1 spex_core/f_pkt_tx_req0 spex_core/f_pkt_tx_req1;" ;; esac
  # P34 (version 3), the longest wait at the store port: contexts, restarts, a second request after 2 cycles or not, then the limits of
  # ENGINE.md's table (One-cycle byte writes, rule 8). The engine's read is cut too
  D="-D$g"
  case $g in
    P34a) w="0 0 0 2 4 6" ;;  P34b) w="1 0 0 5 6 11" ;;  P34c) w="1 1 0 9 10 15" ;;  P34d) w="2 0 0 9 10 11" ;;  P34e?) w="2 1 0 17 19 29" ;;
    P34f) w="0 0 1 2 6 10" ;; P34g) w="1 0 1 5 11 17" ;; P34h) w="1 1 1 9 15 21" ;;  P34i?) w="2 0 1 9 11 21" ;;  P34j?) w="2 1 1 17 20 41" ;;
  esac
  case $g in P34??) SEL=${g#P34?} ;; *) SEL=${P34_ONLY:-3} ;; esac
  case $g in P34*) set -- $w; D="-DP34 -DP34_SEL=$SEL -DP34_CTX=$1 -DP34_RST=$2 -DP34_TWO=$3 -DP34_L0=$(($4 - ${TIGHT:-0})) -DP34_L1=$(($5 - ${TIGHT:-0})) -DP34_LH=$(($6 - ${TIGHT:-0}))"
    CUT="$CUT expose -cut spex_core/f_fetch_rd spex_core/f_pkt_push0 spex_core/f_pkt_push1 spex_core/f_pkt_pd0 spex_core/f_pkt_pd1 spex_core/f_pkt_tx_req0 spex_core/f_pkt_tx_req1;" ;; esac
  # P40 (version 3, rule 22): read, write, read after a store, host; least distances (rule 23); with two lanes, after a start: distance, read
  case $g in
    P40_00_*) w="5 5 6 11 7 8" ;;   P40_10_*) w="6 6 11 12 13 14" ;;  P40_11_*) w="11 11 12 17 13 14" ;;
    P40_20_*) w="11 11 12 23 25 25" ;;  P40_21_*) w="17 17 18 53 25 25 31 29" ;;
  esac
  # one start at any time (it makes a store that waits wait 4 cycles more: a second FETCH), except for the host's limit: none of its requests waits when a start comes (S6). The lanes' limits: P34b, c, g, h
  KIND=; case "$g$BMC" in P40_20_3|P40_21_[01235]) KIND=1 ;; esac
  case $g in P40_*) set -- $w; q=${g#P40_}; nt=${q%_*}; TT=${TIGHT:-0}
    case $g in *_3) R=${RST:-0} ;; *) R=${RST:-1} ;; esac
    case $R$nt in 0?0) l0=5 l1=6 ;; 0?1) l0=5 l1=11 ;; 1?0) l0=9 l1=10 ;; 1?1) l0=9 l1=15 ;; esac
    D="-DP40 -DP40_SEL=${q#*_} -DP40_N=${nt%?} -DP40_TWO=${nt#?} -DP40_RST=$R ${KIND:+-DP40_KIND} -DP40_L0=$l0 -DP40_L1=$l1 -DP40_LR=$(($1 - TT)) -DP40_LW=$(($2 + 4 * R - TT)) -DP40_LS=$(($3 - TT)) -DP40_LX=$((${8:-$3} - TT - ${TIGHTX:-0})) -DP40_LH=$(($4 - TT)) -DP40_D=${DIST:-$5} -DP40_DS=${DISTS:-$6} -DP40_DR=${DISTR:-${7:-$6}}"
    CUT="$CUT expose -cut spex_core/f_fetch_rd spex_core/f_start_ok spex_core/f_tb_home spex_core/f_tb_addr spex_core/f_tb_load spex_core/f_tb_store spex_core/f_pkt_push0 spex_core/f_pkt_push1 spex_core/f_pkt_pd0 spex_core/f_pkt_pd1 spex_core/f_pkt_tx_req0 spex_core/f_pkt_tx_req1;" ;; esac
  case $g in
    P44a) D="-DDUAL -DP44=0" ;; P44b) D="-DDUAL -DP44=1" ;; P43|P45) D="-DDUAL -D$g" ;;
    P46|P47|P48|P49) D="-DDUAL -DDUAL_FREE -DCOVW -D$g"; CUT="$CUT expose -cut spex_core/f_cov_fire spex_core/f_cov_addr;" ;;
    # distances in the owner's turns (compiler: Spec.table_distance ~contexts:2), here in clocks; the host's limit
    P41_*) q=${g#P41_}; nt=${q%_*}; R=1; case $g in *_3) R=0 ;; esac
      case $nt in 0?) set -- 6 7 11 10 12 ;; 1?) set -- 10 12 21 17 22 ;; 2?) set -- 18 22 35 34 41 ;; esac
      # k-induction where PDR is undecided at 900 s; the lanes' own limits: with a start P34j, without P34i
      KIND=; case ${P41K-$g} in P41_10_3|P41_11_[35]|P41_2*|1) KIND=1 ;; esac; l0=17 l1=20; [ $R = 1 ] || { l0=9; l1=11; }
      D="-DDUAL -DP41 -DP40_SEL=${q#*_} -DP40_N=${nt%?} -DP40_TWO=${nt#?} -DP40_RST=${RST:-$R} -DP41_C=${LANEC:-15} -DP40_LH=$(($3 - ${TIGHT:-0})) -DP40_D=$((2 * ${DIST:-$1})) -DP40_DS=$((2 * ${DISTS:-$2})) -DP40_DR=$((2 * ${DISTR:-$2})) -DP41_K=${KIND:-0} -DP40_LR=$4 -DP40_LS=$5 -DP40_LW=$5 -DP40_L0=$l0 -DP40_L1=$l1"
      CUT="$CUT expose -cut spex_core/f_fetch_rd spex_core/f_start_ok spex_core/f_tb_home spex_core/f_tb_addr spex_core/f_tb_load spex_core/f_tb_store spex_core/f_pkt_push0 spex_core/f_pkt_push1 spex_core/f_pkt_pd0 spex_core/f_pkt_pd1 spex_core/f_pkt_tx_req0 spex_core/f_pkt_tx_req1;"
      # with BMC: the same model, lemmas included, searched by ABC (P41K=0: without the lemmas)
      [ -z "$BMC" ] || KIND= ;;
  esac
  # P20: the TX FIFO's empty flag and head mark become free inputs. The property reads only them, so a proof covers
  # more than the real FIFO does, and a wrong mark after a load from an empty FIFO shows at once, not after the
  # 32-entry FIFO has wrapped (that mutant was undecided at 2400 s until 2026-12-20)
  CG=$CUTS
  [ $g = P20 ] && CUT="$CUT expose -cut spex_core/f_tx_empty spex_core/f_tx_head_mark;" && CG="$CUTS|^f_tx_(empty|head_mark)\$"
  # P14: ABC PDR does not converge (900 s); k-induction (yosys-smtbmc, yices) closes it at
  # small depth with the lemmas in spex_props.sv: a BMC base case of K steps plus the step
  # P18 (R1b) likewise, with its EVAL lemma, at K = 8 (PDR: undecided at 3000 s)
  # P24 likewise, with lemmas on the beat counter
  # P30 (V1) likewise at K = 4: its 32-bit sums are arithmetic, which PDR on gates handles badly
  # P34e2, i2 (the host, two contexts) likewise, one step deeper than the limit: PDR undecided at 1500 s
  # P40_20_3 and P40_21_0, 1, 2, 3, 5 (the data table with two lanes) likewise: PDR undecided at 1500 s
  # P40_21_3 (host, 53 cycles) needs K = 70: at 54 the step fails from a state that cannot be reached. It takes long: use T=7000
  # P34j2 (two contexts, both restart, second requests; host 41) is undecided both ways at 1500 s, so it is not in the default list:
  # run it with PROPS=P34j2. bmc3 finds no longer wait in 45 cycles, and one at 41 with TIGHT=1
  # a cut of a net the core does not have cuts nothing, and the property would read a free input (P20, 2026-12-26, BUGS 51)
  gone=; for n in $(printf '%s' "$CUT" | grep -oE 'spex_core/f_[A-Za-z0-9_]+' | sed 's/.*\///' | sort -u); do grep -qw "$n" "$V" || gone="$gone $n"; done
  [ -z "$gone" ] || { printf "%-11s NO SUCH NET:%s\n" "$g" "$gone"; FAILED="$FAILED $g"; continue; }
  # a stale model from an earlier group must never be proved in place of this one
  rm -f model.aig model_$g.smt2
  if [ $g = P14 ] || [ $g = P18 ] || [ $g = P24 ] || [ $g = P30 ] || [ $g = P39 ] || [ $g = P34e2 ] || [ $g = P34i2 ] || [ $g = P34j2 ] || [ -n "$KIND" ]; then
    yosys -q -p "read_verilog -formal $V; ${CUT} expose spex_core/f_*; read_verilog -sv -formal $D spex_props.sv; prep -top spex_props; flatten; async2sync; dffunmap; opt_clean; setundef -undriven -anyseq; write_smt2 -wires model_$g.smt2" 2> yosys_$g.err || true
    und=$(grep -o 'spex_props\.\\f_[A-Za-z0-9_]*' yosys_$g.err | sed 's/.*\\//' | sort -u | grep -v -E "$CG" | tr '\n' ' ')
    if grep -q "ERROR" yosys_$g.err || [ ! -s model_$g.smt2 ]; then printf "%-11s YOSYS ERROR: %s\n" "$g" "$(grep -m1 'ERROR' yosys_$g.err)"; FAILED="$FAILED $g"; continue; fi
    if [ $g = P18 ]; then KG=${K:-8}; elif [ $g = P41_21_3 ]; then KG=${K:-64}; elif [ "${g#P41}" != $g ]; then KG=${K:-48}; elif [ $g = P39 ]; then KG=${K:-4}; elif [ "${g#P40}" != $g ]; then case $g in P40_21_3) KG=69 ;; *_3) KG=$4 ;; *) KG=33 ;; esac; KG=${K:-$((KG + 1))}; elif [ $g = P30 ]; then KG=${K:-4}; elif [ $SEL = 2 ]; then KG=${K:-$(($6 + 1))}; else KG=${K:-12}; fi
    W=$KG; case $g in P40_21_3|P41_21_3) W=$KG:$KG ;; esac  # only the full window: the shorter ones all fail and take long
    base=; case $g in P41_21_*) ;; *) base=$(timeout ${T:-900} yosys-smtbmc -s yices -t $KG model_$g.smt2 2>/dev/null | grep -oE "Status: [A-Z]+|Assert failed in [^ ]+ [^ ]+" | tr '\n' ' ') ;; esac
    step=$(timeout ${T:-900} yosys-smtbmc -s yices -i -t $W model_$g.smt2 2>/dev/null | grep -oE "Status: [A-Z]+|Assert failed in [^ ]+ [^ ]+" | tr '\n' ' ')
    # P41_21: the base is too slow for yices (undecided at 2500 s), ABC's bmc3 on the same model with the same lemmas takes 5 to 8 minutes
    case $g in P41_21_*) if BMC=$((KG + 2)) PROPS=$g sh ./prove.sh "$V" 2>/dev/null | grep -q "no counterexample to depth $((KG + 2))"; then base="bmc3 $((KG + 2)) clocks, Status: PASSED "; fi ;; esac
    printf "%-11s " "$g"
    [ -z "$und" ] || { echo "UNDRIVEN $und(base [$base] step [$step])"; FAILED="$FAILED $g"; continue; }
    # proved only if base and step both end PASSED; a time-out (no output), UNKNOWN or ERROR is not a proof
    case "$base$step" in
      *FAILED*) echo "asserted: base [$base] step [$step]"; FAILED="$FAILED $g" ;;
      *"Status: PASSED"*"Status: PASSED"*) echo "Property proved (k-induction, K=$KG).  base [$base] step [$step]" ;;
      *) echo "UNDECIDED: base [$base] step [$step]"; FAILED="$FAILED $g" ;; esac
    continue
  fi
  yosys -q -p "read_verilog -formal $V; ${CUT} expose spex_core/f_*; read_verilog -sv -formal $D spex_props.sv; prep -top spex_props; flatten; async2sync; dffunmap; opt_clean; setundef -undriven -anyseq; opt -fast -nosdff -nodffe; techmap; opt -fast -nosdff -nodffe; dffunmap; abc -g AND; opt_clean; write_aiger -zinit model.aig" 2> yosys_$g.err || true
  # an f_ name the core does not drive becomes a free input and proves nothing (P16 and
  # P20 both hit this, 2026-12-06): fail unless it is one of the intentional cuts
  und=$(grep -o 'spex_props\.\\f_[A-Za-z0-9_]*' yosys_$g.err | sed 's/.*\\//' | sort -u | grep -v -E "$CG" | tr '\n' ' ')
  printf "%-11s " "$g"
  # a yosys error (a width mismatch, a syntax error) leaves no model: fail, never skip silently
  # (yosys prints a source error as "<file>:<line>: ERROR: ...", so match ERROR anywhere)
  if grep -q "ERROR" yosys_$g.err || [ ! -s model.aig ]; then echo "YOSYS ERROR: $(grep -m1 'ERROR' yosys_$g.err)"; FAILED="$FAILED $g"; continue; fi
  if [ -n "$BMC" ]; then
    # BMC=<depth> (formal/vacuity.py): search for a counterexample only, never a proof. P5's FIFO mutant: PDR
    # UNDECIDED at 2400 s (Actions) and 10800 s (local) since X1, while ABC bmc3 finds it at frame 33 in 2 s
    b=$(yosys-abc -c "read_aiger model.aig; fold; strash; bmc3 -F $BMC -T ${T:-900}" 2>&1 | grep -E "was asserted|No output asserted|Explored all reachable|Reached|timeout|failed" | tail -1)
    case "$b" in *"was asserted"*) r="counterexample: $b" ;; *"asserted in $BMC frames"*) r="no counterexample to depth $BMC" ;; *"Resource limit reached"*) r="TIMED OUT before depth $BMC (${T:-900} s; last: $b)" ;;
      *"No output asserted"*) r="no counterexample to depth $BMC" ;;
      *"Explored all reachable"*) r="no counterexample: $b" ;;
      *) r="TIMED OUT before depth $BMC (${T:-900} s; last: $b)" ;; esac
  else
  r=$(yosys-abc -c "read_aiger model.aig; fold; strash; pdr -T ${T:-900}" 2>&1 | grep -E "Property proved|asserted|Output .* was asserted|failed|UNDECIDED" | tail -1)
  fi
  [ -n "$und" ] && r="UNDRIVEN $und($r)"
  echo "$r"
  case "$r" in *"Property proved"*) ;; *) FAILED="$FAILED $g" ;; esac
done
# exit 1 if any group was not proved
[ -z "$FAILED" ] || { echo "NOT PROVED:$FAILED"; exit 1; }
