<#
.SYNOPSIS
  Installs DevGuard plugin/skills into Antigravity, VS Code Copilot Chat
  (new ~/.copilot/skills + ~/.copilot/instructions runtime), Claude Code,
  Cursor, Codex, or universal Agent Skills directories.

.EXAMPLE
  .\install.ps1 -Target all
  .\install.ps1 -Target vscode-global
  .\install.ps1 -Target vscode-project -ProjectPath "C:\dev\my-repo"
  .\install.ps1 -Target antigravity
  .\install.ps1 -Target codex
#>
param(
  [ValidateSet("antigravity", "vscode-global", "vscode-project", "claude", "cursor", "codex", "universal", "all")]
  [string]$Target = "all",
  [string]$ProjectPath = (Get-Location).Path
)

$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$Skills = @("dev-guard", "dev-guard-steps", "dev-guard-time", "dev-guard-cr", "dev-guard-qa", "dev-guard-build")
$LegacySkills = @("work-steps", "time-entry", "pre-qa")

function Ensure-Dir([string]$Path) {
  if (-not (Test-Path $Path)) {
    New-Item -ItemType Directory -Path $Path -Force | Out-Null
  }
}

function Copy-Skills([string]$DestSkillsDir, [switch]$ManualOnly) {
  Ensure-Dir $DestSkillsDir

  # Clean up legacy unprefixed skill directories if present
  foreach ($old in $LegacySkills) {
    $oldPath = Join-Path $DestSkillsDir $old
    if (Test-Path $oldPath) { Remove-Item -Path $oldPath -Recurse -Force }
  }

  foreach ($skill in $Skills) {
    $src = Join-Path $RepoRoot "skills\$skill"
    $dst = Join-Path $DestSkillsDir $skill
    if (Test-Path $dst) { Remove-Item -Path $dst -Recurse -Force }
    Copy-Item -Path $src -Destination $dst -Recurse -Force

    if ($ManualOnly) {
      # For Copilot local models: disable automatic model loading so skills only run on explicit /dev-guard* slash invocation
      $skillFile = Join-Path $dst "SKILL.md"
      $content = Get-Content -Path $skillFile -Raw
      if ($content -notmatch "disable-model-invocation:") {
        $content = $content -replace "(?m)^name:\s*(.+)$", "name: `$1`ndisable-model-invocation: true"
        Set-Content -Path $skillFile -Value $content -Encoding UTF8 -NoNewline
      }
    }
  }
}

function Cleanup-LegacyVSCodePrompts {
  $legacyFiles = @(
    "pre-qa.prompt.md",
    "time-entry.prompt.md",
    "work-steps.prompt.md",
    "dev-guard.instructions.md"
  )
  $codeUserDirs = @(
    (Join-Path $env:APPDATA "Code\User\prompts"),
    (Join-Path $env:APPDATA "Code - Insiders\User\prompts")
  ) | Where-Object { Test-Path $_ }

  foreach ($dir in $codeUserDirs) {
    foreach ($file in $legacyFiles) {
      $full = Join-Path $dir $file
      if (Test-Path $full) {
        Remove-Item -Path $full -Force
        Write-Host "[CLEAN] Removed legacy VS Code prompt -> $full" -ForegroundColor Yellow
      }
    }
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
  $copilotSkills = Join-Path $HOME ".copilot\skills"
  $copilotInstr = Join-Path $HOME ".copilot\instructions"

  Ensure-Dir $copilotInstr
  Copy-Item (Join-Path $RepoRoot ".github\instructions\dev-guard.instructions.md") (Join-Path $copilotInstr "dev-guard.instructions.md") -Force
  Copy-Skills $copilotSkills -ManualOnly
  Cleanup-LegacyVSCodePrompts

  Write-Host "[OK] VS Code Copilot skills installed -> $copilotSkills" -ForegroundColor Green
  Write-Host "[OK] VS Code Copilot instructions installed -> $copilotInstr" -ForegroundColor Green
}

function Install-VSCodeProject([string]$Root) {
  $ghInstr = Join-Path $Root ".github\instructions"
  $ghSkills = Join-Path $Root ".github\skills"
  $agentSkills = Join-Path $Root ".agents\skills"

  Ensure-Dir $ghInstr
  Copy-Item (Join-Path $RepoRoot ".github\instructions\dev-guard.instructions.md") (Join-Path $ghInstr "dev-guard.instructions.md") -Force
  Copy-Skills $ghSkills -ManualOnly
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
  "codex"          { Install-Universal }
  "universal"      { Install-Universal }
  "all" {
    Install-Antigravity
    Install-VSCodeGlobal
    Install-Universal
    Install-Claude
  }
}
