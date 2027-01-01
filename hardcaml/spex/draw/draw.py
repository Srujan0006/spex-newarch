#!/usr/bin/env python3
"""The public draw: which 12 protocols SPEX must describe next. These are the rules. They are public before the random number exists.

THE POOL     pool.txt, in its fixed order (by name): all 111 protocol decoders of libsigrokdecode 0.5.3 (Ubuntu package 0.5.3-4build3), each with its group or the reason why it is out. The
             file's SHA-256 is POOL_SHA256 below. "own", 24 decoders: a wire format of its own (the decoder reads wires). "layer", 36 decoders: a device or a layer on a bus (the decoder reads
             another decoder's output). sigrok's field "inputs" decides this, not we. Out are only protocols and devices that SPEX already has a spec for, and decoders that are no protocol.
             Protocols that we expect to fail are in: some have more signals than the chip has pins.
THE NUMBER   drand (League of Entropy), the chain with the hash CHAIN below, round ROUND. It appears at the time that --when prints. If these rules were not public at least 12 hours before that,
             the draw is void and a later round is named in a new public commit.
THE PICKS    12: 6 from "own" and 6 from "layer". For each decoder of a group take SHA-256 of "<randomness in hex, small letters>:<decoder id>"; the 6 smallest are drawn. There is no second draw,
             and no pick is exchanged or left out.
FROZEN       The chip, the compiler and the host library: commit FROZEN. The chip is src/spex_chip.v there, with the SHA-256 CHIP_SHA256; its Hardcaml source is hardcaml/spex/src, the same as at
             e5c5d70a72aeb57d6a493b4c658beef2e7be47b8, where it was frozen. Only specs, their tables and tests are written for the draw. If a pick needs a change in the chip, the compiler or the host
             library, it is a FAIL.

FOR EACH PICK
  1  Before any spec of it runs, a commit says: which part of the protocol is covered, each time limit with its source, and the three planted faults. The part must hold one complete normal transfer
     (a frame, a command with its answer, a register written and read). A "layer" pick needs its own commands and registers, not only the bus.
     For each pick, the three faults are written down and committed before SPEX is run on them. They are not replaced afterwards. A fault that is not caught is reported.
  2  A Drive spec plays one side. Its waveform must be right for an oracle written from the protocol's description, and for sigrok's own decoder where that decoder can read it.
  3  A Check spec listens only. It must log nothing on correct traffic, at the slow and at the fast end of the limits, and must log each of the three faults: one wrong time, one wrong or missing
     element of the sequence, one wrong value where the protocol has a check value (else a second wrong time).
RESULTS      PASS     Drive is right, Check is silent on correct traffic, and 3 of 3 faults are logged
             PARTIAL  only one of Drive and Check works, or fewer than 3 faults are logged. It is not counted as a pass
             FAIL     neither works, or it was not finished by 2027-01-13 12:00 UTC, or it does not fit the chip: a complete normal transfer needs more pins, memory or speed than there is. A pick that
                      does not fit is a failure and is not redrawn; if a smaller part of it works, that is told beside the FAIL
             Every pick is reported, failures included, for each group and in all. The reports say that the same AI wrote specs and tests, and that all of it is simulation.

usage: draw.py --when | --check | --draw | --example      (Python 3 only. --check: the pool against its hash, and against sigrok's decoders if they are installed; --draw: fetch the round from two
servers and print the picks; --example: the same with round 6000000, which was public long before, so that the script can be tried. Its picks mean nothing)
"""
import datetime, hashlib, json, pathlib, re, sys, urllib.request

CHAIN = "8990e7a9aaed2ffed73dbd7092123d6f289930540d7651336225dc172e51b2ce"
GENESIS, PERIOD = 1595431050, 30
ROUND = 6776246
PICKS = {"own": 6, "layer": 6}
POOL_SHA256 = "36db3c8838f0629dd4c27152caf4915fcf8392d1a96d311ff9ce8621ab7abc55"
FROZEN = "7664cc27f9ae8ff661214cd864c7cdd943894b5c"
CHIP_SHA256 = "285362a4c569f93e9865082b40114bd5778316831cce4a30b66e82cc2a676f28"  # git show 7664cc2:src/spex_chip.v | sha256sum
SERVERS = ("https://api.drand.sh", "https://drand.cloudflare.com")
HERE = pathlib.Path(__file__).resolve().parent


