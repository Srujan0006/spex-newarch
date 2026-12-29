#!/usr/bin/env python3
"""Run planted bugs and proofs one by one, and write each result down as soon as it is there.

  scripts/check.py selftest                                 this script against cases with a known answer
  scripts/check.py suite   [-j N] [--only REGEX]            every OCaml test on its own, on the correct design
  scripts/check.py bugs    [-j N] [--only REGEX] [--list]   planted bugs (mutation/mutate.py) against the test each one is expected to fail
  scripts/check.py host    [-j N] [--only REGEX]            the same for the host library's bugs (host/test_host.py)
  scripts/check.py proofs  [-j N] [--only REGEX] [-T SECS]  every property group on the correct design
  scripts/check.py vacuity [-j N] [--only REGEX] [-T SECS]  each planted bug of formal/vacuity.py against the property it is aimed at

One line of JSON per result goes to results/raw/<kind>.jsonl (flushed at once: a restart loses only the jobs in progress). A line carries
[tree], a hash of everything the result depends on; a job whose result is already there for the present tree is not run again
(--again runs it). --shard i/n takes every n-th one, --strict ends with 1 if one is not caught: both for the GitHub workflow. scripts/totals.py makes the totals, and only from lines of the present tree.

A planted bug is CAUGHT only if the expected test, or property, is seen to fail, by name:
  - the bug compiles, and the same test passes on the correct design (run first, in the same way);
  - that test runs to its end and its output differs. The names are in mutation/expected.json, "file.ml::start of the title", or only
    "file.ml" for bugs from before version 4's stage 3: then any test of the file counts, and the ones that failed are recorded. "property P37": no
    test catches this one, the property must ([vacuity]).
Everything else has its own word and is not caught: NOT RUN, NO BUILD, TIMED OUT, CRASHED, OTHER REASON (the bench failed, not the design:
a net it reads is gone, no memory, a file missing), CONTROL FAILS, SURVIVED. For a property also UNDECIDED, YOSYS ERROR and UNDRIVEN (the bug
removed a net that the property reads, so it failed on a free input).

A new job starts only while MEM MB of memory are free (default 700) and fewer than N run.
"""
import argparse, collections, fcntl, functools, hashlib, json, os, pathlib, re, shutil, subprocess, sys, tempfile, threading, time

HERE = pathlib.Path(__file__).resolve().parent.parent
RAW = HERE / "results" / "raw"
EXPECTED = HERE / "mutation" / "expected.json"
WORK = pathlib.Path(os.environ.get("CHECK_WORK", pathlib.Path.home() / ".cache" / "spex_check" / HERE.parent.parent.name))
EXPECTED_TEXT = None
MEM = int(os.environ.get("MEM", "700"))
OTHER = re.compile(r"no register |no port |no such signal|Out_of_memory|Stack_overflow|Out of memory|Sys_error|Unix_error|No such file|\(Not_found|Not_found_s")
sys.path[:0] = [str(HERE / "mutation"), str(HERE / "formal"), str(HERE / "host")]


def digest(*parts):
    h = hashlib.sha256()
    for p in parts:
        for f in sorted(p) if isinstance(p, list) else [p]:
            h.update(f.encode() if isinstance(f, str) else str(f.relative_to(HERE)).encode() + b"\0" + f.read_bytes())
    return h.hexdigest()[:16]


def glob(*pats):
    return [f for p in pats for f in HERE.glob(p) if f.is_file()]


# what each kind of result depends on; [group]: a property group, which depends on its own block and script only
def tree(kind, group=None):
    if kind in ("bugs", "suite"):
        return digest(glob("src/*.ml", "test/*.ml", "test/coverage.json", "host/examples/*.py"))
    if kind == "host":
        return digest(glob("src/*.ml", "host/*.py", "host/examples/*.py", "examples/images/*"))
    # the proofs depend on the generated design, not on the text it comes from
    parts = {"E": ("spex_core.v", ["off_equiv.sh"]), "L": ("spex_lane.v", ["lane_props.sv", "prove_lanes.sh"]), "S": ("spex_host_spi.v", ["spi_props.sv", "prove_spi.sh"]),
             "": ("spex_core.v", ["spex_props.sv", "prove.sh", "trace_cone.sh"])}
    if group is None:
        return digest([HERE / "out" / v for v, _ in parts.values()], [HERE / "formal" / f for _, fs in parts.values() for f in fs])
    v, fs = parts[group[0] if group[0] in "ES" or re.match(r"L\d", group) and group != "L4" else ""]
    return digest(HERE / "out" / v, [HERE / "formal" / f for f in fs])


