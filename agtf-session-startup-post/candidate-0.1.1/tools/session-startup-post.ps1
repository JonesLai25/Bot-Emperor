[CmdletBinding()]
param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string] $InputPath,
    [string] $PackageRoot = (Split-Path -Parent $PSScriptRoot)
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$script:ExpectedSourceCommit = '392a25b0691c69f3a954360ec0d8c524856d9012'

function Resolve-PostFile {
    param([string]$Path, [string]$Root, [switch]$AllowAbsolute)
    if ([string]::IsNullOrWhiteSpace($Path)) { return $null }
    if ([System.IO.Path]::IsPathRooted($Path)) {
        if (-not $AllowAbsolute) { return $null }
        return [System.IO.Path]::GetFullPath($Path)
    }
    $rootFull = [System.IO.Path]::GetFullPath((Resolve-Path -LiteralPath $Root).Path).TrimEnd([System.IO.Path]::DirectorySeparatorChar) + [System.IO.Path]::DirectorySeparatorChar
    $candidate = [System.IO.Path]::GetFullPath((Join-Path $Root $Path.Replace('/', [System.IO.Path]::DirectorySeparatorChar)))
    if (-not $candidate.StartsWith($rootFull, [System.StringComparison]::OrdinalIgnoreCase)) { return $null }
    return $candidate
}

function Test-PostFileHash {
    param([string]$Path, [string]$ExpectedHash, [string]$Root, [switch]$AllowAbsolute)
    if ($ExpectedHash -notmatch '^[0-9a-fA-F]{64}$') { return $false }
    $resolved = Resolve-PostFile -Path $Path -Root $Root -AllowAbsolute:$AllowAbsolute
    if (-not $resolved -or -not (Test-Path -LiteralPath $resolved -PathType Leaf)) { return $false }
    return (Get-FileHash -LiteralPath $resolved -Algorithm SHA256).Hash -eq $ExpectedHash
}

function Test-PostPackage {
    param($InputObject, [string]$Root)
    $errors = [System.Collections.Generic.List[string]]::new()
    if ($InputObject.package.source_commit -ne $script:ExpectedSourceCommit) { $errors.Add('PACKAGE_SOURCE_COMMIT_MISMATCH') }
    $manifest = Resolve-PostFile -Path ([string]$InputObject.package.manifest_path) -Root $Root
    if (-not $manifest -or -not (Test-Path -LiteralPath $manifest -PathType Leaf)) {
        $errors.Add('PACKAGE_MANIFEST_MISSING_OR_OUTSIDE_ROOT')
        return ,$errors.ToArray()
    }
    if (-not (Test-PostFileHash -Path ([string]$InputObject.package.manifest_path) -ExpectedHash ([string]$InputObject.package.pinned_manifest_sha256) -Root $Root)) {
        $errors.Add('PACKAGE_MANIFEST_PIN_MISMATCH')
    }
    foreach ($line in Get-Content -LiteralPath $manifest) {
        if ([string]::IsNullOrWhiteSpace($line)) { continue }
        if ($line -notmatch '^([0-9a-fA-F]{64})\s+(.+)$') { $errors.Add('PACKAGE_MANIFEST_MALFORMED'); continue }
        $expected = $Matches[1]
        $relative = $Matches[2].Trim()
        if (-not (Test-PostFileHash -Path $relative -ExpectedHash $expected -Root $Root)) {
            $errors.Add("PACKAGE_ENTRY_MISSING_OUTSIDE_ROOT_OR_HASH_MISMATCH:$relative")
        }
    }
    return ,$errors.ToArray()
}

