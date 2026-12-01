#!/usr/bin/env bash
set -euo pipefail

SKILL_NAME="milk-google"
LEGACY_SKILL_NAMES=("google-ai-perks" "suck-google-dry")
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

DRY_RUN=0
USE_SYMLINK=0
TARGET="all"

usage() {
  cat <<'EOF'
Usage: ./install.sh [OPTIONS]

Install the milk-google (Milk Google / 薅干谷歌) skill for Antigravity (agy), Claude Code, and OpenAI Codex CLI.

Options:
  --target <all|agy|claude|codex>  Agent target(s) to install into (default: all)
  --symlink                        Symlink skill directory instead of copying files
  --dry-run                        Print planned actions without modifying the filesystem
  -h, --help                       Show this help message
EOF
}

while [ "$#" -gt 0 ]; do
  case "$1" in
    --target)
      [ "$#" -ge 2 ] || { echo "Error: --target requires a value" >&2; exit 2; }
      TARGET="$2"
      shift 2
      ;;
    --symlink)
      USE_SYMLINK=1
      shift
      ;;
    --dry-run)
      DRY_RUN=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Error: Unknown option '$1'" >&2
      usage >&2
      exit 2
      ;;
  esac
done

case "$TARGET" in
  all|agy|claude|codex) ;;
  *)
    echo "Error: Invalid --target '$TARGET' (expected: all, agy, claude, codex)" >&2
    exit 2
    ;;
esac

if [ ! -f "$SCRIPT_DIR/SKILL.md" ] || [ ! -d "$SCRIPT_DIR/references" ]; then
  echo "Error: SKILL.md or references/ not found in $SCRIPT_DIR" >&2
  exit 1
fi

DESTS=()
case "$TARGET" in
  all)
    DESTS=(
      "$HOME/.agents/skills/$SKILL_NAME"
      "$HOME/.codex/skills/$SKILL_NAME"
      "$HOME/.claude/skills/$SKILL_NAME"
      "$HOME/.gemini/config/skills/$SKILL_NAME"
    )
    ;;
  agy)
    DESTS=(
      "$HOME/.gemini/config/skills/$SKILL_NAME"
      "$HOME/.agents/skills/$SKILL_NAME"
    )
    ;;
  claude)
    DESTS=(
      "$HOME/.claude/skills/$SKILL_NAME"
    )
    ;;
  codex)
    DESTS=(
      "$HOME/.agents/skills/$SKILL_NAME"
      "$HOME/.codex/skills/$SKILL_NAME"
    )
    ;;
esac

install_to_dest() {
  local dest="$1"
  local parent
  parent="$(dirname "$dest")"

  if [ "$DRY_RUN" -eq 1 ]; then
    if [ "$USE_SYMLINK" -eq 1 ]; then
      echo "[dry-run] mkdir -p \"$parent\" && rm -rf \"$dest\" && ln -s \"$SCRIPT_DIR\" \"$dest\""
    else
      echo "[dry-run] mkdir -p \"$dest/references\" && cp \"$SCRIPT_DIR/SKILL.md\" \"$dest/SKILL.md\" && cp \"$SCRIPT_DIR/LICENSE\" \"$dest/LICENSE\" && cp -R \"$SCRIPT_DIR/references/.\" \"$dest/references/\""
    fi
    return 0
  fi

  mkdir -p "$parent"
  for legacy_name in "${LEGACY_SKILL_NAMES[@]}"; do
    if [ -L "$parent/$legacy_name" ] || [ -e "$parent/$legacy_name" ]; then
      rm -rf "$parent/$legacy_name"
    fi
  done
  if [ -L "$dest" ] || [ -e "$dest" ]; then
    rm -rf "$dest"
  fi

  if [ "$USE_SYMLINK" -eq 1 ]; then
    ln -s "$SCRIPT_DIR" "$dest"
    echo "[installed-symlink] $dest -> $SCRIPT_DIR"
  else
    mkdir -p "$dest/references"
    cp "$SCRIPT_DIR/SKILL.md" "$dest/SKILL.md"
    cp "$SCRIPT_DIR/LICENSE" "$dest/LICENSE"
    cp -R "$SCRIPT_DIR/references/." "$dest/references/"
    echo "[installed] $dest"
  fi
}

for dest in "${DESTS[@]}"; do
  install_to_dest "$dest"
done

if [ "$DRY_RUN" -eq 1 ]; then
  echo "[dry-run] Completed preview for target=$TARGET (no files modified)."
else
  echo "Done. Installed $SKILL_NAME for target=$TARGET."
fi