@functools.lru_cache(None)
def test_tree(f):
    """the sources, and of the tests only the file [f] with the test modules it names, and those that they name"""
    text = {p.stem.capitalize(): (p, set(re.findall(r"\b[A-Z]\w*", p.read_text()))) for p in (HERE / "test").glob("*.ml")}
    seen, todo = set(), [pathlib.Path(f).stem.capitalize()]
    while todo:
        m = todo.pop()
        if m in text and m not in seen:
            seen.add(m)
            todo += text[m][1]
    return digest(glob("src/*.ml", "test/coverage.json", "host/examples/*.py"), [text[m][0] for m in seen])


@functools.lru_cache(None)
def key(kind, name):
    """what the result [name] depends on: the files, and for a planted bug its own text and what must catch it"""
    if kind == "suite" and "::" in name:
        return test_tree(name.split("::")[0])
    if kind == "suite":  # the generated files
        return digest(glob("src/*.ml", "bin/*.ml", "test/*.ml", "test/vectors/*.ml", "out/*.v", "harden/**/*", "examples/images/*", "scripts/fresh_build.py"))
    if kind == "proofs":
        return digest(tree(kind, name))
    expected = json.loads(EXPECTED.read_text())
    if kind == "host":
        import test_host as h

        return digest(tree_once(kind), repr([m for m in h.MUTANTS if "host: " + m[0] == name]), str(expected.get(name)))
    text = repr([(str(f), m) for f, m in mutants() if m[0] == name])
    if kind == "bugs":
        want = expected.get(name, "")
        return digest(test_tree(want.split("::")[0]) if want.startswith("test_") else tree_once(kind), text, want)
    import vacuity as v

    target = v.TARGETS.get(name) or v.LANE_TARGETS.get(name) or v.SPI_TARGETS.get(name) or "P"
    return digest(tree_once(kind, target), text, target)


@functools.lru_cache(None)
def tree_once(kind, group=None):
    return tree(kind, group)


def read(kind):
    f = RAW / (kind + ".jsonl")
    return [json.loads(l) for l in f.read_text().splitlines() if l.strip()] if f.exists() else []


class Log:
    bad = 0  # results of this run that are not good ones; for --strict

    def __init__(self, kind):
        RAW.mkdir(parents=True, exist_ok=True)
        self.kind, self.tree, self.lock = kind, tree(kind), threading.Lock()
        self.have = {r["name"]: r for r in read(kind) if r["tree"] == key(kind, r["name"])}

    def add(self, name, status, **more):
        if tree(self.kind) != self.tree:  # e.g. a test file edited meanwhile: its tests have other line numbers
            print("STOPPED: the sources changed during the run; %s is not written down" % name, flush=True)
            os._exit(3)
        self.bad += status not in ("PASSES", "CAUGHT", "PROVED")
        row = dict(name=name, status=status, **more, tree=key(self.kind, name), at=time.strftime("%Y-%m-%d %H:%M"))
        with self.lock:
            with open(RAW / (self.kind + ".jsonl"), "a") as f:
                fcntl.flock(f, fcntl.LOCK_EX)
                f.write(json.dumps(row) + "\n")
                f.flush()
                os.fsync(f.fileno())
            print("%-13s %s  %s" % (status, name, str(more.get("seen", ""))[:110]), flush=True)


def free_mb():
    return int(re.search(r"MemAvailable:\s+(\d+)", open("/proc/meminfo").read())[1]) // 1024


def pool(jobs, n, work):
    """[work(job)] for each job, [n] at once, a new one only while memory is free (one always runs)."""
    jobs, live, gate = list(jobs), [], threading.Lock()

    def loop(k):
        while True:
            with gate:
                while live and free_mb() < MEM:
                    time.sleep(2)
                if not jobs:
                    return
                job = jobs.pop(0)
                live.append(job)
                time.sleep(0.3)
            try:
                work(job, k)
            finally:
                live.remove(job)

    ts = [threading.Thread(target=loop, args=(k,)) for k in range(n)]
    [t.start() for t in ts]
    [t.join() for t in ts]


def part(todo, args):
    """--shard i/n: every n-th job from i, for the jobs of the GitHub workflow"""
    i, n = map(int, (getattr(args, "shard", None) or "0/1").split("/"))
    assert 0 <= i < n
    return todo[i::n]


# ---- planted bugs against tests ----
def mutants():
    import mutate as m

    src = open(HERE / "mutation" / "mutate.py").read()
    body = src[src.index("    mutants = ("):src.index("    allow_f =")]
    ns = dict(vars(m))
    exec("if 1:\n" + body, ns)
    return ns["mutants"]


