[CmdletBinding()]
param(
    [string] $RepoRoot = (Split-Path -Parent $PSScriptRoot)
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$failures = [System.Collections.Generic.List[string]]::new()
function Fail([string]$Message) { $failures.Add($Message); Write-Output "FAIL: $Message" }
function Pass([string]$Message) { Write-Output "PASS: $Message" }

$pluginRoot = Join-Path $RepoRoot 'plugins\bot-emperor'
$expectedGovHash = '687753ADA7C4045EEAD2D2E41B6A31F88796973604F5F78DC0279B0997EBF77D'

# 1. Verify .agents/plugins.json
$pluginsJsonPath = Join-Path $RepoRoot '.agents\plugins.json'
if (-not (Test-Path -LiteralPath $pluginsJsonPath -PathType Leaf)) {
    Fail 'Missing .agents/plugins.json'
} else {
    try {
        $pj = Get-Content -LiteralPath $pluginsJsonPath -Raw -Encoding UTF8 | ConvertFrom-Json
        if (-not $pj.entries -or $pj.entries[0].path -ne 'plugins') {
            Fail '.agents/plugins.json does not register entries[0].path = "plugins"'
        } else {
            Pass '.agents/plugins.json valid'
        }
    } catch { Fail "Invalid JSON in .agents/plugins.json: $_" }
}

# 2. Verify plugin.json schema (allowed top-level fields only)
$manifestPath = Join-Path $pluginRoot 'plugin.json'
$allowedPluginKeys = @('name','displayName','version','description','logo','suggestedPrompts','author','homepage','repository','disabled')
if (-not (Test-Path -LiteralPath $manifestPath -PathType Leaf)) {
    Fail 'Missing plugins/bot-emperor/plugin.json'
} else {
    try {
        $manifest = Get-Content -LiteralPath $manifestPath -Raw -Encoding UTF8 | ConvertFrom-Json
        $keys = @($manifest.PSObject.Properties.Name)
        $unknown = @($keys | Where-Object { $allowedPluginKeys -notcontains $_ })
        if ($unknown.Count -gt 0) {
            Fail "plugin.json has unsupported top-level fields: $($unknown -join ', ')"
        } elseif ($manifest.name -ne 'bot-emperor' -or [string]::IsNullOrWhiteSpace($manifest.description)) {
            Fail 'plugin.json must declare name="bot-emperor" and non-empty description'
        } else {
            Pass 'plugin.json valid with supported fields only'
        }
    } catch { Fail "Invalid JSON in plugin.json: $_" }
}

# 3. Verify rules/AGENTS.md (< 24,000 bytes, no YAML frontmatter)
$agentsPath = Join-Path $pluginRoot 'rules\AGENTS.md'
if (-not (Test-Path -LiteralPath $agentsPath -PathType Leaf)) {
    Fail 'Missing plugins/bot-emperor/rules/AGENTS.md'
} else {
    $bytes = (Get-Item -LiteralPath $agentsPath).Length
    $firstLine = (Get-Content -LiteralPath $agentsPath -TotalCount 1 -Encoding UTF8)
    if ($bytes -gt 24000) {
        Fail "rules/AGENTS.md exceeds 24,000-byte cap: $bytes bytes"
    } elseif ($firstLine.Trim() -eq '---') {
        Fail 'rules/AGENTS.md must be plain markdown without YAML frontmatter'
    } else {
        Pass "rules/AGENTS.md size OK ($bytes / 24,000 bytes) and plain markdown"
    }
}

# 4. Verify GOVERNANCE.md SHA-256 matches formal baseline
$govPath = Join-Path $pluginRoot 'references\GOVERNANCE.md'
if (-not (Test-Path -LiteralPath $govPath -PathType Leaf)) {
    Fail 'Missing plugins/bot-emperor/references/GOVERNANCE.md'
} else {
    $actualHash = (Get-FileHash -LiteralPath $govPath -Algorithm SHA256).Hash
    if ($actualHash -ne $expectedGovHash) {
        Fail "GOVERNANCE.md hash mismatch: got $actualHash, expected $expectedGovHash"
    } else {
        Pass "GOVERNANCE.md matches formal baseline SHA-256 ($expectedGovHash)"
    }
}

# 5. Verify all 1-level skills have valid YAML frontmatter matching folder name
$skillsDir = Join-Path $pluginRoot 'skills'
$skillFolders = Get-ChildItem -LiteralPath $skillsDir -Directory | Sort-Object Name
if ($skillFolders.Count -ne 11) {
    Fail "Expected 11 skills in plugins/bot-emperor/skills, found $($skillFolders.Count)"
}
foreach ($folder in $skillFolders) {
    $skillFile = Join-Path $folder.FullName 'SKILL.md'
    if (-not (Test-Path -LiteralPath $skillFile -PathType Leaf)) {
        Fail "Missing SKILL.md in $($folder.Name)"
        continue
    }
    $raw = Get-Content -LiteralPath $skillFile -Raw -Encoding UTF8
    if ($raw -notmatch '(?s)^---\r?\n(.*?)\r?\n---') {
        Fail "Missing YAML frontmatter in skills/$($folder.Name)/SKILL.md"
        continue
    }
    $fm = $Matches[1]
    if ($fm -notmatch '(?m)^name:\s*(\S+)\s*$') {
        Fail "Missing frontmatter name in skills/$($folder.Name)/SKILL.md"
        continue
    }
    $fmName = $Matches[1].Trim()
    if ($fmName -ne $folder.Name) {
        Fail "Frontmatter name '$fmName' does not match folder '$($folder.Name)'"
        continue
    }
    if ($fm -notmatch '(?m)^description:\s*(.+)$') {
        Fail "Missing frontmatter description in skills/$($folder.Name)/SKILL.md"
        continue
    }
    Pass "Skill '$($folder.Name)' valid"
}

# 6. Verify relative markdown links inside plugins/bot-emperor
$mdFiles = Get-ChildItem -LiteralPath $pluginRoot -Recurse -Filter '*.md' -File
$linkRegex = [regex]'\[[^\]]+\]\(([^)#]+)(?:#[^)]*)?\)'
$checkedLinks = 0
foreach ($md in $mdFiles) {
    $text = Get-Content -LiteralPath $md.FullName -Raw -Encoding UTF8
    foreach ($m in $linkRegex.Matches($text)) {
        $target = $m.Groups[1].Value.Trim()
        if ([string]::IsNullOrWhiteSpace($target) -or $target -match '^(https?://|mailto:|customization://)') { continue }
        $resolved = [System.IO.Path]::GetFullPath((Join-Path $md.DirectoryName $target.Replace('/', [System.IO.Path]::DirectorySeparatorChar)))
        $checkedLinks++
        if (-not (Test-Path -LiteralPath $resolved)) {
            Fail "Broken relative link '$target' in $($md.FullName.Substring($RepoRoot.Length + 1))"
        }
    }
}
Pass "Checked $checkedLinks relative markdown links inside plugins/bot-emperor"

# 7. Verify agtf-core MANIFEST.sha256 & run POST regression suite
$agtfRoot = Join-Path $skillsDir 'agtf-core'
$agtfManifest = Join-Path $agtfRoot 'MANIFEST.sha256'
foreach ($line in Get-Content -LiteralPath $agtfManifest -Encoding UTF8) {
    if ([string]::IsNullOrWhiteSpace($line)) { continue }
    if ($line -notmatch '^([0-9a-fA-F]{64})\s+(.+)$') {
        Fail "Malformed MANIFEST.sha256 line: $line"
        continue
    }
    $exp = $Matches[1].ToUpperInvariant()
    $rel = $Matches[2].Trim()
    $fp = Join-Path $agtfRoot $rel.Replace('/', [System.IO.Path]::DirectorySeparatorChar)
    if (-not (Test-Path -LiteralPath $fp -PathType Leaf)) {
        Fail "MANIFEST.sha256 missing file: $rel"
        continue
    }
    $act = (Get-FileHash -LiteralPath $fp -Algorithm SHA256).Hash.ToUpperInvariant()
    if ($act -ne $exp) {
        Fail "MANIFEST.sha256 hash mismatch for $rel"
    }
}
Pass 'agtf-core MANIFEST.sha256 entries verified'

try {
    $postOutput = & (Join-Path $agtfRoot 'tests\session-startup-post.tests.ps1')
    $postOutput | ForEach-Object { Write-Output "  [POST] $_" }
    Pass 'agtf-core POST regression & negative-control suite passed'
} catch {
    Fail "agtf-core POST test suite failed: $_"
}

# 8. Verify hooks.json and execute SessionStart preflight hook (positive + negative)
$hooksJsonPath = Join-Path $pluginRoot 'hooks.json'
$hookScriptPath = Join-Path $pluginRoot 'hooks\session-start-preflight.ps1'
if (-not (Test-Path -LiteralPath $hooksJsonPath -PathType Leaf) -or -not (Test-Path -LiteralPath $hookScriptPath -PathType Leaf)) {
    Fail 'Missing plugins/bot-emperor/hooks.json or hooks/session-start-preflight.ps1'
} else {
    try {
        $hooksCfg = Get-Content -LiteralPath $hooksJsonPath -Raw -Encoding UTF8 | ConvertFrom-Json
        $hookEntry = $hooksCfg.'bot-emperor-session-preflight'
        if (-not $hookEntry -or -not $hookEntry.SessionStart -or $hookEntry.SessionStart.Count -lt 1) {
            Fail 'hooks.json missing bot-emperor-session-preflight.SessionStart handler'
        } else {
            Pass 'hooks.json valid with SessionStart handler'
        }

        # Positive test: valid plugin root must emit strict protojson with status=DEGRADED (never READY)
        $hookOut = (& $hookScriptPath -PluginRootOverride $pluginRoot) -join "`n"
        $parsed = $hookOut | ConvertFrom-Json
        $topKeys = @($parsed.PSObject.Properties.Name)
        if ($topKeys.Count -ne 1 -or $topKeys[0] -ne 'injectSteps') {
            Fail "SessionStart hook emitted unexpected top-level keys: $($topKeys -join ', ')"
        } elseif ($parsed.injectSteps.Count -ne 1 -or -not $parsed.injectSteps[0].systemMessage.systemMessage) {
            Fail 'SessionStart hook output missing injectSteps[0].systemMessage.systemMessage'
        } else {
            $sysMsg = [string]$parsed.injectSteps[0].systemMessage.systemMessage
            if ($sysMsg -notlike '*status=DEGRADED*' -or $sysMsg -notlike '*ready_by_script=false*' -or $sysMsg -like '*status=READY*') {
                Fail "SessionStart hook unexpected status text: $sysMsg"
            } else {
                Pass 'SessionStart hook positive test passed (strict protojson, DEGRADED, never READY)'
            }
        }

        # Negative test: nonexistent plugin root must emit status=BLOCKED
        $negOut = (& $hookScriptPath -PluginRootOverride (Join-Path $pluginRoot 'does-not-exist')) -join "`n"
        $negParsed = $negOut | ConvertFrom-Json
        $negMsg = [string]$negParsed.injectSteps[0].systemMessage.systemMessage
        if ($negMsg -notlike '*status=BLOCKED*') {
            Fail "SessionStart hook negative test did not emit BLOCKED: $negMsg"
        } else {
            Pass 'SessionStart hook negative test passed (tampered/missing root => BLOCKED)'
        }
    } catch {
        Fail "hooks.json / SessionStart verification failed: $_"
    }
}

# 9. Verify native plugin subagents under plugins/bot-emperor/agents/*.md
$agentsDir = Join-Path $pluginRoot 'agents'
$expectedAgents = @('agtf-advisor', 'agtf-executor', 'agtf-reviewer')
if (-not (Test-Path -LiteralPath $agentsDir -PathType Container)) {
    Fail 'Missing plugins/bot-emperor/agents directory'
} else {
    foreach ($ag in $expectedAgents) {
        $agFile = Join-Path $agentsDir "$ag.md"
        if (-not (Test-Path -LiteralPath $agFile -PathType Leaf)) {
            Fail "Missing native subagent definition: agents/$ag.md"
            continue
        }
        $raw = Get-Content -LiteralPath $agFile -Raw -Encoding UTF8
        if ($raw -notmatch '(?s)^---\r?\n(.*?)\r?\n---') {
            Fail "Missing YAML frontmatter in agents/$ag.md"
            continue
        }
        $fm = $Matches[1]
        if ($fm -notmatch "(?m)^name:\s*$ag\s*$") { Fail "agents/$ag.md name mismatch" }
        elseif ($fm -notmatch '(?m)^description:\s*\S+') { Fail "agents/$ag.md missing description" }
        elseif ($fm -notmatch '(?m)^subagent:\s*true\s*$') { Fail "agents/$ag.md must set subagent: true" }
        elseif ($fm -notmatch '(?m)^mainAgent:\s*false\s*$') { Fail "agents/$ag.md must set mainAgent: false" }
        elseif ($fm -notmatch '(?m)^tools:\s*\[(.+)\]\s*$') { Fail "agents/$ag.md must declare explicit tools list" }
        elseif ($fm -match '(?m)^(model|color):') { Fail "agents/$ag.md must not declare unsupported model/color fields" }
        else {
            $toolsStr = $Matches[1]
            if (($ag -eq 'agtf-advisor' -or $ag -eq 'agtf-reviewer') -and ($toolsStr -match '\b(write_file|edit_file)\b')) {
                Fail "agents/$ag.md must not grant write_file/edit_file"
            } elseif ($ag -eq 'agtf-advisor' -and ($toolsStr -match '\brun_command\b')) {
                Fail 'agents/agtf-advisor.md must be strictly read-only (no run_command)'
            } else {
                Pass "Native subagent '$ag' valid (tools: [$toolsStr])"
            }
        }
    }
}

# 10. Verify optional companion plugin plugins/codex-bridge (portable, zero hardcoded user paths)
$cbRoot = Join-Path $RepoRoot 'plugins\codex-bridge'
if (Test-Path -LiteralPath $cbRoot -PathType Container) {
    try {
        $cbManifest = Get-Content -LiteralPath (Join-Path $cbRoot 'plugin.json') -Raw -Encoding UTF8 | ConvertFrom-Json
        $cbMcpRaw = Get-Content -LiteralPath (Join-Path $cbRoot 'mcp_config.json') -Raw -Encoding UTF8
        $cbMcp = $cbMcpRaw | ConvertFrom-Json
        if ($cbManifest.name -ne 'codex-bridge') { Fail 'plugins/codex-bridge/plugin.json name mismatch' }
        elseif (-not $cbMcp.mcpServers.'codex-bridge') { Fail 'plugins/codex-bridge/mcp_config.json missing codex-bridge server' }
        elseif ($cbMcpRaw -match 'C:\\\\Users\\\\') { Fail 'plugins/codex-bridge/mcp_config.json must not hardcode a personal user path' }
        elseif (-not (Test-Path -LiteralPath (Join-Path $cbRoot 'scripts\codex-mcp-server.ps1') -PathType Leaf)) { Fail 'Missing plugins/codex-bridge/scripts/codex-mcp-server.ps1' }
        else { Pass 'Optional companion plugin codex-bridge valid and portable' }
    } catch {
        Fail "codex-bridge validation failed: $_"
    }
}

if ($failures.Count -gt 0) {
    Write-Output "`nVerification FAILED with $($failures.Count) issue(s)."
    exit 1
}
Write-Output "`nAll Antigravity specification checks PASSED."
