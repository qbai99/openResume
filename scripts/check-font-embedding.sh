#!/usr/bin/env bash
set -euo pipefail

if [[ "$#" != 1 ]]; then
  printf 'usage: %s PDF\n' "${0##*/}" >&2
  exit 2
fi

LC_ALL=C pdffonts "$1" | awk '
  NR == 1 {
    if ($0 !~ /emb[[:space:]]+sub[[:space:]]+uni[[:space:]]+object ID/) invalid_header = 1
    next
  }
  NR == 2 { next }
  NF && !invalid_header {
    if (NF < 6) invalid_row = 1
    embedded = $(NF - 4)
    if (embedded != "yes") {
      print "[FONT] non-embedded: " $1 > "/dev/stderr"
      missing = 1
    }
  }
  END {
    if (NR < 2 || invalid_header || invalid_row) exit 2
    exit missing
  }
'
