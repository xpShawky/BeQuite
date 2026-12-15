#!/usr/bin/env bash
# run_all.sh <cases-file> [parallel]
B="$(cd "$(dirname "$0")" && pwd)"
P="${2:-4}"
grep -v '^\s*$' "$1" | tr -d '\r' | while IFS='|' read -r arm case_id model effort variant prompt; do
  printf '%s\0%s\0%s\0%s\0%s\0%s\0' "$arm" "$case_id" "$model" "$effort" "$variant" "$prompt"
done | xargs -0 -n 6 -P "$P" bash "$B/run_case.sh"
echo "ALL DONE $(date +%H:%M:%S)"
