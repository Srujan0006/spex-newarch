#!/bin/sh
# usage: formal/off_equiv.sh BASE.v [VERILOG]   with the data table off (tbl_en = 0, no write to its settings) the core gives, in every cycle and for every
# input, the outputs of BASE.v, the core before the table (ENGINE.md, Data table, rule 1). For example
#   git show 3a52968:hardcaml/spex/out/spex_core.v > base.v; formal/off_equiv.sh base.v
# Both start with every register at 0, then one cycle of clear: a FIFO's storage after power-up is the same in both, not free.
# TWO=1: the same for two contexts off (Two contexts, rule 1): BASE.v is the core of phase 1 (2588099), dual = 0, cov_wait = 0 and no write to CSRs 0x50
# to 0x52; the other settings of B are free inputs, and the table's inputs are those of both cores. TBL_EN=1 with TWO=1 frees dual and cov_wait as the control: with IV=1 BMC=20
# a difference must show.
# SELF=1 (version 4): the bases above have version 3's record, so version 4 cannot equal them. Instead the core is compared with itself (BASE.v = VERILOG):
# table and second context are off in both, every other setting of the two is 0 in one and free in the other. So what is off changes nothing.
# The writes of base_b and main_b are the same free inputs in both. SELF=2 is the control: dual is 1 in both, then B's settings must show (BMC=20 IV=1).
# SELF=3 (F1.10, the host kept out of the store): BASE.v = VERILOG again, and in one copy the host never gets the store port. Every output but its own packet
# results and host_err is the same in every cycle, so stop, start, the status registers and the CSRs do not depend on it.
# CTL=1 with SELF=3 is its control: stop is made to wait while the host's request waits, and a difference must show (IV=1 BMC=30 PRE=strash).
# SELF=4 (F2): BASE.v is the core of stage 1 (e643db7) with FIFOs of 16 bytes (data_fifo_depth, src/engine.ml). Every input and output is the same, and
# every output must be, in every cycle, for every store without policy 3: where a word that an engine or host read brings from an even address (a
# record's first word) has policy 3, both cores get policy 2 instead. PRE="scorr -F 10; dc2;" is needed. CTL=1 with SELF=4 leaves policy 3 in: then a difference must show (IV=1 BMC=30 PRE=strash).
# SELF=5 (F3): BASE.v is the core of stage 2 (8dece36). With alt_a, alt_b, out_sel and wire_own 0 every output that both have is the same in every cycle, and
# uo_on and uo_val are 0. ui_in is free. PRE="scorr -F 10; dc2;". CTL=1 frees out_sel: then a difference must show (IV=1 BMC=30 PRE=strash).
# SELF=6 (F3.2, F3.8): BASE.v = VERILOG. The same stream on ui[3..7] with alt = 1 and on uio with alt = 0: for any choice of the pins 0 to 4 (a constant), with other
# levels on the inputs not in use, every output is the same, the lanes' with them. Trace mode is off (it records uio) and the falling-edge samples are the same in both.
# CTL=1: ui[3] has the opposite level: then a difference must show.
# Exit code 1 unless proved. TBL_EN=1 leaves the table's inputs free: then it must not be proved. That is a weak control: a real difference needs a loaded
# spec and a start, which the search does not reach in 40 cycles (undecided). Strong control: with a planted bug in the host's grant (it waits for the
# table's request) a difference shows in cycle 2 (run without scorr and dc2).
set -e
B=$(readlink -f "$1"); V=$(readlink -f "${2:-$(dirname "$0")/../out/spex_core.v}"); cd "$(dirname "$0")"; D=$(mktemp -d); trap '[ -n "$KEEP" ] && cp "$D/m.aig" "$KEEP"; rm -r "$D"' EXIT
sed 's/\bspex_core\b/spex_base/g' "$B" > "$D/base.v"
[ "${SELF:-0}" != 3 ] || { grep -q "assign f_pkt_gh = " "$D/base.v" || { echo "no f_pkt_gh"; exit 1; }; sed -i "s/assign f_pkt_gh = .*;/assign f_pkt_gh = 1'b0;/" "$D/base.v"; }
if [ "${CTL:-0}" = 1 ] && [ "${SELF:-0}" = 3 ]; then  # the control: stop waits while the host's request waits, so the outputs do depend on it
  sed -E "s/(assign _[0-9]+ = )host_stop;/\\1host_stop \& ~f_pkt_host_v;/" "$V" > "$D/ctl.v"; ! cmp -s "$V" "$D/ctl.v" || exit 1; V="$D/ctl.v"
  sed -i -E "s/(assign _[0-9]+ = )host_stop;/\\1host_stop \& ~f_pkt_host_v;/" "$D/base.v"; fi