def pool():
    rows = [l.split(None, 2) for l in (HERE / "pool.txt").read_text().splitlines() if l.strip() and not l.startswith("#")]
    return [(r[0], r[1], r[2] if len(r) > 2 else "") for r in rows]  # id, group (own, layer, out), remark


def picks(randomness):
    out = []
    for group, n in PICKS.items():
        ids = [i for i, g, _ in pool() if g == group]
        out += [(i, group) for i in sorted(ids, key=lambda i: hashlib.sha256(f"{randomness}:{i}".encode()).hexdigest())[:n]]
    return out


def when():
    return datetime.datetime.fromtimestamp(GENESIS + (ROUND - 1) * PERIOD, datetime.timezone.utc)


def check():
    p, bad = pool(), []
    if hashlib.sha256((HERE / "pool.txt").read_bytes()).hexdigest() != POOL_SHA256:
        bad.append("pool.txt is not the file of the rules")
    if [i for i, _, _ in p] != sorted(i for i, _, _ in p):
        bad.append("pool.txt is not in its order")
    d = pathlib.Path("/usr/share/libsigrokdecode/decoders")
    here = {f.parent.name: f.read_text() for f in d.glob("*/pd.py")}
    if not here:
        print("sigrok's decoders are not installed: only the file is checked")
        return bad
    if {i for i, _, _ in p} != set(here) or len(p) != len(here):
        bad.append(f"the pool and the installed decoders differ: {sorted({i for i, _, _ in p} ^ set(here))}")
    for i, g, why in p:
        m = re.search(r"^\s+inputs\s*=\s*\[(.*?)\]", here.get(i, ""), re.M | re.S)
        raw = m is None or "logic" in m.group(1)  # z80 writes it in another form; its input is logic
        if g not in ("own", "layer", "out") or (g != "out" and (g == "own") != raw) or (g == "out" and not why):
            bad.append(f"{i}: group {g}, but its input is {m and m.group(1)}, remark '{why}'")
    n = {g: sum(x == g for _, x, _ in p) for g in ("own", "layer", "out")}
    print(f"{len(p)} decoders: {n['own']} own + {n['layer']} layer = {n['own'] + n['layer']} in, {n['out']} out")
    return bad + ([] if n["own"] + n["layer"] >= 40 else ["fewer than 40 in the pool"])


def fetch(round_):
    got = []
    for s in SERVERS:
        r = json.load(urllib.request.urlopen(urllib.request.Request(f"{s}/{CHAIN}/public/{round_}", headers={"User-Agent": "draw"}), timeout=30))
        if r["round"] != round_ or hashlib.sha256(bytes.fromhex(r["signature"])).hexdigest() != r["randomness"]:
            sys.exit(f"{s}: not this round, or the number is not the hash of its signature")
        got.append(r["randomness"])
    if len(set(got)) != 1:
        sys.exit("the servers disagree")
    return got[0]


def main():
    a = sys.argv[1:]
    if a == ["--when"]:
        print(f"round {ROUND} at {when():%Y-%m-%d %H:%M:%S} UTC")
    elif a == ["--check"]:
        bad = check()
        print("\n".join(bad) or "ok")
        return bool(bad)
    elif a in (["--draw"], ["--example"]):
        n = ROUND if a == ["--draw"] else 6000000
        if n == ROUND and datetime.datetime.now(datetime.timezone.utc) < when():
            sys.exit(f"too early: round {ROUND} comes at {when():%Y-%m-%d %H:%M:%S} UTC")
        r = fetch(n)
        print(f"{'EXAMPLE, no draw: ' if n != ROUND else ''}round {n}, randomness {r}")
        for k, (i, g) in enumerate(picks(r), 1):
            print(f"{k:2} {i:16} {g}")
    else:
        sys.exit(__doc__)
    return 0


if __name__ == "__main__":
    sys.exit(main())
