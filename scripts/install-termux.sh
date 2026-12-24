#!/data/data/com.termux/files/usr/bin/bash
set -eu

REPO_URL="https://github.com/thie112/chatgpt-agent-skills.git"
BRANCH="${1:-feat/android-cloud-ai-ecosystem}"
WORK_DIR="${TMPDIR:-$HOME/tmp}/chatgpt-agent-skills-install"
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

mkdir -p "$(dirname "$WORK_DIR")"
if [ -d "$WORK_DIR/.git" ]; then
  git -C "$WORK_DIR" fetch --depth=1 origin "$BRANCH"
  git -C "$WORK_DIR" checkout -f FETCH_HEAD
else
  git clone --depth=1 --branch "$BRANCH" "$REPO_URL" "$WORK_DIR"
fi

[ -d "$SOURCE_DIR" ] || { say "ERROR: repository has no skills/ directory"; exit 3; }

# Codex and Gemini CLI user-level discovery location.
copy_skill_tree "$SOURCE_DIR" "$HOME/.agents/skills"

# Claude Code user-level discovery location.
copy_skill_tree "$SOURCE_DIR" "$HOME/.claude/skills"

say ""
say "Finished. Existing conflicting Skill folders were not overwritten."
say "This does not install Codex, Gemini CLI, Claude Code, or ChatGPT."
say "ChatGPT Android does not automatically load local Termux Skill folders."
say "Restart/reload each compatible CLI and verify its skill list."
