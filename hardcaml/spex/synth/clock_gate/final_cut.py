#!/usr/bin/env python3
"""final.sh: pairs the flip-flops of a finished layout with the registers of the source, and writes both sides' files for the comparison.
  final_cut.py gate SYNTH.nl.v FINAL.nl.v DIR   reads DIR/gold.json and DIR/hint.json, writes DIR/gate.v and DIR/fix.json
  final_cut.py blif DIR                         applies DIR/fix.json to DIR/gold.blif and makes both input lists the same
How a flip-flop is paired (its instance name is the same after synthesis and after the layout; its output's name is the source's):
  by name          the output has one of the register's names
  reset to 1       stored inverted, often without a name: paired by its neighbours in the logic
  merged           synthesis kept one of several registers that always hold the same value (or dropped one that is always 0)
  unread           synthesis dropped a register that nothing reads but registers which are dropped too. The netlist has no such flip-flop, so its next value
                   is not compared; its output stays a free input, so every other signal must be equal whatever it holds
  state machine    synthesis stores "g == k" for k > 0 instead of the 2 bits of g
None of this is trusted. The comparison proves by induction that each claim holds at reset and is kept by every clock edge; a wrong claim makes it fail."""
import json, re, sys
CELL = re.compile(r"^[ \t]*(sg13cmos5l_\w+) +(\\\S+ |\w+)\s*\((.*?)\);", re.S | re.M)
TOP = "tt_um_srujan0006_newarch"
def ports(p): return {a: b.strip() for a, b in re.findall(r"\.(\w+)\((.*?)\)(?=\s*(?:,|$))", p.strip(), re.S)}
bare = lambda n: n.strip().lstrip("\\").replace(" ", "")
key = lambda n: [int(x) if x.isdigit() else x for x in re.split(r"(\d+)", n)]
def nets(m):
    for n, v in m["netnames"].items():
        for k, b in enumerate(v["bits"]): yield bare(n if len(v["bits"]) == 1 else f"{n}[{k + v.get('offset', 0)}]"), b
def near(drv, d, q):
    """for every register: the registers in the logic in front of it, and those whose logic it reaches"""
    into, out = {}, {r: set() for r in d}
    for r, n in d.items():
        seen, todo = set(), [n]; into[r] = set()
        while todo:
            n = todo.pop()
            if n in seen: continue
            seen.add(n)
            if n in q: into[r].add(q[n]); out.setdefault(q[n], set()).add(r)
            else: todo += drv.get(n, [])
    return {r: (into[r], out[r]) for r in d}
