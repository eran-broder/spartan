# spartan - Windows installer
# Installs the Spartan skill to ~/.claude/skills/spartan/

$ErrorActionPreference = 'Stop'

$repoRaw = 'https://raw.githubusercontent.com/eran-broder/spartan/main'
$skillDir = Join-Path $HOME '.claude\skills\spartan'
$skillFile = Join-Path $skillDir 'SKILL.md'

Write-Host "Installing spartan skill to $skillDir"

if (-not (Test-Path $skillDir)) {
    New-Item -ItemType Directory -Path $skillDir -Force | Out-Null
}

Invoke-WebRequest -Uri "$repoRaw/SKILL.md" -OutFile $skillFile -UseBasicParsing

Write-Host ""
Write-Host "Done. Trigger with /spartan or ask Claude to 'be laconic'."
Write-Host "Molon labe."
