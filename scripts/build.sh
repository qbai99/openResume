#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd -- "$SCRIPT_DIR/.." && pwd)"

TARGET="${1:-both}"
ENGINE="${RESUME_ENGINE:-auto}"

case "$TARGET" in
  both) LANGUAGES=(en cn) ;;
  en|cn) LANGUAGES=("$TARGET") ;;
  *) printf '[FAIL] invalid target: %s (expected both, cn, or en)\n' "$TARGET" >&2; exit 2 ;;
esac

case "$ENGINE" in
  auto)
    if command -v tectonic >/dev/null 2>&1; then
      ENGINE=tectonic
    elif command -v latexmk >/dev/null 2>&1; then
      ENGINE=latexmk
    else
      printf '[FAIL] no supported LaTeX engine found (install tectonic or latexmk)\n' >&2
      exit 1
    fi
    ;;
  tectonic|latexmk) ;;
  *) printf '[FAIL] invalid RESUME_ENGINE: %s (expected auto, tectonic, or latexmk)\n' "$ENGINE" >&2; exit 2 ;;
esac

mkdir -p "$ROOT_DIR/build" "$ROOT_DIR/dist"

for lang in "${LANGUAGES[@]}"; do
  stage="$ROOT_DIR/build/$lang"
  rm -rf "$stage"
  mkdir -p "$stage"
  cp -R "$ROOT_DIR/$lang/." "$stage/"

  printf '[BUILD] %s (%s)\n' "$lang" "$ENGINE"
  (
    cd -- "$stage"
    case "$ENGINE" in
      tectonic)
        tectonic --keep-logs resume.tex
        ;;
      latexmk)
        if [[ "$lang" == cn ]]; then
          latexmk -xelatex -interaction=nonstopmode -halt-on-error -outdir="$stage" resume.tex
        else
          latexmk -pdf -interaction=nonstopmode -halt-on-error -outdir="$stage" resume.tex
        fi
        ;;
    esac
  )

  case "$lang" in
    en) output="$ROOT_DIR/dist/resume-en.pdf" ;;
    cn) output="$ROOT_DIR/dist/resume-cn.pdf" ;;
  esac
  test -s "$stage/resume.pdf"
  cp "$stage/resume.pdf" "$output"
  printf '[OK] %s -> %s\n' "$lang" "${output#$ROOT_DIR/}"
done
