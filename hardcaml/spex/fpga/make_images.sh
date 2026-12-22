#!/bin/sh
# usage: fpga/make_images.sh [DIR]   writes every named image (src/images.ml) as DIR/<name>.img (default
# fpga/images/), with the host files the RP2040 or RP2350 needs, for host/examples/bringup.py. Copy DIR to the Pico.
set -e
HERE=$(cd "$(dirname "$0")/.." && pwd)
D=${1:-$HERE/fpga/images}; mkdir -p "$D"
cd "$HERE"
dune build bin/image.exe
for n in $(./_build/default/bin/image.exe list | awk '/^[a-z]/ {print $1}'); do
  ./_build/default/bin/image.exe "$n" "$D/$n.img"
done
cp host/spex_host.py host/examples/board.py host/examples/board_tt.py host/examples/bringup.py "$D/"
ls "$D" | wc -l | xargs echo "files in $D:"
