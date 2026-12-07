#!/usr/bin/env bash
set -euo pipefail

TARGET="AGENTS.md"
LINKS=("GEMINI.md" "CLAUDE.md" ".cursorrules")

if [[ ! -f "$TARGET" ]]; then
  echo "Error: $TARGET not found in current directory." >&2
  exit 1
fi

for link in "${LINKS[@]}"; do
  rm -f "$link"
  ln -s "$TARGET" "$link"
  echo "Linked $link -> $TARGET"
done
