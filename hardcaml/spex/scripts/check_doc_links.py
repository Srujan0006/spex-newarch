#!/usr/bin/env python3
"""Check the documents: every file they name is tracked, and the current facts agree.

The first check lists every file that README.md or docs/*.md names and Git does not track. The
second compares the current documents (CURRENT below; of CLAIMS.md the part above "## History")
with docs/facts.json and fails on a different value, on a fact no document states, on a retired
figure (STALE) and on a superscript that lost its "^" (224 - 1 for 2^24 - 1).

docs/notes/ holds dated records, published as written, so they are not checked.

usage: python3 scripts/check_doc_links.py            (any directory of the repo)
       python3 scripts/check_doc_links.py --selftest   (each planted fault must be caught)
Exit status 1 on any finding.

A name is any path-like word with a known extension, or a directory glob such as tests/model/*.
It counts as tracked when it matches a tracked file from the repo root, from the document's
folder, from hardcaml/spex, or as the tail of a tracked path (docs often give a bare file name).
"""
import fnmatch, json, pathlib, posixpath, re, subprocess, sys

# name -> why a document may name it although it is not tracked
V1 = "version 1, archived, not published (said at the top of CLAIMS' History and of BUGS.md)"
FA = "fetch-ahead, removed in version 3 (branch v3); the file is in the history up to 90ae2b6"
G2 = "group 2 experiments, parked on the local branch v2-g2-probe (docs/notes/GROUP2_PROBES.md there)"
ALLOW = {
    "test_fetch_ahead.ml": FA,
    "fetch_ahead.ml": FA,
    "docs/notes/GROUP2_PROBES.md": G2,
    "experiments/group2/core_timing.sh": G2,
    "experiments/macro_floorplan/README.md": V1,
    "experiments/macro_floorplan/gen_variants.py": V1,
    "experiments/rtl_spike/README.md": V1,
    "probe_tables.py": V1,
    "s4.ys": V1,
    "s4b.ys": V1,
    "s4c.ys": V1,
    "scripts/build_tchecker.sh": V1,
    "scripts/export_tchecker.py": V1,
    "scripts/mutate_model.py": V1,
    "spec/i2c.py": V1,
    "spec/spi.py": V1,
    "tests/model/test_compiler.py": V1,
    "tests/model/test_decoder.py": V1,
    "tests/model/test_metamorphic.py": V1,
    "tests/model/test_rules.py": V1,
    "tests/oracles/i2c.py": V1,
    "synth/ihp/ihp_typ.ys": V1,
}

EXT = "md|py|ml|mli|sv|v|sh|json|csv|txt|yaml|yml|tcl|rpt|log|svg|ys|sby|sdc"
NAME = re.compile(
    r"(?<![\w/.~-])"
    r"((?:~/)?(?:\.?[\w-][\w.-]*/)*"
    r"(?:\.?[\w*{}-][\w.*{},-]*\.(?:" + EXT + r")(?![\w])|\*(?![\w*.])))"
)
BASES = ("", "hardcaml/spex", "hardcaml/spex/harden")

CURRENT = ("README.md", "hardcaml/spex/harden/info.md", "hardcaml/spex/harden/info.yaml",
           "docs/WRITEUP.md", "docs/ISA.md", "docs/JUDGES.md", "docs/SPEC_GUIDE.md", "docs/CLAIMS.md")  # a missing one is skipped

# fact -> patterns whose group is the stated value
PATTERNS = {
    "default_clock_mhz": [r"default clock is (\d+) MHz", r"specs assume(?: a)? (\d+) MHz"],
    "signoff_ns": [r"signed off at ([\d.]+) ns"],
    "worst_hold_slack_ns": [r"[Ww]orst hold slack is ([\d.]+) ns", r"smallest hold slack is ([\d.]+) ns"],
    "sck_divisor": [r"(?:SCK|SPI clock)[^.;|]{0,40}?(?:<=|\u2264|at most|up to|at or below) clk ?/ ?(\d+)"],
    "vector_cycles": [r"replays ([\d,]+) (?:recorded )?cycles"],
    "mutants": [r"([\d,]+) hand-written [^|]{0,40}?mutants are killed", r"([\d,]+) hand-written bugs"],
    "tests": [r"[Aa]ll ([\d,]+) tests of the suite"],
    "proofs": [r"([\d,]+) groups of properties"],
    "protocol_families": [r"(\d+) protocol famil"],
    "named_specs": [r"(\d+) named specs"],
    "gds_run": [r"official build(?: at that clock,| in) gds run (\d{11})"],
}
# regex -> why it must not appear in a current document
STALE = {
    r"5[17]\.[57] ?MHz": "slow-corner figure of an older chip",
    r"6bd1895|5590cc4": "an older chip",
    r"\b48 ?MHz": "no longer a clock this chip is signed off for",
    r"244,978|191,517|\b290 (?:hand-written|planted)|\b41 (?:groups|property)": "count of an older chip",
    r"\b0\.10 ns": "hold uncertainty of an experiment",
    r"(?<![\d,^.])2(?:16|24|32) ?[-\u2212] ?1(?![\d,])": "lost superscript: write 2^n - 1",
}