def title_lines(f):
    """(line, title) of every test in the file."""
    return [(k + 1, m[1]) for k, l in enumerate(f.read_text().split("\n")) for m in [re.match(r'let%expect_test (?:\(?"((?:[^"\\]|\\.)*)"?|_)', l)] if m]


def run_test(exe, root, f, line, secs):
    """(status, what was seen) of one test file, or of the test at [line], with this runner. PASSES or DIFFERS or the reason it says nothing."""
    w = pathlib.Path(tempfile.mkdtemp(prefix="run.", dir=WORK))
    try:
        (w / "test").mkdir()
        for x in ("host", "scripts", "harden", "src", "bin"):
            os.symlink(root / x, w / x)
        for x in os.listdir(HERE / "test"):
            if x in (f, "coverage.json"):
                shutil.copy(root / "test" / x, w / "test")
            elif x in ("sigrok", "vectors"):
                os.symlink(HERE / "test" / x, w / "test" / x)
        which = ["-only-test", "%s:%d" % (f, line)] if line else ["-partition", f]
        try:
            p = subprocess.run([str(exe), "inline-test-runner", "spex_test", *which, "-source-tree-root", "..", "-diff-cmd", "-"],
                               cwd=w / "test", capture_output=True, text=True, errors="replace", timeout=secs)
        except subprocess.TimeoutExpired:
            return "TIMED OUT", "%d s" % secs
        if p.returncode != 0:
            return "CRASHED", "exit %d: %s" % (p.returncode, (p.stdout + p.stderr)[-150:])
        old, c = (root / "test" / f).read_text(), w / "test" / (f + ".corrected")
        new = c.read_text(errors="replace") if c.exists() else old
        if new == old:
            return "PASSES", ""
        # the tests whose text changed; the first changed lines
        import difflib

        a, b, tests, added = old.split("\n"), new.split("\n"), [], []
        heads = title_lines(root / "test" / f)
        for tag, i1, i2, j1, j2 in difflib.SequenceMatcher(None, a, b, autojunk=False).get_opcodes():
            if tag != "equal":
                t = [h for h in heads if h[0] <= i1 + 1]
                if t and t[-1][1] not in tests:
                    tests.append(t[-1][1])
                added += b[j1:j2]
        text = "\n".join(added)
        o = OTHER.search(text)
        if o:
            return "OTHER REASON", "%s in %s" % (o[0].strip(), tests)
        return "DIFFERS", tests
    finally:
        shutil.rmtree(w, ignore_errors=True)


FRESH = {"": "generated files: a fresh build", "--vectors": "generated files: the recorded vectors"}
EXE = pathlib.Path("_build/default/test/.spex_test.inline-tests/inline-test-runner.exe")


def suite(args):
    """Every test as a job of its own, by file and line; the longest first (as the last run timed them)."""
    log = Log("suite")
    if subprocess.run("dune build --root . ./test/.spex_test.inline-tests/inline-test-runner.exe ./bin/gen.exe ./bin/image.exe ./test/vectors/vectors.exe", shell=True, cwd=HERE).returncode:
        sys.exit("does not build")
    WORK.mkdir(parents=True, exist_ok=True)
    exe = WORK / "suite.exe"
    exe.unlink(missing_ok=True)
    shutil.copy(HERE / EXE, exe)
    was = {r["name"]: r.get("secs", 0) for r in read("suite")}
    todo = []
    for f in sorted((HERE / "test").glob("test_*.ml")):
        for line, title in title_lines(f):
            name = "%s::%s" % (f.name, title or "line %d" % line)
            if not (args.only and not re.search(args.only, name)) and (args.again or log.have.get(name, {}).get("status") != "PASSES"):
                todo.append((f.name, line, name))
    # a test that ends with an exception and has that written down as its expected text passes for ever and checks nothing (BUGS 81)
    for f in sorted((HERE / "test").glob("test_*.ml")):
        if re.search(r"expect\.unreachable|expect\.uncaught_exn", f.read_text()):
            log.add("%s: no exception as the expected text" % f.name, "DIFFERS", seen="a test in this file expects an uncaught exception")
    todo.sort(key=lambda j: -was.get(j[2], 50))
    if not args.only:
        todo = [("scripts/fresh_build.py", a, FRESH[a]) for a in FRESH if args.again or log.have.get(FRESH[a], {}).get("status") != "PASSES"] + todo
    print("%d tests to run, tree %s" % (len(todo), log.tree), flush=True)

    def one(job, k):
        t0 = time.time()
        if job[0] == "scripts/fresh_build.py":  # generated files (also in `dune test`)
            p = subprocess.run([sys.executable, "-B", job[0]] + job[1].split(), cwd=HERE, capture_output=True, text=True)
            return log.add(job[2], "DIFFERS" if p.returncode else "PASSES", seen=(p.stdout + p.stderr)[-300:], secs=round(time.time() - t0))
        status, seen = run_test(exe, HERE, job[0], job[1], args.T or 3000)
        log.add(job[2], status, seen=str(seen), secs=round(time.time() - t0))

    pool(todo, args.j or 8, one)


