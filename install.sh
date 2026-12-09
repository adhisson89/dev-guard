#!/usr/bin/env bash
set -euo pipefail

TARGET="${1:-all}"
PROJECT_PATH="${2:-$(pwd)}"
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS=(dev-guard dev-guard-steps dev-guard-time dev-guard-qa)
LEGACY_SKILLS=(work-steps time-entry pre-qa)

copy_skills() {
  local dest="$1"
  local manual_only="${2:-false}"
  mkdir -p "$dest"

  for old in "${LEGACY_SKILLS[@]}"; do
    rm -rf "$dest/$old"
  done

  for skill in "${SKILLS[@]}"; do
    rm -rf "$dest/$skill"
    cp -R "$REPO_ROOT/skills/$skill" "$dest/$skill"
    if [[ "$manual_only" == "true" ]]; then
      local file="$dest/$skill/SKILL.md"
      if ! grep -q "disable-model-invocation:" "$file"; then
        sed -i.bak 's/^name: \(.*\)$/name: \1\ndisable-model-invocation: true/' "$file" && rm -f "$file.bak"
      fi
    fi
  done
}

install_antigravity() {
  local dest="$HOME/.gemini/config/plugins/dev-guard"
  mkdir -p "$dest/assets" "$dest/rules"
  cp "$REPO_ROOT/plugin.json" "$dest/plugin.json"
  cp "$REPO_ROOT/README.md" "$dest/README.md"
  cp "$REPO_ROOT/assets/logo.svg" "$dest/assets/logo.svg"
  cp "$REPO_ROOT/rules/AGENTS.md" "$dest/rules/AGENTS.md"
  copy_skills "$dest/skills" "false"
  echo "[OK] Antigravity plugin installed -> $dest"
}

install_vscode_global() {
  mkdir -p "$HOME/.copilot/instructions"
  cp "$REPO_ROOT/.github/instructions/dev-guard.instructions.md" "$HOME/.copilot/instructions/dev-guard.instructions.md"
  copy_skills "$HOME/.copilot/skills" "true"
  echo "[OK] VS Code Copilot global installed -> $HOME/.copilot"
}

install_vscode_project() {
  local root="$1"
  mkdir -p "$root/.github/instructions"
  cp "$REPO_ROOT/.github/instructions/dev-guard.instructions.md" "$root/.github/instructions/dev-guard.instructions.md"
  copy_skills "$root/.github/skills" "true"
  copy_skills "$root/.agents/skills" "false"
  echo "[OK] VS Code / Copilot project files installed -> $root"
}

install_claude() {
  copy_skills "$HOME/.claude/skills" "false"
  echo "[OK] Claude Code skills installed -> $HOME/.claude/skills"
}

install_universal() {
  copy_skills "$HOME/.agents/skills" "false"
  echo "[OK] Universal Agent Skills installed -> $HOME/.agents/skills"
}

case "$TARGET" in
  antigravity)    install_antigravity ;;
  vscode-global)  install_vscode_global ;;
  vscode-project) install_vscode_project "$PROJECT_PATH" ;;
  claude)         install_claude ;;
  universal)      install_universal ;;
  all)
    install_antigravity
    install_vscode_global
    install_universal
    install_claude
    ;;
  *)
    echo "Usage: $0 [antigravity|vscode-global|vscode-project|claude|universal|all] [project_path]"
    exit 1
    ;;
esac
