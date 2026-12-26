#!/usr/bin/env python3
"""Plants one bug in a layout's netlist, for final.sh. usage: final_bug.py [IN.v BUG OUT.v]; without arguments: the list of bugs"""
import random, re, sys
CELL = r"^[ \t]*(%s) +(\\\S+ |\w+)\s*\((.*?)\);"
def cells(s, kind): return list(re.finditer(CELL % kind, s, re.S | re.M))
def pin(m, p): return re.compile(rf"(\.{p}\()(.*?)(\)(?=\s*(?:,|$)))", re.S).search(m[3])
def swap(s, a, b, p):                                            # the same pin of two cells, exchanged
    x, y = sorted((m.start(3) + pin(m, p).start(2), m.start(3) + pin(m, p).end(2)) for m in (a, b))
    return s[:x[0]] + s[slice(*y)] + s[x[1]:y[0]] + s[slice(*x)] + s[y[1]:]
def two(ms, p, r):
    while True:
        a, b = r.sample(ms, 2)
        if pin(a, p)[2].strip() != pin(b, p)[2].strip(): return a, b
FF, CG = r"sg13cmos5l_dfrbpq_\d", r"sg13cmos5l_lgcp_1"
def cell(s, r): m = r.choice(cells(s, "sg13cmos5l_nand2_1")); return s[:m.start(1)] + "sg13cmos5l_nor2_1" + s[m.end(1):], f"NAND {m[2]} became a NOR"
def pins(kind, p, what):
    def f(s, r): a, b = two(cells(s, kind), p, r); return swap(s, a, b, p), f"{what} of {a[2].strip()} and {b[2].strip()} exchanged"
    return f
def clock(s, r):                                                 # a register moved behind another clock gate
    ms = [m for m in cells(s, FF) if re.search(r"u_chip\._\d+_", pin(m, "CLK")[2])]      # behind a gate: the clock tree keeps the gate's name
    a, b = two(ms, "CLK", r); return swap(s, a, b, "CLK"), f"clocks of {a[2].strip()} and {b[2].strip()} exchanged"
def reset(s, r):
    m = r.choice(cells(s, FF)); x = pin(m, "RESET_B"); o = m.start(3); return s[:o + x.start(2)] + "1'b1" + s[o + x.end(2):], f"{m[2]} is never reset"
def sram(s, r):
    m = r.choice(cells(s, r"RM_IHPSG13_1P_256x64\w+")); x = pin(m, "A_DIN"); n = [y.strip() for y in x[2].strip().strip("{}").split(",")]; o = m.start(3)
    n[3], n[4] = n[4], n[3]; return s[:o + x.start(2)] + "{" + ",\n".join(y + " " for y in n) + "}" + s[o + x.end(2):], f"two data inputs of {m[2]} exchanged"
BUGS = {"cell": cell, "next": pins(FF, "D", "next values"), "clock": clock, "gate": pins(CG, "GATE", "enables of the clock gates"), "reset": reset, "sram": sram}
if len(sys.argv) == 1: print(*BUGS)
else:
    s, what = BUGS[sys.argv[2]](open(sys.argv[1]).read(), random.Random(2026)); open(sys.argv[3], "w").write(s); print(what)
