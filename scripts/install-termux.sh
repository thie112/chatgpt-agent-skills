#!/data/data/com.termux/files/usr/bin/bash
set -eu

BRANCH="feat/android-cloud-ai-ecosystem"
SCRIPT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
WORK_DIR="$(CDPATH= cd -- "$SCRIPT_DIR/.." && pwd)"
SOURCE_DIR="$WORK_DIR/skills"

say() { printf '%s\n' "$*"; }
copy_skill_tree() {
  src="$1"
  dst="$2"
  mkdir -p "$dst"
  for skill_dir in "$src"/*; do
    [ -d "$skill_dir" ] || continue
    name="$(basename "$skill_dir")"
    target="$dst/$name"
    if [ -e "$target" ]; then
      if diff -qr "$skill_dir" "$target" >/dev/null 2>&1; then
        say "UNCHANGED: $target"
      else
        say "CONFLICT (kept existing files): $target"
      fi
    else
      cp -R "$skill_dir" "$target"
      say "INSTALLED: $target"
    fi
  done
}

if ! command -v git >/dev/null 2>&1; then
  say "Git is missing. Install it first with: pkg update && pkg install git"
  exit 2
fi
if ! git -C "$WORK_DIR" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  say "ERROR: run this script from a cloned GitHub repository."
  exit 3
fi
if [ ! -d "$SOURCE_DIR" ]; then
  say "ERROR: repository has no skills/ directory"
  exit 4
fi
CURRENT_BRANCH="$(git -C "$WORK_DIR" branch --show-current)"
if [ "$CURRENT_BRANCH" != "$BRANCH" ]; then
  say "ERROR: expected branch $BRANCH but found $CURRENT_BRANCH"
  say "Switch to the reviewed branch before installing."
  exit 5
fi

say "Repository: $WORK_DIR"
say "Branch: $CURRENT_BRANCH"

# Codex and Gemini CLI user-level discovery location.
copy_skill_tree "$SOURCE_DIR" "$HOME/.agents/skills"

# Claude Code user-level discovery location.
copy_skill_tree "$SOURCE_DIR" "$HOME/.claude/skills"

say ""
say "Finished. Existing conflicting Skill folders were not overwritten."
say "This does not install Codex, Gemini CLI, Claude Code, or ChatGPT."
say "ChatGPT Android does not automatically load local Termux Skill folders."
say "Restart/reload each compatible CLI and verify its skill list."
