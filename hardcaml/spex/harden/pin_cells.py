"""Find each protocol pin's synchroniser and change-detector cells in a placed design.

    python3 harden/pin_cells.py <run>/29-openroad-globalplacement/<top>.def

Prints, per pin, the second synchroniser flop, the previous-value flop and the change xor with their places, then the
PIN_CELLS table for harden/gen_config.py. The cells are found by their connections (uio_in[i] through flops to a flop
whose output feeds both another flop and an xor of the two), so this works after the RTL, and so the names, change.
"""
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


def detector(net, pos, nets, pins):
    """(previous-value flop, xor) fed by this net, or None."""
    loads = list(sinks(net, pos, nets, pins))
    for prev, pin in loads:
        if pin == "D":
            after = {i for i, _ in sinks(pins[prev]["Q"], pos, nets, pins)}
            for x, _ in loads:
                if x in after and re.search(r"xn?or2", pos[x][0]):
                    return prev, x
    return None


def main():
    pos, nets, pins = load(sys.argv[1])
    port = {pin: net for net, loads in nets.items() for inst, pin in loads if inst == "PIN"}
    rows = []
    for i in range(8):
        todo = [port.get(f"uio_in[{i}]") or port[f"uio_in\\[{i}\\]"]]
        hit = None
        for _ in range(5):  # input sample flop, two synchroniser stages
            flops = [inst for n in todo for inst, pin in sinks(n, pos, nets, pins) if pin == "D"]
            for f in flops:
                d = detector(pins[f]["Q"], pos, nets, pins)
                if d:
                    hit = (f,) + d
            if hit:
                break
            todo = [pins[f]["Q"] for f in flops]
        if not hit:
            raise SystemExit(f"pin {i}: no change detector found")
        rows.append(hit)
        print(f"pin {i}: " + "  ".join(f"{n} {c} ({pos[c][1]:.0f}, {pos[c][2]:.0f})" for n, c in zip(("sync", "prev", "xor"), hit)))
    print("PIN_CELLS =", rows)


if __name__ == "__main__":
    main()
