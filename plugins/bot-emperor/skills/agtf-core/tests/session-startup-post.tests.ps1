[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
. (Join-Path $root 'tools\session-startup-post.ps1') -InputPath (Join-Path $root 'examples\session-startup-observation.json') -PackageRoot $root

function Assert-Status {
    param([string]$Name, $Observation, [string]$Expected, [string]$ExpectedAction = '')
    $result = Get-SessionStartupPostResult -InputObject $Observation -Root $root
    if ($result.status -ne $Expected) { throw "$Name expected $Expected, got $($result.status): $($result.hard_failures -join ',')" }
    if ($ExpectedAction -and $result.action -ne $ExpectedAction) { throw "$Name expected action $ExpectedAction, got $($result.action)" }
    Write-Output "PASS $Name => $($result.status)"
    return $result
}

$manifestHash = (Get-FileHash -LiteralPath (Join-Path $root 'MANIFEST.sha256') -Algorithm SHA256).Hash
$statePath = 'examples/session-startup-observation.json'
$base = Get-Content -LiteralPath (Join-Path $root $statePath) -Raw | ConvertFrom-Json
$base.project.project_id = 'manual-claim-does-not-prove-project-identity'
$base.project.root = $root
$base.project | Add-Member -NotePropertyName enabled -NotePropertyValue $true -Force
$base.project.evidence_ref = 'README.md'
$base.package.pinned_manifest_sha256 = $manifestHash
$base.role.evidence_ref = 'README.md'
$base.role.assigned = 'manager'
$base.role.observed = 'manager'
$base.role.model_identity = 'claimed-model'
$base.role.model_identity_status = 'OBSERVED'
$base.constitution.path = 'POST-BASELINE.json'
$base.constitution.sha256 = (Get-FileHash -LiteralPath (Join-Path $root 'POST-BASELINE.json') -Algorithm SHA256).Hash
$base.constitution | Add-Member -NotePropertyName read_observed -NotePropertyValue $true -Force
$base.constitution.evidence_ref = 'README.md'
$base.dcf.path = 'domains/code-small-change.md'
$base.dcf.sha256 = (Get-FileHash -LiteralPath (Join-Path $root 'domains\code-small-change.md') -Algorithm SHA256).Hash
$base.dcf.capability_id = 'fixture.code.small-change'
$base.dcf.version = '0.1.0'
$base.dcf | Add-Member -NotePropertyName read_observed -NotePropertyValue $true -Force
$base.dcf.evidence_ref = 'README.md'
$base.delegation.required = $true
$base.delegation.observed = $true
$base.delegation.scope_matches = $true
$base.delegation.evidence_ref = 'README.md'
$base.persistence.state_path = $statePath
$base.persistence.state_sha256 = (Get-FileHash -LiteralPath (Join-Path $root $statePath) -Algorithm SHA256).Hash
$base.persistence | Add-Member -NotePropertyName readback_observed -NotePropertyValue $true -Force
$base.persistence.evidence_ref = 'README.md'
$base.capabilities.recovery.required_for_task = $false
$base.capabilities.recovery.behavior_test = 'NOT_TESTED'
$base.capabilities.ais.required_for_task = $false
$base.capabilities.ais.behavior_test = 'NOT_TESTED'

$result = Get-SessionStartupPostResult -InputObject $base -Root $root
if ($result.status -ne 'DEGRADED' -or $result.action -notlike 'CONTINUE_ONLY_IF_PROJECT_AND_TASK_AUTHORIZATION*') { throw 'False evidence case did not remain DEGRADED.' }
Write-Output 'PASS fake booleans and arbitrary existing evidence cannot produce READY => DEGRADED'
if ($result.ready_by_script -ne $false) { throw 'The classifier must never issue READY.' }
if ($result.unknowns -notcontains 'PROJECT_ID_AND_ACTIVATION_REQUIRE_NATIVE_SOURCE_REVIEW') { throw 'Missing project identity unknown marker.' }
if ($result.unknowns -notcontains 'FIRST_REAL_DISPATCH_PENDING_OR_REQUIRES_RUNTIME_SOURCE_REVIEW') { throw 'Missing first dispatch pending marker.' }
'PASS no READY from claimed fields or file existence'

$copy = $base | ConvertTo-Json -Depth 10 | ConvertFrom-Json
$copy.capabilities.recovery.required_for_task = $true
$copy.capabilities.recovery.behavior_test = 'PASS'
$result = Get-SessionStartupPostResult -InputObject $copy -Root $root
if ($result.status -ne 'DEGRADED' -or $result.action -ne 'STOP_CAPABILITY_DEPENDENT_WORK; CONTINUE_ONLY_INDEPENDENT_AUTHORIZED_WORK' -or $result.dependent_work_blockers -notcontains 'RECOVERY') { throw 'Claimed Recovery PASS must not release Recovery-dependent work.' }
'PASS claimed Recovery PASS still blocks dependent work'

$copy = $base | ConvertTo-Json -Depth 10 | ConvertFrom-Json
$copy.capabilities.ais.required_for_task = $true
$copy.capabilities.ais.behavior_test = 'PASS'
$result = Get-SessionStartupPostResult -InputObject $copy -Root $root
if ($result.status -ne 'DEGRADED' -or $result.action -ne 'STOP_CAPABILITY_DEPENDENT_WORK; CONTINUE_ONLY_INDEPENDENT_AUTHORIZED_WORK' -or $result.dependent_work_blockers -notcontains 'AIS') { throw 'Claimed AIS PASS must not release AIS-dependent work.' }
'PASS claimed AIS PASS still blocks dependent work'

$copy = $base | ConvertTo-Json -Depth 10 | ConvertFrom-Json
$copy.project.root = Join-Path $root 'does-not-exist'
Assert-Status 'nonexistent claimed project root' $copy 'BLOCKED' | Out-Null

$copy = $base | ConvertTo-Json -Depth 10 | ConvertFrom-Json
$copy.constitution.sha256 = '0000000000000000000000000000000000000000000000000000000000000000'
Assert-Status 'zero or forged constitution hash' $copy 'BLOCKED' | Out-Null

$copy = $base | ConvertTo-Json -Depth 10 | ConvertFrom-Json
$copy.dcf.sha256 = '0000000000000000000000000000000000000000000000000000000000000000'
Assert-Status 'zero or forged DCF hash' $copy 'BLOCKED' | Out-Null

$copy = $base | ConvertTo-Json -Depth 10 | ConvertFrom-Json
$copy.dcf.path = '../../README.md'
# Hash a real repository-root file outside the package so the path-root guard is the decisive check.
$copy.dcf.sha256 = (Get-FileHash -LiteralPath (Join-Path $root '..\..\README.md') -Algorithm SHA256).Hash
Assert-Status 'DCF path traversal outside package root' $copy 'BLOCKED' | Out-Null

$copy = $base | ConvertTo-Json -Depth 10 | ConvertFrom-Json
$copy.persistence.state_sha256 = '0000000000000000000000000000000000000000000000000000000000000000'
Assert-Status 'zero or forged state hash' $copy 'BLOCKED' | Out-Null

$copy = $base | ConvertTo-Json -Depth 10 | ConvertFrom-Json
$copy.package.pinned_manifest_sha256 = '0000000000000000000000000000000000000000000000000000000000000000'
Assert-Status 'forged manifest pin' $copy 'BLOCKED' | Out-Null

$copy = $base | ConvertTo-Json -Depth 10 | ConvertFrom-Json
$copy.package.source_commit = 'branch-name-is-not-a-pin'
Assert-Status 'branch label instead of pinned source commit' $copy 'BLOCKED' | Out-Null

$copy = $base | ConvertTo-Json -Depth 10 | ConvertFrom-Json
$copy.delegation.observed = $false
Assert-Status 'first dispatch remains pending without blocking pre-dispatch work' $copy 'DEGRADED' | Out-Null

$copy = $base | ConvertTo-Json -Depth 10 | ConvertFrom-Json
$copy.invocation.is_compaction_continuation = $true
Assert-Status 'compaction skips retest and handoff' $copy 'DEGRADED' 'SKIP_NO_RETRIGGER_NO_HANDOFF' | Out-Null

$copy = $base | ConvertTo-Json -Depth 10 | ConvertFrom-Json
$copy.invocation.post_previously_run = $true
Assert-Status 'repeat invocation reuses prior result' $copy 'DEGRADED' 'REUSE_PRIOR_RESULT_NO_RETRIGGER_NO_HANDOFF' | Out-Null

'All 13 POST regression and negative-control cases passed.'
