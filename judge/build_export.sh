#!/bin/sh
# build_export.sh --proof DIR --base DIR --out DIR [options]
# Builds a proof tree from source in a sandbox and exports the theorem.
# All of the work is in build_export.py (same directory); see there and judge/README.md.
HERE=$(cd "$(dirname "$0")" && pwd)
exec python3 -I "$HERE/build_export.py" "$@"
