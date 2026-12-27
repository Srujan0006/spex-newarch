#!/usr/bin/env python3
"""The padded run (version 4, stage 1): with SPEX_PAD=1 the 256-bit record's entry takes version 3's 5 cycles, so the only
planned difference from version 3 is gone. Every expect test of version 3 (commit V3) then runs on this tree, each in its own process, and what it prints is
compared with what version 3's own file expects. A test may differ only if padded_accepted.txt lists it, with the digest of exactly this output and a cause.
So any later change that is more than the entry time fails here. Tests whose name starts with "padded: " have no counterpart in version 3; they check themselves.

  scripts/padded.py [-j N] [FILE.ml ...]   run and compare (default: every test file); exit 1 on a difference that is not accepted
  a test of version 3 whose name had to change is listed with the word "renamed" in place of the digest
  scripts/padded.py --digest FILE.ml ...   also print a line for padded_accepted.txt for each difference (the cause is written by hand)
  scripts/padded.py --selftest             a changed output, a lost test and a changed accepted output must each be caught
"""
import hashlib, os, re, shutil, subprocess, sys, tempfile
from concurrent.futures import ThreadPoolExecutor

V3 = "95719c3"
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ACCEPTED = os.path.join(ROOT, "scripts", "padded_accepted.txt")
RUNNER = "_build/default/test/.spex_test.inline-tests/inline-test-runner.exe"
START = re.compile(r'^let%expect_test "((?:[^"\\]|\\.)*)"', re.M)


def tests(text):
    """{name: (line, [printed blocks])}; blocks without indentation, so that moving a test does not matter"""
    out, found = {}, list(START.finditer(text))
    for k, m in enumerate(found):
        body = text[m.start() : found[k + 1].start() if k + 1 < len(found) else len(text)]
        blocks = re.findall(r"\[@?@?@?%?@?@?expect(\.\w+)?\s*(?:\{(\w*)\|(.*?)\|\2\})?\]", body, re.S)
        if "expect.uncaught_exn" in body:
            blocks.append(("raised", "", ""))
        name = re.sub(r"\s+", " ", m[1])
        while name in out:
            name += "'"
        out[name] = (text.count("\n", 0, m.start()) + 1, [(k, "\n".join(x.strip() for x in b.strip().splitlines())) for k, _, b in blocks])
    return out


def digest(blocks):
    return hashlib.sha256(repr(blocks).encode()).hexdigest()[:16]


def accepted():
    out = {}
    for line in open(ACCEPTED):
        if line.strip() and not line.startswith("#"):
            d, f, name, cause = line.rstrip("\n").split(" | ")
            out[f, name] = d, cause
    return out


def verdict(f, name, want, got, ok):
    """None if this output is fine, else what is wrong"""
    if got is None:
        return None if ok.get((f, name), ("",))[0] == "renamed" else "version 3's test is gone"
    if any(k == "raised" for k, _ in got):
        return "the test failed"
    if name.startswith("padded: "):
        return None
    if got == want:
        return "listed as different, but it is version 3's output" if (f, name) in ok else None
    if (f, name) not in ok:
        return "differs from version 3"
    return None if ok[f, name][0] == digest(got) else "differs from version 3 in another way than the accepted one"


