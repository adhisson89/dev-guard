#!/usr/bin/env bash
set -euo pipefail

TARGET="${1:-all}"
PROJECT_PATH="${2:-$(pwd)}"
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

copy_skills() {
  local dest="$1"
  mkdir -p "$dest"
  for skill in work-steps time-entry pre-qa; do
    rm -rf "$dest/$skill"
    cp -R "$REPO_ROOT/skills/$skill" "$dest/$skill"
  done
}

install_antigravity() {
  local dest="$HOME/.gemini/config/plugins/dev-guard"
  mkdir -p "$dest/assets" "$dest/rules"
  cp "$REPO_ROOT/plugin.json" "$dest/plugin.json"
  cp "$REPO_ROOT/README.md" "$dest/README.md"
  cp "$REPO_ROOT/assets/logo.svg" "$dest/assets/logo.svg"
  cp "$REPO_ROOT/rules/AGENTS.md" "$dest/rules/AGENTS.md"
  copy_skills "$dest/skills"
  echo "[OK] Antigravity plugin installed -> $dest"
}

install_vscode_project() {
  local root="$1"
  mkdir -p "$root/.github/prompts" "$root/.github/instructions"
  cp "$REPO_ROOT/.github/instructions/dev-guard.instructions.md" "$root/.github/instructions/dev-guard.instructions.md"
  cp "$REPO_ROOT/.github/prompts/"*.prompt.md "$root/.github/prompts/"
  copy_skills "$root/.agents/skills"
  echo "[OK] VS Code / Copilot project files installed -> $root"
}

install_claude() {
  copy_skills "$HOME/.claude/skills"
  echo "[OK] Claude Code skills installed -> $HOME/.claude/skills"
}

install_universal() {
  copy_skills "$HOME/.agents/skills"
  echo "[OK] Universal Agent Skills installed -> $HOME/.agents/skills"
}

case "$TARGET" in
  antigravity)    install_antigravity ;;
  vscode-project) install_vscode_project "$PROJECT_PATH" ;;
  claude)         install_claude ;;
  universal)      install_universal ;;
  all)
    install_antigravity
    install_universal
    install_claude
    ;;
  *)
    echo "Usage: $0 [antigravity|vscode-project|claude|universal|all] [project_path]"
    exit 1
    ;;
esac
