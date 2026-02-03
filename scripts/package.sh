#!/usr/bin/env bash
set -euo pipefail

# Create a distributable archive of this folder (for “download zip, open in Claude Code” testing).
#
# Output:
# - ../dist/ai-first-os.zip (preferred) OR
# - ../dist/ai-first-os.tgz (fallback)
#
# Excludes:
# - macOS metadata
# - .q-system transcripts/session logs/checkpoints (personal/session-specific)

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PARENT_DIR="$(cd "$ROOT_DIR/.." && pwd)"
OUT_DIR="$PARENT_DIR/dist"

mkdir -p "$OUT_DIR"

ZIP_OUT="$OUT_DIR/ai-first-os.zip"
TGZ_OUT="$OUT_DIR/ai-first-os.tgz"

exclude_zip=(
  "*/.DS_Store"
  "*/__MACOSX/*"
  "ai-first-os/.q-system/transcripts/*"
  "ai-first-os/.q-system/session-notes/*"
  "ai-first-os/.q-system/checkpoints/*"
)

exclude_tar=(
  "--exclude=.DS_Store"
  "--exclude=__MACOSX"
  "--exclude=ai-first-os/.q-system/transcripts"
  "--exclude=ai-first-os/.q-system/session-notes"
  "--exclude=ai-first-os/.q-system/checkpoints"
)

cd "$PARENT_DIR"

if command -v zip >/dev/null 2>&1; then
  zip_args=()
  for pattern in "${exclude_zip[@]}"; do
    zip_args+=("-x" "$pattern")
  done

  rm -f "$ZIP_OUT"
  zip -r "$ZIP_OUT" "ai-first-os" "${zip_args[@]}"
  echo "Created: $ZIP_OUT"
  exit 0
fi

rm -f "$TGZ_OUT"
tar "${exclude_tar[@]}" -czf "$TGZ_OUT" "ai-first-os"
echo "Created: $TGZ_OUT"
