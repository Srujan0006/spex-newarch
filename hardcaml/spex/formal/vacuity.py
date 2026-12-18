#!/usr/bin/env python3
"""Non-vacuity check for the formal properties: each property must FAIL on at least
one RTL mutant. Applies a mutant from mutation/mutate.py to src/engine.ml or src/lane.ml,
generates Verilog into formal/mut/, and runs formal/prove.sh (core) or
formal/prove_lanes.sh (bit lane, L1-L3) on it.

usage: python3 formal/vacuity.py      (from the repo root, with opam env loaded)
"""
import subprocess, pathlib, sys, re, os
sys.path.insert(0, "mutation")
from mutate import MUTANTS, LANE_MUTANTS

SRC = pathlib.Path("src/engine.ml")
LANE = pathlib.Path("src/lane.ml")
# mutant name -> property it should break
TARGETS = {
    "edge priority: edge 1 beats edge 0": "P1 (lowest true edge wins)",
    "pin changes during entry are lost": "P3 (first change and its time are kept)",
    "Check role drives the pins": "P2 (Check role never drives)",
    "TIMEOUT logged every cycle, not once per visit": "P4 (one TIMEOUT per visit)",
    "AMBIGUOUS: suppression dropped": "P7 (ambiguous input never selects an edge)",
    "store write while running reaches the SRAM": "P8 (no host SRAM write while running)",
    "coverage read while running returns SRAM data": "P8 (no host SRAM write while running)",
    "recover jumps to the live recover_loc": "P9 (recover uses the latched recover_loc)",
    "image_valid set by a crc_expect write": "P11 (image_valid only from a matching sweep)",
    "the image check sweep skips the last word": "P11 (image_valid only from a matching sweep)",
    "start allowed while the image is invalid": "P10 (never leaves IDLE while the image is invalid)",
    "AMBIGUOUS only when no edge fires": "P7 (ambiguous input never selects an edge)",
    "AMBIGUOUS: chg_mask left out of the relevant mask": "P7 (ambiguous input never selects an edge)",
    "pin source select read from the next pin's field": "L4 (a lane drives only the pins selected for it)",
    "pin source 'lane 1 AND engine' reads lane 0": "L4 (a lane drives only the pins selected for it)",
    "rx_to_tx ignored: lane bytes stay in the RX FIFO": "P12 (with rx_to_tx, lane bytes never reach the RX FIFO)",
    "FIFO empty from used's low bits (full reads as empty)": "P5 (TX FIFO never full and empty at once)",
    "lane write lets bytes into the spec region": "P14 (a lane write lands at its accepted, in-region address)",
    "RX region check ignores pkt_len": "P14 (a lane write lands at its accepted, in-region address)",
    "lane byte written one address on": "P14 (a lane write lands at its accepted, in-region address)",
    "write-back not abandoned when the engine takes the port": "P13 (a FETCH read cycle does the engine's read)",
    "spec_locs write keeps a pending write-back": "P14 (a lane write lands at its accepted, in-region address)",
    "store port granted during a write-back": "P14 (a lane write lands at its accepted, in-region address)",
    "write-back replaces the next byte": "P14 (a lane write lands at its accepted, in-region address)",
    "spec_locs write keeps a waiting lane byte": "P8 (nothing written inside the spec region while running)",
    "lane write register overwritten while full": "P15 (each accepted lane byte is written once)",
    "flag 6: parity of rx_sr[6:0] only": "P16 (flag 6 is the parity of rx_sr)",
    "R1: tick ages count every cycle (the old cycle age)": "P17 (clock 0 minus a tick age is clock 0 when the change was seen)",
    "R1: a new change's tick age starts at 1 whatever the tick": "P17 (clock 0 minus a tick age is clock 0 when the change was seen)",
    "R1b: a reset by a change-waiting edge gives 0": "P18 (a reset by the winning edge gives its tick age)",
    "R8: TX width ignored (one pin)": "P22 (an action changes only drive_mask and send-group pins, group pins take tx_sr)",
    "R8: TX width read with an RX op too": "P22 (an action changes only drive_mask and send-group pins, group pins take tx_sr)",
    "R8: RX group base ignored (every pin grouped)": "P19 (rx_n counts the bits shifted in since the last push, by RX group width)",
    "R8: rx_n counts one per group shift": "P19 (rx_n counts the bits shifted in since the last push, by RX group width)",
    "F1: hit without comparing the location": "P24 (the evaluated record is the store's, from a fetch or the shadow)",
    "F1: entry one beat early": "P24 (the evaluated record is the store's, from a fetch or the shadow)",
    "F1: the beat arriving in the entry cycle is lost": "P24 (the evaluated record is the store's, from a fetch or the shadow)",
    "F1: a new prediction keeps the beats read": "P24 (the evaluated record is the store's, from a fetch or the shadow)",
    "F1: start keeps the shadow": "P24 (the evaluated record is the store's, from a fetch or the shadow)",
    "M1: kept never cleared by a use": "P23 (kept changes: empty unless EVAL with keep_chg, no watched pins, never silently dropped)",
    "M1: kept one cycle only (not until used)": "P23 (kept changes: empty unless EVAL with keep_chg, no watched pins, never dropped)",
    "M1: watched changes kept": "P23 (kept changes: empty unless EVAL with keep_chg, no watched pins, never silently dropped)",
    "M1: keep_chg ignored (always on)": "P23 (kept changes: empty unless EVAL with keep_chg, no watched pins, never silently dropped)",
    "R5: violation rewind ignored": "P21 (RX commit: rc <= used, host empty, rc follows used when off or after a rewind)",
    "R5: host empty from the fill level": "P21 (RX commit: rc <= used, host empty, rc follows used when off or after a rewind)",
    "R5: rewind keeps the engine's waiting byte": "P21 (RX commit: rc <= used, host empty, rc follows used when off or after a rewind)",
    "R5: rewind also with rx_commit off": "P21 (RX commit: rc <= used, host empty, rc follows used when off or after a rewind)",
    "R3: an empty-FIFO load keeps the old mark": "P20 (tx_last: the mark of the last engine load)",
    "R3: a bit-reversed load does not take the mark": "P20 (tx_last: the mark of the last engine load)",
    "R2: a partial push with nothing shifted pushes rx_sr": "P19 (partial push: rx_n, alignment, nothing when empty)",
    "R2: alignment ignores the direction (always left)": "P19 (partial push: rx_n, alignment, nothing when empty)",
    "R2: a push does not clear rx_n": "P19 (partial push: rx_n, alignment, nothing when empty)",
    "R2: rx_n does not saturate at 8 (LSB-first shifts)": "P19 (partial push: rx_n, alignment, nothing when empty)",
    "R2: the partial push stages rx_sr, not the aligned byte": "P19 (partial push: rx_n, alignment, nothing when empty)",
    "R1b: the reset takes edge 0's age, not the winner's": "P18 (a reset by the winning edge gives its tick age)",
    "coverage: a collision never drops": "P25 (coverage accounting: merge, drop, cov_overrun, drop counter)",
    "coverage: a drop is not counted": "P25 (coverage accounting: merge, drop, cov_overrun, drop counter)",
    "coverage: a drop does not set cov_overrun": "P25 (coverage accounting: merge, drop, cov_overrun, drop counter)",
    "coverage: the same edge again is not merged": "P25 (coverage accounting: merge, drop, cov_overrun, drop counter)",
    "coverage: a start does not clear cov_overrun": "P25 (coverage accounting: merge, drop, cov_overrun, drop counter)",
    "coverage count wraps instead of saturating": "P25 (coverage accounting: merge, drop, cov_overrun, drop counter)",
}
# bit-lane mutants (src/lane.ml) -> property
LANE_TARGETS = {
    "stuff bit not complemented": "L1 (no stuff_len + 1 equal bits on the line)",
    "RX MSB-first shift takes the wrong end": "L2 (TX -> RX loopback returns the bytes)",
    "NRZI decode inverted": "L2 (TX -> RX loopback returns the bytes)",
    "CRC inversion ignored": "L3 (the CRC field is the CRC of the data sent)",
    "CRC feedback ignores the bit": "L3 (the CRC field is the CRC of the data sent)",
    "skip one bit short (18 for CAN)": "L5 (RX skip and length field match the reference)",
    "skip one bit long (20 for CAN)": "L5 (RX skip and length field match the reference)",
    "length field read one bit late": "L5 (RX skip and length field match the reference)",
    "len_max ignored": "L5 (RX skip and length field match the reference)",
    "data pin register one cycle late (fed from pins_s)": "L5 (RX skip and length field match the reference)",
    "cq fed from cs's input (no clock edge ever seen)": "L5 (RX skip and length field match the reference)",
    "residual mode: CRC start (len_pos) ignored": "L6 (CRC residual: crc_ok after each byte)",
    "residual compared in the push cycle (byte's last bit not in)": "L6 (CRC residual: crc_ok after each byte)",
    "residual crc_ok sticky (only ever set)": "L6 (CRC residual: crc_ok after each byte)",
    "residual compares the CRC's low half": "L6 (CRC residual: crc_ok after each byte)",
    "sync_hit not suppressed in residual mode": "L6 (CRC residual: crc_ok after each byte)",
    "residual mode: len_en not ignored": "L5 (RX skip and length field match the reference)",
    "RX stuff bit taken as a data bit": "L5 (RX skip and length field match the reference)",
    "tracker: advance without its threshold (phase runs away)": "L7 (Manchester RX phase stays inside the bit)",
    "byte push dropped by GO in its own cycle": "L5 (RX skip and length field match the reference)",
    "staged byte push dropped by a lane reset (stop) in the next cycle": "L5 (RX skip and length field match the reference)",
    "byte pushed in its own cycle (stage bypassed)": "L5 (RX skip and length field match the reference)",
}

