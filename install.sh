#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGETS=(
  "$HOME/.gemini/antigravity-cli/skills"
  "$HOME/.claude/skills"
  "$HOME/.agents/skills"
)

for target in "${TARGETS[@]}"; do
  mkdir -p "$target"
  for skill_dir in "$REPO_DIR"/skills/*; do
    [ -d "$skill_dir" ] || continue
    skill_name="$(basename "$skill_dir")"
    rm -rf "$target/$skill_name"
    ln -s "$skill_dir" "$target/$skill_name"
    echo "Linked $skill_name -> $target/$skill_name"
  done
done

echo "Done. Restart any open AI sessions to pick up newly linked skills."
