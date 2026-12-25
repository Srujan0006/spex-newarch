#!/usr/bin/env python3
"""Flip-flops and estimated load of each clock gate, against the library's limit. usage: load.py GATED.v LIB
Load = flip-flops x the clock pin's capacitance (from the library) + WIRE pF per flip-flop. WIRE is measured on group 1's layout: extracted wire
of its 294 clock leaf nets / their 4439 flip-flops. A gate's flip-flops can lie further apart than a leaf's: the layout's extraction decides."""
import collections, json, os, re, subprocess, sys, tempfile
gated, lib = sys.argv[1:3]
WIRE = float(os.environ.get("WIRE", "0.0022"))
s = open(lib).read()
def cell(c):
    m = re.search(r'\bcell\s*\(\s*"?%s"?\s*\)\s*\{' % c, s); n = re.search(r"\n\s*cell\s*\(", s[m.end():])
    return s[m.end():m.end() + (n.start() if n else len(s))]
def pin(c, p, a):
    b = cell(c); b = b[re.search(r'\bpin\s*\(\s*"?%s"?\s*\)' % p, b).end():]
    return float(re.search(r"\b%s\s*:\s*\"?([\d.eE+-]+)" % a, b)[1])
CK, LIM = pin("sg13cmos5l_dfrbpq_1", "CLK", "capacitance"), pin("sg13cmos5l_lgcp_1", "GCLK", "max_capacitance")
with tempfile.TemporaryDirectory() as t:
    subprocess.run(["yosys", "-q", "-p", f"read_verilog {gated}; hierarchy -top spex_chip; proc; opt_clean; write_json {t}/j"], check=True)
    mods = json.load(open(f"{t}/j"))["modules"]
rows, total = [], 0
for name, m in mods.items():
    ff = collections.Counter(); names = collections.defaultdict(list)
    net = {b: n for n, v in m["netnames"].items() if not v.get("hide_name") for b in v["bits"]}
    for c in m["cells"].values():
        if re.search(r"dff", c["type"]) and "CLK" in c["connections"]:
            k = c["connections"]["CLK"][0]; ff[k] += len(c["connections"]["Q"]); names[k].append(net.get(c["connections"]["Q"][0], "?"))
    gates = [c["connections"]["GCLK"][0] for c in m["cells"].values() if "lgcp" in c["type"]]
    inst = sum(1 for x in mods.values() for c in x["cells"].values() if c["type"] == name) or 1
    total += inst * sum(ff.values())
    for g in gates: rows += [(ff[g], names[g][0])] * inst
def load(n): return n * (CK + WIRE)
rows.sort(reverse=True); h = collections.Counter(n for n, _ in rows)
print(f"{len(rows)} gates, {sum(n for n, _ in rows)} of {total} flip-flops gated; clock pin {CK * 1000:.2f} fF, limit of a gate {LIM} pF")
print("flip-flops per gate x gates, load in pF, share of the limit:")
for n in sorted(h, reverse=True): print(f"  {n:4d} x {h[n]:3d}  {load(n):.3f}  {100 * load(n) / LIM:3.0f}%" + ("  " + ", ".join(sorted({x for k, x in rows if k == n}))[:90] if n > 24 else ""))
over = [r for r in rows if load(r[0]) > LIM]
print(f"flip-flops a gate can drive by this estimate: {int(LIM / (CK + WIRE))}")
print("over the limit:", over or "none"); sys.exit(bool(over))
