#!/usr/bin/env python3
"""Area and critical-path summary of one SPEX harden, from the gds job log.

usage: gh api repos/Srujan0006/spex-newarch/actions/jobs/<gds job id>/logs > gds.log
       python3 pd_report.py gds.log            (several logs: one column each)

Reads only the text of the log (works without CI artifacts). Areas use the CMOS5L
library values for the cells the flow inserts; the rest comes from the log's own
"Cell type report" of the fill-insertion step."""
import re, sys

AREA = {"dlygate4sd3_1": 16.3296, "dlygate4sd1_1": None, "tiehi": 7.2576, "tielo": 7.2576,
        "buf_1": 7.2576, "buf_2": 9.072, "buf_4": 14.5152, "buf_8": 23.5872}
STRIP = re.compile(r"^\S+Z ?")  # GitHub's timestamp prefix


def lines(path):
    with open(path, errors="replace") as f:
        for l in f:
            yield STRIP.sub("", l.rstrip("\n"))


def parse(path):
    L = list(lines(path))
    r = {}
    # last "Cell type report" = the final one (after fill insertion)
    idx = [i for i, l in enumerate(L) if "Cell type report:" in l]
    if idx:
        for l in L[idx[-1] + 1: idx[-1] + 20]:
            m = re.match(r"\s+([A-Za-z][A-Za-z \-]+?)\s{2,}(\d+)\s+([\d.]+)", l)
            if m:
                r["area:" + m.group(1).strip()] = float(m.group(3))
                r["count:" + m.group(1).strip()] = int(m.group(2))
            if l.strip().startswith("Total"):
                break
    # final cell frequency table (box drawing)
    freq = {}
    for l in L:
        m = re.match(r"│ sg13cmos5l_(\w+)\s+│ (\d+)", l)
        if m:
            freq[m.group(1)] = int(m.group(2))  # later tables overwrite earlier ones
    r["dlygate"] = sum(v for k, v in freq.items() if k.startswith("dlygate"))
    r["ties"] = freq.get("tiehi", 0) + freq.get("tielo", 0)
    r["flops"] = sum(v for k, v in freq.items() if k.startswith("dfr") or k.startswith("sdf"))
    for l in L:
        if m := re.search(r"Found (\d+) endpoints with hold violations", l):
            r.setdefault("hold_endpoints_first", int(m.group(1)))
        if m := re.search(r"Inserted (\d+) hold buffers", l):
            r["hold_buffers_inserted"] = r.get("hold_buffers_inserted", 0) + int(m.group(1))
        if m := re.search(r"Inserted (\d+) buffers in (\d+) nets", l):
            r["repair_buffers_inserted"] = r.get("repair_buffers_inserted", 0) + int(m.group(1))
        if m := re.search(r"Found (\d+) long wires", l):
            r.setdefault("long_wires_first", int(m.group(1)))
        if m := re.search(r"Found (\d+) fanout violations", l):
            r.setdefault("fanout_viol_first", int(m.group(1)))
        if m := re.search(r"GPL-0019\] Utilization:\s+([\d.]+)", l):
            r["placement_util_pct"] = float(m.group(1))
        if m := re.search(r"corner (\w+): summary", l):
            cur = m.group(1)
        if m := re.search(r"^worst slack (max|min) (-?[\d.]+)", l):
            r[f"{cur}_{m.group(1)}_slack"] = float(m.group(2))
        if m := re.search(r'"CLOCK_PERIOD":\s*([\d.]+)', l):
            r["period"] = float(m.group(1))
    period = r.get("period", 20.8)
    if "slow_max_slack" in r:
        r["slow_MHz"] = round(1000 / (period - r["slow_max_slack"]), 1)
    # composition of the slow corner's overall worst setup path
    try:
        s = next(i for i, l in enumerate(L) if "corner slow: overall worst setup path" in l)
        s = next(i for i in range(s + 1, len(L)) if "Startpoint: _" in L[i] or "Startpoint: u_" in L[i])
        e = next(i for i in range(s, len(L)) if "data arrival time" in L[i])
        comp = {"buffers": 0.0, "hold cells": 0.0, "logic": 0.0}
        for l in L[s:e]:
            m = re.match(r"\s+\d+\s+[\d.]+\s+[\d.]+\s+([\d.]+)\s+[\d.]+\s+[v^]\s+(\S+)/\S+\s+\(sg13cmos5l_(\w+)\)", l)
            if m:
                d, inst, cell = float(m.group(1)), m.group(2), m.group(3)
                k = "hold cells" if cell.startswith("dlygate") else "buffers" if cell.startswith("buf") else "logic"
                comp[k] += d
        r["worst_path_ns"] = {k: round(v, 2) for k, v in comp.items()}
    except StopIteration:
        pass
    if "area:Total" in r:  # standard cells only: no macros, no fill
        r["stdcell_area"] = round(r["area:Total"] - r.get("area:Macro", 0) - r.get("area:Fill cell", 0))
    r["est_area_hold_cells"] = round(r["dlygate"] * AREA["dlygate4sd3_1"])
    r["est_area_ties"] = round(r["ties"] * AREA["tiehi"])
    return r


rs = [(p, parse(p)) for p in sys.argv[1:]]
keys = []
for _, r in rs:
    keys += [k for k in r if k not in keys]
w = max(len(k) for k in keys)
print(" " * w, *[p[-24:].rjust(26) for p, _ in rs])
for k in keys:
    print(k.ljust(w), *[str(r.get(k, "-")).rjust(26) for _, r in rs])
