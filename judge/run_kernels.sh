#!/bin/sh
# run_kernels.sh --export FILE --out DIR [options]
# Checks an export with the Lean kernel (through lake comparator, against the frozen
# challenge export), nanoda and con-ron, one at a time.
# All of the work is in run_kernels.py (same directory); see there and judge/README.md.
HERE=$(cd "$(dirname "$0")" && pwd)
exec python3 -I "$HERE/run_kernels.py" "$@"
