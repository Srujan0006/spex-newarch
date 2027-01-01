#!/usr/bin/env python3
"""Checks the work on the drawn protocols against the public rules (draw.py), from git's history.

usage: gate.py [--final] | --selftest       (anywhere in the repository; exit 1 if a rule is broken)

Frozen   nothing differs from draw.py's FROZEN commit in the chip, the compiler or the host library; src/spex_chip.v has CHIP_SHA256
Plans    plans.txt has one part for each pick of picks.txt: "== <pick> | order <1..12> | at most <hours> h", then COVERED, LIMITS (each line with "source:") and FAULTS (exactly 1. 2. 3.)
Order    plans.txt was committed before the commit that first has a spec, d_<pick>.ml, never changed after its first commit, and is public (on the remote branch drawn) before a spec exists
--final  every pick of picks.txt also has a line "<pick> <PASS|PARTIAL|FAIL> <reason>" in results.txt
"""
import hashlib, os, pathlib, re, subprocess, sys, tempfile

HERE = pathlib.Path(__file__).resolve().parent
KEPT = ["src", "info.yaml", "hardcaml/spex/src", "hardcaml/spex/host", "hardcaml/spex/bin", "hardcaml/spex/harden", "hardcaml/spex/synth"]


def rule(name):
    return re.search(rf'^{name} = "(\w+)"', (HERE / "draw.py").read_text(), re.M)[1]


def git(root, *a):
    return subprocess.run(("git", "-C", str(root)) + a, check=True, capture_output=True, text=True).stdout


def plan_errors(name, text):
    parts = dict(re.findall(r"^(COVERED|LIMITS|FAULTS)\n(.*?)(?=^(?:COVERED|LIMITS|FAULTS)$|\Z)", text, re.M | re.S))
    bad = [f"{name}: no part {k}" for k in ("COVERED", "LIMITS", "FAULTS") if not parts.get(k, "").strip()]
    bad += [f"{name}: a limit without a source: {l.strip()}" for l in parts.get("LIMITS", "").splitlines() if l.strip() and "source:" not in l]
    if re.findall(r"^(\d)\. \S", parts.get("FAULTS", ""), re.M) != ["1", "2", "3"]:
        bad.append(f"{name}: the faults are not exactly 1. 2. 3.")
    return bad


def file_errors(text, picks):
    """plans.txt as a whole: a part for each pick, each once, and an order without gaps"""
    got = re.findall(r"^== (\S+) \| order (\d+) \| at most (\d+) h\n(.*?)(?=^== |\Z)", text, re.M | re.S)
    bad = [] if len(got) == len(re.findall(r"^==", text, re.M)) else ["plans.txt: a heading is not '== <pick> | order N | at most H h'"]
    if sorted(g[0] for g in got) != sorted(picks):
        bad.append(f"plans.txt: its picks are not those of picks.txt: {sorted(set(picks) ^ {g[0] for g in got})}")
    if sorted(int(g[1]) for g in got) != list(range(1, len(picks) + 1)):
        bad.append("plans.txt: the order is not 1, 2, 3 ...")
    return bad + [e for g in got for e in plan_errors(g[0], g[3])]


def order_errors(root, d, public):
    """the plans are in an earlier commit than any spec, still the text first committed, and in [public] before a spec exists"""
    first = lambda f: git(root, "log", "--reverse", "--format=%H", "--", f"{d}/{f}").split()[:1]
    inside = lambda a, b: subprocess.run(["git", "-C", str(root), "merge-base", "--is-ancestor", a, b], capture_output=True).returncode == 0
    plan, specs = first("plans.txt"), sorted(p.name for p in (root / d).glob("d_*.ml"))
    if not plan:
        return ["plans.txt is not committed"] if specs or (root / d / "plans.txt").exists() else []
    bad = []
    if not (root / d / "plans.txt").exists() or git(root, "show", f"{plan[0]}:{d}/plans.txt") != (root / d / "plans.txt").read_text():
        bad.append(f"plans.txt changed after its first commit {plan[0][:7]}")
    if specs and not inside(plan[0], public):
        bad.append(f"a spec exists, but the plans are not public on {public}")
    for f in specs:
        c = first(f)
        if c and (c == plan or not inside(plan[0], c[0])):
            bad.append(f"{f}: the plans were not committed before it")
    return bad


