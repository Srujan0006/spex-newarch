#!/usr/bin/env python3
"""Puts one buffer on each of the 160 SRAM data outputs, in a clock-gated chip. usage: out_buf.py CHIP.v (in place)
An SRAM output may drive 0.064 pF at most. In layout D (2026-12-26) u_rec0/A_DOUT[4] ended at 0.111 pF after a detour in the routing. With the buffer placed beside its pin
(harden/sram_buf.py gives the places) the pin sees only a few um of wire, however the rest is routed."""
import re, sys
CELL = "sg13cmos5l_buf_4"
s = open(sys.argv[1]).read()
for port, n in ("ram_rec_rdata", 128), ("ram_cov_rdata", 32):
    inner = port.replace("ram_", "") + "_b"
    decl = re.findall(rf"  input \[{n - 1}:0\] {port};\n(?:  wire \[{n - 1}:0\] {port};\n)?", s)
    assert len(decl) == 1 and inner not in s, (port, decl)
    head, body = s.split(decl[0])
    body, uses = re.subn(rf"\b{port}\b", inner, body)  # the logic now reads the inner wire, the buffers the port
    assert uses, port
    cells = "".join(f"  {CELL} {inner}uf_{k} (.A({port}[{k}]), .X({inner}[{k}]));\n" for k in range(n))
    s = head + decl[0] + f"  wire [{n - 1}:0] {inner};\n" + cells + body
open(sys.argv[1], "w").write(s)
print(f"160 {CELL} on the SRAM outputs")