def gate(synth, final, w):
    gold, hint = (json.load(open(f"{w}/{f}.json"))["modules"][TOP] for f in ("gold", "hint"))
    regs = {n: c for n, c in gold["cells"].items() if "DFF" in c["type"]}
    one = {n for n, c in regs.items() if c["type"][8:9] == "1"}
    of = {c["connections"]["Q"][0]: n for n, c in regs.items()}
    net = dict(nets(gold)); alias = {n: of[b] for n, b in net.items() if b in of}; hb = dict(nets(hint))
    group = {}                                                   # registers that share a value: hints from a second synthesis
    for n, r in alias.items():
        if str(hb.get(n, "x")) != "x": group.setdefault(str(hb[n]), set()).add(r)
    ffs = {i.strip(): ports(p) for c, i, p in CELL.findall(open(synth).read()) if "dfrbp" in c}; q = {i: bare(p["Q"]) for i, p in ffs.items()}
    pair = {i: alias[n] for i, n in q.items() if n in alias}
    eq = {}                                                      # "g == k" in the source: output net -> (register bits, k)
    for c in gold["cells"].values():
        if c["type"] == "$eq":
            a, b = c["connections"]["A"], c["connections"]["B"]
            if len(a) == 2 and all(x in of for x in a) and set(b) <= {"0", "1"}: eq[c["connections"]["Y"][0]] = (tuple(of[x] for x in a), int("".join(b[::-1]), 2))
    for i, n in q.items():                                       # a name that only a don't-care ties to the register
        if i not in pair and len(group.get(str(hb.get(n)), ())) == 1: pair[i] = min(group[str(hb[n])])
    fsm = {}
    for i, n in q.items():
        if i not in pair and net.get(n) in eq: g, k = eq[net[n]]; fsm.setdefault(g, {})[k] = i
    assert all(sorted(f) == [1, 2, 3] for f in fsm.values()), fsm
    held = set(pair.values()) | {b for g in fsm for b in g}
    same, zero = {}, []
    for b, g in group.items():
        for r in g - held:
            if b == "0": zero.append(r)
            elif g & held: same[r] = min(g & held)
    rest = sorted((i for i in q if i not in pair and all(i not in f.values() for f in fsm.values())), key=key)
    has = {b for c in hint["cells"].values() if "DFF" in c["type"] for b in c["connections"]["Q"]}      # registers that the second synthesis kept
    kept = {r for n, r in alias.items() if hb.get(n) in has}
    free = [r for r in regs if r not in held and r not in same and r not in zero]
    unread = sorted((r for r in free if r not in kept and r not in one), key=key); free = [r for r in free if r not in unread]
    if len(rest) != len(free) or not set(free) <= one: sys.exit(f"FAIL: unpaired: flip-flops {[q[i] for i in rest if q[i][0] != chr(95)][:20]} ({len(rest)}), registers {[r for r in free if r not in one][:5]} ({len(free)})")
    # the name may survive on the inverter behind the flip-flop; the others: the register with the most similar neighbours
    # (registers in the logic in front of it, registers it reaches), in the second synthesis and in the layout's
    inv = {}; cells = [(c, i.strip(), {a: bare(b) for a, b in ports(x).items()}) for c, i, x in CELL.findall(open(synth).read())]
    for c, i, x in cells:
        if "_inv_" in c and alias.get(x["Y"]) in free:
            for f in rest:
                if q[f] == x["A"]: inv[f] = alias[x["Y"]]
    OUT = {"X", "Y", "Q", "GCLK", "L_HI", "L_LO"}
    A = near({x[o]: [v for a, v in x.items() if a not in OUT] for c, i, x in cells if "dfrbp" not in c for o in x if o in OUT},
             {i: x["D"] for c, i, x in cells if "dfrbp" in c}, {x["Q"]: i for c, i, x in cells if "dfrbp" in c})
    drv = {}
    for c in hint["cells"].values():
        if "DFF" not in c["type"]:
            o = [b for s, b in c["connections"].items() if c["port_directions"].get(s) == "output"]
            for b in sum(o, []): drv[b] = [b for s, v in c["connections"].items() if c["port_directions"].get(s) == "input" for b in v]
    ha = {}
    for n, r in alias.items(): ha.setdefault(hb.get(n), r)
    hd = {ha[c["connections"]["Q"][0]]: c["connections"] for c in hint["cells"].values() if "DFF" in c["type"] and c["connections"]["Q"][0] in ha}
    B = near(drv, {r: c["D"][0] for r, c in hd.items()}, {c["Q"][0]: r for r, c in hd.items()})
    rep = {r: min(g & held) if g & held else r for b, g in group.items() for r in g}
    while len(inv) < len(rest):
        known = {i: rep.get(r, r) for i, r in {**pair, **inv}.items()}; best = []
        for f in set(rest) - set(inv):
            for r in set(free) - set(inv.values()):
                s = 0
                for z in (0, 1):
                    a, b = {known[x] for x in A[f][z] if x in known}, {rep.get(x, x) for x in B[r][z]}
                    s += len(a & b) / max(1, len(a | b))
                best.append((s, f, r))
        best.sort(reverse=True); took = set()
        for s, f, r in best:                                     # the surest first, then look again with them known
            if s < best[0][0] - 0.05: break
            if f not in took and r not in took: inv[f] = r; took |= {f, r}
    vec = {}                                                     # bits of one register look alike: synthesis numbers them in order
    for f, r in inv.items(): vec.setdefault(re.sub(r"\[\d+\]\$_DFF\w+$", "", r), []).append((f, r))
    for v in vec.values(): inv.update(zip(sorted((f for f, _ in v), key=key), sorted((r for _, r in v), key=key)))
    d = {}; k = 0
    def cell(m):
        nonlocal k
        c, i, p = m[1], m[2].strip(), m[3]
        if re.search(r"_(fill|decap)_\d+$|_antennanp$", c): return ""
        if "dfrbp" not in c:
            assert not re.search("dfr|dlh|dll|sdf|dlg|slg", c), c
            return m[0]
        x = ports(p); assert set(x) == {"D", "Q", "CLK", "RESET_B"} and i in q, (i, x)
        x = {a: b + ' ' if b.startswith('\\') else b for a, b in x.items()}; d[i] = x; k += 1       # an escaped name ends at a space
        if i in pair: return box(pair[i], x, x["D"], 0, x["Q"])
        if i in inv: return f'wire nq__{k}; assign {x["Q"]} = ~nq__{k};\n' + box(inv[i], x, "~" + x["D"], 1, f"nq__{k}")
        return ""
    def box(n, x, D, V, Q): return f"CUTREG \\{n}  (.C({x['CLK']}), .R(~{x['RESET_B']}), .V(1'b{V}), .D({D}), .Q({Q}));"
    out = CELL.sub(cell, open(final).read()); add = []; checks = []
    assert set(d) == set(q), f"{len(set(q) ^ set(d))} flip-flops differ between synthesis and layout"
    by = {r: i for i, r in pair.items()} | {r: i for i, r in inv.items()}
    for r, p in sorted(same.items()): add.append(box(r, d[by[p]], ("~" if p in inv.values() else "") + d[by[p]]["D"], int(p in inv.values()), ""))
    for r in zero: add.append(f"CUTREG \\{r}  (.C(1'b0), .R(1'b0), .V(1'b0), .D(1'b0), .Q());")
    for j, (g, f) in enumerate(fsm.items()):
        x = {a: d[f[a]] for a in f}; D = {a: x[a]["D"] for a in f}
        add += [f"wire g__{j}_0, g__{j}_1;", box(g[0], x[1], f"({D[1]} | {D[3]})", 0, f"g__{j}_0"), box(g[1], x[2], f"({D[2]} | {D[3]})", 0, f"g__{j}_1")]
        add += [f"assign {x[a]['Q']} = {'' if a & 1 else '~'}g__{j}_0 & {'' if a & 2 else '~'}g__{j}_1;" for a in x]
        same_ck = " | ".join(f"({x[1][s]} ^ {x[a][s]})" for a in (2, 3) for s in ("CLK", "RESET_B"))
        add.append(f"CUTREG check__{j} (.C(1'b0), .R(1'b0), .V(1'b0), .D(({D[1]} & {D[2]}) | ({D[1]} & {D[3]}) | ({D[2]} & {D[3]}) | {same_ck}), .Q());"); checks.append(f"check__{j}")
    e = out.rindex("endmodule"); open(f"{w}/gate.v", "w").write(out[:e] + "\n".join(add) + "\n" + out[e:])
    json.dump({"same": same, "zero": zero, "unread": unread, "checks": checks}, open(f"{w}/fix.json", "w"))
    print(f"{len(q)} flip-flops: {len(pair)} paired by name, {len(inv)} that reset to 1 by their neighbours, {3 * len(fsm)} hold {len(fsm)} state machines; "
          f"{len(regs)} registers: {len(same)} merged into others, {len(zero)} always 0, {len(unread)} that nothing reads")
