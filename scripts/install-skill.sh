#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "Usage: $0 <skill-name>" >&2
  exit 2
fi

skill_name="$1"
repo_root="$(cd "$(dirname "$0")/.." && pwd)"
source_dir="$repo_root/skills/$skill_name"
codex_root="${CODEX_HOME:-$HOME/.codex}"
target_dir="$codex_root/skills/$skill_name"

if [[ ! -f "$source_dir/SKILL.md" ]]; then
  echo "Skill not found: $skill_name" >&2
  exit 1
fi

mkdir -p "$codex_root/skills"
rm -rf "$target_dir"
cp -R "$source_dir" "$target_dir"
echo "Installed $skill_name to $target_dir"