python3 -I - "$D/base.v" "$V" "${TBL_EN:-0}" "${TWO:-0}" "${SELF:-0}" "${CTL:-0}" > "$D/miter.sv" <<'P'
import re, sys
def ports(f, m):
    t = open(f).read(); t = t[t.index(f"module {m} "):]; t = t[:t.index("endmodule")]
    return {k: re.findall(rf"^\s*{k}\s+(\[[^\]]*\])?\s*(\w+)\s*;", t, re.M) for k in ("input", "output")}
b, n = ports(sys.argv[1], "spex_base"), ports(sys.argv[2], "spex_core")
free = sys.argv[3] == "1"
extra = [p for p in n["input"] if p not in b["input"]]; more = [p for p in n["output"] if p not in b["output"]]
two = sys.argv[4] == "1"
new_in = ("host_dual", "host_halt_both", "host_cov_wait", "host_role_b", "host_start_loc_b", "host_recover_loc_b", "host_own", "host_owners", "host_two_we")
new_out = ("st_busy", "st_running_b", "st_halted_viol_b", "st_accepting_b", "st_in_entry_b", "st_cur_loc_b", "st_own_err", "st_own_err_what")
is_new = lambda x, l, p: x in l or (not two and x.startswith(p))
assert int(sys.argv[5]) in (5, 6) or all(is_new(p[1], new_in, "host_tbl_") for p in extra) and all(is_new(p[1], new_out, "st_tbl_") for p in more), (extra, more)
self_ = int(sys.argv[5])
F3 = ("host_alt_a", "host_alt_b", "host_out_sel", "host_wire_own", "ui_in")
if self_ in (5, 6):
    ctl = sys.argv[6] == "1"
    if self_ == 5: assert sorted(x for _, x in extra) == sorted(F3) and sorted(x for _, x in more) == ["uo_on", "uo_val"], (extra, more)
    ins = [p for p in n["input"] if p[1] not in ("clock", "clear") + F3 + (("pins_in", "host_trace_en") if self_ == 6 else ())]
    outs = [p for p in b["output"]]
    if self_ == 5:
        news = [("[15:0]", "host_out_sel")] if ctl else []
        print("module miter(input clock, input [4:0] ui_in" + "".join(f", input {w} {x}" for w, x in ins + news) + ");")
    else:
        # m: which of the pins 0 to 4 come from ui in the second copy; s: the stream; g, h: levels on the inputs that are not in use
        print("module miter(input clock, input [4:0] m, input [7:0] s, input [4:0] g, input [4:0] h, input [2:0] a5, input [2:0] b5, input [15:0] host_out_sel, input [2:0] host_wire_own" + "".join(f", input {w} {x}" for w, x in ins) + ");")
        print("reg [4:0] mq; always @(posedge clock) if (init) mq <= m;")
    print("reg init = 1'b1; always @(posedge clock) init <= 1'b0; wire clear = init;")
    for w, x in outs: print(f"wire {w} b_{x}; wire {w} n_{x};")
    if self_ == 5: print("wire [3:0] n_uo_on, n_uo_val;")
    for m, t in (("spex_base", "b"), ("spex_core", "n")):
        c = [f".{x}({x})" for _, x in ins] + [".clock(clock), .clear(clear)"] + [f".{x}({t}_{x})" for _, x in outs]
        if self_ == 5 and t == "n":
            c += [".ui_in(ui_in), .host_alt_a(8'd0), .host_alt_b(8'd0), .host_wire_own(3'd0)", ".host_out_sel(" + ("host_out_sel" if ctl else "16'd0") + ")", ".uo_on(n_uo_on), .uo_val(n_uo_val)"]
        if self_ == 6:
            c += [".host_trace_en(1'b0), .host_out_sel(host_out_sel), .host_wire_own(host_wire_own)"]
            c += [".pins_in(s), .ui_in(g), .host_alt_a({a5, 5'd0}), .host_alt_b({b5, 5'd0})"] if t == "b" else \
                 [".pins_in({s[7:5], (s[4:0] & ~mq) | (h & mq)}), .ui_in((s[4:0]" + (" ^ 5'd1" if ctl else "") + " & mq) | (g & ~mq)), .host_alt_a({a5, mq}), .host_alt_b({b5, mq})"]
        print(f"{m} {t}(" + ", ".join(c) + ");")
    print("always @* if (!init) assert ({" + ", ".join("b_" + x for _, x in outs) + "} == {" + ", ".join("n_" + x for _, x in outs) + "});")
    if self_ == 5 and not ctl: print("always @* assert ({n_uo_on, n_uo_val} == 8'd0);")
    print("endmodule"); print(f"{len(outs)} outputs compared", file=sys.stderr); sys.exit()
