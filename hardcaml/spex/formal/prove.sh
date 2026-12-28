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
CUTS='^f_(cov_(fire|addr)|start_ok|tb_(home|addr|load|store)|cmp_(ptr|ask|tbl)|sw_cnt|fetch_rd|lane[01]_(out|ck)|pkt_push[01]|pkt_pd[01]|pkt_tx_req[01])$'
V=${1:-../out/spex_core.v}
# the default file must be generated from the current sources (scripts/fresh.py)
[ -n "${1:-}" ] || python3 ../scripts/fresh.py out/spex_core.v || exit 2
# P40 (the data table's limits): lanes in packet mode 0, 1, 2; second numbers (a lane may ask again 2 cycles later); what
# is asserted: 0 read, 1 write, 2 read after a store, 3 host, 4 no store lost, 5 no load too early
P40="P40_00_0 P40_00_1 P40_00_2 P40_00_3 P40_00_4 P40_00_5 P40_10_0 P40_10_1 P40_10_2 P40_10_3 P40_11_0 P40_11_1 P40_11_2 P40_11_3 P40_11_4 P40_11_5 P40_20_0 P40_20_1 P40_20_2 P40_20_3 P40_21_0 P40_21_1 P40_21_2 P40_21_3 P40_21_4 P40_21_5"
# P41 (two contexts, rule 24): the same names; 0 read, 1 write, 3 host, 4 no store lost, 5 no load too early
P41="P41_00_0 P41_00_1 P41_10_0 P41_10_1 P41_11_0 P41_11_1 P41_20_0 P41_20_1 P41_21_0 P41_21_1 P41_00_3 P41_00_4 P41_00_5 P41_10_3 P41_10_4 P41_10_5 P41_11_3 P41_11_4 P41_11_5 P41_20_3 P41_20_4 P41_20_5 P41_21_3 P41_21_4 P41_21_5"
# P41_21_3 (the host's 39 clocks, two lanes): undecided at 1800 s by both engines; evidence: formal/port/port_search.sh. P41_21_0 and _1 need 20 minutes each: use T=2400 (2026-12-27)
for g in ${PROPS:-P1 P3 P4 P5 P6 P7 P8 P9 P10 P11 P12 P13 P14 P15 P16 P17_0 P17_1 P17_2 P17_3 P17_4 P17_5 P17_6 P17_7 P18 P19 P20 P21 P22 P23 P24 P25 P26 P27 P28 P29 P30 P31 P32 P33 P51 P34a P34b0 P34b1 P34b2 P34c0 P34c1 P34c2 P34d0 P34d1 P34d2 P34e0 P34e1 P34e2 P34f P34g0 P34g1 P34g2 P34h0 P34h1 P34h2 P34i0 P34i1 P34i2 P34j0 P34j1 P35 P36 P37 P38 P39 $P40 P43 P44a P44b P45 P46 P47 P48 P49 $P41 P50 P52 P53 P54 P55 P56 P57 P58 L4 CHECK_ROLE}; do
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
    # version 4: numbers from formal/port. The host's limit has no starts (S6: its requests never meet one) but in c. With second requests in every 16
    # cycles two lanes can keep the host out for ever; its limit then holds from 20 cycles on (P34_C + 1)
    P34a) w="0 0 0 2 4 6" ;;  P34b*) w="1 0 0 5 10 15" ;;  P34c*) w="1 1 0 9 14 29" ;;  P34d?) w="2 0 0 9 10 29" ;;  P34e?) w="2 1 0 17 27 47" ;;
    P34f) w="0 0 1 2 6 10" ;; P34g?) w="1 0 1 5 15 25" ;; P34h?) w="1 1 1 9 19 49" ;;  P34i?) w="2 0 1 9 19 29" ;;  P34j?) w="2 1 1 17 37 77" ;;
  esac
  case $g in P34??) SEL=${g#P34?} ;; *) SEL=${P34_ONLY:-3} ;; esac
  case $g in P34[ghij]2) PC=19 ;; *) PC=15 ;; esac
  case $g in P34*) set -- $w; D="-DP34 -DP34_C=$PC -DP34_SEL=$SEL -DP34_CTX=$1 -DP34_RST=$2 -DP34_TWO=$3 -DP34_L0=$(($4 - ${TIGHT:-0})) -DP34_L1=$(($5 - ${TIGHT:-0})) -DP34_LH=$(($6 - ${TIGHT:-0}))"
    CUT="$CUT expose -cut spex_core/f_fetch_rd spex_core/f_pkt_push0 spex_core/f_pkt_push1 spex_core/f_pkt_pd0 spex_core/f_pkt_pd1 spex_core/f_pkt_tx_req0 spex_core/f_pkt_tx_req1;" ;; esac
  # P40 (version 3, rule 22): read, write, read after a store, host; least distances (rule 23); with two lanes, after a start: distance, read
  case $g in
    # version 4 (F1.10; lanes at 32 cycles per byte or slower): read, write, read after a store, host; distance after a load, after a store or start; read after a start
    P40_00_*) w="5 5 10 25 7 12 12 10" ;;   P40_10_*) w="10 10 15 20 17 22 22 15" ;;  P40_11_*) w="15 15 20 35 17 22 22 20" ;;
    P40_20_*) w="15 15 20 25 31 36 36 20" ;;  P40_21_*) w="25 25 30 35 31 36 36 30" ;;
  esac
  # one start at any time (the limits include it), except for the host's limit: none of its requests waits when a start comes (S6). The lanes' limits: P34b, c, g, h
  KIND=; case "$g$BMC" in P40_20_3|P40_21_[01235]) KIND=1 ;; esac
  case $g in P40_*) set -- $w; q=${g#P40_}; nt=${q%_*}; TT=${TIGHT:-0}
    case $g in *_3) R=${RST:-0} ;; *) R=${RST:-1} ;; esac
    case $R$nt in 0?0) l0=5 l1=10 ;; 0?1) l0=5 l1=15 ;; 1?0) l0=9 l1=14 ;; 1?1) l0=9 l1=19 ;; esac
    D="-DP40 -DP40_C=${LANEC:-31} -DP40_SEL=${q#*_} -DP40_N=${nt%?} -DP40_TWO=${nt#?} -DP40_RST=$R ${KIND:+-DP40_KIND} -DP40_L0=$l0 -DP40_L1=$l1 -DP40_LR=$(($1 - TT)) -DP40_LW=$(($2 + 4 * R - TT)) -DP40_LS=$(($3 - TT)) -DP40_LX=$((${8:-$3} - TT - ${TIGHTX:-0})) -DP40_LH=$(($4 - TT)) -DP40_D=${DIST:-$5} -DP40_DS=${DISTS:-$6} -DP40_DR=${DISTR:-${7:-$6}}"
    CUT="$CUT expose -cut spex_core/f_fetch_rd spex_core/f_start_ok spex_core/f_tb_home spex_core/f_tb_addr spex_core/f_tb_load spex_core/f_tb_store spex_core/f_cmp_ptr spex_core/f_cmp_ask spex_core/f_cmp_tbl spex_core/f_pkt_push0 spex_core/f_pkt_push1 spex_core/f_pkt_pd0 spex_core/f_pkt_pd1 spex_core/f_pkt_tx_req0 spex_core/f_pkt_tx_req1;" ;; esac
  case $g in
    P44a) D="-DDUAL -DP44=0" ;; P44b) D="-DDUAL -DP44=1" ;; P43|P45) D="-DDUAL -D$g" ;;
    P46|P47|P48|P49) D="-DDUAL -DDUAL_FREE -DCOVW -D$g"; CUT="$CUT expose -cut spex_core/f_cov_fire spex_core/f_cov_addr;" ;;
    # distances in the owner's turns (compiler: Spec.table_distance ~contexts:2), here in clocks; the host's limit
    P41_*) q=${g#P41_}; nt=${q%_*}; R=1; case $g in *_3) R=0 ;; esac
      # distance after a load, after a store, after a start; host; read, read after a store, after a start; write (with a start)
      case $nt in 0?) set -- 6 10 10 19 10 17 15 17 ;; 1?) set -- 11 15 15 29 20 27 25 27 ;; 2?) set -- 16 20 26 39 30 37 50 37 ;; esac
      # k-induction where PDR is undecided at 900 s; the lanes' own limits: with a start P34j, without P34i
      KIND=; case ${P41K-$g} in P41_10_3|P41_11_[35]|P41_2*|1) KIND=1 ;; esac; l0=17 l1=27; [ $R = 1 ] || { l0=9; l1=19; }
      D="-DDUAL -DP41 -DP40_SEL=${q#*_} -DP40_N=${nt%?} -DP40_TWO=${nt#?} -DP40_RST=${RST:-$R} -DP41_C=${LANEC:-31} -DP40_LH=$(($4 - ${TIGHT:-0})) -DP40_D=$((2 * ${DIST:-$1})) -DP40_DS=$((2 * ${DISTS:-$2})) -DP40_DR=$((2 * ${DISTR:-$3})) -DP41_K=${KIND:-0} -DP40_LR=$(($5 - ${TIGHT:-0})) -DP40_LS=$(($6 - ${TIGHT:-0})) -DP40_LX=$(($7 - ${TIGHT:-0})) -DP40_LW=$((${WLIM:-$8} - ${TIGHT:-0})) -DP40_L0=$l0 -DP40_L1=$l1"
      CUT="$CUT expose -cut spex_core/f_fetch_rd spex_core/f_start_ok spex_core/f_tb_home spex_core/f_tb_addr spex_core/f_tb_load spex_core/f_tb_store spex_core/f_cmp_ptr spex_core/f_cmp_ask spex_core/f_cmp_tbl spex_core/f_pkt_push0 spex_core/f_pkt_push1 spex_core/f_pkt_pd0 spex_core/f_pkt_pd1 spex_core/f_pkt_tx_req0 spex_core/f_pkt_tx_req1;"
      # with BMC: the same model, lemmas included, searched by ABC (P41K=0: without the lemmas)
      [ -z "$BMC" ] || KIND= ;;
  esac
  # P20: the TX FIFO's empty flag and head mark become free inputs. The property reads only them, so a proof covers
  # more than the real FIFO does, and a wrong mark after a load from an empty FIFO shows at once, not after the
  # 32-entry FIFO has wrapped (that mutant was undecided at 2400 s until 2026-12-20)
  CG=$CUTS; AB=
  # the port's limits (version 4): the waiting requests are free inputs too, held to the one-cycle contract P51 (-DPORT_ABS). ABS=0: the old way
  case $g in P51) D="-DP51"; CUT="$CUT expose -cut spex_core/f_fetch_rd spex_core/f_tb_home spex_core/f_tb_addr spex_core/f_tb_load spex_core/f_tb_store spex_core/f_cmp_ptr spex_core/f_cmp_ask spex_core/f_cmp_tbl spex_core/f_start_ok spex_core/f_pkt_push0 spex_core/f_pkt_push1 spex_core/f_pkt_tx_req0 spex_core/f_pkt_tx_req1;" ;;
    P34*|P40_*_[0-3]|P41_*_[013]) if [ "${ABS:-1}" = 1 ]; then KIND= AB=1; D="$(echo "$D" | sed 's/-DP40_KIND//; s/-DP41_K=1/-DP41_K=0/') -DPORT_ABS"
      case $g in P34*) CUT="$CUT expose -cut spex_core/f_tb_home spex_core/f_tb_addr spex_core/f_tb_load spex_core/f_tb_store spex_core/f_cmp_ptr spex_core/f_cmp_ask spex_core/f_cmp_tbl spex_core/f_start_ok;" ;; esac
      CUT="$CUT expose -cut spex_core/f_pkt_wv0 spex_core/f_pkt_wv1 spex_core/f_tb_rv spex_core/f_tb_wv spex_core/f_pkt_host_v spex_core/f_sweeping spex_core/f_store_we;"; CG="$CUTS|^f_(pkt_wv[01]|tb_[rw]v|pkt_host_v|sweeping|store_we)\$"; fi ;; esac
  case $g in P54|P56|P57|P58) D="-D$g -DDUAL -DDUAL_FREE" ;; esac
  case $g in P17_?) D="-DP17 -DP17_PIN=${g#P17_}" ;; esac
  XV="spex_core/f_*"
  # P55: every register that exists once per context, by the names the generator gives them (x_v: this turn's context, x_o: the other one)
  if [ $g = P55 ]; then XV="spex_core/f_* spex_core/x_*"
    python3 -I - "$V" > pairs55.svh <<'PY' || { echo "P55         NO PAIRS"; FAILED="$FAILED $g"; continue; }
