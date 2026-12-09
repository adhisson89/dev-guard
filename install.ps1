<#
.SYNOPSIS
  Installs the DevGuard plugin/skills into Antigravity, VS Code Copilot Chat,
  Claude Code, Cursor, or universal Agent Skills directories.

.EXAMPLE
  .\install.ps1 -Target all
  .\install.ps1 -Target vscode-global
  .\install.ps1 -Target vscode-project -ProjectPath "C:\dev\my-repo"
  .\install.ps1 -Target antigravity
#>
param(
  [ValidateSet("antigravity", "vscode-global", "vscode-project", "claude", "cursor", "universal", "all")]
  [string]$Target = "all",
  [string]$ProjectPath = (Get-Location).Path
)

$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path

function Ensure-Dir([string]$Path) {
  if (-not (Test-Path $Path)) {
    New-Item -ItemType Directory -Path $Path -Force | Out-Null
  }
}

function Copy-Skills([string]$DestSkillsDir) {
  Ensure-Dir $DestSkillsDir
  foreach ($skill in @("work-steps", "time-entry", "pre-qa")) {
    $src = Join-Path $RepoRoot "skills\$skill"
    $dst = Join-Path $DestSkillsDir $skill
    if (Test-Path $dst) { Remove-Item -Path $dst -Recurse -Force }
    Copy-Item -Path $src -Destination $dst -Recurse -Force
  }
}

function Install-Antigravity {
  $dest = Join-Path $HOME ".gemini\config\plugins\dev-guard"
  Ensure-Dir $dest
  Ensure-Dir (Join-Path $dest "assets")
  Ensure-Dir (Join-Path $dest "rules")

  Copy-Item (Join-Path $RepoRoot "plugin.json") (Join-Path $dest "plugin.json") -Force
  Copy-Item (Join-Path $RepoRoot "README.md") (Join-Path $dest "README.md") -Force
  Copy-Item (Join-Path $RepoRoot "assets\logo.svg") (Join-Path $dest "assets\logo.svg") -Force
  Copy-Item (Join-Path $RepoRoot "rules\AGENTS.md") (Join-Path $dest "rules\AGENTS.md") -Force
  Copy-Skills (Join-Path $dest "skills")

  Write-Host "[OK] Antigravity plugin installed -> $dest" -ForegroundColor Green
}

function Install-VSCodeGlobal {
  $codeUserDirs = @(
    (Join-Path $env:APPDATA "Code\User"),
    (Join-Path $env:APPDATA "Code - Insiders\User")
  ) | Where-Object { Test-Path $_ }

  if ($codeUserDirs.Count -eq 0) {
    $fallback = Join-Path $env:APPDATA "Code\User"
    Ensure-Dir $fallback
    $codeUserDirs = @($fallback)
  }

  foreach ($userDir in $codeUserDirs) {
    $promptsDir = Join-Path $userDir "prompts"
    Ensure-Dir $promptsDir
    Copy-Item (Join-Path $RepoRoot ".github\instructions\dev-guard.instructions.md") (Join-Path $promptsDir "dev-guard.instructions.md") -Force
    Copy-Item (Join-Path $RepoRoot ".github\prompts\*.prompt.md") $promptsDir -Force
    Write-Host "[OK] VS Code Copilot Chat (global) installed -> $promptsDir" -ForegroundColor Green
  }
}

function Install-VSCodeProject([string]$Root) {
  $ghPrompts = Join-Path $Root ".github\prompts"
  $ghInstr = Join-Path $Root ".github\instructions"
  $agentSkills = Join-Path $Root ".agents\skills"

  Ensure-Dir $ghPrompts
  Ensure-Dir $ghInstr
  Copy-Item (Join-Path $RepoRoot ".github\instructions\dev-guard.instructions.md") (Join-Path $ghInstr "dev-guard.instructions.md") -Force
  Copy-Item (Join-Path $RepoRoot ".github\prompts\*.prompt.md") $ghPrompts -Force
  Copy-Skills $agentSkills

  Write-Host "[OK] VS Code / Copilot project files installed -> $Root" -ForegroundColor Green
}

function Install-Claude {
  $dest = Join-Path $HOME ".claude\skills"
  Copy-Skills $dest
  Write-Host "[OK] Claude Code skills installed -> $dest" -ForegroundColor Green
}

function Install-Cursor([string]$Root) {
  $rulesDir = Join-Path $Root ".cursor\rules"
  Ensure-Dir $rulesDir
  $mdcPath = Join-Path $rulesDir "dev-guard.mdc"
  $rulesBody = Get-Content (Join-Path $RepoRoot "rules\AGENTS.md") -Raw
  $mdcContent = @"
---
description: DevGuard always-on token discipline, step-by-step approval gate, and metric guardrails
alwaysApply: true
---

$rulesBody
"@
  Set-Content -Path $mdcPath -Value $mdcContent -Encoding UTF8
  Copy-Skills (Join-Path $Root ".cursor\skills")
  Write-Host "[OK] Cursor rules & skills installed -> $Root\.cursor" -ForegroundColor Green
}

function Install-Universal {
  $dest = Join-Path $HOME ".agents\skills"
  Copy-Skills $dest
  Write-Host "[OK] Universal Agent Skills installed -> $dest" -ForegroundColor Green
}

switch ($Target) {
  "antigravity"    { Install-Antigravity }
  "vscode-global"  { Install-VSCodeGlobal }
  "vscode-project" { Install-VSCodeProject $ProjectPath }
  "claude"         { Install-Claude }
  "cursor"         { Install-Cursor $ProjectPath }
  "universal"      { Install-Universal }
  "all" {
    Install-Antigravity
    Install-VSCodeGlobal
    Install-Universal
    Install-Claude
  }
}
