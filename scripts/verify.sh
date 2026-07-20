#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd -- "$SCRIPT_DIR/.." && pwd)"
TARGET="${1:-both}"

case "$TARGET" in
  both) LANGUAGES=(en cn) ;;
  en|cn) LANGUAGES=("$TARGET") ;;
  *) printf '[FAIL] invalid target: %s (expected both, cn, or en)\n' "$TARGET" >&2; exit 2 ;;
esac

missing_tools=0
for tool in pdfinfo pdftotext pdffonts; do
  if ! command -v "$tool" >/dev/null 2>&1; then
    printf '[FAIL] %s is required\n' "$tool" >&2
    missing_tools=1
  fi
done
if [[ "$missing_tools" == 1 ]]; then
  exit 1
fi

build_failed_en=0
build_failed_cn=0
if [[ "${SKIP_BUILD:-0}" != 1 ]]; then
  for lang in "${LANGUAGES[@]}"; do
    if ! "$SCRIPT_DIR/build.sh" "$lang"; then
      printf '[FAIL] %s build failed\n' "$lang"
      case "$lang" in
        en) build_failed_en=1 ;;
        cn) build_failed_cn=1 ;;
      esac
    fi
  done
fi

failures=0
for lang in "${LANGUAGES[@]}"; do
  case "$lang" in
    en) pdf="$ROOT_DIR/dist/resume-en.pdf"; expected='Your Name' ;;
    cn) pdf="$ROOT_DIR/dist/resume-cn.pdf"; expected='您的姓名' ;;
  esac

  if [[ "$lang" == en && "$build_failed_en" == 1 ]] || [[ "$lang" == cn && "$build_failed_cn" == 1 ]]; then
    printf '[SKIP] %s downstream checks (build failed)\n' "$lang"
    failures=$((failures + 1))
    continue
  fi

  if [[ ! -s "$pdf" ]]; then
    printf '[FAIL] %s PDF missing or empty: %s\n' "$lang" "${pdf#$ROOT_DIR/}"
    failures=$((failures + 1))
    continue
  fi
  if ! pdfinfo "$pdf" >/dev/null 2>&1; then
    printf '[FAIL] %s PDF cannot be parsed\n' "$lang"
    failures=$((failures + 1))
    continue
  fi
  pages="$(pdfinfo "$pdf" | awk '/^Pages:/ {print $2}')"
  if [[ "$pages" != 1 ]]; then
    printf '[FAIL] %s PDF page count: %s (expected 1)\n' "$lang" "${pages:-unknown}"
    failures=$((failures + 1))
  else
    printf '[OK] %s PDF is exactly one page\n' "$lang"
  fi

  text_file="$ROOT_DIR/build/$lang/verify.txt"
  if pdftotext "$pdf" "$text_file" >/dev/null 2>&1 && grep -Fq "$expected" "$text_file"; then
    printf '[OK] %s text contains %s\n' "$lang" "$expected"
  else
    printf '[FAIL] %s text does not contain %s\n' "$lang" "$expected"
    failures=$((failures + 1))
  fi

  if "$SCRIPT_DIR/check-font-embedding.sh" "$pdf"; then
    printf '[OK] %s fonts are embedded\n' "$lang"
  else
    printf '[FAIL] %s PDF contains a non-embedded font\n' "$lang"
    failures=$((failures + 1))
  fi
done

exit "$failures"
