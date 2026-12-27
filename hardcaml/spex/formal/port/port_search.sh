#!/bin/bash
# The store port's limits (docs/ENGINE.md, F1.10), searched over every state. Builds port_search.cpp and compares with port_search.expected.
#   rec3 lines: version 3's load. They must give the numbers version 3 published, which were found with another program and proved in P34, P37 and P40.
#   drop=0: the overflow record's last read made even when the location is left: the limits must be gone (host -1, lane 1 above 16).
# The last two lines need 1.6 GB and 1 GB and about 2 minutes; the others take seconds. `quick` leaves them out.
cd "$(dirname "$0")"; T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
g++ -O2 -std=c++17 -o "$T/p" port_search.cpp || exit 1
grep -v '^#' > "$T/jobs" <<'J'
01 rec=3 n=1 lanes=0 table=1 dl=7 ds=8 dst=8
02 rec=3 n=1 lanes=1 b=2 table=1 dl=13 ds=14 dst=14
03 rec=3 n=1 lanes=2 b=2 table=1 dl=25 ds=25 dst=31
04 rec=3 n=2 lanes=0 table=1 dl=6 ds=7 dst=7
05 rec=3 n=2 lanes=1 b=2 table=1 dl=10 ds=12 dst=12
06 rec=3 n=2 lanes=2 b=2
10 n=1 lanes=0 drop=0 chain=-1
11 n=1 lanes=2 b=2 gap=32 drop=0 chain=-1
20 n=1 lanes=0 table=1 dl=7 ds=12 dst=12
21 n=1 lanes=1 b=2 gap=32 table=1 dl=17 ds=22 dst=22
22 n=1 lanes=2 b=2 gap=32 table=1 dl=31 ds=36 dst=36
23 n=2 lanes=0 table=1 dl=6 ds=10 dst=10
24 n=2 lanes=1 b=2 gap=32 table=1 dl=11 ds=15 dst=15
25 stores=0 n=1 lanes=0 table=1 dl=7 ds=7 dst=7
26 stores=0 n=1 lanes=1 b=2 gap=32 table=1 dl=17 ds=17 dst=17
27 stores=0 n=1 lanes=2 b=2 gap=32 table=1 dl=31 ds=31 dst=31
28 stores=0 n=2 lanes=0 table=1 dl=6 ds=6 dst=6
29 stores=0 n=2 lanes=1 b=2 gap=32 table=1 dl=11 ds=11 dst=11
30 n=1 lanes=1 b=2 gap=16
31 n=1 lanes=2 b=2 gap=16
32 n=1 lanes=2 b=2 gap=20
33 n=2 lanes=1 b=2 gap=17
34 n=2 lanes=2 b=2 gap=28
40 n=2 lanes=2 b=2 gap=32 table=1 dl=16 ds=20 dst=26
41 stores=0 n=2 lanes=2 b=2 gap=32 table=1 dl=16 ds=16 dst=16
J
[ "$1" = quick ] && sed -i '/^4/d' "$T/jobs"
xargs -P "${N:-6}" -L 1 sh -c 'k=$0; '"$T/p"' "$@" > '"$T"'/$k.out 2>&1 || echo "$k failed"' < "$T/jobs"
cat "$T"/*.out | sed 's/ states [0-9]*//' > "$T/all"
if [ "$1" = print ]; then cat "$T/all"; exit; fi
if [ "$1" = quick ]; then diff <(head -n -2 port_search.expected) "$T/all"; else diff port_search.expected "$T/all"; fi && echo "store port limits: as recorded" || { echo "store port limits: DIFFERENT"; exit 1; }
