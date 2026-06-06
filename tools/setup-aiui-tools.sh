#!/usr/bin/env bash
set -euo pipefail

ROOT="${1:-/tmp/aiui-tools}"
OPEN_ZIP="${AIUI_OPEN_ZIP:-/Users/wq/Downloads/aiui-open.zip}"
AIX_ZIP="${AIUI_AIX_ZIP:-/Users/wq/Downloads/aiui-aix.zip}"

mkdir -p "$ROOT/open" "$ROOT/aix"
unzip -q "$OPEN_ZIP" -d "$ROOT/open"
unzip -q "$AIX_ZIP" -d "$ROOT/aix"
chmod +x "$ROOT/open/aiui-open-macos-universal" || true
chmod +x "$ROOT/aix/aix-macos-universal" || true

echo "AIUI tools installed under $ROOT"