def bugs(args):
    log = Log("bugs")
    expected = json.loads(EXPECTED_TEXT or EXPECTED.read_text())
    todo, secs = [], args.T or 1500
    for src, (name, old, new) in mutants():
        if args.only and not re.search(args.only, name):
            continue
        if log.have.get(name, {}).get("status") == "CAUGHT" and not args.again:
            continue
        if expected.get(name, "").startswith("property "):
            continue
        todo.append((src, name, old, new))
    todo = part(todo, args)
    print("%d planted bugs to run, tree %s" % (len(todo), log.tree), flush=True)
    if args.list:
        return [print("  %s <- %s" % (n, expected.get(n, "NO EXPECTED TEST"))) for _, n, _, _ in todo]
    WORK.mkdir(parents=True, exist_ok=True)
    only_one = open(WORK / "lock", "w")  # two runs would build in the same trees
    fcntl.flock(only_one, fcntl.LOCK_EX)
    control, clock, builds = {}, threading.Lock(), threading.Semaphore(3)  # a build takes 300 MB a file
    was = {r["name"]: r.get("secs", 60) for r in read("suite")}
    hits = collections.Counter(r.get("seen") for r in read("bugs") if r["status"] == "CAUGHT")

    def tree_of(k):
        """a copy of the tree to build in, one per worker; its _build stays for the next run"""
        t = WORK / ("tree%d" % k)
        t.mkdir(exist_ok=True)
        subprocess.run(["rsync", "-a", "--delete", "--exclude", "_build", "--exclude", "results", "--exclude", "out", "--exclude", "formal/mut", str(HERE) + "/", str(t) + "/"], check=True)
        return t

    def build(t):
        with builds:
            p = subprocess.run("dune build -j 3 --root . ./test/.spex_test.inline-tests/inline-test-runner.exe 2>&1", shell=True, cwd=t, capture_output=True, text=True)
        return p.returncode == 0, p.stdout

    exe = EXE
    if todo:
        ok, why = build(tree_of(0))
        if not ok:
            sys.exit("the correct design does not build:\n" + why[-2000:])
        (WORK / "good.exe").unlink(missing_ok=True)
        shutil.copy(WORK / "tree0" / exe, WORK / "good.exe")

    def one(job, k):
        src, name, old, new = job
        want = expected.get(name)
        if not want:
            return log.add(name, "NOT RUN", seen="no expected test in mutation/expected.json")
        f, _, title = want.partition("::")
        line = None
        if title:
            at = [l for l, t in title_lines(HERE / "test" / f) if t and t.startswith(title)]
            if len(at) != 1:
                return log.add(name, "NOT RUN", expected=want, seen="%d tests have this title" % len(at))
            line = at[0]
        # only the file is named: its tests one at a time, the quick ones and those that caught other bugs first, until one fails; that one is written down as [title]
        lines = [line] if line else [l for l, t in sorted(title_lines(HERE / "test" / f), key=lambda h: was.get("%s::%s" % (f, h[1] or "line %d" % h[0]), 60) / (1 + hits[h[1]]))]

        def passes(line):
            with clock:
                lock = control.setdefault((f, line), [threading.Lock(), None])
            with lock[0]:
                if lock[1] is None:
                    lock[1] = run_test(WORK / "good.exe", HERE, f, line, secs)
            return lock[1]

        if line and passes(line)[0] != "PASSES":
            return log.add(name, "CONTROL FAILS", expected=want, seen="on the correct design: %s %s" % passes(line))
        if (HERE / src).read_text().count(old) != 1:
            return log.add(name, "NOT RUN", expected=want, seen="the pattern is not found exactly once")
        t, t0, worst = tree_of(k), time.time(), None
        g = t / src
        text = g.read_text()
        try:
            g.write_text(text.replace(old, new))
            ok, why = build(t)
            if not ok:
                return log.add(name, "NO BUILD", expected=want, seen=why[-200:])
            for line in lines:
                status, seen = run_test(t / exe, t, f, line, secs)
                if status == "DIFFERS" and passes(line)[0] == "PASSES":
                    break
                if status == "DIFFERS":
                    status, seen = "CONTROL FAILS", "on the correct design: %s %s" % passes(line)
                if status != "PASSES":
                    worst = status, seen
            else:  # no test failed as it should: the first other word, if any, is the result
                status, seen = worst or (status, seen)
        finally:
            g.write_text(text)
        if status == "DIFFERS":
            status = "CAUGHT" if (not title or any(x.startswith(title) for x in seen if x)) else "OTHER REASON"
            seen = "; ".join(str(x) for x in seen)
        log.add(name, "SURVIVED" if status == "PASSES" else status, expected=want, seen=seen, secs=round(time.time() - t0))

    pool(todo, args.j or 3, one)
    return getattr(log, "bad", 0)


