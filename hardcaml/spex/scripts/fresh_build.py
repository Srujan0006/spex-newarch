#!/usr/bin/env python3
"""Every generated file of the chip against a fresh build, by content (2026-12-28; until then only file times were compared, and the hardened
copy of the chip had stayed at stage 1 of version 4 during stage 2, BUGS 77).

  scripts/fresh_build.py [GEN_EXE IMAGE_EXE]           the Verilog in out/, harden/src/ and the repository's src/; the images; the root project
  scripts/fresh_build.py --vectors [GEN_EXE VECTORS_EXE]   the recorded test vectors (minutes)

Part of `dune test` (check/dune). Exit 1 with the name of each file that differs or is missing.
"""
import hashlib, os, pathlib, re, subprocess, sys, tempfile

here = pathlib.Path(os.path.abspath(__file__)).parent.parent
parts = here.parts
SPEX = pathlib.Path(*parts[: parts.index("_build")]) if "_build" in parts else here  # dune runs a copy
ROOT = SPEX.parent.parent
bad, seen = [], 0


def compare(name, fresh, f, header=False):
    global seen
    seen += 1
    if not f.exists():
        return bad.append("%s: missing" % name)
    old = f.read_bytes()
    if header:  # sync_root.py puts one line in front
        old = old.split(b"\n", 1)[1]
    if old != fresh:
        bad.append("%s: not what the sources give now" % name)


args = [a for a in sys.argv[1:] if not a.startswith("--")]
bins = SPEX / "_build" / "default"
gen = os.path.abspath(args[0]) if args else str(bins / "bin/gen.exe")
with tempfile.TemporaryDirectory() as d:
    d = pathlib.Path(d)
    subprocess.run([gen, str(d)], check=True, stdout=subprocess.DEVNULL)
    if "--vectors" in sys.argv:
        exe = os.path.abspath(args[1]) if args else str(bins / "test/vectors/vectors.exe")
        ps = [subprocess.Popen([exe, str(d), part], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL) for part in ("core", "chip")]
        if [p.wait() for p in ps] != [0, 0]:
            sys.exit("the vector recorder failed")
        compare("test/vectors_chip.txt", (d / "vectors_chip.txt").read_bytes(), ROOT / "test/vectors_chip.txt", header=True)
        for f in ("tb.v", "tb_chip.v"):
            compare("out/" + f, (d / f).read_bytes(), SPEX / "out" / f)
    else:
        v = {f.name: f.read_bytes() for f in d.glob("*.v")}
        for f in ("spex_core.v", "spex_lane.v", "spex_sim_top.v", "spex_chip.v"):
            compare("out/" + f, v[f], SPEX / "out" / f)
        # the chip that is built is the clock-gated one: its first line names the hash of its source and of the rest (harden/make_chip.sh, which proves them equal)
        sha = lambda b: hashlib.sha256(b).hexdigest().encode()
        for name, f, skip in (("harden/src/spex_chip.v", SPEX / "harden/src/spex_chip.v", 0), ("src/spex_chip.v", ROOT / "src/spex_chip.v", 1)):
            seen += 1
            first, rest = f.read_bytes().split(b"\n", skip)[-1].split(b"\n", 1)
            m = re.search(rb"source ([0-9a-f]{64}) rest ([0-9a-f]{64})$", first)
            if not m or m[1] != sha(v["spex_chip.v"]) or m[2] != sha(rest):
                bad.append("%s: not what harden/make_chip.sh writes from the sources" % name)
        image = os.path.abspath(args[1]) if args else str(bins / "bin/image.exe")
        i = d / "images"
        i.mkdir()
        subprocess.run([image, "all", str(i)], check=True, stdout=subprocess.DEVNULL)
        for f in sorted(i.glob("*.img")):
            compare("examples/images/" + f.name, f.read_bytes(), SPEX / "examples/images" / f.name)
        # the other files of the root project are copies of harden/
        sys.path.insert(0, str(SPEX / "harden"))
        sys.dont_write_bytecode = True
        import sync_root

        for src, dst in sync_root.plan():
            if os.path.exists(src) and not os.path.relpath(src, sync_root.ROOT).startswith("..") and not src.endswith(("spex_chip.v", "vectors_chip.txt")):
                seen += 1
                if not os.path.exists(dst) or open(dst).read() != sync_root.content(src, dst):
                    bad.append("%s: not what harden/sync_root.py writes" % os.path.relpath(dst, sync_root.ROOT))
for b in bad:
    print("STALE " + b)
print("%d generated files compared with a fresh build, %d differ" % (seen, len(bad)))
sys.exit(1 if bad else 0)
