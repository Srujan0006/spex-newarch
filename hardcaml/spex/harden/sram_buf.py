#!/usr/bin/env python3
"""Places of the 160 memory output buffers (synth/clock_gate/out_buf.py): each in the first free row beside its pin, centred on it. Prints entries for the
layout setting MANUAL_GLOBAL_PLACEMENTS. Not in gen_config.py yet: that file still describes the version 2 layout. Reads the macros' LEF ($LEF, or the same macros in ~/pdk).
The rows (y) and the macros' x belong to the macro places in gen_config.py; change both together."""
import json, os, re
LEF = os.environ.get("LEF", os.path.expanduser("~/pdk/ihp/ihp-sg13g2/libs.ref/sg13g2_sram/lef"))
W = 3.84  # width of sg13cmos5l_buf_4
def pins(m):
    t = open(f"{LEF}/{m}.lef").read()
    return {int(k): float(re.search(r"RECT ([\d.]+)", b)[1]) + .13 for k, b in re.findall(r"PIN A_DOUT\[(\d+)\](.*?)END A_DOUT", t, re.S)}
def place():
    p64, p32 = pins("RM_IHPSG13_1P_256x64_c2_bm_bist"), pins("RM_IHPSG13_1P_256x32_c2_bm_bist"); out = {}
    def put(name, x, y): out[f"u_chip.{name}"] = {"location": [round(x - W / 2, 2), y], "orientation": "N"}
    for k in range(64): put(f"rec_rdata_buf_{k}", 486.68 + p64[k], 124.74); put(f"rec_rdata_buf_{64 + k}", 486.68 + p64[k], 536.76)
    for k in range(32): put(f"cov_rdata_buf_{k}", 3.36 + p32[k], 124.74)
    return out
if __name__ == "__main__": print(json.dumps(place(), indent=2))