SELF = [
    ("self: nothing is changed", "src/engine.ml", "open! Base\n", "open! Base\n\n", "SURVIVED"),
    ("self: does not compile", "src/engine.ml", "open! Base\n", "open! Base\nlet () = 1 + true\n", "NO BUILD"),
    ("self: the bench cannot find a register", "test/test_compute.ml", '"f_cmp_o%d"', '"f_cmp_zz%d"', "OTHER REASON"),
    ("self: the test does not end", "test/test_compute.ml", "let chip ?(two = false)", "let () = if Array.length (Stdlib.Sys.argv) > 1 then (while true do () done)\nlet chip ?(two = false)", "TIMED OUT"),
    ("self: the program ends with an error", "test/test_compute.ml", "let chip ?(two = false)", "let () = if Array.length (Stdlib.Sys.argv) > 1 then Stdlib.exit 7\nlet chip ?(two = false)", "CRASHED"),
    ("self: a real bug", "src/alu.ml", None, None, "CAUGHT"),
]


def selftest(args):
    """This script must call each of these what it is. The bugs are in the scratch copy only."""
    global mutants, Log, SELF
    a = next(x for f, x in mutants() if x[0].startswith("F2.2") and str(f) == "src/alu.ml")
    rows = {}

    class Log:
        def __init__(self, kind):
            self.have, self.tree = {}, tree(kind)

        def add(self, name, status, **more):
            rows[name] = status
            print("%-13s %s  %s" % (status, name, str(more.get("seen", ""))[:110]), flush=True)

    want = "test_compute.ml::F2.9: a table byte as a source stays"
    fake = [(pathlib.Path(f), (n, old, new) if old else (n, a[1], a[2])) for n, f, old, new, _ in SELF]
    mutants = lambda: fake
    exp = json.loads(EXPECTED.read_text())
    exp = {n: exp[a[0]] if old is None else want for n, _, old, _, _ in SELF}
    global EXPECTED_TEXT
    EXPECTED_TEXT = json.dumps(exp)
    args.T = args.T or 60
    bugs(args)
    lines = {"P1  Output 0 of miter was asserted in frame 3": "FAILS", "P1  UNDRIVEN f_x (Output 0 was asserted in frame 3)": "UNDRIVEN", "P1  Property UNDECIDED (900 s)": "UNDECIDED",
             "P1  no counterexample to depth 40": "UNDECIDED", "P1  YOSYS ERROR: x": "YOSYS ERROR", "P1  TIMED OUT before depth 40 (900 s; last: )": "UNDECIDED", "P1  Property proved.": "PROVED",
             "P1  NO SUCH NET: spex_core/f_x": "UNDRIVEN", "P1  UNDECIDED: base [Status: PASSED] step []": "UNDECIDED", "P1  asserted: base [Assert failed in x] step []": "FAILS", "": "UNDECIDED"}
    bad = [n for n, _, _, _, w in SELF if rows.get(n) != w] + [l for l, w in lines.items() if verdict(l) != w]
    [print("ERROR: wrong word for: " + b) for b in bad]
    print("self-test: %d cases, %d wrong" % (len(SELF) + len(lines), len(bad)))
    sys.exit(1 if bad else 0)


