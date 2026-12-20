#!/bin/sh
# export_local.sh PROOF_DIR OUT.ndjson
#
# For contestants, on their own machine: exports the theorem from a proof directory that
# has ALREADY been built with "lake build", without any sandbox.  It runs lean4export on
# your own compiled files, so use it only on code you trust.  The judge never uses this
# script; it builds in a sandbox (build_export.sh).  The export is the same either way.
set -eu
HERE=$(cd "$(dirname "$0")" && pwd)
. "$HERE/lib.sh"
[ $# -eq 2 ] || die "usage: export_local.sh PROOF_DIR OUT.ndjson"
EXPORTER="$FLT_JUDGE_HOME/lean4export/.lake/build/bin/lean4export"
[ -x "$EXPORTER" ] || die "run judge/build_lean4export.sh first"
OUT=$(cd "$(dirname "$2")" && pwd)/$(basename "$2")
cd "$1"
ulimit -s unlimited 2>/dev/null || true
# shellcheck disable=SC2046
LEAN_ABORT_ON_PANIC=1 lake env "$EXPORTER" "$(cfg entry_module)" -- \
  $(cfg export.targets_before) "$(cfg theorem)" $(cfg export.targets_after) > "$OUT"
echo "export_local: $(wc -c < "$OUT") bytes, sha256 $(sha256_of "$OUT")"
