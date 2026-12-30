#!/usr/bin/env python3
"""Writes the planted bugs' results of a GitHub run (.github/workflows/spex_verify.yaml) into results/raw, for scripts/totals.py.

  scripts/ci_results.py RUN LOGS      LOGS: the folder of `gh run download RUN`; RUN: its number, kept with every result

Each log of scripts/check.py names the tree it ran on. A log of another tree than this one is refused, and so is a run in which a bug is missing or has
two different results: then nothing is written. Only the kinds "bugs" and "host" are read. Proofs and their bugs are keyed by the generated design, the suite's
tests have no lines of their own in the run (scripts/check.py suite).
"""
import json, pathlib, re, sys, time

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import check as c  # noqa: E402
from ci_total import WORDS  # noqa: E402


def read(kind, files, names, expected):
    rows, bad = {}, [] if files else ["%s: no log" % kind]
    for f in files:
        text = f.read_text()
        trees = re.findall(r"^\d+ planted bugs .*, tree (\w+)$", text, re.M)
        if trees != [c.tree(kind)]:
            bad.append("%s: made on tree %s, this one is %s" % (f.name, trees, c.tree(kind)))
        for l in text.splitlines():
            m = re.match(r"(%s) +(.*)" % WORDS, l)
            if not m:
                continue
            n = max((n for n in names if m[2].startswith(n + "  ") or m[2] == n), key=len, default=None)
            if n is None:
                bad.append("%s: a bug that is not in the list: %s" % (f.name, l[:100]))
            elif n in rows and rows[n]["status"] != m[1]:
                bad.append("%s: two results: %s" % (f.name, n))
            else:
                rows[n] = dict(name=n, status=m[1], expected=expected.get(n, ""), seen=m[2][len(n):].strip())
    return rows, bad + ["%s: no result: %s" % (kind, n) for n in names if n not in rows]


def main():
    run, logs = sys.argv[1], pathlib.Path(sys.argv[2])
    import test_host as h

    expected = json.loads(c.EXPECTED.read_text())
    names = [m[0] for _, m in c.mutants() if not expected.get(m[0], "").startswith("property ")]
    got = {"bugs": read("bugs", sorted(logs.glob("**/mutation_*.log")), names, expected),
           "host": read("host", sorted(logs.glob("**/host_mutants.log")), ["host: " + m[0] for m in h.MUTANTS], expected)}
    bad = [b for _, e in got.values() for b in e]
    [print("ERROR: " + b) for b in bad[:20]]
    if bad:
        print("%d errors: nothing written" % len(bad))
        return 1
    for kind, (rows, _) in got.items():
        with open(c.RAW / (kind + ".jsonl"), "a") as f:
            for n, r in rows.items():
                f.write(json.dumps({**r, "tree": c.key(kind, n), "run": run, "at": time.strftime("%Y-%m-%d %H:%M")}) + "\n")
        print("%s: %d results of run %s written" % (kind, len(rows), run))
    return 0


if __name__ == "__main__":
    sys.exit(main() if len(sys.argv) == 3 else __doc__)
