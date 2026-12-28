"""Find each protocol input's second synchroniser flop in a placed design: uio_in[0..7] and ui_in[3..7] (13 cells).

    python3 harden/pin_cells.py <run>/29-openroad-globalplacement/<top>.def
    python3 harden/pin_cells.py --check config.json <run>/29-openroad-globalplacement/<top>.def

Prints, per input, that flop and the last sample's flop behind it with their places, then the PIN_SYNC list for harden/gen_config.py. The cells are found
by their connections, so this works after the RTL, and so the names, change: the port feeds one flop, that one feeds one, and that one feeds a third.
Anything else stops the script. (Until version 3 it looked for the change detector's xor; in version 4 synthesis dissolves some of them, 2026-12-28.)
--check: every cell that MANUAL_GLOBAL_PLACEMENTS names must be in the design, and the 13 synchroniser flops must be the ones found here. A name
that exists but belongs to another flop moves the wrong cell without an error in the flow (run 51261995960), so existence alone is not enough.
"""
import json
import re
import sys

OUT = ("X", "Y", "Q", "Q_N")


def load(path):
    t = open(path).read()
    comp = t[t.index("\nCOMPONENTS"):t.index("END COMPONENTS")]
    pos = {m[1]: (m[2], int(m[3]) / 1000, int(m[4]) / 1000)
           for m in re.finditer(r"- (\S+) (\S+)[^;]*?\+ (?:PLACED|FIXED|FIRM) \( (-?\d+) (-?\d+) \)", comp)}
    nets, pins = {}, {}
    for m in re.finditer(r"\n\s*- (\S+) ((?:\( \S+ \S+ \)\s*)+)", t[t.index("\nNETS"):t.index("END NETS")]):
        nets[m[1]] = re.findall(r"\( (\S+) (\S+) \)", m[2])
        for inst, pin in nets[m[1]]:
            pins.setdefault(inst, {})[pin] = m[1]
    return pos, nets, pins


def sinks(net, pos, nets, pins):
    """(cell, pin) loads of a net, looking through buffers."""
    for inst, pin in nets[net]:
        if inst == "PIN" or pin in OUT:
            continue
        if re.search(r"_(buf|dlygate\w*)_", pos[inst][0] + "_"):
            yield from sinks(pins[inst]["X"], pos, nets, pins)
        else:
            yield inst, pin


def flops_after(net, pos, nets, pins):
    return [i for i, pin in sinks(net, pos, nets, pins) if pin == "D"]


def chain(net, pos, nets, pins):
    """(second synchroniser flop, last sample's flop) of an input port."""
    first = flops_after(net, pos, nets, pins)
    second = [f for a in first for f in flops_after(pins[a]["Q"], pos, nets, pins)]
    third = [f for a in second for f in flops_after(pins[a]["Q"], pos, nets, pins)]
    return (second[0], third[0]) if (len(first), len(second), len(third)) == (1, 1, 1) else None


def main():
    check = sys.argv[1] == "--check"
    pos, nets, pins = load(sys.argv[-1])
    port = {pin: net for net, loads in nets.items() for inst, pin in loads if inst == "PIN"}
    sync = []
    for bus, i in [("uio_in", i) for i in range(8)] + [("ui_in", i) for i in range(3, 8) if "--uio-only" not in sys.argv]:
        hit = chain(port.get(f"{bus}[{i}]") or port[f"{bus}\\[{i}\\]"], pos, nets, pins)
        if not hit:
            raise SystemExit(f"{bus}[{i}]: not one chain of three flops")
        sync.append(hit[0])
        print(f"{bus}[{i}]: " + "  ".join(f"{n} {c} ({pos[c][1]:.0f}, {pos[c][2]:.0f})" for n, c in zip(("sync", "prev"), hit)))
    if "--uio-only" in sys.argv:  # version 3's netlists
        return print("PIN_SYNC =", sync)
    if len(set(sync)) != 13:
        raise SystemExit("the 13 synchroniser flops are not 13 different cells")
    print("PIN_SYNC =", sync)
    if check:
        want = json.load(open(sys.argv[2]))["MANUAL_GLOBAL_PLACEMENTS"]
        missing = sorted(c for c in want if c not in pos)
        if missing:
            raise SystemExit(f"FAIL: {len(missing)} of {len(want)} placed cells are not in the design: {missing[:10]}")
        # yosys names (_123_) in the list are the synchroniser flops; the memory buffers have names of their own
        named = {c for c in want if re.fullmatch(r"_\d+_", c)}
        if named != set(sync):
            raise SystemExit(f"FAIL: the list has {sorted(named - set(sync))}, which are other cells; not in the list: {sorted(set(sync) - named)}")
        print(f"PASS: all {len(want)} placed cells exist, 13 of them the synchroniser flops")


if __name__ == "__main__":
    main()
