#!/usr/bin/env python3
"""The planted bugs of a run of .github/workflows/spex_verify.yaml: every one must be CAUGHT in the logs of scripts/check.py, by name.

  scripts/ci_total.py LOGS [--only REGEX]

Any other word is not caught: does not build, timed out, crashed, failed elsewhere, survived, or the test fails on the correct design too.
The correct design must pass as well: every property group PROVED (the proofs job); the suite has its own job, and a run without it fails.
A bug that mutation/expected.json leaves to a property counts only if the vacuity job caught it with that property. Exit 1 if one is missing.
"""
import collections, json, pathlib, re, sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import check as c  # noqa: E402

WORDS = "CAUGHT|SURVIVED|NOT RUN|NO BUILD|TIMED OUT|CRASHED|OTHER REASON|CONTROL FAILS|PROVED|FAILS|UNDECIDED|UNDRIVEN|YOSYS ERROR|DIFFERS"
LINE = re.compile(r"^(%s) +(.*?)  " % WORDS)


def main():
    logs, only = pathlib.Path(sys.argv[1]), sys.argv[3] if len(sys.argv) > 3 else ""
    import test_host as h
    import vacuity as v

    expected = json.loads(c.EXPECTED.read_text())
    target = {**v.TARGETS, **v.LANE_TARGETS, **v.SPI_TARGETS}
    names = [m[0] for _, m in c.mutants() if re.search(only, m[0])]
    left = {n: expected[n][9:] for n in names if expected.get(n, "").startswith("property ")}
    want = {"mutation": [n for n in names if n not in left], "vacuity": [n for n in names if n in target], "host": ["host: " + m[0] for m in h.MUTANTS if re.search(only, m[0])]}
    good = collections.defaultdict(lambda: "CAUGHT", proofs="PROVED")
    if not only:
        want["proofs"] = [g[0] for g in c.groups()]
    bad = 0
    for kind, all_ in want.items():
        got = collections.defaultdict(set)
        for f in logs.glob(kind + "_*.log"):
            for l in f.read_text().splitlines():
                m = LINE.match(l + "  ")
                if m:
                    got[m[2]].add(m[1])
        miss = [n for n in all_ if got.get(n) != {good[kind]}]
        print("%s: %d of %d %s" % (kind, len(all_) - len(miss), len(all_), good[kind].lower()))
        [print("  ERROR %s: %s" % (n, ", ".join(sorted(got.get(n, []))) or "no result")) for n in miss]
        bad += len(miss)
        if kind == "vacuity":
            for n, p in left.items():
                if n in miss or not re.match(re.escape(p) + r"(?!\d)", target.get(n, "")):
                    print("  ERROR %s: left to %s, which is not shown to fail" % (n, p))
                    bad += 1
    print("FAIL" if bad else "PASS: every planted bug is caught, every property proved on the correct design")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
