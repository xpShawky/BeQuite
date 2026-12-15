#!/usr/bin/env bash
# make_arm.sh <arm-name> <source-dir|none> [extra installer args]
# Builds a pristine arm: the seed project, a git repo, and (optionally) a BeQuite install from a source folder.
set -uo pipefail
B="$(cd "$(dirname "$0")" && pwd)"
arm="$1"; src="$2"; shift 2
rm -rf "$B/arms/$arm"; mkdir -p "$B/arms/$arm"
cp -r "$B/seed/." "$B/arms/$arm/"
cd "$B/arms/$arm"
git init -q . && git add -A && git -c user.name=bench -c user.email=bench@example.invalid commit -q -m "seed"
if [ "$src" != "none" ]; then
  BEQUITE_WITH_DELEGATE=0 bash "$src/scripts/install-bequite.sh" --from-local "$src" "$@" > "$B/arms/$arm.install.log" 2>&1
  echo "install exit=$? ($(tail -n 1 "$B/arms/$arm.install.log" | tr -d '\033' | cut -c1-120))"
  # no self-update during a benchmark: the arm must stay on its version
  if [ -f .bequite/state/UPDATE_SOURCE.md ]; then sed -i 's/^\*\*Auto update:\*\* .*/**Auto update:** off/' .bequite/state/UPDATE_SOURCE.md; fi
  git add -A && git -c user.name=bench -c user.email=bench@example.invalid commit -q -m "install bequite"
fi
echo "arm $arm ready: $(git ls-files | wc -l) files; version: $(sed -n 's/^\*\*Version:\*\* *//p' .bequite/state/BEQUITE_VERSION.md 2>/dev/null | head -n 1)"