function Get-SessionStartupPostResult {
    [CmdletBinding()]
    param($InputObject, [string]$Root)

    $hardFailures = [System.Collections.Generic.List[string]]::new()
    $unknowns = [System.Collections.Generic.List[string]]::new()
    $dependentWorkBlockers = [System.Collections.Generic.List[string]]::new()
    if ($InputObject.invocation.is_compaction_continuation -eq $true) {
        return [pscustomobject]@{ status='DEGRADED'; action='SKIP_NO_RETRIGGER_NO_HANDOFF'; hard_failures=@(); unknowns=@('POST_NOT_RUN_ON_COMPACTION_CONTINUATION'); ready_by_script=$false }
    }
    if ($InputObject.invocation.post_previously_run -eq $true) {
        return [pscustomobject]@{ status='DEGRADED'; action='REUSE_PRIOR_RESULT_NO_RETRIGGER_NO_HANDOFF'; hard_failures=@(); unknowns=@('POST_ALREADY_RECORDED'); ready_by_script=$false }
    }
    if ($InputObject.invocation.kind -ne 'new_managed_session') { $hardFailures.Add('INVOCATION_NOT_NEW_MANAGED_SESSION') }
    if (-not (Test-Path -LiteralPath $Root -PathType Container)) { $hardFailures.Add('PACKAGE_ROOT_NOT_A_REAL_DIRECTORY') }
    if (-not (Test-Path -LiteralPath ([string]$InputObject.project.root) -PathType Container)) { $hardFailures.Add('PROJECT_ROOT_NOT_A_REAL_DIRECTORY') }

    $hardFailures.AddRange([string[]](Test-PostPackage -InputObject $InputObject -Root $Root))
    foreach ($entryName in @('constitution','dcf')) {
        $entry = $InputObject.$entryName
        if (-not (Test-PostFileHash -Path ([string]$entry.path) -ExpectedHash ([string]$entry.sha256) -Root $Root -AllowAbsolute)) {
            $hardFailures.Add("${entryName}_PATH_OR_HASH_MISMATCH")
        }
    }
    if ([string]::IsNullOrWhiteSpace([string]$InputObject.dcf.capability_id) -or [string]::IsNullOrWhiteSpace([string]$InputObject.dcf.version)) {
        $hardFailures.Add('DCF_CAPABILITY_VERSION_MISSING')
    }
    if (-not (Test-PostFileHash -Path ([string]$InputObject.persistence.state_path) -ExpectedHash ([string]$InputObject.persistence.state_sha256) -Root $Root -AllowAbsolute)) {
        $hardFailures.Add('CASE_STATE_PATH_OR_HASH_MISMATCH')
    }

    # These are behavior claims, not deterministic file properties. Ignore booleans and arbitrary evidence_ref paths.
    $unknowns.Add('PROJECT_ID_AND_ACTIVATION_REQUIRE_NATIVE_SOURCE_REVIEW')
    $unknowns.Add('SESSION_ROLE_AND_MODEL_IDENTITY_REQUIRE_RUNTIME_SOURCE_REVIEW')
    if ($InputObject.delegation.required -eq $true) {
        $unknowns.Add('FIRST_REAL_DISPATCH_PENDING_OR_REQUIRES_RUNTIME_SOURCE_REVIEW')
    } else {
        $unknowns.Add('NO_DISPATCH_REQUIRED_REQUIRES_TASK_CONTRACT_REVIEW')
    }
    $unknowns.Add('STATE_READBACK_AND_CROSS_SESSION_PERSISTENCE_REQUIRE_RUNTIME_REVIEW')
    foreach ($capabilityName in @('recovery','ais')) {
        $capability = $InputObject.capabilities.$capabilityName
        if ($capability.required_for_task -eq $true) {
            $unknowns.Add("$($capabilityName.ToUpperInvariant())_REQUIRED_AWAITING_AUTHORITATIVE_REVIEW")
            $dependentWorkBlockers.Add($capabilityName.ToUpperInvariant())
        } else {
            $unknowns.Add("$($capabilityName.ToUpperInvariant())_BEHAVIOR_NOT_VERIFIED_BY_CHECKER")
        }
    }
    foreach ($name in @('history_inheritance','permissions','nested_dispatch','post_compaction_persistence')) {
        $unknowns.Add("$($name.ToUpperInvariant())_NOT_VERIFIED_BY_THIS_CHECKER")
    }

    $status = if ($hardFailures.Count -gt 0) { 'BLOCKED' } else { 'DEGRADED' }
    return [pscustomobject]@{
        status = $status
        action = if ($status -eq 'BLOCKED') { 'STOP_ON_INTEGRITY_FAILURE' } elseif ($dependentWorkBlockers.Count -gt 0) { 'STOP_CAPABILITY_DEPENDENT_WORK; CONTINUE_ONLY_INDEPENDENT_AUTHORIZED_WORK' } else { 'CONTINUE_ONLY_IF_PROJECT_AND_TASK_AUTHORIZATION_ARE_ALREADY_CONFIRMED; RECORD_FIRST_REAL_DISPATCH' }
        hard_failures = $hardFailures.ToArray()
        unknowns = $unknowns.ToArray()
        dependent_work_blockers = $dependentWorkBlockers.ToArray()
        ready_by_script = $false
    }
}

if ($MyInvocation.InvocationName -ne '.') {
    $resolvedInput = (Resolve-Path -LiteralPath $InputPath).Path
    $inputObject = Get-Content -LiteralPath $resolvedInput -Raw | ConvertFrom-Json
    $result = Get-SessionStartupPostResult -InputObject $inputObject -Root $PackageRoot
    $result | ConvertTo-Json -Depth 8
    if ($result.status -eq 'BLOCKED') { exit 2 }
}
