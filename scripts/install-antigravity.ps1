[CmdletBinding()]
param(
    [string] $TargetRoot = (Join-Path $env:USERPROFILE '.gemini\config\plugins'),
    [string] $PluginDirName = 'bot-emperor',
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
    $backupDir = Join-Path $TargetRoot "$PluginDirName.backup-$stamp"
    Write-Output "Existing plugin detected. Backing up to: $backupDir"
    Move-Item -LiteralPath $destDir -Destination $backupDir
}

Copy-Item -LiteralPath $sourceDir -Destination $destDir -Recurse -Force

# Readback check
$manifestPath = Join-Path $destDir 'plugin.json'
$rulesPath = Join-Path $destDir 'rules\AGENTS.md'
if (-not (Test-Path -LiteralPath $manifestPath -PathType Leaf) -or -not (Test-Path -LiteralPath $rulesPath -PathType Leaf)) {
    throw 'Install readback verification failed: plugin.json or rules/AGENTS.md missing.'
}

$rulesBytes = (Get-Item -LiteralPath $rulesPath).Length
if ($rulesBytes -gt 24000) {
    throw "Installed rules/AGENTS.md exceeds Antigravity 24,000-byte cap ($rulesBytes bytes)."
}

$skillCount = (Get-ChildItem -LiteralPath (Join-Path $destDir 'skills') -Directory).Count
Write-Output "Installed bot-emperor plugin successfully ($skillCount skills, rules/AGENTS.md = $rulesBytes bytes)."
Write-Output "Manage in Antigravity Customizations: customization://$PluginDirName"
