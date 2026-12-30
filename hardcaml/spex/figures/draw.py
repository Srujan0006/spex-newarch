#!/usr/bin/env python3
"""The write-up's drawn figures, as SVG in docs/img: python3 figures/draw.py [PNG_DIR]   (from hardcaml/spex)

check-cover.svg is drawn from figures/check_ws2812.json, the output of figures/check_ws2812.exe. With PNG_DIR, also
writes a PNG of each figure there, to look at.
"""
import json
import os
import sys

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt  # noqa: E402
from matplotlib.patches import Circle, FancyArrowPatch, FancyBboxPatch, Rectangle  # noqa: E402

HERE = os.path.dirname(os.path.abspath(__file__))
IMG = os.path.join(HERE, "..", "..", "..", "docs", "img")
INK, SOFT, BLUE, GREEN, RED, GOLD = "#1F2933", "#52606D", "#2F6FAB", "#2A7F62", "#C0392B", "#B7791F"
FILL = {BLUE: "#E6F0FA", GREEN: "#E3F4EC", GOLD: "#FBF1DC", RED: "#FBE6E3", SOFT: "#EEF1F4"}
plt.rcParams.update({"font.family": "DejaVu Sans", "svg.fonttype": "path", "svg.hashsalt": "spex", "text.color": INK})


def canvas(w, h, xmax=None, ymax=None):
    fig = plt.figure(figsize=(w, h), facecolor="white")
    ax = fig.add_axes([0, 0, 1, 1])
    ax.set_xlim(0, xmax or w), ax.set_ylim(0, ymax or h), ax.axis("off")
    return fig, ax


def box(ax, x, y, w, h, title, text="", colour=BLUE, size=12.5):
    ax.add_patch(FancyBboxPatch((x, y), w, h, boxstyle="round,pad=0,rounding_size=0.08", facecolor=FILL[colour], edgecolor=colour, lw=1.8))
    if text:
        ax.text(x + w / 2, y + h - 0.16, title, ha="center", va="top", fontsize=size, fontweight="bold")
        ax.text(x + w / 2, y + (h - 0.36) / 2, text, ha="center", va="center", fontsize=size - 2, linespacing=1.4)
    else:
        ax.text(x + w / 2, y + h / 2, title, ha="center", va="center", fontsize=size, fontweight="bold", linespacing=1.4)


def arrow(ax, a, b, both=False, colour=SOFT, bend=0.0):
    ax.add_patch(FancyArrowPatch(a, b, arrowstyle="<|-|>" if both else "-|>", mutation_scale=15, lw=1.7, color=colour,
                                 connectionstyle="arc3,rad=%g" % bend, shrinkA=0, shrinkB=0))


def block():
    fig, ax = canvas(11, 5.6)
    box(ax, 0.2, 2.0, 1.5, 1.6, "Host", "any SPI mode 0\ncontroller", SOFT)
    box(ax, 2.4, 0.3, 1.5, 5.0, "SPI port", "registers\n\nspec image,\nchecked by\nCRC-32", SOFT)
    box(ax, 4.5, 3.9, 3.6, 1.4, "Spec store (SRAM)", "128 records of 32 bytes: locations with\nup to 4 edges, and a data table", GOLD)
    box(ax, 4.5, 2.0, 3.6, 1.4, "Engine", "one spec, or two that take turns: tests a\nlocation's edges, takes the first true one", BLUE)
    box(ax, 4.5, 0.3, 1.7, 1.2, "FIFOs", "16 bytes in,\n16 bytes out", GREEN)
    box(ax, 6.4, 0.3, 1.7, 1.2, "Log, coverage", "violations,\nmin and max", GREEN)
    box(ax, 8.6, 3.0, 1.0, 2.3, "Two\nbit lanes", "CRC,\nbit stuffing,\nNRZI,\nManchester", BLUE, 11)
    box(ax, 9.95, 0.3, 0.85, 5.0, "Pins", "8 that\ndrive,\nrelease,\nwatch;\n5 more in,\n4 more\nout", SOFT)
    arrow(ax, (1.7, 2.8), (2.4, 2.8), True)
    arrow(ax, (3.9, 4.6), (4.5, 4.6))
    arrow(ax, (3.9, 0.9), (4.5, 0.9), True)
    arrow(ax, (6.3, 3.9), (6.3, 3.4))
    arrow(ax, (5.35, 2.0), (5.35, 1.5), True)
    arrow(ax, (7.25, 2.0), (7.25, 1.5))
    arrow(ax, (8.1, 3.2), (8.6, 3.2), True)
    arrow(ax, (8.1, 2.4), (9.95, 2.4), True)
    arrow(ax, (9.6, 4.2), (9.95, 4.2), True)
    return fig


