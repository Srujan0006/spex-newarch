#!/usr/bin/env python3
"""Checks the work on the drawn protocols against the public rules (draw.py), from git's history.

usage: gate.py [--final] | --selftest       (anywhere in the repository; exit 1 if a rule is broken)

Frozen   nothing differs from draw.py's FROZEN commit in the chip, the compiler or the host library; src/spex_chip.v has CHIP_SHA256
Plan     plan/<pick>.txt has the parts COVERED, LIMITS (each line with "source:") and FAULTS (exactly 1. 2. 3.)
Order    the plan was committed before the commit that first has the pick's spec, d_<pick>.ml, and never changed after it was first committed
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


def order_errors(root, d, name):
    """the plan is in an earlier commit than the spec, and still the text first committed"""
    first = lambda f: git(root, "log", "--reverse", "--format=%H", "--", f"{d}/{f}").split()[:1]
    plan, spec = first(f"plan/{name}.txt"), first(f"d_{name}.ml")
    here = (root / d / f"d_{name}.ml").exists()
    if not plan:
        return [f"{name}: the plan is not committed"] if here or spec else []
    bad = []
    if git(root, "show", f"{plan[0]}:{d}/plan/{name}.txt") != (root / d / "plan" / f"{name}.txt").read_text():
        bad.append(f"{name}: the plan changed after its first commit {plan[0][:7]}")
    if spec and (spec == plan or subprocess.run(["git", "-C", str(root), "merge-base", "--is-ancestor", plan[0], spec[0]]).returncode):
        bad.append(f"{name}: the plan was not committed before the spec")
    return bad


def check(final):
    root = pathlib.Path(git(HERE, "rev-parse", "--show-toplevel").strip())
    d = str(HERE.relative_to(root))
    bad = [f"changed since the frozen commit: {f}" for f in git(root, "diff", "--name-only", rule("FROZEN"), "--", *KEPT).splitlines()]
    bad += [f"new since the frozen commit: {f}" for f in git(root, "ls-files", "--others", "--exclude-standard", "--", *(str(root / k) for k in KEPT)).splitlines()]
    if hashlib.sha256((root / "src/spex_chip.v").read_bytes()).hexdigest() != rule("CHIP_SHA256"):
        bad.append("src/spex_chip.v is not the frozen chip")
    f = HERE / "picks.txt"
    picks = [l.split()[1] for l in f.read_text().splitlines() if re.match(r" *\d+ ", l)] if f.exists() else []
    names = sorted({p.stem for p in HERE.glob("plan/*.txt")} | {p.stem[2:] for p in HERE.glob("d_*.ml")})
    bad += [f"{n}: not a pick" for n in names if n not in picks]
    for n in names:
        p = HERE / "plan" / f"{n}.txt"
        bad += (plan_errors(n, p.read_text()) if p.exists() else [f"{n}: no plan"]) + (order_errors(root, d, n) if p.exists() else [])
    if final:
        r = (HERE / "results.txt").read_text() if (HERE / "results.txt").exists() else ""
        bad += [f"{n}: no result" for n in picks if len(re.findall(rf"^{re.escape(n)} (?:PASS|PARTIAL|FAIL) \S", r, re.M)) != 1]
        bad += [] if len(picks) == 12 else [f"{len(picks)} picks, not 12"]
    print("\n".join(bad) or f"ok: {len(picks)} picks, {len(names)} with a plan")
    return bool(bad)


def selftest():
    good = "COVERED\none frame\nLIMITS\nbit 10 us; source: a standard\nFAULTS\n1. a\n2. b\n3. c\n"
    cases = [("good plan", not plan_errors("x", good)), ("two faults", bool(plan_errors("x", good.replace("3. c\n", "")))),
             ("four faults", bool(plan_errors("x", good + "4. d\n"))), ("limit without source", bool(plan_errors("x", good.replace("; source: a standard", "")))),
             ("nothing covered", bool(plan_errors("x", good.replace("one frame\n", ""))))]

    def repo(*steps):
        with tempfile.TemporaryDirectory() as t:
            t = pathlib.Path(t); git(t, "init", "-q"); (t / "plan").mkdir()
            for files in steps:
                for f, s in files.items():
                    (t / f).write_text(s)
                git(t, "add", "."); git(t, "-c", "user.name=t", "-c", "user.email=t@t", "commit", "-qm", "x")
            return order_errors(t, ".", "x")
    p, s = "plan/x.txt", "d_x.ml"
    cases += [("plan, then spec", not repo({p: good}, {s: "1"})), ("both in one commit", bool(repo({p: good, s: "1"}))), ("spec first", bool(repo({s: "1"}, {p: good}))),
              ("plan changed later", bool(repo({p: good}, {s: "1"}, {p: good.replace("3. c", "3. easier")}))), ("spec without a plan", bool(repo({s: "1"})))]
    for n, ok in cases:
        print("ok  " if ok else "BAD ", n)
    return not all(ok for _, ok in cases)


if __name__ == "__main__":
    a = sys.argv[1:]
    sys.exit(selftest() if a == ["--selftest"] else check(a == ["--final"]) if a in ([], ["--final"]) else __doc__)