if self_:
    if self_ == 4:
        assert all(sorted(b[k]) == sorted(n[k]) for k in b), "the ports differ"
        ins = [p for p in n["input"] if p[1] not in ("clock", "clear")]
        print("module miter(input clock" + "".join(f", input {w} {x}" for w, x in ins) + ");")
        print("reg init = 1'b1; always @(posedge clock) init <= 1'b0; wire clear = init;")
        for w, x in n["output"]: print(f"wire {w} b_{x}; wire {w} n_{x};")
        print("reg first = 1'b0; always @(posedge clock) if (n_ram_rec_re) first <= ~n_ram_rec_addr[0];")
        print("wire [127:0] rd = {ram_rec_rdata[127:51], ram_rec_rdata[50], ram_rec_rdata[49] & ~(first & ram_rec_rdata[50] & " + ("1'b0" if sys.argv[6] == "1" else "1'b1") + "), ram_rec_rdata[48:0]};")
        for m, t in (("spex_base", "b"), ("spex_core", "n")):
            print(f"{m} {t}(" + ", ".join([f".{x}({'rd' if x == 'ram_rec_rdata' else x})" for _, x in ins] + [".clock(clock), .clear(clear)"] + [f".{x}({t}_{x})" for _, x in n["output"]]) + ");")
        print("always @* if (!init) assert ({" + ", ".join("b_" + x for _, x in n["output"]) + "} == {" + ", ".join("n_" + x for _, x in n["output"]) + "});")
        print("endmodule"); print(f"{len(n['output'])} outputs compared", file=sys.stderr); sys.exit()
    if self_ == 3:
        # the host never gets the store port in one copy (its grant is tied to 0): only its own packet access may show it
        ins = [p for p in n["input"] if p[1] not in ("clock", "clear")]
        own = ("st_pkt_busy", "st_pkt_rdata", "st_host_err", "st_host_err_cause"); port = [x for _, x in n["output"] if x.startswith("ram_rec_")]
        assert len(port) == 5 and all(any(o == x for _, x in n["output"]) for o in own)
        print("module miter(input clock" + "".join(f", input {w} {x}" for w, x in ins) + ");")
        print("reg init = 1'b1; always @(posedge clock) init <= 1'b0; wire clear = init;")
        for w, x in n["output"]: print(f"wire {w} b_{x}; wire {w} n_{x};")
        for m, t in (("spex_base", "b"), ("spex_core", "n")):
            print(f"{m} {t}(" + ", ".join([f".{x}({x})" for _, x in ins] + [".clock(clock), .clear(clear)"] + [f".{x}({t}_{x})" for _, x in n["output"]]) + ");")
        same = [x for _, x in n["output"] if x not in own and x not in port]
        cat = lambda t, l: "{" + ", ".join(f"{t}_{x}" for x in l) + "}"
        print(f"always @* if (!init) assert ({cat('b', same)} == {cat('n', same)});")
        # the engine's, the lanes' and the table's accesses are the same ones; a cycle that the host uses is free in the other copy
        ctl = ["ram_rec_re", "ram_rec_we", "ram_rec_addr"]; dat = [x for x in port if x not in ctl]; assert len(dat) == 2
        print(f"always @* if (!init && (b_ram_rec_re || b_ram_rec_we)) assert ({cat('b', ctl)} == {cat('n', ctl)});")
        print(f"always @* if (!init && b_ram_rec_we) assert ({cat('b', dat)} == {cat('n', dat)});")
        print("endmodule"); print(f"{len(same)} outputs compared, not {' '.join(own)}", file=sys.stderr); sys.exit()
    off = ("host_dual", "host_cov_wait", "host_two_we", "host_tbl_en", "host_tbl_we")
    of_b = [p for p in n["input"] if p[1] not in off and (p[1] in new_in or p[1].startswith("host_tbl_") or p[1] == "host_stress_mode_b")]
    ins = [p for p in n["input"] if p[1] not in ("clock", "clear") + off and p not in of_b]
    print("module miter(input clock" + "".join(f", input {w} {x}" for w, x in ins + of_b) + ");")
    print("reg init = 1'b1; always @(posedge clock) init <= 1'b0; wire clear = init;")
    for w, x in n["output"]: print(f"wire {w} b_{x}; wire {w} n_{x};")
    for m, t, f in (("spex_base", "b", False), ("spex_core", "n", True)):
        print(f"{m} {t}(" + ", ".join([f".{x}({x})" for _, x in ins] + [".clock(clock), .clear(clear)"] + [f".{x}({x if f else 0})" for _, x in of_b]
              + [f".{x}({1 if self_ == 2 and x == 'host_dual' else 0})" for x in off] + [f".{x}({t}_{x})" for _, x in n["output"]]) + ");")
    print("always @* if (!init) assert ({" + ", ".join("b_" + x for _, x in n["output"]) + "} == {" + ", ".join("n_" + x for _, x in n["output"]) + "});")
    print("endmodule"); print(f"{len(n['output'])} outputs compared; free on one side: {' '.join(x for _, x in of_b)}", file=sys.stderr); sys.exit()
