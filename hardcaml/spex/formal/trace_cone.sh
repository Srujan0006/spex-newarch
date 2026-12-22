#!/bin/sh
# usage: formal/trace_cone.sh [VERILOG]   (V1; ENGINE.md, Trace: trace mode changes no other output)
# With cover_en = 0 (a traced run starts only so), no output of spex_core outside the list below may
# depend on trace_en, trace_wrap or trace_mask: a structural check on the netlist's fan-out cone, so
# it holds for every spec, bus and host. A path in the netlist that logic makes inert would also fail.
set -e
cd "$(dirname "$0")"
V=${1:-../out/spex_core.v}
[ -n "${1:-}" ] || python3 ../scripts/fresh.py out/spex_core.v || exit 2
OK='^spex_core/(ram_cov_(addr|re|we|wdata)|st_trace_(ptr|full|wrapped)|st_cov_overrun|st_drops|st_host_err|st_host_err_cause)$'
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
# drop counter 4 is the trace's (bits 39:32)
yosys -q -p "read_verilog $V; prep -top spex_core -flatten; connect -set host_cover_en 1'b0; opt -full; splitnets -ports; opt_clean; select -write $T/all spex_core/o:*; select -write $T/cone spex_core/i:host_trace_* %co* spex_core/o:* %i" 2> "$T/err" || { cat "$T/err"; exit 1; }
sort -u "$T/cone" > "$T/c"
n=$(sort -u "$T/all" | wc -l)
[ -s "$T/c" ] || { echo "trace cone: EMPTY (the trace inputs reach nothing: the check is void)"; exit 1; }
bad=$(sed 's/\[\([0-9]*\)\]$/ \1/' "$T/c" | awk -v ok="$OK" '{ if ($1 !~ ok || ($1 == "spex_core/st_drops" && $2 < 32)) print $1 (NF > 1 ? "[" $2 "]" : "") }')
[ -z "$bad" ] || { echo "trace cone: trace mode reaches $(echo "$bad" | tr '\n' ' ')"; exit 1; }
echo "trace cone: $(wc -l < "$T/c") of $n output bits depend on the trace settings, all of them the trace's own"
