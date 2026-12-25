#!/usr/bin/env python3
"""Puts one strong buffer on each of the 16 byte masks of the location store, in a clock-gated chip. usage: mask_buf.py CHIP.v (in place)
Each mask drives 8 SRAM pins over a long wire. In layout B (2026-12-25) the flow left two of them on a minimum-size gate: 0.672 ns of slew, limit 0.595.
Do not mark them as dont_touch: OpenROAD then cannot buffer the net in front of them and stops (RSZ-3006). Check the slews after routing."""
import re, sys
CELL = "sg13cmos5l_buf_8"
s = open(sys.argv[1]).read()
decl = re.findall(r"  output \[15:0\] ram_rec_bm;\n(?:  wire \[15:0\] ram_rec_bm;\n)?", s)
assert len(decl) == 1 and "bm_buf" not in s, decl
head, body = s.split(decl[0])
body, n = re.subn(r"\bram_rec_bm\b", "bm_buf_in", body)  # the logic now drives the inner wire, the buffers the port
assert n, "nothing drives ram_rec_bm"
cells = "".join(f"  {CELL} bm_buf_{k} (.A(bm_buf_in[{k}]), .X(ram_rec_bm[{k}]));\n" for k in range(16))
s = head + decl[0] + "  wire [15:0] bm_buf_in;\n" + cells + body
open(sys.argv[1], "w").write(s)
print(f"16 {CELL} on the byte masks")
