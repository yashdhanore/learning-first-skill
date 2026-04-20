#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILL_NAME="learning-first-collaboration"
SKILL_SOURCE="$ROOT_DIR/.cursor/skills/$SKILL_NAME"
AGENTS_SOURCE="$ROOT_DIR/AGENTS.md"
CLAUDE_SOURCE="$ROOT_DIR/CLAUDE.md"
CURSOR_RULE_SOURCE="$ROOT_DIR/.cursor/rules/$SKILL_NAME.mdc"

usage() {
  cat <<EOF
Usage:
  ./scripts/uninstall.sh global
  ./scripts/uninstall.sh project /path/to/project
EOF
}

fail() {
  echo "Error: $*" >&2
  exit 1
}

remove_link_if_matches() {
  local expected="$1"
  local path="$2"

  if [ ! -L "$path" ]; then
    if [ -e "$path" ]; then
      echo "Skipping $path (exists but is not a symlink)"
    fi
    return
  fi

  if [ "$(readlink "$path")" = "$expected" ]; then
    rm "$path"
    echo "Removed $path"
  else
    echo "Skipping $path (symlink points elsewhere)"
  fi
}

uninstall_from() {
  local base="$1"

  remove_link_if_matches "$SKILL_SOURCE" "$base/.cursor/skills/$SKILL_NAME"
  remove_link_if_matches "$SKILL_SOURCE" "$base/.claude/skills/$SKILL_NAME"
  remove_link_if_matches "$SKILL_SOURCE" "$base/.agents/skills/$SKILL_NAME"

  remove_link_if_matches "$AGENTS_SOURCE" "$base/AGENTS.md"
  remove_link_if_matches "$CLAUDE_SOURCE" "$base/CLAUDE.md"
  remove_link_if_matches "$CURSOR_RULE_SOURCE" "$base/.cursor/rules/$SKILL_NAME.mdc"
}

MODE="${1:-}"
[ -n "$MODE" ] || {
  usage
  exit 1
}

case "$MODE" in
  global)
    TARGET_DIR="$HOME"
    ;;
  project)
    [ $# -ge 2 ] || {
      usage
      exit 1
    }
    TARGET_DIR="$2"
    [ -d "$TARGET_DIR" ] || fail "Project directory does not exist: $TARGET_DIR"
    TARGET_DIR="$(cd "$TARGET_DIR" && pwd)"
    ;;
  *)
    usage
    exit 1
    ;;
esac

uninstall_from "$TARGET_DIR"

echo
echo "Uninstall complete."