def host(args):
    import test_host as h

    log = Log("host")
    expected = json.loads(EXPECTED.read_text())
    todo = [m for m in h.MUTANTS if not (args.only and not re.search(args.only, m[0])) and (args.again or log.have.get("host: " + m[0], {}).get("status") != "CAUGHT")]
    todo = part(todo, args)
    print("%d planted bugs of the host library to run, tree %s" % (len(todo), log.tree), flush=True)
    WORK.mkdir(parents=True, exist_ok=True)
    good, clock = {}, threading.Lock()
    p = subprocess.run("dune build --root . ./host/bridge/bridge.exe ./bin/image.exe ./bin/gen.exe ./bin/learn.exe 2>&1", shell=True, cwd=HERE, capture_output=True, text=True)
    if p.returncode:
        sys.exit("the programs of the host tests do not build:\n" + p.stdout[-2000:])

    def go(test, change=None):
        top = pathlib.Path(tempfile.mkdtemp(prefix="host.", dir=WORK))
        w = top / "hardcaml" / "spex"  # some tests read ../../docs
        try:
            w.mkdir(parents=True)
            shutil.copytree(HERE.parent.parent / "docs", top / "docs")
            for x in os.listdir(HERE):
                if x not in ("host", "results", "examples"):
                    os.symlink(HERE / x, w / x)
            shutil.copytree(HERE / "examples", w / "examples")  # copies, not links: some bugs are written into these two folders
            shutil.copytree(HERE / "host", w / "host", ignore=shutil.ignore_patterns("__pycache__"))
            if change:
                f = (w / "host" / change[0]).resolve()
                assert f.is_relative_to(top.resolve()), "a planted bug would be written outside the copy: %s" % f
                f.write_text(f.read_text().replace(change[1], change[2]))
            try:
                p = subprocess.run([sys.executable, "-B", "-m", "pytest", "-q", "-p", "no:cacheprovider", "test_host.py::" + test], cwd=w / "host", capture_output=True, text=True, timeout=args.T or 900,
                                   env=dict(os.environ, COLUMNS="1000"))  # pytest cuts the reason to the width: "FileNotFou..." must not pass for a failed check
            except subprocess.TimeoutExpired:
                return "TIMED OUT", ""
            failed = re.findall(r"^FAILED \S+::(\w+)(.*)", p.stdout, re.M)
            if p.returncode == 0:
                return "PASSES", ""
            if p.returncode != 1 or not failed or failed[0][0] != test or not failed[0][1]:
                return "CRASHED", p.stdout[-200:]
            if re.search(r"SyntaxError|ImportError|NameError|FileNotFoundError|MemoryError|TypeError|AttributeError", failed[0][1]):
                return "OTHER REASON", failed[0][1][:200]
            return "CAUGHT", (test + failed[0][1])[:200]
        finally:
            shutil.rmtree(top, ignore_errors=True)

    def one(m, k):
        name, (_, old, new), where = "host: " + m[0], m[:3], m[3] if len(m) > 3 else "spex_host.py"
        test = expected.get(name)
        if not test:
            return log.add(name, "NOT RUN", seen="no expected test in mutation/expected.json")
        if (HERE / "host" / where).read_text().count(old) != 1:
            return log.add(name, "NOT RUN", expected=test, seen="the pattern is not found exactly once")
        with clock:
            lock = good.setdefault(test, [threading.Lock(), None])
        with lock[0]:
            lock[1] = lock[1] or go(test)
        if lock[1][0] != "PASSES":
            return log.add(name, "CONTROL FAILS", expected=test, seen=str(lock[1]))
        t0 = time.time()
        status, seen = go(test, (where, old, new))
        log.add(name, "SURVIVED" if status == "PASSES" else status, expected=test, seen=seen, secs=round(time.time() - t0))

    pool(todo, args.j or 4, one)
    return getattr(log, "bad", 0)


# ---- proofs ----
def groups():
    """every property group that the three prove scripts run by default, and those named as undecided"""
    sh = (HERE / "formal" / "prove.sh").read_text()
    var = dict(re.findall(r'^(P4[01])="([^"]*)"', sh, re.M))
    core = re.search(r"^for g in \$\{PROPS:-([^}]*)\}", sh, re.M)[1]
    core = re.sub(r"\$(P4[01])", lambda m: var[m[1]], core).split()
    lanes = re.search(r"\$\{PROPS:-([^}]*)\}", (HERE / "formal" / "prove_lanes.sh").read_text())[1].split()
    spi = re.search(r"\$\{PROPS:-([^}]*)\}", (HERE / "formal" / "prove_spi.sh").read_text())[1].split()
    return [(g, "prove.sh", "spex_core.v") for g in core] + [("P34j2", "prove.sh", "spex_core.v")] + [(g, "prove_lanes.sh", "spex_lane.v") for g in lanes] + [(g, "prove_spi.sh", "spex_host_spi.v") for g in spi] + [(g, "off_equiv.sh", "spex_core.v") for g in EQ]


# whole-core comparisons (formal/off_equiv.sh): SELF, the commit whose core is the base (None: the design itself), the preparation
EQ = {"EQ5": ("5", "8dece36", "scorr -F 10; dc2;"), "EQ6": ("6", None, "scorr -F 10; dc2;")}


