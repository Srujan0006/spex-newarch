#!/usr/bin/env python3
"""List every file that README.md or docs/*.md names and Git does not track.

docs/notes/ holds dated records, published as written, so they are not checked.

usage: python3 scripts/check_doc_links.py            (any directory of the repo)
Exit status 1 when a name is neither tracked nor in ALLOW, or an ALLOW entry is no longer used.

A name is any path-like word with a known extension, or a directory glob such as tests/model/*.
It counts as tracked when it matches a tracked file from the repo root, from the document's
folder, from hardcaml/spex, or as the tail of a tracked path (docs often give a bare file name).
"""
import fnmatch, pathlib, posixpath, re, subprocess, sys

# name -> why a document may name it although it is not tracked
V1 = "version 1, archived, not published (said at the top of CLAIMS' History and of BUGS.md)"
ALLOW = {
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
    return 1 if missing or set(ALLOW) - used else 0


if __name__ == "__main__":
    sys.exit(main())
