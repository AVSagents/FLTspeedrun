#!/usr/bin/env bash
# retry.sh N COMMAND [ARG...]
# Run COMMAND up to N times, waiting 15 s, 30 s, ... between attempts.  For steps that
# download (packages, the Mathlib cache, the exporter); the commands must be re-runnable.
set -u
n=${1:?usage: retry.sh N COMMAND [ARG...]}
shift
for ((i = 1; i <= n; i++)); do
  "$@" && exit 0
  status=$?
  if ((i < n)); then
    echo "retry.sh: attempt $i of $n failed (exit $status); retrying in $((15 * i)) s" >&2
    sleep $((15 * i))
  fi
done
echo "retry.sh: giving up after $n attempts" >&2
exit "$status"
