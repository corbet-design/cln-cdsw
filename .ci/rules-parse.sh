#!/usr/bin/env bash
# Every TOML file of the design rules must parse.
set -eu
cd "$(dirname "$0")/.."
python3 -I - <<'PY'
import pathlib, sys, tomllib
bad = 0
files = sorted(pathlib.Path("rules").rglob("*.toml"))
for f in files:
    try:
        tomllib.loads(f.read_text(encoding="utf-8"))
    except Exception as e:
        print(f"{f}: {e}", file=sys.stderr)
        bad += 1
print(f"{len(files)} TOML files checked, {bad} broken")
sys.exit(1 if bad else 0)
PY