def in_shard(k):
    """SHARD=i/n (GitHub Actions matrix): run only the selected mutants whose running
    index k is i mod n; unset runs all."""
    s = os.environ.get("SHARD")
    if not s:
        return True
    i, n = map(int, s.split("/"))
    return k % n == i


def main():
    # out/spex_core.v is read below (the Verilog-level mutant): it must be current
    if subprocess.run([sys.executable, "scripts/fresh.py", "out/spex_core.v"]).returncode != 0:
        return 2
    mtimes = {f: f.stat().st_mtime_ns for f in (SRC, LANE)}
    original = SRC.read_text()
    lane_original = LANE.read_text()
    out = pathlib.Path("formal/mut"); out.mkdir(exist_ok=True)
    rows = []
    try:
        only = os.environ.get("ONLY")
        k = 0
        for name, old, new in MUTANTS:
            if name not in TARGETS or (only and only not in name): continue
            k += 1
            if not in_shard(k - 1): continue
            if original.count(old) != 1:
                rows.append((name, TARGETS[name], "PATTERN NOT FOUND ONCE")); continue
            SRC.write_text(original.replace(old, new))
            g = subprocess.run(f"dune exec bin/gen.exe -- {out}", shell=True, capture_output=True, text=True)
            if g.returncode != 0:
                rows.append((name, TARGETS[name], "BUILD FAILED")); continue
            group = re.match(r"([PL]\d+)", TARGETS[name]).group(1)
            group = "CHECK_ROLE" if group == "P2" else group
            # P5's counterexample needs 32 pushes to fill the TX FIFO: frame 176, about 1400 s
            # since the packet RTL (2026-12-02), past the default 900 s PDR limit
            # since X1 (2026-12-12) PDR no longer finds it in 2400 s (10800 s locally); a BMC search does, frame 33 in 2 s
            lim = "BMC=100 " if group == "P5" else ""
            p = subprocess.run(f"{lim}PROPS={group} formal/prove.sh {out.resolve()}/spex_core.v", shell=True, capture_output=True, text=True)
            res = p.stdout.strip().replace("\n", "; ")
            rows.append((name, TARGETS[name], res))
        SRC.write_text(original)
        lane_original = LANE.read_text()
        for name, old, new in LANE_MUTANTS:
            if name not in LANE_TARGETS or (only and only not in name): continue
            k += 1
            if not in_shard(k - 1): continue
            if lane_original.count(old) != 1:
                rows.append((name, LANE_TARGETS[name], "PATTERN NOT FOUND ONCE")); continue
            LANE.write_text(lane_original.replace(old, new))
            g = subprocess.run(f"dune exec bin/gen.exe -- {out}", shell=True, capture_output=True, text=True)
            LANE.write_text(lane_original)
            if g.returncode != 0:
                rows.append((name, LANE_TARGETS[name], "BUILD FAILED")); continue
            group = re.match(r"(L\d+)", LANE_TARGETS[name]).group(1)
            # L2, L3: a BMC counterexample to the property itself (lemmas left out)
            bmc = "" if group == "L1" else "BMC=40 "
            p = subprocess.run(f"PROPS={group} {bmc}formal/prove_lanes.sh {out.resolve()}/spex_lane.v", shell=True, capture_output=True, text=True)
            rows.append((name, LANE_TARGETS[name], p.stdout.strip().replace("\n", "; ")))
    finally:
        SRC.write_text(original)
        LANE.write_text(lane_original)
        for f, t in mtimes.items():
            os.utime(f, ns=(t, t))
    # Verilog-level mutant for P6: the timestamp skips a count when it is odd
    # (the net name of the increment changes with the RTL, so find it: the non-clear
    # branch of ts_reg's always block)
    v = pathlib.Path("out/spex_core.v").read_text()
    m = None if (only or not in_shard(k)) else re.search(r"else\n\s+ts_reg <= (_\d+);", v)
    if m:
        n = m.group(1)
        (out / "ts_skip.v").write_text(v[:m.start()] + f"else\n            ts_reg <= {n} + {{31'b0, {n}[0]}};" + v[m.end():])
        p = subprocess.run(f"PROPS=P6 formal/prove.sh {out.resolve()}/ts_skip.v", shell=True, capture_output=True, text=True)
        rows.append(("Verilog: timestamp skips odd values", "P6 (timestamp counts)", p.stdout.strip().replace("\n", "; ")))
    print("| Mutant | Expected to break | prove.sh result |\n|---|---|---|")
    for r in rows: print("| %s | %s | %s |" % r)
    # 2026-12-09: exit 1 if a mutant did not break its property, unless
    # formal/vacuity_allow.txt names it (one name per line, # reason)
    caught = lambda r: any(k in r for k in ("asserted", "counterexample", "Assert failed"))
    allow_f = pathlib.Path("formal/vacuity_allow.txt")
    allow = set()
    if allow_f.exists():
        allow = {l.split("#")[0].strip() for l in allow_f.read_text().splitlines()} - {""}
    missed = [r[0] for r in rows if not caught(r[2])]
    print(f"\n{len(rows) - len(missed)}/{len(rows)} mutants break their property")
    bad = [n for n in missed if n not in allow]
    for n in bad:
        print(f"ERROR: not broken and not in formal/vacuity_allow.txt: {n}")
    return 1 if bad else 0

if __name__ == "__main__":
    sys.exit(main())
