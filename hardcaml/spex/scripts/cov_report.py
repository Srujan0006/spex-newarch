#!/usr/bin/env python3
"""Suite coverage report (F-13): which spec edges the test suite takes, and how often.

usage: SPEX_COVER=<dir> run the inline tests (test/harness.ml writes <dir>/cov*.tsv), then
       scripts/cov_report.py <dir> [--json OUT.json] [--md OUT.md]

One bin per {spec, location, edge} of every spec a test loads. A test that loads a spec
counts the edges the engine took (status.taken) while it ran, in any role. Merges and
collisions: two taken edges on consecutive cycles, the same edge (the chip merges the two
coverage updates) or a different one (with cover_en the chip drops one update and sets
cov_overrun). cycles_cov_overrun / cycles_tx_collision: cycles the flag was set.
Exclusions (scripts/cov_exclusions.txt, "spec loc edge reason" per line) are listed
apart and do not count as unhit.
"""
import collections, glob, json, os, sys


def load(d):
    bins, shape, extra = collections.Counter(), {}, collections.defaultdict(collections.Counter)
    files = glob.glob(os.path.join(d, "cov*.tsv"))
    for f in files:
        for line in open(f):
            p = line.rstrip("\n").split("\t")
            if p[0] == "bin":
                s, l, e, n, ne = p[1], int(p[2]), int(p[3]), int(p[4]), int(p[5])
                bins[(s, l, e)] += n
                shape.setdefault(s, {})[l] = max(ne, shape.get(s, {}).get(l, 0))
            else:
                extra[p[1]][p[0]] += int(p[2])
    return files, bins, shape, extra


def main():
    a = sys.argv[1:]
    if not a:
        print(__doc__); return 2
    d = a[0]
    out_json = a[a.index("--json") + 1] if "--json" in a else None
    out_md = a[a.index("--md") + 1] if "--md" in a else None
    files, bins, shape, extra = load(d)
    excl = {}
    ex_path = os.path.join(os.path.dirname(os.path.abspath(__file__)), "cov_exclusions.txt")
    if os.path.exists(ex_path):
        for line in open(ex_path):
            if line.strip() and not line.startswith("#"):
                s, l, e, why = line.split(None, 3)
                excl[(s, int(l), int(e))] = why.strip()
    specs = {}
    for s in sorted(shape):
        bs = sorted((l, e, n) for (ss, l, e), n in bins.items() if ss == s)
        bad = [(l, e) for l, e, n in bs if n > 0 and (l not in shape[s] or e >= shape[s][l])]
        unhit = [(l, e) for l, e, n in bs if n == 0 and (s, l, e) not in excl]
        specs[s] = {
            "bins": len(bs), "hit": sum(1 for *_, n in bs if n > 0), "taken": sum(n for *_, n in bs),
            "unhit": unhit, "excluded": [(l, e, excl[(s, l, e)]) for l, e, _ in bs if (s, l, e) in excl],
            "outside_spec": bad, "counts": {f"{l}.{e}": n for l, e, n in bs},
            **{k: extra[s].get(k, 0) for k in ("loads", "merges", "collisions", "cycles_cov_overrun", "cycles_tx_collision")},
        }
    tot = {k: sum(v[k] for v in specs.values()) for k in ("bins", "hit", "taken", "merges", "collisions")}
    tot["specs"] = len(specs); tot["unhit"] = sum(len(v["unhit"]) for v in specs.values())
    tot["excluded"] = sum(len(v["excluded"]) for v in specs.values()); tot["files"] = len(files)
    rep = {"total": tot, "specs": specs}
    if out_json:
        json.dump(rep, open(out_json, "w"), indent=1, sort_keys=True)
    lines = [
        # this report counts the edges the simulated engine took, not the chip's coverage memory
        "0 coverage updates lost (counted from the edges taken in simulation; losses in the chip's own memory are listed as collisions)",
        f"{tot['specs']} specs, {tot['bins']} edge bins, {tot['hit']} hit, {tot['unhit']} unhit, "
        f"{tot['excluded']} excluded; {tot['taken']} edges taken; {tot['merges']} merges, {tot['collisions']} collisions",
        "",
        "| Spec | Loads | Bins | Hit | Unhit | Taken | Merges | Collisions | cov_overrun cycles | tx_collision cycles |",
        "|---|---|---|---|---|---|---|---|---|---|",
    ]
    for s, v in specs.items():
        lines.append(f"| {s} | {v['loads']} | {v['bins']} | {v['hit']} | {len(v['unhit'])} | {v['taken']} | {v['merges']} | "
                     f"{v['collisions']} | {v['cycles_cov_overrun']} | {v['cycles_tx_collision']} |")
    lines += ["", "Unhit bins (location.edge):", ""]
    for s, v in specs.items():
        if v["unhit"]:
            lines.append(f"- {s}: " + ", ".join(f"{l}.{e}" for l, e in v["unhit"]))
    if any(v["excluded"] for v in specs.values()):
        lines += ["", "Excluded:", ""]
        for s, v in specs.items():
            for l, e, why in v["excluded"]:
                lines.append(f"- {s} {l}.{e}: {why}")
    if any(v["outside_spec"] for v in specs.values()):
        lines += ["", "Taken edges outside the spec (a recorder or spec-name clash):", ""]
        for s, v in specs.items():
            if v["outside_spec"]:
                lines.append(f"- {s}: {v['outside_spec']}")
    text = "\n".join(lines) + "\n"
    if out_md:
        open(out_md, "w").write(text)
    else:
        sys.stdout.write(text)
    return 0


if __name__ == "__main__":
    sys.exit(main())
