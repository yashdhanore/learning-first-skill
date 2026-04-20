#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILL_NAME="learning-first-collaboration"
SKILL_SOURCE="$ROOT_DIR/.cursor/skills/$SKILL_NAME"
AGENTS_SOURCE="$ROOT_DIR/AGENTS.md"
CLAUDE_SOURCE="$ROOT_DIR/CLAUDE.md"
CURSOR_RULE_SOURCE="$ROOT_DIR/.cursor/rules/$SKILL_NAME.mdc"

FORCE=false
WITH_SHIMS=false

usage() {
  cat <<EOF
Usage:
  ./scripts/install.sh global [--force]
  ./scripts/install.sh project /path/to/project [--with-shims] [--force]

Options:
  --with-shims  Also link AGENTS.md, CLAUDE.md, and the Cursor rule into the project
  --force       Replace existing files or symlinks at the target paths
EOF
}

fail() {
  echo "Error: $*" >&2
  exit 1
}

remove_existing() {
  local dst="$1"

  if [ -L "$dst" ] || [ -e "$dst" ]; then
    if [ "$FORCE" = true ]; then
      rm -rf "$dst"
    else
      fail "Target already exists: $dst (re-run with --force to replace it)"
    fi
  fi
}

link_path() {
  local src="$1"
  local dst="$2"

  mkdir -p "$(dirname "$dst")"
  remove_existing "$dst"
  ln -s "$src" "$dst"
  echo "Linked $dst -> $src"
}

install_into() {
  local base="$1"

  link_path "$SKILL_SOURCE" "$base/.cursor/skills/$SKILL_NAME"
  link_path "$SKILL_SOURCE" "$base/.claude/skills/$SKILL_NAME"
  link_path "$SKILL_SOURCE" "$base/.agents/skills/$SKILL_NAME"

  if [ "$WITH_SHIMS" = true ]; then
    link_path "$AGENTS_SOURCE" "$base/AGENTS.md"
    link_path "$CLAUDE_SOURCE" "$base/CLAUDE.md"
    link_path "$CURSOR_RULE_SOURCE" "$base/.cursor/rules/$SKILL_NAME.mdc"
  fi
}

[ -d "$SKILL_SOURCE" ] || fail "Canonical skill directory is missing: $SKILL_SOURCE"

MODE="${1:-}"
[ -n "$MODE" ] || {
  usage
  exit 1
}

case "$MODE" in
  global)
    TARGET_DIR="$HOME"
    shift
    ;;
  project)
    [ $# -ge 2 ] || {
      usage
      exit 1
    }
    TARGET_DIR="$2"
    [ -d "$TARGET_DIR" ] || fail "Project directory does not exist: $TARGET_DIR"
    TARGET_DIR="$(cd "$TARGET_DIR" && pwd)"
    shift 2
    ;;
  *)
    usage
    exit 1
    ;;
esac

while [ $# -gt 0 ]; do
  case "$1" in
    --with-shims)
      WITH_SHIMS=true
      ;;
    --force)
      FORCE=true
      ;;
    *)
      usage
      exit 1
      ;;
  esac
  shift
done

if [ "$MODE" = "global" ] && [ "$WITH_SHIMS" = true ]; then
  fail "--with-shims is only supported for project installs"
fi

install_into "$TARGET_DIR"

cat <<EOF

Install complete.

Skill links:
  $TARGET_DIR/.cursor/skills/$SKILL_NAME
  $TARGET_DIR/.claude/skills/$SKILL_NAME
  $TARGET_DIR/.agents/skills/$SKILL_NAME
EOF

if [ "$WITH_SHIMS" = true ]; then
  cat <<EOF

Shim links:
  $TARGET_DIR/AGENTS.md
  $TARGET_DIR/CLAUDE.md
  $TARGET_DIR/.cursor/rules/$SKILL_NAME.mdc
EOF
fi

cat <<EOF

If a tool doesn't pick up the new skill immediately, restart it and reopen the project.
EOF
