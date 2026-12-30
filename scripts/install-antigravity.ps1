[CmdletBinding()]
param(
    [string] $TargetRoot = (Join-Path $env:USERPROFILE '.gemini\config\plugins'),
    [string] $PluginDirName = 'bot-emperor',
    [string] $BackupRoot = (Join-Path $env:TEMP 'bot-emperor-plugin-backups'),
    [switch] $DryRun
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$repoRoot = Split-Path -Parent $PSScriptRoot
$sourceDir = Join-Path $repoRoot 'plugins\bot-emperor'
if (-not (Test-Path -LiteralPath (Join-Path $sourceDir 'plugin.json') -PathType Leaf)) {
    throw "Source plugin not found at $sourceDir"
}

$destDir = Join-Path $TargetRoot $PluginDirName
Write-Output "Source : $sourceDir"
Write-Output "Target : $destDir"

if ($DryRun) {
    Write-Output '[DryRun] No files were modified.'
    exit 0
}

if (-not (Test-Path -LiteralPath $TargetRoot -PathType Container)) {
    New-Item -ItemType Directory -Path $TargetRoot -Force | Out-Null
}

if (Test-Path -LiteralPath $destDir -PathType Container) {
    $stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
    if (-not (Test-Path -LiteralPath $BackupRoot -PathType Container)) {
        New-Item -ItemType Directory -Path $BackupRoot -Force | Out-Null
    }
    $backupDir = Join-Path $BackupRoot "$PluginDirName-$stamp"
    Write-Output "Existing plugin detected. Backing up outside plugins dir to: $backupDir"
    Copy-Item -LiteralPath $destDir -Destination $backupDir -Recurse -Force
    # Update in place so directory watch handles held by Antigravity do not block installation
    Copy-Item -Path (Join-Path $sourceDir '*') -Destination $destDir -Recurse -Force
} else {
    Copy-Item -LiteralPath $sourceDir -Destination $destDir -Recurse -Force
}

# Readback check
$manifestPath = Join-Path $destDir 'plugin.json'
$rulesPath = Join-Path $destDir 'rules\AGENTS.md'
$hooksPath = Join-Path $destDir 'hooks.json'
$hookScript = Join-Path $destDir 'hooks\session-start-preflight.ps1'
if (-not (Test-Path -LiteralPath $manifestPath -PathType Leaf) -or
    -not (Test-Path -LiteralPath $rulesPath -PathType Leaf) -or
    -not (Test-Path -LiteralPath $hooksPath -PathType Leaf) -or
    -not (Test-Path -LiteralPath $hookScript -PathType Leaf)) {
    throw 'Install readback verification failed: plugin.json, rules/AGENTS.md, or hooks.json/script missing.'
}

$rulesBytes = (Get-Item -LiteralPath $rulesPath).Length
if ($rulesBytes -gt 24000) {
    throw "Installed rules/AGENTS.md exceeds Antigravity 24,000-byte cap ($rulesBytes bytes)."
}

$skillCount = (Get-ChildItem -LiteralPath (Join-Path $destDir 'skills') -Directory).Count
$agentCount = (Get-ChildItem -LiteralPath (Join-Path $destDir 'agents') -Filter '*.md' -File -ErrorAction SilentlyContinue).Count
Write-Output "Installed bot-emperor plugin successfully ($skillCount skills, $agentCount agents, rules/AGENTS.md = $rulesBytes bytes, SessionStart hook = active)."
Write-Output "Manage in Antigravity Customizations: customization://$PluginDirName"
