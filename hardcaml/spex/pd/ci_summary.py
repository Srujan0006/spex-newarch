#!/usr/bin/env python3
"""Small JSON summary of one CI run, so nobody has to read the 5 MB job log.

usage: ci_summary.py <run id> [-R owner/repo]     fetches with gh, prints < 3 KB of JSON
       ci_summary.py --log gds.log                one gds job log already on disk
       ci_summary.py <run id> --ledger            also append/replace the row in ledger.csv

Only jobs that failed, plus a finished gds job, have their log downloaded. Missing figures
are null: the parser never guesses. slew_viol and cap_viol in the ledger count pin-corner pairs. Logs are cached under ~/.cache/spex-ci/."""
import argparse, collections, csv, json, pathlib, re, subprocess, sys

PERIOD = 20.8
MARKS = {"slow_mhz_min": 57.7, "fast_hold_min": 0.03, "util_max": 70.0}
HERE = pathlib.Path(__file__).resolve().parent
CACHE = pathlib.Path.home() / ".cache/spex-ci"
FIELDS = ["run_id", "branch", "commit", "ci", "marks", "stdcell_um2", "hold_cells", "util_pct",
          "slow_mhz", "fast_hold_ns", "slew_viol", "cap_viol", "antenna_nets", "lvs", "recovery_ns", "removal_ns", "note"]


def gh(*a):
    return subprocess.run(["gh", *a], check=True, capture_output=True, text=True, errors="replace").stdout


def clean(text):
    for l in text.splitlines():
        yield re.sub(r"\x1b\[[\d;]*m", "", re.sub(r"^\ufeff?\S+Z ?", "", l)).rstrip()


def group(pins):
    """u_rec1/A_BM[20], u_rec1/A_BM[21] -> {"u_rec1/A_BM[20-21]": 2}"""
    g = collections.defaultdict(set)
    for p in pins:
        m = re.match(r"(.*)\[(\d+)\]$", p)
        g[m.group(1) if m else p].add(int(m.group(2)) if m else None)
    out = {}
    for k, v in g.items():
        v = sorted(x for x in v if x is not None)
        if not v:
            out[k] = 1
            continue
        runs = []
        for x in v:
            if runs and x == runs[-1][1] + 1:
                runs[-1][1] = x
            else:
                runs.append([x, x])
        out[f"{k}[{','.join(str(a) if a == b else f'{a}-{b}' for a, b in runs)}]"] = len(v)
    return out


def errors(L, limit=6):
    """Deduplicated error text. LibreLane wraps messages onto indented lines: join them."""
    out, i = collections.Counter(), 0
    while i < len(L):
        l = L[i]
        i += 1
        if m := re.match(r"\[\d\d:\d\d:\d\d\] ERROR\s+(.*)", l):
            msg = [re.sub(r"\s+\S+\.py:\d+$", "", m.group(1))]
            while i < len(L) and re.match(r"\s{15,}\S", L[i]):
                msg.append(L[i].strip())
                i += 1
            t = " ".join(msg)
        elif m := re.match(r"##\[error\](.*)", l):
            t = m.group(1)
        else:
            continue
        if not re.search(r"LibreLane will now quit|exit code \d+\.?$", t):
            out[t[:240]] += 1
    return [t if n == 1 else f"{t} (x{n})" for t, n in out.most_common(limit)]


