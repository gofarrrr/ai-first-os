#!/usr/bin/env bash
set -euo pipefail

# Bootstrap a fresh install workspace by creating the default work artifacts
# from templates (without overwriting existing files).

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

mkdir -p "$ROOT_DIR/work"
mkdir -p "$ROOT_DIR/work/04-sops"
mkdir -p "$ROOT_DIR/work/notes"

create_if_missing() {
  local src="$1"
  local dst="$2"
  if [[ -e "$dst" ]]; then
    echo "Skip (exists): $dst"
    return 0
  fi
  cp "$src" "$dst"
  echo "Created: $dst"
}

# Minimal “empty” artifacts (we don’t have templates for all of them yet)
create_text_if_missing() {
  local dst="$1"
  local title="$2"
  if [[ -e "$dst" ]]; then
    echo "Skip (exists): $dst"
    return 0
  fi
  cat > "$dst" <<EOF
# ${title}

(fill this during the journey)
EOF
  echo "Created: $dst"
}

create_if_missing "$ROOT_DIR/templates/outcome-and-bottleneck.template.md" "$ROOT_DIR/work/00-outcome-and-bottleneck.md"
create_if_missing "$ROOT_DIR/templates/master-context-pack.template.md" "$ROOT_DIR/work/01-master-context-pack.md"
create_if_missing "$ROOT_DIR/templates/protocols-pack.template.md" "$ROOT_DIR/work/02-protocols-pack.md"
create_if_missing "$ROOT_DIR/templates/process-inventory.template.md" "$ROOT_DIR/work/03-process-inventory.md"
create_text_if_missing "$ROOT_DIR/work/05-clarity-board.md" "Clarity board (structure + navigation)"
create_text_if_missing "$ROOT_DIR/work/06-adoption-and-metrics.md" "Adoption + metrics"
create_if_missing "$ROOT_DIR/templates/automation-backlog.template.md" "$ROOT_DIR/work/07-automation-backlog.md"
create_if_missing "$ROOT_DIR/templates/agent-governance.template.md" "$ROOT_DIR/work/08-agent-governance.md"

create_text_if_missing "$ROOT_DIR/work/notes/README.md" "Notes (scratchpad)"
create_text_if_missing "$ROOT_DIR/work/04-sops/README.md" "SOP Library (Stage 4 output)"

echo "Done."
