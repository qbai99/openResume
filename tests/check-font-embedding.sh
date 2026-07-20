#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

mkdir -p "$TMP_DIR/bin"
cat >"$TMP_DIR/bin/pdffonts" <<'EOF'
#!/usr/bin/env bash
cat <<'OUTPUT'
name                                 type              encoding         emb sub uni object ID
------------------------------------ ----------------- ---------------- --- --- --- ---------
ABCDEE+NimbusRomNo9L-Regu            Type 1C           WinAnsi          yes yes yes      4  0
IHAIZV+AdobeHeitiStd-Regular-Identity-H CID Type 0C       Identity-H       yes yes no       6  0
OUTPUT
EOF
chmod +x "$TMP_DIR/bin/pdffonts"

touch "$TMP_DIR/resume.pdf"
PATH="$TMP_DIR/bin:$PATH" "$ROOT_DIR/scripts/check-font-embedding.sh" "$TMP_DIR/resume.pdf"
