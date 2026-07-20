#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd -- "$SCRIPT_DIR/.." && pwd)"

if [[ ! -f "$ROOT_DIR/Makefile" || ! -f "$ROOT_DIR/cn/resume.tex" || ! -f "$ROOT_DIR/en/resume.tex" ]]; then
  printf '[FAIL] refusing to clean: repository markers missing at %s\n' "$ROOT_DIR" >&2
  exit 1
fi

rm -rf "$ROOT_DIR/build" "$ROOT_DIR/dist"
printf '[OK] removed build/ and dist/\n'