def parse_gds(L):
    r = {"stdcell_um2": None, "hold_cells": None, "util_pct": None, "slow_mhz": None, "corners": {}}
    idx = [i for i, l in enumerate(L) if "Cell type report:" in l]
    if idx:
        a = {}
        for l in L[idx[-1] + 1: idx[-1] + 20]:
            if m := re.match(r"\s+([A-Za-z][A-Za-z \-]+?)\s{2,}(\d+)\s+([\d.]+)", l):
                a[m.group(1)] = float(m.group(3))
                if m.group(1) == "Total":
                    break
        if "Total" in a:
            r["stdcell_um2"] = round(a["Total"] - a.get("Macro", 0) - a.get("Fill cell", 0))
    # manufacturability report: "* Antenna" / "* LVS", then Passed or Failed (an antenna miss does not fail CI)
    r["antenna_nets"] = r["lvs"] = None
    for i, l in enumerate(L):
        if l.strip() == "* Antenna":
            t = " ".join(L[i + 1: i + 5])
            m = re.search(r"Net violations: (\d+)", t)
            r["antenna_nets"] = int(m.group(1)) if m else 0 if "Passed" in t else None
        elif l.strip() == "* LVS" and i + 1 < len(L):
            r["lvs"] = "pass" if "Passed" in L[i + 1] else "fail"
    freq, cur, table, start, end = {}, None, None, None, None
    chk = None
    asyn = {"recovery": [], "removal": []}
    paths, slack = collections.defaultdict(list), {}
    for l in L:
        if m := re.match(r"│ sg13cmos5l_(\w+)\s+│ (\d+)", l):
            freq[m.group(1)] = int(m.group(2))
        elif m := re.search(r"GPL-0019\] Utilization:\s+([\d.]+)", l):
            r["util_pct"] = round(float(m.group(1)), 1)
        elif m := re.match(r"ROUTING VIOLATIONS: (\d+)", l):
            r["routing_drc"] = int(m.group(1))
        elif m := re.match(r"=+ corner (\w+): (.*)", l):
            cur, table = m.group(1), None
            r["corners"].setdefault(cur, {"setup": None, "hold": None, "slew": [], "cap": []})
        elif cur is None:
            continue
        elif m := re.match(r"worst slack (max|min) (-?[\d.]+)", l):
            r["corners"][cur]["setup" if m.group(1) == "max" else "hold"] = float(m.group(2))
        elif l.startswith("max slew"):
            table = "slew"
        elif l.startswith("max capacitance"):
            table = "cap"
        elif l.startswith("max fanout") or l.startswith("##["):
            table = None
        elif m := re.match(r"Startpoint: (\S+)", l):
            start = m.group(1)
        elif m := re.match(r"Endpoint: (\S+)", l):
            end = m.group(1)
            chk = next((k for k in asyn if f"({k} check" in l), None)
        elif m := re.match(r"\s+(-?[\d.]+)\s+slack \(", l):
            paths[cur].append((float(m.group(1)), f"{start} -> {end}"))
            if chk:
                asyn[chk].append(float(m.group(1)))
        elif table and (m := re.match(r"(\S+)\s+-?[\d.]+\s+-?[\d.]+\s+-?[\d.]+ \(VIOLATED\)", l)):
            r["corners"][cur][table].append(m.group(1))
    for k, v in asyn.items():  # reset release, worst over the corners; with a synchronous reset only the synchroniser itself
        r[k + "_ns"] = min(v) if v else None
    if freq:
        r["hold_cells"] = sum(v for k, v in freq.items() if k.startswith("dlygate"))
    slew, cap = set(), set()
    n = {"slew": 0, "cap": 0}
    for c, d in r["corners"].items():
        for k in ("setup", "hold"):
            hit = [p for s, p in paths[c] if s == d[k]]
            if hit and (k == "setup" and c == "slow" or d[k] < 0 or k == "hold" and c == "fast"):
                d[k + "_path"] = hit[0]
        slew |= set(d["slew"])
        cap |= set(d["cap"])
        for k in n:
            n[k] += len(d[k])
            d[k] = len(d[k])
    r["slew_pins"], r["cap_pins"] = group(slew), group(cap)
    complete = all(r["corners"].get(c, {}).get(k) is not None for c in ("slow", "typ", "fast") for k in ("setup", "hold"))
    if not complete:
        r["stdcell_um2"] = r["util_pct"] = None  # only an intermediate step's figure
        r["marks"] = "no complete timing report in the log"
        return r
    r["slow_mhz"] = round(1000 / (PERIOD - r["corners"]["slow"]["setup"]), 1)
    miss = []
    if r["slow_mhz"] < MARKS["slow_mhz_min"]:
        miss.append("slow MHz")
    if any(d["setup"] < 0 for d in r["corners"].values()):
        miss.append("setup")
    if any(d["hold"] < 0 for d in r["corners"].values()):
        miss.append("hold")
    elif r["corners"]["fast"]["hold"] < MARKS["fast_hold_min"]:
        miss.append("fast hold margin")
    miss += [k for k in n if n[k]]
    if r["util_pct"] is None or r["util_pct"] > MARKS["util_max"]:
        miss.append("util")
    if r.get("routing_drc") != 0:
        miss.append("routing DRC")
    if r["antenna_nets"] != 0:
        miss.append("antenna")
    if r["lvs"] != "pass":
        miss.append("LVS")
    if any((r[k + "_ns"] or 0) < 0 for k in asyn):
        miss.append("recovery/removal")
    r["marks"] = "all met" if not miss else "missed: " + ", ".join(miss)
    return r