def fact_errors(docs, facts):
    """docs: {path: text}; facts: {name: value}."""
    errors, seen = [], set()
    for path, text in docs.items():
        for n, line in enumerate(text.splitlines(), 1):
            for name, patterns in PATTERNS.items():
                for pattern in patterns:
                    for value in re.findall(pattern, line):
                        seen.add(name)
                        if value != facts[name]:
                            errors.append(f"{path}:{n}: {name} is {value}, docs/facts.json says {facts[name]}")
            for pattern, why in STALE.items():
                m = re.search(pattern, line)
                if m:
                    errors.append(f"{path}:{n}: {m.group(0)!r}: {why}")
            m = re.search(r"^\s*clock_hz:\s*(\d+)", line)
            if m and int(m.group(1)) != int(facts["default_clock_mhz"]) * 1_000_000:
                errors.append(f"{path}:{n}: clock_hz {m.group(1)} is not the default clock")
    errors += [f"docs/facts.json: no current document states {name}" for name in PATTERNS if name not in seen]
    return errors


def load(root):
    docs = {p: (root / p).read_text() for p in CURRENT if (root / p).exists()}
    if "docs/CLAIMS.md" in docs:
        docs["docs/CLAIMS.md"] = docs["docs/CLAIMS.md"].split("\n## History", 1)[0]
    facts = {k: v["value"] for k, v in json.loads((root / "docs/facts.json").read_text()).items()}
    return docs, facts


def selftest(root):
    docs, facts = load(root)
    planted = {
        "old MHz figure in the README": ("README.md", "Runs at up to 57.7 MHz at the slow corner."),
        "version 1's MHz figure": ("README.md", "Runs at up to 51.5 MHz at the slow corner."),
        "old count of planted bugs": ("docs/WRITEUP.md", "290 hand-written bugs went in."),
        "clock_hz 48000000": ("hardcaml/spex/harden/info.yaml", "  clock_hz:     48000000"),
        "SCK limit of clk / 6": ("README.md", "Host SCK at most clk / 6."),
        "lost superscript": ("README.md", "The window ends at 216 - 1."),
    }
    clean = len(fact_errors(docs, facts))
    failed = [what for what, (path, line) in planted.items()
              if len(fact_errors({**docs, path: docs[path] + "\n" + line + "\n"}, facts)) <= clean]
    bad = NAME.findall("see `nope/missing.md`")
    tracked = set(git("-C", str(root), "ls-files").splitlines())
    if bad != ["nope/missing.md"] or tracked_match(bad[0], "", tracked):
        failed.append("bad reference")
    for what in failed:
        print(f"selftest: planted fault not caught: {what}")
    print(f"selftest: {len(planted) + 1 - len(failed)}/{len(planted) + 1} planted faults caught")
    return 1 if failed else 0


def git(*args):
    return subprocess.run(("git",) + args, check=True, capture_output=True, text=True).stdout


def tracked_match(name, folder, tracked):
    for base in (folder,) + BASES:
        path = posixpath.normpath(posixpath.join(base, name))
        if path in tracked or ("*" in path and fnmatch.filter(tracked, path)):
            return True
    return any(fnmatch.fnmatch(t, "*/" + name) for t in tracked)


def main():
    root = pathlib.Path(git("rev-parse", "--show-toplevel").strip())
    if "--selftest" in sys.argv:
        return selftest(root)
    tracked = set(git("-C", str(root), "ls-files").splitlines())
    docs = ["README.md"] + sorted(f for f in tracked if fnmatch.fnmatch(f, "docs/*.md") and f.count("/") == 1)
    missing, used = [], set()
    for doc in docs:
        for n, line in enumerate((root / doc).read_text().splitlines(), 1):
            for name in NAME.findall(line):
                if name.startswith("**"):
                    name = name[2:]  # markdown bold in front of a file name
                if "/" not in name and name.startswith("*"):
                    continue  # markdown emphasis, not a file
                if tracked_match(name, posixpath.dirname(doc), tracked):
                    continue
                if name in ALLOW:
                    used.add(name)
                else:
                    missing.append((name, doc, n))
    for name, doc, n in sorted(missing):
        print(f"{doc}:{n}: {name} is not tracked")
    for name in sorted(set(ALLOW) - used):
        print(f"ALLOW entry not used: {name}")
    print(f"{len({m[0] for m in missing})} untracked names in {len(missing)} places")
    errors = fact_errors(*load(root))
    for error in errors:
        print(error)
    print(f"{len(errors)} fact errors")
    return 1 if missing or errors or set(ALLOW) - used else 0


if __name__ == "__main__":
    sys.exit(main())