def automaton():
    fig, ax = canvas(11, 5.3)
    ax.set_ylim(-0.4, 4.9)
    at = {"idle": (1.5, 2.45), "data": (5.5, 2.45), "stop": (9.5, 2.45)}
    for name, (x, y) in at.items():
        ax.add_patch(Circle((x, y), 0.62, facecolor=FILL[BLUE], edgecolor=BLUE, lw=2.2))
        ax.text(x, y, name, ha="center", va="center", fontsize=15, fontweight="bold")
    ax.text(1.4, 1.62, "line high", ha="right", fontsize=11, color=SOFT)

    def edge(a, b, bend, x, y, guard, action):
        arrow(ax, a, b, colour=INK, bend=bend)
        ax.text(x, y + 0.14, guard, ha="center", va="center", fontsize=11.5, color=BLUE, fontweight="bold")
        ax.text(x, y - 0.14, action, ha="center", va="center", fontsize=11.5)

    edge((2.12, 2.45), (4.88, 2.45), 0, 3.5, 2.75, "a byte is waiting", "line low, load it, c = 0")
    edge((6.12, 2.45), (8.88, 2.45), 0, 7.5, 2.75, "c = n - 1, no bits left", "line high, c = 0")
    ax.annotate("", (5.88, 2.95), (5.12, 2.95), arrowprops=dict(arrowstyle="-|>", mutation_scale=15, lw=1.7, color=INK, connectionstyle="arc3,rad=-2.1"))
    ax.text(5.5, 4.32, "c = n - 1, bits left", ha="center", va="center", fontsize=11.5, color=BLUE, fontweight="bold")
    ax.text(5.5, 4.04, "send the next bit, c = 0", ha="center", va="center", fontsize=11.5)
    edge((9.05, 2.02), (5.95, 2.02), -0.16, 7.5, 1.38, "c = n - 1, a byte is waiting", "line low, load it, c = 0")
    edge((9.5, 1.83), (1.65, 1.85), -0.42, 5.55, -0.12, "c = n - 1, nothing waiting", "")
    ax.text(0.15, 4.6, "blue: when the edge may fire", fontsize=11, color=BLUE, va="center", fontweight="bold")
    ax.text(0.15, 4.3, "black: what it does", fontsize=11, va="center")
    ax.text(0.15, 4.0, "c: a clock; n: cycles per bit", fontsize=11, va="center", color=SOFT)
    return fig


def layers():
    rows = [("Specs", "Each protocol runs against a device or decoder written from its standard,\nand each check must catch planted faults", GREEN),
            ("Engine in simulation", "Compared with an independent reference model, every output, every cycle:\nall protocol tests, 300 random specs and 600 random pairs of specs", BLUE),
            ("Engine by proof", "160 groups of properties, for every spec that can be loaded and any pin activity", BLUE),
            ("Generated Verilog", "Replays 194,231 cycles recorded at the chip's pins", GOLD),
            ("Routed gates", "The same replay, first without delays, then with extracted delays\nat the slow, typical and fast corners", GOLD),
            ("The tests themselves", "780 planted bugs for the test suite, 302 for the proofs and 119 for the host library:\nevery one must be caught", RED)]
    fig, ax = canvas(11, 5.8)
    h = 0.84
    for k, (name, text, colour) in enumerate(rows):
        y = 5.8 - 0.15 - (k + 1) * h - k * 0.10
        ax.add_patch(Rectangle((0.2, y), 10.6, h, facecolor=FILL[colour], edgecolor="none"))
        ax.add_patch(Rectangle((0.2, y), 0.1, h, facecolor=colour, edgecolor="none"))
        ax.text(0.5, y + h / 2, name, va="center", fontsize=13, fontweight="bold")
        ax.text(3.3, y + h / 2, text, va="center", fontsize=11.5, linespacing=1.4)
    return fig


