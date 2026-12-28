#!/usr/bin/env python3
"""The one place where totals are made (2026-12-28): results/raw/*.jsonl -> results/totals.json.

  scripts/totals.py            write results/totals.json and print it
  scripts/totals.py --check    fail if totals.json is not what the raw results give, or a number in the documents is not the one in it

Reports and docs/CLAIMS.md take their numbers from totals.json. A document marks such a number as `[=key]` after it, for example
"61 groups [=proofs.proved]"; --check compares each one. Only results of the present tree count (scripts/check.py); the others are "stale".
"""
import collections, json, pathlib, re, sys

HERE = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(HERE / "scripts"))
import check as c  # noqa: E402

DOCS = ["docs/CLAIMS.md", "docs/ENGINE.md", "docs/info.md", "docs/WRITEUP.md", "hardcaml/spex/formal/RESULTS.md"]


def totals():
    out = {}
    last = {}
    for kind in ("suite", "bugs", "host", "proofs", "vacuity"):
        now, rows = c.tree(kind), c.read(kind)
        last[kind] = {r["name"]: r for r in rows if r["tree"] == c.key(kind, r["name"])}  # the last result of each name counts
        n = collections.Counter(r["status"] for r in last[kind].values())
        out[kind] = {"tree": now, "with a result": len(last[kind]), "stale": len({r["name"] for r in rows} - set(last[kind])), **{k.lower().replace(" ", "_"): v for k, v in sorted(n.items())}}
        good = {"suite": "PASSES", "bugs": "CAUGHT", "host": "CAUGHT", "proofs": "PROVED", "vacuity": "CAUGHT"}[kind]
        out[kind]["not " + good.lower()] = sorted(k for k, r in last[kind].items() if r["status"] != good)
    # what there is to run
    import test_host as h
    import vacuity as v

    names = [m[0] for _, m in c.mutants()]
    groups = [g[0] for g in c.groups()]
    aimed = [n for n in names if n in v.TARGETS or n in v.LANE_TARGETS or n in v.SPI_TARGETS]
    tests = ["%s::%s" % (f.name, t or "line %d" % l) for f in sorted((HERE / "test").glob("test_*.ml")) for l, t in c.title_lines(f)] + list(c.FRESH.values())
    for kind, all_ in (("suite", tests), ("bugs", names), ("host", ["host: " + m[0] for m in h.MUTANTS]), ("proofs", groups), ("vacuity", aimed)):
        out[kind]["all"] = len(all_)
        out[kind]["not_run"] = len(set(all_) - set(last[kind]))
    # a property counts only if it holds on the correct design and at least one planted bug breaks it
    g2 = {"P2": "CHECK_ROLE"}
    broken = {r.get("group") for r in last["vacuity"].values() if r["status"] == "CAUGHT"}
    fam = lambda g: re.sub(r"^(P1[7]|P4[014])(_.*|[ab])?$|^(P34).*", lambda m: m[1] or m[3], g)
    broken_f = {fam(g) for g in broken if g}
    proved = {g for g, r in last["proofs"].items() if r["status"] == "PROVED"}
    out["proofs"]["proved and broken by a planted bug"] = len([g for g in proved if fam(g2.get(g, g)) in broken_f])
    out["proofs"]["proved, no planted bug yet"] = sorted(g for g in proved if fam(g2.get(g, g)) not in broken_f)
    # bugs that no test catches: the property named in expected.json must
    want = {n: e[9:] for n, e in json.loads(c.EXPECTED.read_text()).items() if e.startswith("property ")}
    by = [n for n, g in want.items() if last["vacuity"].get(n, {}).get("status") == "CAUGHT" and last["vacuity"][n]["group"] == g]
    out["bugs"]["caught by a property only"] = len(by)
    out["bugs"]["not_run"] = len(set(names) - set(last["bugs"]) - set(want))
    out["bugs"]["not caught by their property yet"] = sorted(set(want) - set(by))
    return out


def main():
    t = totals()
    text = json.dumps(t, indent=1) + "\n"
    f = HERE / "results" / "totals.json"
    if "--check" not in sys.argv:
        f.parent.mkdir(exist_ok=True)
        f.write_text(text)
        print(text)
        return 0
    bad = [] if f.exists() and f.read_text() == text else ["results/totals.json is not what results/raw gives: run scripts/totals.py"]
    for d in DOCS:
        p = HERE.parent.parent / d
        for k, line in enumerate(p.read_text().split("\n") if p.exists() else []):
            for num, key in re.findall(r"([\d,]+)[^\d\[\]]*\[=([a-z]+\.[\w ,]+)\]", line):
                kind, _, item = key.partition(".")
                v = t.get(kind, {}).get(item)
                v = len(v) if isinstance(v, list) else v
                if v != int(num.replace(",", "")):
                    bad.append("%s:%d: %s [=%s], the results give %s" % (d, k + 1, num, key, v))
    [print("ERROR: " + b) for b in bad]
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
