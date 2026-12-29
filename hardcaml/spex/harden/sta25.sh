#!/bin/bash
# The chip is signed off at 25 ns (40 MHz); the flow itself only warns about setup in the slow corner. This is the flow's own timing step again on the
# finished wires, with a clock period of 25 ns (which version 4 is also routed for). Fails on any setup, hold, slew or capacitance violation in any corner. Run at the root of the Tiny Tapeout project after the build.
# usage: sta25.sh [RUN]      RUN: the LibreLane run, default runs/wokwi. PDK_ROOT: the PDK. MOUNT: where that run saw this folder, default its own path
set -euo pipefail
R=${1:-runs/wokwi}; M=${MOUNT:-$PWD}; O=runs/p25; PDK_ROOT=${PDK_ROOT:-$HOME/pdk}
python3 -c "import json;d=json.load(open('src/config_merged.json'));d['CLOCK_PERIOD']=25;json.dump(d,open('src/config_p25.json','w'),indent=2)"
S=$(ls "$R"/*-openroad-rcx/state_out.json | tail -1); mkdir -p $O
docker run --rm -u "$(id -u):$(id -g)" -e HOME=/tmp -e PYTHONPATH="$M" -v "$PWD:$M" -v "$PDK_ROOT:$PDK_ROOT:ro" -w "$M" --entrypoint librelane ghcr.io/librelane/librelane:3.1.0.dev3 \
  --manual-pdk --pdk-root "$PDK_ROOT" --pdk ihp-sg13cmos5l --run-tag p25 --force-run-dir $O --hide-progress-bar --from OpenROAD.STAPostPNR --to OpenROAD.STAPostPNR \
  --with-initial-state "$S" src/config_p25.json > $O.log 2>&1 || { tail -20 $O.log; exit 1; }
python3 - $O <<'P'
import glob, json, sys
m = json.load(open(sorted(glob.glob(sys.argv[1] + "/*stapostpnr*/state_out.json"))[-1]))["metrics"]
corners = sorted(k.split("corner:")[1] for k in m if k.startswith("timing__setup__ws__corner:"))
bad = 0
assert len(corners) == 3, corners
for c in corners:
    g = lambda k: m[f"{k}__corner:{c}"]
    v = [g(k) for k in ("timing__setup_vio__count", "timing__hold_vio__count", "design__max_slew_violation__count", "design__max_cap_violation__count")]
    bad += sum(v) + (g("timing__setup__ws") < 0) + (g("timing__hold__ws") < 0)
    print("25 ns, %s: setup %+.3f ns, hold %+.3f ns; violations: setup %d, hold %d, slew %d, cap %d" % (c, g("timing__setup__ws"), g("timing__hold__ws"), *v))
print("FAIL: violations at 25 ns" if bad else "PASS: 25 ns in all corners")
sys.exit(bool(bad))
P