def job_log(repo, job):
    f = CACHE / f"{job}.log"
    if not f.exists():
        CACHE.mkdir(parents=True, exist_ok=True)
        f.write_text(gh("api", f"repos/{repo}/actions/jobs/{job}/logs"))
    return list(clean(f.read_text(errors="replace")))


def ledger(s):
    f = HERE / "ledger.csv"
    rows = list(csv.DictReader(f.open())) if f.exists() else []
    g = s["gds"]
    fast = g["corners"].get("fast", {})
    old = next((x for x in rows if x["run_id"] == s["run_id"]), {})
    new = dict(run_id=s["run_id"], branch=s["branch"], commit=s["commit"], ci=s["ci"], marks=g["marks"],
               stdcell_um2=g["stdcell_um2"], hold_cells=g["hold_cells"], util_pct=g["util_pct"], slow_mhz=g["slow_mhz"],
               fast_hold_ns=fast.get("hold"), slew_viol=sum(d["slew"] for d in g["corners"].values()) if fast else None,
               cap_viol=sum(d["cap"] for d in g["corners"].values()) if fast else None,
               antenna_nets=g["antenna_nets"], lvs=g["lvs"], recovery_ns=g["recovery_ns"], removal_ns=g["removal_ns"], note=old.get("note", ""))
    rows = [new if x["run_id"] == s["run_id"] else x for x in rows] if old else rows + [new]
    with f.open("w", newline="") as o:
        w = csv.DictWriter(o, FIELDS, lineterminator="\n")
        w.writeheader()
        w.writerows(rows)


p = argparse.ArgumentParser()
p.add_argument("run", nargs="?")
p.add_argument("-R", "--repo", default="Srujan0006/spex-newarch")
p.add_argument("--log")
p.add_argument("--ledger", action="store_true")
a = p.parse_args()
if a.log:
    L = list(clean(open(a.log, errors="replace").read()))
    s = {"log": a.log, "gds": parse_gds(L), "errors": errors(L)}
elif a.run:
    v = json.loads(gh("run", "view", a.run, "-R", a.repo, "--json", "headSha,headBranch,workflowName,status,conclusion,jobs"))
    s = {"run_id": a.run, "workflow": v["workflowName"], "branch": v["headBranch"], "commit": v["headSha"][:7],
         "ci": v["conclusion"] or v["status"]}
    by = collections.defaultdict(list)
    for j in v["jobs"]:
        by[j["conclusion"] or j["status"]].append(j["name"])
    s["jobs"] = {k: n if k != "success" or len(n) < 6 else len(n) for k, n in by.items()}
    for j in v["jobs"]:
        bad = j["conclusion"] == "failure"
        if not bad and not (j["name"] == "gds" and j["conclusion"] == "success"):
            continue
        L = job_log(a.repo, j["databaseId"])
        if j["name"] == "gds":
            s["gds"] = parse_gds(L)
        if bad:
            s.setdefault("errors", {})[j["name"]] = errors(L) or [x for x in L if x.strip()][-5:]
else:
    p.error("give a run id or --log")
if a.ledger:
    if "gds" not in s or a.log:
        sys.exit("--ledger needs a run id with a finished gds job")
    ledger(s)
print(json.dumps(s, indent=1))
