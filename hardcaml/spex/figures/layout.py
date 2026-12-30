#!/usr/bin/env python3
"""docs/img/layout.png: the chip's die, rendered by KLayout from the GDS of the hardening run, with labels.

  python3 figures/layout.py <tt_submission/tt_um_srujan0006_newarch.gds>     (from hardcaml/spex)

The GDS is the `tt_submission` artifact of gds run 52492290573. Label positions come from harden/src/config.json, and
each is checked against the GDS: every SRAM where the config put it, a flop at each place of SYNC, and
no cell right of the fence (a cell's outline may reach 0.5 um past it).
"""
import json
import math
import os
import subprocess
import sys
import tempfile

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt  # noqa: E402
from matplotlib.patches import Rectangle  # noqa: E402
from PIL import Image  # noqa: E402

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(HERE, "..", "..", "..", "docs", "img", "layout.png")
W, H = 1724.16, 710.64
# where the finished layout has the 13 synchroniser flops of harden/gen_config.py's PIN_SYNC (its DEF; the placer moves them by up to 6 um)
SYNC = [(260.16, 294.84), (276.0, 291.06), (291.84, 294.84), (308.16, 291.06), (260.16, 302.4), (276.0, 298.62), (291.84, 302.4), (308.16, 302.4),
        (260.16, 313.74), (276.0, 309.96), (291.84, 313.74), (307.2, 313.74), (258.72, 321.3)]
NAMES = {"u_rec0": "u_rec0: spec store, low half\n256 x 64 SRAM", "u_rec1": "u_rec1: spec store, high half\n256 x 64 SRAM",
         "u_cov": "u_cov: coverage store\n256 x 32 SRAM"}


def render(gds, box, width, tmp, tag):
    png, out = os.path.join(tmp, tag + ".png"), os.path.join(tmp, tag + ".json")
    args = {"gds": gds, "png": png, "out": out, "box": ",".join(map(str, box)), "width": width}
    subprocess.run(["klayout", "-z"] + [a for k, v in args.items() for a in ("-rd", "%s=%s" % (k, v))]
                   + ["-r", os.path.join(HERE, "layout_render.py")], check=True, env=dict(os.environ, QT_QPA_PLATFORM="offscreen"))
    return plt.imread(png), json.load(open(out))


def main(gds):
    cfg = json.load(open(os.path.join(HERE, "..", "harden", "src", "config.json")))
    fence = max(o[0] for o in cfg["FP_OBSTRUCTIONS"])
    strips = [o for o in cfg["FP_OBSTRUCTIONS"] if o[2] - o[0] < 7 and o[3] - o[1] > 100]
    pins = SYNC
    zoom = (232, 286, 350, 328)
    with tempfile.TemporaryDirectory() as tmp:
        die, cells = render(gds, (0, 0, W, H), 2000, tmp, "die")
        near, _ = render(gds, zoom, 1200, tmp, "zoom")
    assert max(c[3] for c in cells) <= fence + 0.5, "a cell right of the fence"
    macros = {}
    for master, m in cfg["MACROS"].items():
        for inst, at in m["instances"].items():
            x, y = at["location"]
            hit = [c for c in cells if c[0] == master and abs(c[1] - x) < 0.5 and abs(c[2] - y) < 0.5]
            assert len(hit) == 1, inst
            macros[inst] = hit[0][1:]
    flops = []
    for x, y in pins:
        c = min((c for c in cells if "dfrbpq" in c[0]), key=lambda c: math.hypot(c[1] - x, c[2] - y))
        assert math.hypot(c[1] - x, c[2] - y) < 1 and c not in flops, (x, y, c)
        flops.append(c)

    fig = plt.figure(figsize=(14, 8.3), facecolor="white")
    ax = fig.add_axes([0.01, 0.27, 0.98, 0.98 * 14 / 8.3 * H / W])
    ax.imshow(die, extent=(0, W, 0, H), interpolation="lanczos")
    label = dict(color="white", ha="center", va="center", fontsize=13, fontweight="bold",
                 bbox=dict(facecolor="black", alpha=0.75, edgecolor="none", pad=4))
    for inst, (x0, y0, x1, y1) in macros.items():
        ax.add_patch(Rectangle((x0, y0), x1 - x0, y1 - y0, fill=False, edgecolor="#FFD166", lw=2.5))
        ax.text((x0 + x1) / 2, (y0 + y1) / 2, NAMES[inst], **label)
    ax.text(1130, 420, "engine, two bit lanes, FIFOs, SPI port:\nstandard cells", **label)
    for x0, y0, x1, y1 in strips:
        ax.add_patch(Rectangle((x0, y0), x1 - x0, y1 - y0, fill=False, edgecolor="#EF476F", lw=1.2))
    ax.annotate("kept free of cells\nfor routing", (650, 330), (850, 300), arrowprops=dict(color="#EF476F", width=2, headwidth=9), **label)
    ax.axvline(fence, color="#EF476F", lw=3)
    ax.text((fence + W) / 2, H / 2, "kept empty\nby the\nplacement\nfence", **label)
    zx0, zy0, zx1, zy1 = zoom
    ax.add_patch(Rectangle((zx0, zy0), zx1 - zx0, zy1 - zy0, fill=False, edgecolor="#06D6A0", lw=3))
    ax.annotate("pin synchronisers\n(enlarged below)", ((zx0 + zx1) / 2, zy1), (230, 470), arrowprops=dict(color="#06D6A0", width=2, headwidth=9), **label)
    ax.set_xlim(0, W), ax.set_ylim(0, H), ax.axis("off")
    ax.add_patch(Rectangle((0, 0), W, H, fill=False, edgecolor="black", lw=2))

    az = fig.add_axes([0.01, 0.015, 0.40, 0.40 * 14 / 8.3 * (zy1 - zy0) / (zx1 - zx0)])
    az.imshow(near, extent=(zx0, zx1, zy0, zy1), interpolation="lanczos")
    for c in flops:
        az.add_patch(Rectangle((c[1], c[2]), c[3] - c[1], c[4] - c[2], fill=False, edgecolor="#06D6A0", lw=2.5))
    az.set_xlim(zx0, zx1), az.set_ylim(zy0, zy1), az.set_xticks([]), az.set_yticks([])
    fig.text(0.43, 0.215, "The SPEX die, %.0f x %.0f um (8x4 tiles, IHP SG13CMOS5L)" % (W, H), fontsize=14, fontweight="bold", va="top")
    fig.text(0.43, 0.165, "Metal 1 to 4 of the final GDS, drawn by KLayout. Boxes and lines are added.\n"
             "Green boxes: the second synchroniser flop of each pin a spec can read, placed by hand\n"
             "next to the logic that reads it. Thin red boxes: strips kept free of cells.", fontsize=12.5, va="top", linespacing=1.5)
    fig.savefig(OUT, dpi=110)
    Image.open(OUT).convert("RGB").quantize(128).save(OUT, optimize=True)
    print("wrote", os.path.normpath(OUT))


if __name__ == "__main__":
    main(sys.argv[1])
