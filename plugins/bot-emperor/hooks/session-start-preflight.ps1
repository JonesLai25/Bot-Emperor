[CmdletBinding()]
param(
    [string] $PluginRootOverride = ''
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = New-Object System.Text.UTF8Encoding($false)

# Do not block on [Console]::In.ReadToEnd(); preflight reads deterministic plugin files directly.

$pluginRoot = if (-not [string]::IsNullOrWhiteSpace($PluginRootOverride)) {
    $PluginRootOverride
} elseif (-not [string]::IsNullOrWhiteSpace($env:PLUGIN_ROOT)) {
    $env:PLUGIN_ROOT
} else {
    Split-Path -Parent $PSScriptRoot
}

$expectedGovHash = '687753ADA7C4045EEAD2D2E41B6A31F88796973604F5F78DC0279B0997EBF77D'
$failures = [System.Collections.Generic.List[string]]::new()

# 1. Verify rules/AGENTS.md exists and is within Antigravity 24,000-byte cap
$rulesPath = Join-Path $pluginRoot 'rules\AGENTS.md'
$rulesBytes = 0
if (-not (Test-Path -LiteralPath $rulesPath -PathType Leaf)) {
    $failures.Add('RULES_AGENTS_MISSING')
} else {
    $rulesBytes = (Get-Item -LiteralPath $rulesPath).Length
    if ($rulesBytes -gt 24000) {
        $failures.Add("RULES_AGENTS_EXCEEDS_24KB:$rulesBytes")
    }
}

# 2. Verify references/GOVERNANCE.md SHA-256 matches formal baseline
$govPath = Join-Path $pluginRoot 'references\GOVERNANCE.md'
if (-not (Test-Path -LiteralPath $govPath -PathType Leaf)) {
    $failures.Add('GOVERNANCE_MISSING')
} else {
    $govHash = (Get-FileHash -LiteralPath $govPath -Algorithm SHA256).Hash.ToUpperInvariant()
    if ($govHash -ne $expectedGovHash) {
        $failures.Add("GOVERNANCE_HASH_MISMATCH:$govHash")
    }
}

# 3. Verify skills/agtf-core/MANIFEST.sha256 entries
$agtfRoot = Join-Path $pluginRoot 'skills\agtf-core'
$manifestPath = Join-Path $agtfRoot 'MANIFEST.sha256'
$manifestCount = 0
$manifestHashShort = 'unknown'
if (-not (Test-Path -LiteralPath $manifestPath -PathType Leaf)) {
    $failures.Add('AGTF_MANIFEST_MISSING')
} else {
    $manifestHashShort = (Get-FileHash -LiteralPath $manifestPath -Algorithm SHA256).Hash.Substring(0, 12).ToLowerInvariant()
    $agtfRootFull = [System.IO.Path]::GetFullPath($agtfRoot).TrimEnd([System.IO.Path]::DirectorySeparatorChar) + [System.IO.Path]::DirectorySeparatorChar
    foreach ($line in Get-Content -LiteralPath $manifestPath -Encoding UTF8) {
        if ([string]::IsNullOrWhiteSpace($line)) { continue }
        if ($line -notmatch '^([0-9a-fA-F]{64})\s+(.+)$') {
            $failures.Add('AGTF_MANIFEST_MALFORMED')
            continue
        }
        $exp = $Matches[1].ToUpperInvariant()
        $rel = $Matches[2].Trim()
        $candidate = [System.IO.Path]::GetFullPath((Join-Path $agtfRoot $rel.Replace('/', [System.IO.Path]::DirectorySeparatorChar)))
        if (-not $candidate.StartsWith($agtfRootFull, [System.StringComparison]::OrdinalIgnoreCase) -or -not (Test-Path -LiteralPath $candidate -PathType Leaf)) {
            $failures.Add("AGTF_ENTRY_MISSING:$rel")
            continue
        }
        $act = (Get-FileHash -LiteralPath $candidate -Algorithm SHA256).Hash.ToUpperInvariant()
        if ($act -ne $exp) {
            $failures.Add("AGTF_ENTRY_HASH_MISMATCH:$rel")
            continue
        }
        $manifestCount++
    }
}

# Epistemic rule from AGTF POST: deterministic preflight NEVER emits READY.
# Pass -> DEGRADED (integrity verified; runtime/project authorization still requires task-level confirmation).
# Any mismatch -> BLOCKED.
if ($failures.Count -gt 0) {
    $status = 'BLOCKED'
    $msg = "[Bot-Emperor / AGTF SessionStart Preflight] status=BLOCKED; integrity_failures=$($failures -join ','). Do not rely on modified or missing governance/AGTF files until resolved."
} else {
    $status = 'DEGRADED'
    $msg = "[Bot-Emperor / AGTF SessionStart Preflight] status=DEGRADED (integrity_ok; ready_by_script=false). Active: rules/AGENTS.md ($rulesBytes/24000B), references/GOVERNANCE.md (sha256=687753ad...), agtf-core manifest ($manifestCount files, manifest_sha256=$manifestHashShort...). Capabilities: Recovery=archived, AIS=not_implemented. Confirm task-specific authorization and acceptance before acting."
}

$out = @{
    injectSteps = @(
        @{
            systemMessage = @{
                systemMessage = $msg
            }
        }
    )
}

$out | ConvertTo-Json -Depth 6 -Compress