def blif(w):
    fix = json.load(open(f"{w}/fix.json")); t = {}; io = {}
    for s in ("gold", "gate"):
        x = open(f"{w}/{s}.blif").read().replace("\\\n", " "); io[s] = {}
        for k in ("inputs", "outputs"): io[s][k] = re.search(rf"^\.{k}(.*)$", x, re.M)[1].split()
        t[s] = re.sub(r"^\.(inputs|outputs).*\n", "", x, flags=re.M)
    o, g = io["gold"], io["gate"]; add = ""
    for r, p in fix["same"].items(): o["inputs"].remove(f"{r}.Q"); add += f".names {p}.Q {r}.Q\n1 1\n"
    for r in fix["zero"]:
        o["inputs"].remove(f"{r}.Q"); add += f".names {r}.Q\n"
        for s in (o, g): s["outputs"] = [x for x in s["outputs"] if x not in (f"{r}.C", f"{r}.R")]   # the clock of a constant does not matter
    for r in fix["unread"]: o["outputs"] = [x for x in o["outputs"] if x not in {f"{r}.{p}" for p in "CRVD"}]     # still in the layout: the lists differ, FAIL
    for c in fix["checks"]:
        for p in "CRVD": o["outputs"].append(f"{c}.{p}"); add += f".names {c}.{p}\n"                    # must be 0
    g["inputs"] = [x for x in g["inputs"] if x[:-2] not in fix["same"] and x[:-2] not in fix["zero"]]   # the layout has no such flip-flop
    if set(o["outputs"]) != set(g["outputs"]): sys.exit(f"FAIL: outputs differ: {sorted(set(o['outputs']) ^ set(g['outputs']))[:9]}")
    ins = sorted(set(o["inputs"]) | set(g["inputs"])); outs = sorted(o["outputs"])
    assert len(set(outs)) == len(outs)
    for s in t:
        x = t[s]; e = x.index("\n", x.index(".model")) + 1; z = x.rindex(".end")
        extra = "" if s == "gate" else add
        open(f"{w}/{s}2.blif", "w").write(x[:e] + ".inputs " + " ".join(ins) + "\n.outputs " + " ".join(outs) + "\n" + x[e:z] + extra + x[z:])
    print(f"{len(outs)} signals compared, over {len(ins)} free inputs")
gate(*sys.argv[2:]) if sys.argv[1] == "gate" else blif(sys.argv[2])
