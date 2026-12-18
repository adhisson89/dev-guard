#!/usr/bin/env bash
set -euo pipefail

TARGET="${1:-all}"
PROJECT_PATH="${2:-$(pwd)}"
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS=(dev-guard dev-guard-steps dev-guard-time dev-guard-cr dev-guard-qa dev-guard-build)
LEGACY_SKILLS=(work-steps time-entry pre-qa)

inject_manual_only() {
  local file="$1"
  if grep -q "disable-model-invocation:" "$file"; then
    return
  fi
  local tmp
  tmp="$(mktemp)"
  awk '
    BEGIN { inserted = 0 }
    {
      sub(/\r$/, "")
      print
      if (!inserted && $0 ~ /^name:[[:space:]]*/) {
        print "disable-model-invocation: true"
        inserted = 1
      }
    }
  ' "$file" > "$tmp"
  mv "$tmp" "$file"
}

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
      inject_manual_only "$dest/$skill/SKILL.md"
    fi
  done
}

cleanup_legacy_vscode_prompts() {
  local legacy_files=(
    "pre-qa.prompt.md"
    "time-entry.prompt.md"
    "work-steps.prompt.md"
    "dev-guard.instructions.md"
  )
  local dirs=(
    "$HOME/.config/Code/User/prompts"
    "$HOME/.config/Code - Insiders/User/prompts"
    "$HOME/Library/Application Support/Code/User/prompts"
    "$HOME/Library/Application Support/Code - Insiders/User/prompts"
  )
  for dir in "${dirs[@]}"; do
    [[ -d "$dir" ]] || continue
    for f in "${legacy_files[@]}"; do
      if [[ -f "$dir/$f" ]]; then
        rm -f "$dir/$f"
        echo "[CLEAN] Removed legacy VS Code prompt -> $dir/$f"
      fi
    done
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
  cleanup_legacy_vscode_prompts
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

install_cursor() {
  local root="$1"
  mkdir -p "$root/.cursor/rules"
  {
    printf '%s\n' "---"
    printf '%s\n' "description: DevGuard always-on token discipline, step-by-step approval gate, and metric guardrails"
    printf '%s\n' "alwaysApply: true"
    printf '%s\n\n' "---"
    cat "$REPO_ROOT/rules/AGENTS.md"
  } > "$root/.cursor/rules/dev-guard.mdc"
  copy_skills "$root/.cursor/skills" "false"
  echo "[OK] Cursor rules & skills installed -> $root/.cursor"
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
  cursor)         install_cursor "$PROJECT_PATH" ;;
  codex)          install_universal ;;
  universal)      install_universal ;;
  all)
    install_antigravity
    install_vscode_global
    install_universal
    install_claude
    ;;
  *)
    echo "Usage: $0 [antigravity|vscode-global|vscode-project|claude|cursor|codex|universal|all] [project_path]"
    exit 1
    ;;
esac