def main():
    args = sys.argv[1:]
    if args == ["--selftest"]:
        want, other = [("", "a 1")], [("", "a 2")]
        ok = {("f", "y"): (digest(other), "cause")}
        cases = [("x", want, want, False), ("x", want, other, True), ("x", want, None, True), ("y", want, other, False), ("y", want, [("", "a 3")], True)]
        ok["f", "r"] = "renamed", "cause"
        cases += [("r", want, None, False), ("r", want, other, True), ("y", want, None, True)]
        cases += [("y", want, want, True), ("padded: z", [], [("raised", "")], True), ("x", want, want + [("raised", "")], True)]
        bad = [c for c in cases if (verdict("f", *c[:3], ok) is not None) != c[3]]
        parsed = tests('let%expect_test "p" =\n  f ();\n  [%expect {|\n    one\n    |}]\n;;\nlet%expect_test "q" = [%expect.unreachable]\n[@@expect.uncaught_exn {| x |}]\n')
        assert parsed["p"][1] == [("", "one")] and ("raised", "") in parsed["q"][1], parsed
        print("selftest:", "failed " + repr(bad) if bad else "every planted difference is caught")
        return bool(bad)
    jobs, show = 9, "--digest" in args
    args = [a for a in args if a != "--digest"]
    if args[:1] == ["-j"]:
        jobs, args = int(args[1]), args[2:]
    ok = accepted()
    old_files = subprocess.run(["git", "ls-tree", "--name-only", V3, "test/"], cwd=ROOT, capture_output=True, text=True, check=True).stdout.split()
    files = args or sorted({os.path.basename(f) for f in old_files if f.endswith(".ml")} | {f for f in os.listdir(ROOT + "/test") if f.endswith(".ml")})
    work = tempfile.mkdtemp(prefix="padded.")
    runner = shutil.copy(os.path.join(ROOT, RUNNER), work)
    src = os.path.join(work, "src")
    for d in ("test", "host", "scripts"):
        shutil.copytree(os.path.join(ROOT, d), os.path.join(src, d))
    todo, bad = [], []
    for f in files:
        old = subprocess.run(["git", "show", f"{V3}:./test/{f}"], cwd=ROOT, capture_output=True, text=True)
        old = tests(old.stdout) if old.returncode == 0 else {}
        here = os.path.join(src, "test", f)
        text = open(here).read() if os.path.exists(here) else ""
        new = tests(text)
        todo += [(f, n, old[n][1], None) for n in old if n not in new]
        todo += [(f, n, old[n][1] if n in old else [], new[n][0]) for n in new if n in old or n.startswith("padded: ")]

    def run(t):
        f, name, want, line = t
        if line is None:
            return t, None
        d = tempfile.mkdtemp(dir=work)
        for x in ("host", "scripts"):
            os.symlink(os.path.join(src, x), os.path.join(d, x))
        os.mkdir(d + "/test")
        for x in (f, "coverage.json"):
            shutil.copy(os.path.join(src, "test", x), d + "/test")
        for x in ("sigrok", "vectors"):
            shutil.copytree(os.path.join(src, "test", x), os.path.join(d, "test", x))
        cmd = [runner, "inline-test-runner", "spex_test", "-only-test", f"{f}:{line}", "-source-tree-root", "..", "-diff-cmd", "-"]
        r = subprocess.run(cmd, cwd=d + "/test", env={**os.environ, "SPEX_PAD": "1"}, capture_output=True)
        out = os.path.join(d, "test", f)
        text = open(out + ".corrected" if os.path.exists(out + ".corrected") else out).read()
        shutil.rmtree(d)
        got = tests(text)[name][1]
        return t, got + ([("raised", "")] if r.returncode not in (0, 2) else [])

    with ThreadPoolExecutor(jobs) as pool:
        for (f, name, want, line), got in pool.map(run, todo):
            why = verdict(f, name, want, got, ok)
            if why:
                bad.append((f, name))
                print(f"{f}: {name}: {why}", flush=True)
                if show and got is not None:
                    print(f"  {digest(got)} | {f} | {name} | CAUSE")
                    a, b = ("\n".join(x for _, x in y).splitlines() for y in (want, got))
                    import difflib
                    print("\n".join("    " + x[:230] for x in difflib.unified_diff(a, b, "version 3", "padded", lineterm="", n=0)), flush=True)
    shutil.rmtree(work)
    for f, n in ok:
        if f in files and (f, n) not in {(t[0], t[1]) for t in todo}:
            bad.append((f, n))
            print(f"{f}: {n}: accepted, but there is no such test")
    print(f"padded run: {len(todo)} tests against version 3 ({V3}), {len([k for k in ok if k[0] in files])} accepted differences, {len(bad)} not accepted")
    return bool(bad)


if __name__ == "__main__":
    sys.exit(main())