def check(final):
    root = pathlib.Path(git(HERE, "rev-parse", "--show-toplevel").strip())
    d = str(HERE.relative_to(root))
    bad = [f"changed since the frozen commit: {f}" for f in git(root, "diff", "--name-only", rule("FROZEN"), "--", *KEPT).splitlines()]
    bad += [f"new since the frozen commit: {f}" for f in git(root, "ls-files", "--others", "--exclude-standard", "--", *(str(root / k) for k in KEPT)).splitlines()]
    if hashlib.sha256((root / "src/spex_chip.v").read_bytes()).hexdigest() != rule("CHIP_SHA256"):
        bad.append("src/spex_chip.v is not the frozen chip")
    f, p = HERE / "picks.txt", HERE / "plans.txt"
    picks = [l.split()[1] for l in f.read_text().splitlines() if re.match(r" *\d+ ", l)] if f.exists() else []
    bad += [f"{s.name}: not a pick" for s in HERE.glob("d_*.ml") if s.stem[2:] not in picks]
    bad += (file_errors(p.read_text(), picks) if p.exists() else []) + order_errors(root, d, "newarch/drawn")
    if final:
        r = (HERE / "results.txt").read_text() if (HERE / "results.txt").exists() else ""
        bad += [f"{n}: no result" for n in picks if len(re.findall(rf"^{re.escape(n)} (?:PASS|PARTIAL|FAIL) \S", r, re.M)) != 1]
        bad += [] if len(picks) == 12 else [f"{len(picks)} picks, not 12"]
    print("\n".join(bad) or f"ok: {len(picks)} picks, {'plans written' if p.exists() else 'no plans yet'}, {len(list(HERE.glob('d_*.ml')))} specs")
    return bool(bad)


def selftest():
    good = "COVERED\none frame\nLIMITS\nbit 10 us; source: a standard\nFAULTS\n1. a\n2. b\n3. c\n"
    cases = [("good plan", not plan_errors("x", good)), ("two faults", bool(plan_errors("x", good.replace("3. c\n", "")))),
             ("four faults", bool(plan_errors("x", good + "4. d\n"))), ("limit without source", bool(plan_errors("x", good.replace("; source: a standard", "")))),
             ("nothing covered", bool(plan_errors("x", good.replace("one frame\n", ""))))]

    whole = "== x | order 1 | at most 3 h\n" + good + "== y | order 2 | at most 4 h\n" + good
    cases += [("whole file", not file_errors(whole, ["x", "y"])), ("a pick left out", bool(file_errors(whole, ["x", "y", "z"]))), ("a pick twice", bool(file_errors(whole + whole, ["x", "y"]))),
              ("no time limit", bool(file_errors(whole.replace(" | at most 4 h", ""), ["x", "y"]))), ("same order twice", bool(file_errors(whole.replace("order 2", "order 1"), ["x", "y"])))]

    def repo(*steps, public=1):
        """commits [steps]; the branch "public" is at the commit number [public]"""
        with tempfile.TemporaryDirectory() as t:
            t = pathlib.Path(t); git(t, "init", "-q")
            for k, files in enumerate(steps, 1):
                for f, s in files.items():
                    (t / f).write_text(s)
                git(t, "add", "."); git(t, "-c", "user.name=t", "-c", "user.email=t@t", "commit", "-qm", "x")
                if k == public:
                    git(t, "branch", "public")
            return order_errors(t, ".", "public")
    p, s = "plans.txt", "d_x.ml"
    cases += [("plans, then spec", not repo({p: good}, {s: "1"})), ("both in one commit", bool(repo({p: good, s: "1"}))), ("spec first", bool(repo({s: "1"}, {p: good}, public=2))),
              ("plans changed later", bool(repo({p: good}, {s: "1"}, {p: good.replace("3. c", "3. easier")}))), ("spec without plans", bool(repo({s: "1"}))),
              ("spec before the plans are public", bool(repo({"a": "1"}, {p: good}, {s: "1"}))), ("never published", bool(repo({p: good}, {s: "1"}, public=9)))]
    for n, ok in cases:
        print("ok  " if ok else "BAD ", n)
    return not all(ok for _, ok in cases)


if __name__ == "__main__":
    a = sys.argv[1:]
    sys.exit(selftest() if a == ["--selftest"] else check(a == ["--final"]) if a in ([], ["--final"]) else __doc__)
