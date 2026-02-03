#!/usr/bin/env bash
set -euo pipefail

# Reset the work folder to a clean state (re-copy from templates)
# Use this to start a fresh install or clear practice data.

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "This will DELETE all files in work/ and reset from templates."
echo "Sources and outputs will NOT be touched."
read -p "Continue? (y/N) " confirm

if [[ "$confirm" != "y" && "$confirm" != "Y" ]]; then
  echo "Aborted."
  exit 0
fi

# Remove all markdown files in work/ (keep folder structure)
find "$ROOT_DIR/work" -name "*.md" ! -name "README.md" -delete 2>/dev/null || true

echo "Cleared work/ folder."
echo ""

# Re-run bootstrap to recreate from templates
"$ROOT_DIR/scripts/bootstrap.sh"

echo ""
echo "Reset complete. Ready for a fresh install."
