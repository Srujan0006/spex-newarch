#!/usr/bin/env python3
"""Deepest register-to-register paths and highest-fanout nets of a Yosys JSON netlist.

usage: python3 depth.py netlist.json stdcell.lib [N]
Crude model (no wires): each gate 0.30 ns + 0.004 ns per load (capped at 64 loads);
macro outputs start at 5.5 ns (SRAM clock-to-output), flop outputs at 0.5 ns. The
synchronised reset net (rst_n_s) is ignored. Use it to rank paths, not to sign off."""
import json, re, sys, collections
sys.setrecursionlimit(200000)
lib = open(sys.argv[2]).read()
dirs = {}
for m in re.finditer(r'cell\s*\(\s*"?(\w+)"?\s*\)', lib):
    body = lib[m.end(): lib.find('\n    cell (', m.end()) % (len(lib) + 1)]
    dirs[m.group(1)] = {p.group(1): p.group(2) for p in
                        re.finditer(r'pin\s*\(\s*"?(\w+)"?\s*\)\s*\{[^}]*?direction\s*:\s*"?(\w+)', body)}
j = json.load(open(sys.argv[1]))
top = next(k for k, v in j['modules'].items() if v.get('attributes', {}).get('top'))
mod = j['modules'][top]; cells = mod['cells']
N = int(sys.argv[3]) if len(sys.argv) > 3 else 30
def pdir(c, p):
    if c['type'].startswith('RM_'): return 'output' if 'DOUT' in p else 'input'
    return dirs.get(c['type'], {}).get(p)
drv, loads = {}, collections.defaultdict(list)
for cn, c in cells.items():
    for p, bits in c['connections'].items():
        for b in bits:
            if isinstance(b, int):
                (drv.__setitem__(b, (cn, p)) if pdir(c, p) == 'output' else loads[b].append((cn, p)))
name = {}
for n, v in mod['netnames'].items():
    for b in v['bits']:
        if isinstance(b, int) and (b not in name or name[b].startswith('$')): name[b] = n
seq = lambda cn: 'dfr' in cells[cn]['type'] or 'sdf' in cells[cn]['type'] or cells[cn]['type'].startswith('RM_')
src = lambda cn: cells[cn].get('attributes', {}).get('src', '').split('|')[-1]
print('nets with fanout > 16: %d, > 64: %d; buffers needed at max fanout 16: about %d' % (
    sum(len(l) > 16 for l in loads.values()), sum(len(l) > 64 for l in loads.values()),
    sum((len(l) - 1) // 15 for l in loads.values() if len(l) > 16)))
for b, l in sorted(loads.items(), key=lambda x: -len(x[1]))[:15]:
    d = drv.get(b); print('  fanout %5d  %-40s %s' % (len(l), name.get(b, b), src(d[0]) if d else 'port'))
memo, pred = {}, {}
def at(b):
    if b in memo: return memo[b]
    if b not in drv or name.get(b) == 'rst_n_s': memo[b] = 0; return 0
    cn, _ = drv[b]; c = cells[cn]
    if seq(cn):
        memo[b] = 5.5 if c['type'].startswith('RM_') else 0.5; pred[b] = None; return memo[b]
    best, bp = 0, None
    for p, bits in c['connections'].items():
        if pdir(c, p) == 'input':
            for x in bits:
                if isinstance(x, int) and at(x) > best: best, bp = at(x), x
    f = max([len(loads[o]) for p, bits in c['connections'].items() if pdir(c, p) == 'output' for o in bits if isinstance(o, int)] or [1])
    memo[b] = best + 0.30 + 0.004 * min(f, 64); pred[b] = bp; return memo[b]
ends = []
for cn, c in cells.items():
    if not seq(cn): continue
    for p, bits in c['connections'].items():
        if pdir(c, p) == 'input' and p not in ('CLK', 'A_CLK', 'RESET_B'):
            for x in bits:
                if isinstance(x, int): ends.append((at(x), cn, x))
ends.sort(key=lambda e: -e[0]); seen = set()
print('\ndeepest paths (crude ns, gate levels, end register <- start register):')
for a, cn, x in ends:
    b, lv = x, 0
    while pred.get(b) is not None: b = pred[b]; lv += 1
    st = drv[b][0] if b in drv else None
    key = (src(cn), src(st) if st else '')
    if key in seen: continue
    seen.add(key)
    print('  %5.2f %3d  %s <- %s (%s)' % (a, lv, key[0], key[1], cells[st]['type'] if st else 'port'))
    if len(seen) >= N: break
