#!/usr/bin/env python3
"""Worst setup paths of a harden, grouped by start and end register.

usage: paths.py <max.rpt> <final .nl.v> [N]
  max.rpt: an OpenROAD report_checks -path_delay max report (GDS_logs artifact,
  runs/wokwi/<n>-openroad-stapostpnr/<corner>/max.rpt); the netlist names each flop's Q net.
Prints a Markdown row per {start register, end register} group, worst first: slack, paths in
the group, logic cells and repeater buffers on its worst path, and that path's delay in logic,
buffers and wire (ns). Used for pd/critical-paths.md (local)."""
import re, sys, collections
rpt, nl = sys.argv[1], sys.argv[2]
q = {}
for m in re.finditer(r'sg13cmos5l_\w+\s+(_\d+_)\s+\(([^;]*?)\);', open(nl).read(), re.S):
    mq = re.search(r'\.Q\((\S+?)\s*\)', m.group(2))
    if mq: q[m.group(1)] = mq.group(1).lstrip('\\')
txt = open(rpt).read()
paths = []
for blk in txt.split('Startpoint: ')[1:]:
    s = blk.split()[0]; e = re.search(r'Endpoint: (\S+)', blk).group(1)
    sl = re.search(r'(-?[\d.]+)\s+slack', blk)
    if not sl: continue
    cells = [(c, i) for i, c in re.findall(r'(\S+)/[A-Z0-9_]+ \((sg13cmos5l_\w+)\)', blk)]
    insts = []
    for c, i in cells:
        if not insts or insts[-1][1] != i: insts.append((c, i))
    clk = [x for x in insts if 'clk' in x[1]]
    data = [x for x in insts if 'clk' not in x[1] and x[1] not in (s, e)]
    bufs = sum(1 for c, i in data if re.match(r'(wire|fanout|max_length|hold|rebuffer|split)', i) or 'buf' in c)
    # delays: output-pin rows are cell delays, input-pin rows are wire delays
    dl = {'logic': 0.0, 'buf': 0.0, 'wire': 0.0}
    arr = blk.split('data arrival time')[0]
    for m in re.finditer(r'([\d.]+)\s+([\d.]+)\s+[\^v]\s+(\S+)/(\w+) \((sg13cmos5l_\w+)\)', arr):
        d, inst, pin, cell = float(m.group(1)), m.group(3), m.group(4), m.group(5)
        if 'clk' in inst: continue
        if pin in ('X', 'Y', 'Q', 'Q_N', 'S', 'CO'):
            isbuf = bool(re.match(r'(wire|fanout|max_length|hold|rebuffer|split)', inst)) or 'buf' in cell
            dl['buf' if isbuf else 'logic'] += d
        else: dl['wire'] += d
    paths.append((float(sl.group(1)), s, e, len(data) - bufs, bufs, dl))
base = lambda n: re.sub(r'\[\d+\]$', '', q.get(n, n))
g = collections.OrderedDict()
for p in paths:
    k = (base(p[1]), base(p[2]))
    g.setdefault(k, []).append(p)
print(f"{len(paths)} paths, {len(g)} start->end register groups")
for (a, b), ps in list(g.items())[:int(sys.argv[3]) if len(sys.argv) > 3 else 25]:
    w = ps[0]
    d = w[5]
    print(f"| {w[0]:.3f} | `{a}` | `{b}` | {len(ps)} | {w[3]} | {w[4]} | {d['logic']:.2f} | {d['buf']:.2f} | {d['wire']:.2f} | {w[1]} -> {w[2]} |")