# tied to 0: what turns the new part on; the rest of its settings are free
tied = [p for p in extra if not free and (p[1] in ("host_dual", "host_cov_wait", "host_two_we") or p[1].startswith("host_tbl_"))]
extra_free = [p for p in extra if p not in tied]
assert all(p in n[k] for k in b for p in b[k])
ins = [p for p in b["input"] if p[1] not in ("clock", "clear")]
print("module miter(input clock" + "".join(f", input {w} {x}" for w, x in ins + extra_free) + ");")
print("reg init = 1'b1; always @(posedge clock) init <= 1'b0; wire clear = init;")
for w, x in b["output"]: print(f"wire {w} b_{x}; wire {w} n_{x};")
for w, x in more: print(f"wire {w} n_{x};")
c = lambda t: ", ".join([f".{x}({x})" for _, x in b["input"]] + [f".{x}({t}_{x})" for _, x in b["output"]])
print(f"spex_base b({c('b')});")
print(f"spex_core n({c('n')}, " + ", ".join(f".{x}({x if (_, x) in extra_free else 0})" for _, x in extra) + "".join(f", .{x}(n_{x})" for _, x in more) + ");")
print("always @* if (!init) assert ({" + ", ".join("b_" + x for _, x in b["output"]) + "} == {" + ", ".join("n_" + x for _, x in b["output"]) + "});")
if two: print("always @* if (!init) assert (n_st_busy == n_st_running && {n_st_running_b, n_st_halted_viol_b, n_st_accepting_b, n_st_in_entry_b, n_st_cur_loc_b, n_st_own_err, n_st_own_err_what} == 0);")
print("endmodule"); print(f"{len(b['output'])} outputs compared, {len(ins)} inputs", file=sys.stderr)
P
cp "$V" "$D/new.v"; cd "$D"; V=new.v
if [ -n "$IV" ]; then for f in base.v new.v; do
  # IV=1, for the control: image_valid reads 1 in both cores, so that a start is within reach of a short search (the sweep takes 256 cycles)
  n=$(grep -oE "assign st_image_valid = \w+" $f | sed 's/.*= //'); grep -qE "^ *reg $n;" $f || { echo "  image_valid is not a register in $f"; exit 1; }
  sed -i -E "/^ *(reg|wire) |^ *$n <=/! s/\b$n\b/1'b1/g" $f