def check_cover():
    d = json.load(open(os.path.join(HERE, "check_ws2812.json")))
    ns, bits, bad = d["ns_per_cycle"], d["bits"], d["fault_bit"]
    zero, one = d["cover"][0]["window"], d["cover"][1]["window"]
    starts = [d["lead"] + sum(p for _, _, p in bits[:k]) for k in range(len(bits))]
    fig = plt.figure(figsize=(11, 6.6), facecolor="white")
    ax = fig.add_axes([0.05, 0.56, 0.92, 0.33])
    first, last = bad - 2, bad + 1
    x0, x1 = (starts[first] - 10) * ns, (starts[last] + bits[last][2] + 2) * ns
    xs, ys = [x0], [0]
    for k in range(first, last + 1):
        b, high, _ = bits[k]
        s = starts[k]
        lo, hi = (one if b else zero)
        ax.add_patch(Rectangle(((s + lo) * ns, -0.12), (hi - lo) * ns, 1.24, facecolor="#BFE3D0", edgecolor="none"))
        xs += [s * ns, s * ns, (s + high) * ns, (s + high) * ns]
        ys += [0, 1, 1, 0]
        ax.text((s + high / 2) * ns, 0.5, str(b), ha="center", va="center", fontsize=15, fontweight="bold", color=RED if k == bad else INK)
    ax.plot(xs + [x1], ys + [0], color=INK, lw=2.4)
    s, high = starts[bad], bits[bad][1]
    ax.plot([(s + high) * ns] * 2, [0, 1], color=RED, lw=4)
    v = d["violation"]
    ax.annotate("chip logs %s\n%d ns after the fall" % (v["kind"], (v["cycle"] - s - high) * ns), (v["cycle"] * ns, 0.0), ((s + high) * ns + 130, 1.32),
                fontsize=11.5, color=RED, fontweight="bold", ha="left", va="center", arrowprops=dict(arrowstyle="-|>", color=RED, lw=1.8))
    ax.text((s + high) * ns - 40, 1.27, "planted fault:\n%d ns high" % (high * ns), ha="right", va="center", fontsize=11.5, color=RED, fontweight="bold")
    ax.set_xlim(x0, x1), ax.set_ylim(-0.15, 1.5), ax.set_yticks([])
    for side in ("top", "right", "left"):
        ax.spines[side].set_visible(False)
    ax.set_xlabel("ns from the start of the run", fontsize=11)
    fig.text(0.05, 0.955, "Check: a WS2812 data line. Green: where the line may legally fall.", fontsize=13.5, fontweight="bold", va="center")

    ax = fig.add_axes([0.19, 0.09, 0.78, 0.29])
    for k, c in enumerate(d["cover"]):
        y = 2 - k
        lo, hi = (v * ns for v in c["window"])
        a, b = c["min"] * ns, c["max"] * ns
        ax.add_patch(Rectangle((lo, y - 0.3), hi - lo, 0.6, facecolor="#BFE3D0", edgecolor="none"))
        ax.add_patch(Rectangle((a, y - 0.13), b - a, 0.26, facecolor=BLUE, edgecolor="none"))
        ax.text(hi + 20, y, "%d measured, %d to %d ns" % (c["count"], a, b), va="center", fontsize=11.5)
    ax.set_yticks([2, 1, 0], [c["edge"] for c in d["cover"]], fontsize=12)
    ax.set_xlim(0, 2600), ax.set_ylim(-0.5, 2.5)
    ax.set_xticks(range(0, 2000, 250))
    ax.set_xlabel("width, ns", fontsize=11, loc="left")
    for side in ("top", "right"):
        ax.spines[side].set_visible(False)
    fig.text(0.05, 0.425, "Cover, same run: green is the legal window, blue is what the chip measured.", fontsize=13.5, fontweight="bold", va="center")
    return fig


def main(png):
    for name, f in (("block", block), ("uart-automaton", automaton), ("verification", layers), ("check-cover", check_cover)):
        fig = f()
        fig.savefig(os.path.join(IMG, name + ".svg"), metadata={"Date": None})
        if png:
            fig.savefig(os.path.join(png, name + ".png"), dpi=90)
        plt.close(fig)


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else None)