import re, sys
t = open(sys.argv[1]).read(); w = {n: b for b, n in re.findall(r"^\s*(?:wire|reg) (\[[^\]]*\] )?(x_[vo]\d+);", t, re.M)}
ks = sorted(int(n[3:]) for n in w if n.startswith("x_v") and "x_o" + n[3:] in w)
bits = sum(int(re.match(r"\[(\d+)", w[f"x_v{k}"]).group(1)) + 1 if w[f"x_v{k}"] else 1 for k in ks)
assert len(ks) >= 50 and all(f"x_v{k}" in w for k in range(ks[-1] + 1) if f"x_o{k}" in w), len(ks)
print("`define N55", bits)
print("`define PAIRS55 " + " ".join(f"wire {b}{n};" for n, b in w.items()) + " wire [`N55-1:0] x_v = {" + ", ".join(f"x_v{k}" for k in ks) + "}, x_o = {" + ", ".join(f"x_o{k}" for k in ks) + "};")
PY
    D="-DP55 -DDUAL -DDUAL_FREE pairs55.svh"; fi
  [ $g = P52 ] && D="-DP52 -DDUAL -DDUAL_FREE" && CUT="$CUT expose -cut spex_core/ts_reg spex_core/ts_hi_m1_n;"
  [ $g = P53 ] && CUT="$CUT expose spex_core/ts_reg spex_core/ts_hi_m1_n;"
  [ $g = P20 ] && CUT="$CUT expose -cut spex_core/f_tx_empty spex_core/f_tx_head_mark;" && CG="$CUTS|^f_tx_(empty|head_mark)\$"
  # P14: ABC PDR does not converge (900 s); k-induction (yosys-smtbmc, yices) closes it at
  # small depth with the lemmas in spex_props.sv: a BMC base case of K steps plus the step
  # P18 (R1b) likewise, with its EVAL lemma, at K = 8 (PDR: undecided at 3000 s)
  # P24 likewise, with lemmas on the beat counter
  # P30 (V1) likewise at K = 4: its 32-bit sums are arithmetic, which PDR on gates handles badly
  # P34e2, i2 (the host, two contexts) likewise, one step deeper than the limit: PDR undecided at 1500 s
  # P40_20_3 and P40_21_0, 1, 2, 3, 5 (the data table with two lanes) likewise: PDR undecided at 1500 s
  # P40_21_3 is decided by reachability on the port model (26 minutes: use T=2400); K = 70 is for ABS=0, the whole core
  # P34j2 (two contexts, both restart, second requests; host 77) is undecided, so it is not in the default list: its evidence is the search in formal/port
  # a cut of a net the core does not have cuts nothing, and the property would read a free input (P20, 2026-12-26, BUGS 51)
  gone=; for n in $(printf '%s' "$CUT" | grep -oE 'spex_core/f_[A-Za-z0-9_]+' | sed 's/.*\///' | sort -u); do grep -qw "$n" "$V" || gone="$gone $n"; done
  [ -z "$gone" ] || { printf "%-11s NO SUCH NET:%s\n" "$g" "$gone"; FAILED="$FAILED $g"; continue; }
  # a stale model from an earlier group must never be proved in place of this one
  rm -f model.aig model_$g.smt2
  if [ $g = P14 ] || [ "${g%_?}" = P17 ] || [ $g = P18 ] || [ $g = P24 ] || [ $g = P30 ] || [ $g = P39 ] || [ -n "$KIND$SMT" ]; then
    yosys -q -p "read_verilog -formal $V; ${CUT} expose $XV; read_verilog -sv -formal $D spex_props.sv; prep -top spex_props; flatten; async2sync; dffunmap; opt_clean; setundef -undriven -anyseq; write_smt2 -wires model_$g.smt2" 2> yosys_$g.err || true
    und=$(grep -o 'spex_props\.\\f_[A-Za-z0-9_]*' yosys_$g.err | sed 's/.*\\//' | sort -u | grep -v -E "$CG" | tr '\n' ' ')
    if grep -q "ERROR" yosys_$g.err || [ ! -s model_$g.smt2 ]; then printf "%-11s YOSYS ERROR: %s\n" "$g" "$(grep -m1 'ERROR' yosys_$g.err)"; FAILED="$FAILED $g"; continue; fi
    if [ "${g%_?}" = P17 ]; then KG=${K:-2}; elif [ $g = P18 ]; then KG=${K:-8}; elif [ $g = P41_21_3 ]; then KG=${K:-64}; elif [ "${g#P41}" != $g ]; then KG=${K:-48}; elif [ $g = P39 ]; then KG=${K:-4}; elif [ "${g#P40}" != $g ]; then case $g in P40_21_3) KG=69 ;; P40_21_5) KG=39 ;; *_3) KG=$4 ;; *) KG=33 ;; esac; KG=${K:-$((KG + 1))}; elif [ $g = P30 ]; then KG=${K:-4}; elif [ $SEL = 2 ]; then KG=${K:-$(($6 + 1))}; else KG=${K:-12}; fi
    W=$KG; case $g in P40_21_3|P41_21_3) W=$KG:$KG ;; esac  # only the full window: the shorter ones all fail and take long
    base=; case $g in P41_2[01]_*|P40_21_5) ;; *) base=$(timeout ${T:-900} yosys-smtbmc -s yices -t $KG model_$g.smt2 2>/dev/null | grep -oE "Status: [A-Z]+|Assert failed in [^ ]+ [^ ]+" | tr '\n' ' ') ;; esac
    step=$(timeout ${T:-900} yosys-smtbmc -s yices -i -t $W model_$g.smt2 2>/dev/null | grep -oE "Status: [A-Z]+|Assert failed in [^ ]+ [^ ]+" | tr '\n' ' ')
    # two lanes: the base is too slow for yices (undecided at 2500 s), ABC's bmc3 on the same model with the same lemmas takes 5 to 8 minutes
    case $g in P41_2[01]_*|P40_21_5) if BMC=$((KG + 2)) PROPS=$g sh ./prove.sh "$V" 2>/dev/null | grep -q "no counterexample to depth $((KG + 2))"; then base="bmc3 $((KG + 2)) clocks, Status: PASSED "; fi ;; esac
    printf "%-11s " "$g"
    [ -z "$und" ] || { echo "UNDRIVEN $und(base [$base] step [$step])"; FAILED="$FAILED $g"; continue; }
    # proved only if base and step both end PASSED; a time-out (no output), UNKNOWN or ERROR is not a proof
    case "$base$step" in
      *FAILED*) echo "asserted: base [$base] step [$step]"; FAILED="$FAILED $g" ;;
      *"Status: PASSED"*"Status: PASSED"*) echo "Property proved (k-induction, K=$KG).  base [$base] step [$step]" ;;
      *) echo "UNDECIDED: base [$base] step [$step]"; FAILED="$FAILED $g" ;; esac
    continue
  fi
  yosys -q -p "read_verilog -formal $V; ${CUT} expose $XV; read_verilog -sv -formal $D spex_props.sv; prep -top spex_props; flatten; async2sync; dffunmap; opt_clean; setundef -undriven -anyseq; opt -fast -nosdff -nodffe; techmap; opt -fast -nosdff -nodffe; dffunmap; abc -g AND; opt_clean; write_aiger -zinit model.aig" 2> yosys_$g.err || true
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
  elif [ -n "$AB" ]; then
    # the port alone, about 50 flip-flops: all states with BDDs, and PDR beside it; the first answer counts, either finds a counterexample
    E2=pdr; [ "${TIGHT:-0}" = 0 ] || E2="bmc3 -F 100"   # a limit one lower must fail: search for the counterexample
    M="read_aiger model.aig; fold; strash; scleanup; scorr; dc2; strash"; : > reach.txt; : > pdr.txt
    timeout $((${T:-900} + 60)) yosys-abc -c "$M; reach -B ${BDD:-10000000} -F 1000000 -T ${T:-900}" > reach.txt 2>&1 & p1=$!
    timeout $((${T:-900} + 60)) yosys-abc -c "$M; $E2 -T ${T:-900}" > pdr.txt 2>&1 & p2=$!
    r=; while [ -z "$r" ]; do
      go=; for q in $p1 $p2; do if kill -0 $q 2>/dev/null; then go=1; fi; done
      r=$(grep -hE "Property proved|proved unreachable|was asserted" pdr.txt reach.txt | sed 's/The miter is proved unreachable/Property proved (all states): unreachable/' | tail -1)
      if [ -n "$r" ] || [ -z "$go" ]; then break; fi; sleep 1; done
    kill $p1 $p2 2>/dev/null || true; wait $p1 $p2 2>/dev/null || true; [ -n "$r" ] || r="Property UNDECIDED (${T:-900} s, both engines)."
  else
  r=$(yosys-abc -c "read_aiger model.aig; fold; strash; pdr -T ${T:-900}" 2>&1 | grep -E "Property proved|asserted|Output .* was asserted|failed|UNDECIDED" | tail -1)
  fi
  [ -n "$und" ] && r="UNDRIVEN $und($r)"
  echo "$r"
  case "$r" in *"Property proved"*) ;; *) FAILED="$FAILED $g" ;; esac
done
# exit 1 if any group was not proved
[ -z "$FAILED" ] || { echo "NOT PROVED:$FAILED"; exit 1; }