done; fi
if [ "${TWO:-0}" = 1 ] || [ "${SELF:-0}" = 4 ] || [ "${SELF:-0}" = 5 ]; then
  # The two cores keep timestamp - 1 in registers of different widths, and provers on gates handle that sum badly. So first, in each core, the register
  # is the timestamp's upper bits - 1 (one step of induction), then the cores are compared with that value in the register's place.
  for f in base.v new.v; do
    m=$(grep -m1 -oE '^module spex_(base|core)' $f | cut -c8-); w=$(grep -m1 -oE 'reg \[[0-9]+:0\] ts_hi_m1_n' $f | grep -oE '[0-9]+' | head -1); lo=$((31 - w))
    # the second round is the control: the same lemma with - 2 must fail
    for c in 1 2; do
      sed "s/^endmodule/reg lem_i = 1; always @(posedge clock) lem_i <= 0; always @* if (lem_i) assume (clear); always @* if (!lem_i) assert (ts_hi_m1 == ts_reg[31:$lo] - 2'd$c);\nendmodule/" $f > lem.v
      yosys -p "read_verilog -sv -formal lem.v; prep -top $m; flatten; async2sync; dffunmap; chformal -assume -early; opt_clean; write_smt2 -wires lem.smt2" > y.log 2>&1 || { grep -m1 ERROR y.log; exit 1; }
      ! grep -q "implicitly declared" y.log || { echo "  the lemma names a signal that does not exist"; exit 1; }
      ok=1; for i in "" -i; do yosys-smtbmc -s yices $i -t 3 lem.smt2 | grep -qi "Status: passed" || ok=2; done
      [ $ok = $c ] || { echo "  lemma: wrong result in $f, round $c"; exit 1; }
    done
    grep -q 'assign ts_hi_m1 = ~ ts_hi_m1_n;' $f; sed -i "s/assign ts_hi_m1 = ~ ts_hi_m1_n;/assign ts_hi_m1 = ts_reg[31:$lo] - 1'b1;/" $f
  done
  echo "  lemma on the timestamp's register proved in both cores, its control fails"
fi
yosys -q -p "read_verilog base.v $V; read_verilog -sv -formal miter.sv; prep -top miter; flatten; async2sync; dffunmap; opt_clean; setundef -undriven -anyseq; memory_map; opt -fast -nosdff -nodffe; techmap; opt -fast -nosdff -nodffe; dffunmap; abc -g AND; opt_clean; setundef -init -zero; write_aiger -zinit m.aig" > y.log 2>&1 || { grep -m1 ERROR y.log; exit 1; }
r=$(yosys-abc -c "read_aiger m.aig; fold; strash; print_stats; ${PRE:-scorr; dc2;} print_stats; ${BMC:+bmc3 -F $BMC;} pdr -T ${T:-900}" 2>&1 | grep -E "i/o|proved|asserted|UNDEC|No output" | sed 's/^/  /')
echo "$r"
case "$r" in *"asserted in"*) exit 1 ;; *"Property proved"*) ;; *) exit 1 ;; esac