def compare(g, w, verilog, env):
    """[env] BMC: a search from a state in which a start is near, for planted bugs"""
    self_, commit, pre = EQ[g]
    base = w / "base.v"
    if commit:
        r = subprocess.run(["git", "show", commit + ":hardcaml/spex/out/spex_core.v"], cwd=HERE, capture_output=True)
        if r.returncode:
            return "%s no output: git show %s" % (g, commit)
        base.write_bytes(r.stdout)
    else:
        shutil.copy(verilog, base)
    e = dict(os.environ, SELF=self_, PRE="strash;" if "BMC" in env else pre, **env)
    p = subprocess.run(["sh", "./off_equiv.sh", str(base), str(verilog)], cwd=w, env=e, capture_output=True, text=True)
    rows = [l for l in p.stdout.splitlines() if re.search("asserted|proved\\.|UNDEC", l)]
    return "%s %s" % (g, rows[-1].strip() if rows else "no output: " + (p.stdout + p.stderr)[-200:])


def prove(g, script, verilog, env, keep=None):
    """the script's own line for the group, run in a folder of its own"""
    WORK.mkdir(parents=True, exist_ok=True)
    w = pathlib.Path(tempfile.mkdtemp(prefix="prove.%s." % g, dir=WORK))
    try:
        for f in glob("formal/*.sv", "formal/*.sh"):
            shutil.copy(f, w)
        if g in EQ:
            return compare(g, w, verilog, env)
        p = subprocess.run(["sh", "./" + script, str(verilog)], cwd=w, env=dict(os.environ, PROPS=g, **env), capture_output=True, text=True)
        rows = [l for l in p.stdout.splitlines() if l.strip() and not l.startswith("NOT PROVED")]
        return rows[-1].strip() if rows else "no output: " + p.stderr[-200:]
    finally:
        shutil.rmtree(w, ignore_errors=True)


def verdict(r):
    if "UNDRIVEN" in r or "NO SUCH NET" in r:
        return "UNDRIVEN"
    if "YOSYS ERROR" in r or "no output" in r or "NO PAIRS" in r:
        return "YOSYS ERROR"
    if re.search(r"was asserted|counterexample: |Assert failed|\basserted: ", r):
        return "FAILS"
    if "Property proved" in r:
        return "PROVED"
    return "UNDECIDED"


# seconds that some groups need on an idle machine; the others end in a few minutes
SLOW = {"P41_21_0": 12000, "P41_21_1": 12000, "P41_21_3": 12000, "P41_21_4": 12000, "P41_21_5": 12000, "P40_21_3": 5000, "P2": 3000}


def fresh():
    if subprocess.run([sys.executable, "scripts/fresh.py", "out/spex_core.v", "out/spex_lane.v", "out/spex_host_spi.v"], cwd=HERE).returncode != 0:
        sys.exit(2)


def proofs(args):
    fresh()
    log = Log("proofs")
    todo = [g for g in groups() if not (args.only and not re.fullmatch(args.only, g[0])) and (args.again or log.have.get(g[0], {}).get("status") != "PROVED")]
    print("%d property groups to run, tree %s" % (len(todo), log.tree), flush=True)
    # the verilog as it was at the start: a build during the run must not change it
    snap = pathlib.Path(tempfile.mkdtemp(prefix="v.", dir=(WORK.mkdir(parents=True, exist_ok=True), WORK)[1]))
    for f in ("spex_core.v", "spex_lane.v", "spex_host_spi.v"):
        shutil.copy(HERE / "out" / f, snap)

    def one(job, k):
        g, script, f = job
        t0 = time.time()
        r = prove(g, script, snap / f, {"T": str(args.T or SLOW.get(g, 2400))})
        log.add(g, verdict(r), seen=r[:400], secs=round(time.time() - t0))

    pool(todo, args.j or 3, one)
    return getattr(log, "bad", 0)
    shutil.rmtree(snap)


