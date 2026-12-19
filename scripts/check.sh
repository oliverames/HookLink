#!/bin/bash
# Fast pre-PR checks. Runs on macOS and on Linux cloud sessions from a fresh clone.
# Linux runs the portable checks; macOS also builds the SwiftUI app (swift build, debug).
set -uo pipefail
cd "$(dirname "$0")/.."

FAILED=()
run() { local name="$1"; shift; echo "== $name"; "$@" || FAILED+=("$name"); }

run "engine pin is well formed" python3 - <<'PY'
import json, re, sys
pin = json.load(open("Resources/engine.json"))
ok = pin.get("repo", "").startswith("https://github.com/") and pin.get("branch") and re.fullmatch(r"[0-9a-f]{40}", pin.get("commit", ""))
sys.exit(0 if ok else "Resources/engine.json needs repo, branch and a 40-character commit")
PY
run "entitlements plist parses" python3 -c 'import plistlib; plistlib.load(open("Resources/presets/entitlements.plist","rb"))'
run "VERSION is a version number" grep -qE '^[0-9]+(\.[0-9]+)+$' VERSION
run "bundled python parses" python3 -c 'import ast; ast.parse(open("Resources/tools/hl_resolution.py").read())'
run "shell scripts parse" bash -n scripts/make_app.sh

if [ "$(uname)" = "Darwin" ] && command -v swift >/dev/null 2>&1; then
  SLOT_RUN="$HOME/Developer/Projects/personal-plugins/plugins/apple-development/skills/apple-dev/build-slots/scripts/slot-run.sh"
  if [ -x "$SLOT_RUN" ]; then run "swift build" "$SLOT_RUN" HookLink swift build -q; else run "swift build" swift build -q; fi
else
  echo "== swift build: skipped on Linux (SwiftUI app for macOS)"
fi

if [ ${#FAILED[@]} -gt 0 ]; then
  printf 'Failed checks:\n'; printf '  - %s\n' "${FAILED[@]}"; exit 1
fi
echo "All checks passed"
