#!/usr/bin/env python3
"""Folds the gates of a clock-gated chip back into clock enables, for the equivalence check. usage: ungate.py IN.v OUT.v"""
import re, sys
s = open(sys.argv[1]).read()
gates = {}
def gate(m):
    ports = dict(re.findall(r"\.(\w+)\(\s*(.*?)\s*\)(?:,|\s*\n)", m[1] + "\n"))
    assert sorted(ports) == ["CLK", "GATE", "GCLK"], ports
    assert ports["GCLK"] not in gates
    gates[ports["GCLK"]] = (ports["CLK"], ports["GATE"])
    return ""
s = re.sub(r"  sg13cmos5l_lgcp_1 \S+ \((.*?)\n  \);\n", gate, s, flags=re.S)
used = set()
def reg(m):
    if m[2] not in gates:
        return m[0]
    used.add(m[2]); clk, en = gates[m[2]]
    return f"{m[1]}{clk}{m[3]}else if ({en}) {m[4]}"
s = re.sub(r"(always(?:_ff)? @\(posedge )(\S+)((?:,| or) (?:pos|neg)edge \S+?\)\n\s*if \([^\n]*\n\s*)else ([^\n]*<=)", reg, s)
assert used == set(gates), f"{len(gates) - len(used)} gates drive no register found"
for g in gates:
    left = [l for l in re.findall(r"[^\n]*(?<![\w$])" + re.escape(g) + r"(?![\w$])[^\n]*", s) if not l.lstrip().startswith("wire")]
    assert not left, left[:2]
s, bufs = re.subn(r"  sg13cmos5l_buf_[48] \S+ \(\.A\((\S+?)\), \.X\((\S+?)\)\);", r"  assign \2 = \1;", s)  # mask_buf.py, out_buf.py; the library's function: X = A
open(sys.argv[2], "w").write(s)
print(f"{len(gates)} gates folded back, {bufs} buffers replaced by wires")