def vacuity(args):
    import mutate as m
    import vacuity as v

    fresh()
    log = Log("vacuity")
    todo = []
    for src, (name, old, new) in mutants():
        for targets, script, f, srcs in ((v.TARGETS, "prove.sh", "spex_core.v", (m.SRC, m.LAYOUT, m.ALU)), (v.LANE_TARGETS, "prove_lanes.sh", "spex_lane.v", (m.LANE,)), (v.SPI_TARGETS, "prove_spi.sh", "spex_host_spi.v", (m.SPI,))):
            if src in srcs and name in targets and not (args.only and not re.search(args.only, name)) and (args.again or log.have.get(name, {}).get("status") != "CAUGHT"):
                todo.append((src, name, old, new, targets[name], script, f))
    todo = part(todo, args)
    print("%d planted bugs to run against their property, tree %s" % (len(todo), log.tree), flush=True)
    if args.list:
        return [print("  %s -> %s" % (t[1], t[4])) for t in todo]
    WORK.mkdir(parents=True, exist_ok=True)
    blk = threading.Lock()
    t = WORK / "treev"

    def one(job, k):
        src, name, old, new, target, script, f = job
        g = re.match(r"(EQ\d|P4[01]_\d\d_\d|P17_\d|P34[a-j]\d?|[PLS]\d+[a-j]?)", target)[1]
        g = "CHECK_ROLE" if g == "P2" else g
        t0 = time.time()
        d = pathlib.Path(tempfile.mkdtemp(prefix="mv.", dir=WORK))
        try:
            with blk:  # one build tree: the generator alone builds in seconds
                t.mkdir(exist_ok=True)
                subprocess.run(["rsync", "-a", "--delete", "--exclude", "_build", "--exclude", "results", "--exclude", "out", "--exclude", "formal", str(HERE) + "/", str(t) + "/"], check=True)
                text = (t / src).read_text()
                if text.count(old) != 1:
                    return log.add(name, "NOT RUN", expected=target, seen="the pattern is not found exactly once")
                (t / src).write_text(text.replace(old, new))
                p = subprocess.run("dune build --root . bin/gen.exe 2>&1", shell=True, cwd=t, capture_output=True, text=True)
                if p.returncode == 0:
                    p = subprocess.run([str(t / "_build/default/bin/gen.exe"), str(d)], cwd=t, capture_output=True, text=True)
                (t / src).write_text(text)
            if p.returncode != 0 or not (d / f).exists():
                return log.add(name, "NO BUILD", expected=target, seen=(p.stdout + p.stderr)[-200:])
            if (d / f).read_bytes() == (HERE / "out" / f).read_bytes():
                return log.add(name, "SURVIVED", expected=target, seen="the generated design is the same")
            env = {"T": str(args.T or 1200)}
            if script == "prove.sh" and (g in ("P5", "P27") or "full FIFO" in name):
                env["BMC"] = "100"  # PDR does not find these; a plain search does
            if g in EQ:
                env.update(BMC="30", IV="1")  # reach a start quickly; then look for the difference
            if script == "prove_lanes.sh" and g not in ("L1", "L10"):
                env["BMC"] = "40"
                if name in v.NARROW or name in v.NARROW2:
                    env.update(BMC="50", NARROW="1" if name in v.NARROW else "2")
            r = prove(g, script, d / f, env)
            s = verdict(r)
            if s == "UNDECIDED" and script != "prove_lanes.sh" and "BMC" not in env:  # a proof engine that gives up: search for the counterexample
                r2 = prove(g, script, d / f, dict(env, BMC="60"))
                if verdict(r2) == "FAILS":
                    r, s = r2, "FAILS"
            s = {"FAILS": "CAUGHT", "PROVED": "SURVIVED"}.get(s, "SURVIVED" if "no counterexample" in r else s)
            log.add(name, s, expected=target, group=g, seen=r[:300], secs=round(time.time() - t0))
        finally:
            shutil.rmtree(d, ignore_errors=True)

    pool(todo, args.j or 3, one)
    return getattr(log, "bad", 0)


if __name__ == "__main__":
    a = argparse.ArgumentParser()
    a.add_argument("kind", choices=["selftest", "suite", "bugs", "host", "proofs", "vacuity"])
    a.add_argument("-j", type=int)
    a.add_argument("-T", type=int)
    a.add_argument("--only")
    a.add_argument("--again", action="store_true")
    a.add_argument("--list", action="store_true")
    a.add_argument("--shard", help="i/n; bugs, host and vacuity")
    a.add_argument("--strict", action="store_true", help="bugs, host and vacuity: exit 1 if a result of this run is not CAUGHT")
    args = a.parse_args()
    os.chdir(HERE)
    if not shutil.which("dune"):  # a shell without the opam environment
        for k, v in re.findall(r"^(\w+)='(.*?)'; export", subprocess.run(["opam", "env", "--switch=spex", "--set-switch"], capture_output=True, text=True).stdout, re.M):
            os.environ[k] = v
    if (args.shard or args.strict) and args.kind not in ("bugs", "host", "vacuity"):
        a.error("--shard and --strict are for planted bugs")
    bad = globals()[args.kind](args)
    sys.exit(1 if args.strict and bad else 0)
