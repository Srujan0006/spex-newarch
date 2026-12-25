#!/bin/sh
# usage: formal/off_equiv.sh BASE.v [VERILOG]   with the data table off (tbl_en = 0, no write to its settings) the core gives, in every cycle and for every
# input, the outputs of BASE.v, the core before the table (ENGINE.md, Data table, rule 1). For example
#   git show 3a52968:hardcaml/spex/out/spex_core.v > base.v; formal/off_equiv.sh base.v
# Both start with every register at 0, then one cycle of clear: a FIFO's storage after power-up is the same in both, not free.
# Exit code 1 unless proved. TBL_EN=1 leaves the table's inputs free: then it must not be proved. That is a weak control: a real difference needs a loaded
# spec and a start, which the search does not reach in 40 cycles (undecided). Strong control: with a planted bug in the host's grant (it waits for the
# table's request) a difference shows in cycle 2 (run without scorr and dc2).
set -e
B=$(readlink -f "$1"); V=$(readlink -f "${2:-$(dirname "$0")/../out/spex_core.v}"); cd "$(dirname "$0")"; D=$(mktemp -d); trap 'rm -r "$D"' EXIT
sed 's/\bspex_core\b/spex_base/g' "$B" > "$D/base.v"
python3 -I - "$D/base.v" "$V" "${TBL_EN:-0}" > "$D/miter.sv" <<'P'
import re, sys
def ports(f, m):
    t = open(f).read(); t = t[t.index(f"module {m} "):]; t = t[:t.index("endmodule")]
    return {k: re.findall(rf"^\s*{k}\s+(\[[^\]]*\])?\s*(\w+)\s*;", t, re.M) for k in ("input", "output")}
b, n = ports(sys.argv[1], "spex_base"), ports(sys.argv[2], "spex_core")
free = sys.argv[3] == "1"
extra = [p for p in n["input"] if p not in b["input"]]; more = [p for p in n["output"] if p not in b["output"]]
assert all(p[1].startswith("host_tbl_") for p in extra) and all(p[1].startswith("st_tbl_") for p in more), (extra, more)
assert all(p in n[k] for k in b for p in b[k])
ins = [p for p in b["input"] if p[1] not in ("clock", "clear")]
print("module miter(input clock" + "".join(f", input {w} {x}" for w, x in ins + (extra if free else [])) + ");")
print("reg init = 1'b1; always @(posedge clock) init <= 1'b0; wire clear = init;")
for w, x in b["output"]: print(f"wire {w} b_{x}; wire {w} n_{x};")
c = lambda t: ", ".join([f".{x}({x})" for _, x in b["input"]] + [f".{x}({t}_{x})" for _, x in b["output"]])
print(f"spex_base b({c('b')});")
print(f"spex_core n({c('n')}, " + ", ".join(f".{x}({x if free else 0})" for _, x in extra) + ");")
print("always @* if (!init) assert ({" + ", ".join("b_" + x for _, x in b["output"]) + "} == {" + ", ".join("n_" + x for _, x in b["output"]) + "});")
print("endmodule"); print(f"{len(b['output'])} outputs compared, {len(ins)} inputs", file=sys.stderr)
P
cd "$D"
yosys -q -p "read_verilog base.v $V; read_verilog -sv -formal miter.sv; prep -top miter; flatten; async2sync; dffunmap; opt_clean; setundef -undriven -anyseq; memory_map; opt -fast -nosdff -nodffe; techmap; opt -fast -nosdff -nodffe; dffunmap; abc -g AND; opt_clean; setundef -init -zero; write_aiger -zinit m.aig" > y.log 2>&1 || { grep -m1 ERROR y.log; exit 1; }
r=$(yosys-abc -c "read_aiger m.aig; fold; strash; print_stats; scorr; dc2; print_stats; ${BMC:+bmc3 -F $BMC;} pdr -T ${T:-900}" 2>&1 | grep -E "i/o|proved|asserted|UNDEC|No output" | sed 's/^/  /')
echo "$r"
case "$r" in *"Property proved"*) ;; *) exit 1 ;; esac
