# Local Stdio MCP Server bridging Antigravity to locally installed OpenAI Codex CLI
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
[Console]::InputEncoding = $utf8NoBom
[Console]::OutputEncoding = $utf8NoBom

function Resolve-CodexBinary {
    $binRoot = Join-Path $env:LOCALAPPDATA 'OpenAI\Codex\bin'
    if (Test-Path -LiteralPath $binRoot -PathType Container) {
        $latest = Get-ChildItem -LiteralPath $binRoot -Directory -ErrorAction SilentlyContinue |
            ForEach-Object { Join-Path $_.FullName 'codex.exe' } |
            Where-Object { Test-Path -LiteralPath $_ -PathType Leaf } |
            ForEach-Object { Get-Item -LiteralPath $_ } |
            Sort-Object LastWriteTime -Descending |
            Select-Object -First 1
        if ($latest) { return $latest.FullName }
    }
    $cmd = Get-Command codex -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($cmd) { return $cmd.Source }
    throw "Could not locate codex.exe under $binRoot or PATH."
}

function Write-JsonRpc([hashtable]$Obj) {
    $json = $Obj | ConvertTo-Json -Depth 12 -Compress
    [Console]::Out.WriteLine($json)
    [Console]::Out.Flush()
}

function Write-ToolResult($Id, [string]$Text, [bool]$IsError = $false) {
    Write-JsonRpc @{
        jsonrpc = '2.0'
        id      = $Id
        result  = @{
            content = @(
                @{
                    type = 'text'
                    text = $Text
                }
            )
            isError = $IsError
        }
    }
}

function Invoke-CodexProcess {
    param(
        [string] $ExePath,
        [string[]] $ArgList,
        [string] $WorkingDir,
        [string] $StdinText,
        [int] $TimeoutSec = 300
    )
    $psi = [System.Diagnostics.ProcessStartInfo]::new()
    $psi.FileName = $ExePath
    $escapedArgs = foreach ($a in $ArgList) {
        if ($a -match '[\s"]') { '"' + ($a -replace '(\\*)"', '$1$1\"') + '"' } else { $a }
    }
    $psi.Arguments = ($escapedArgs -join ' ')
    if (-not [string]::IsNullOrWhiteSpace($WorkingDir) -and (Test-Path -LiteralPath $WorkingDir -PathType Container)) {
        $psi.WorkingDirectory = $WorkingDir
    }
    $psi.RedirectStandardInput = $true
    $psi.RedirectStandardOutput = $true
    $psi.RedirectStandardError = $true
    $psi.StandardOutputEncoding = $utf8NoBom
    $psi.StandardErrorEncoding = $utf8NoBom
    $psi.UseShellExecute = $false
    $psi.CreateNoWindow = $true

    $proc = [System.Diagnostics.Process]::Start($psi)
    try {
        if ($null -ne $StdinText) {
            $writer = [System.IO.StreamWriter]::new($proc.StandardInput.BaseStream, $utf8NoBom)
            $writer.Write($StdinText)
            $writer.Flush()
            $writer.Close()
        } else {
            $proc.StandardInput.Close()
        }
        $stdoutTask = $proc.StandardOutput.ReadToEndAsync()
        $stderrTask = $proc.StandardError.ReadToEndAsync()
        if (-not $proc.WaitForExit($TimeoutSec * 1000)) {
            try { $proc.Kill() } catch {}
            return [pscustomobject]@{ ExitCode = -1; Stdout = ''; Stderr = "Timed out after ${TimeoutSec}s." }
        }
        $proc.WaitForExit()
        return [pscustomobject]@{
            ExitCode = $proc.ExitCode
            Stdout   = $stdoutTask.Result
            Stderr   = $stderrTask.Result
        }
    } finally {
        $proc.Dispose()
    }
}

$toolsList = @(
    @{
        name        = 'codex_exec'
        description = 'Run OpenAI Codex CLI non-interactively using your local ChatGPT/Codex login and return its final response. Defaults to read-only sandbox.'
        inputSchema = @{
            type       = 'object'
            properties = @{
                prompt           = @{ type = 'string'; description = 'Instructions or question for Codex.' }
                cwd              = @{ type = 'string'; description = 'Optional working directory path.' }
                sandbox          = @{ type = 'string'; enum = @('read-only', 'workspace-write'); description = 'Sandbox mode (default: read-only).' }
                model            = @{ type = 'string'; description = 'Optional Codex model slug (e.g., gpt-6-luna, gpt-6.3-astra; omit for Codex default).' }
                reasoning_effort = @{ type = 'string'; enum = @('low', 'medium', 'high', 'xhigh'); description = 'Optional model reasoning effort override.' }
                ephemeral        = @{ type = 'boolean'; description = 'Run without saving a persistent Codex session (default: true).' }
                ignore_rules     = @{ type = 'boolean'; description = 'Skip loading Codex execpolicy .rules files to reduce startup overhead (default: false).' }
                search           = @{ type = 'boolean'; description = 'Enable Codex live web search (--search) so web lookup runs on Codex quota (default: false).' }
            }
            required   = @('prompt')
        }
    },
    @{
        name        = 'codex_review'
        description = 'Run OpenAI Codex CLI non-interactive code review against a Git repository using your local Codex login.'
        inputSchema = @{
            type       = 'object'
            properties = @{
                cwd         = @{ type = 'string'; description = 'Absolute path to the Git repository to review.' }
                uncommitted = @{ type = 'boolean'; description = 'Review uncommitted changes (default: true when base and commit are omitted).' }
                base        = @{ type = 'string'; description = 'Optional base branch to diff against (e.g. main).' }
                commit      = @{ type = 'string'; description = 'Optional commit SHA to review.' }
                prompt      = @{ type = 'string'; description = 'Optional custom review focus instructions.' }
            }
            required   = @('cwd')
        }
    }
)

while ($true) {
    $line = [Console]::In.ReadLine()
    if ($null -eq $line) { break }
    if ([string]::IsNullOrWhiteSpace($line)) { continue }

    $req = $null
    try {
        $req = $line | ConvertFrom-Json
    } catch {
        continue
    }

    $method = if ($req.PSObject.Properties['method']) { [string]$req.method } else { '' }
    $hasId = [bool]$req.PSObject.Properties['id']
    $id = if ($hasId) { $req.id } else { $null }

    if ($method -eq 'initialize') {
        $proto = '2024-11-05'
        if ($req.PSObject.Properties['params'] -and $req.params -and $req.params.PSObject.Properties['protocolVersion']) {
            $proto = [string]$req.params.protocolVersion
        }
        Write-JsonRpc @{
            jsonrpc = '2.0'
            id      = $id
            result  = @{
                protocolVersion = $proto
                capabilities    = @{ tools = @{} }
                serverInfo      = @{ name = 'codex-bridge'; version = '1.2.0' }
            }
        }
        continue
    }

    if ($method -eq 'notifications/initialized' -or -not $hasId) {
        continue
    }

    if ($method -eq 'ping') {
        Write-JsonRpc @{ jsonrpc = '2.0'; id = $id; result = @{} }
        continue
    }

    if ($method -eq 'tools/list') {
        Write-JsonRpc @{
            jsonrpc = '2.0'
            id      = $id
            result  = @{ tools = $toolsList }
        }
        continue
    }

    if ($method -eq 'tools/call') {
        try {
            $toolName = [string]$req.params.name
            $argsObj = if ($req.params.PSObject.Properties['arguments'] -and $req.params.arguments) { $req.params.arguments } else { [pscustomobject]@{} }
            $codexExe = Resolve-CodexBinary

            if ($toolName -eq 'codex_exec') {
                $prompt = [string]$argsObj.prompt
                if ([string]::IsNullOrWhiteSpace($prompt)) { throw 'prompt is required' }
                $cwd = if ($argsObj.PSObject.Properties['cwd'] -and $argsObj.cwd) { [string]$argsObj.cwd } else { (Get-Location).Path }
                $sandbox = if ($argsObj.PSObject.Properties['sandbox'] -and $argsObj.sandbox) { [string]$argsObj.sandbox } else { 'read-only' }
                if ($sandbox -ne 'read-only' -and $sandbox -ne 'workspace-write') { throw "Unsupported sandbox mode: $sandbox" }
                $ephemeral = if ($argsObj.PSObject.Properties['ephemeral'] -and $null -ne $argsObj.ephemeral) { [bool]$argsObj.ephemeral } else { $true }
                $ignoreRules = if ($argsObj.PSObject.Properties['ignore_rules'] -and $null -ne $argsObj.ignore_rules) { [bool]$argsObj.ignore_rules } else { $false }
                $enableSearch = if ($argsObj.PSObject.Properties['search'] -and $null -ne $argsObj.search) { [bool]$argsObj.search } else { $false }

                $tmpOut = Join-Path $env:TEMP ("codex-mcp-" + [guid]::NewGuid().ToString('N') + '.txt')
                $cliArgs = [System.Collections.Generic.List[string]]::new()
                if ($enableSearch) { $cliArgs.Add('--search') }
                $cliArgs.Add('exec')
                $cliArgs.Add('-s'); $cliArgs.Add($sandbox)
                $cliArgs.Add('--skip-git-repo-check')
                $cliArgs.Add('--color'); $cliArgs.Add('never')
                if ($ephemeral) { $cliArgs.Add('--ephemeral') }
                if ($ignoreRules) { $cliArgs.Add('--ignore-rules') }
                if ($argsObj.PSObject.Properties['model'] -and -not [string]::IsNullOrWhiteSpace([string]$argsObj.model)) {
                    $cliArgs.Add('-m'); $cliArgs.Add([string]$argsObj.model)
                }
                if ($argsObj.PSObject.Properties['reasoning_effort'] -and -not [string]::IsNullOrWhiteSpace([string]$argsObj.reasoning_effort)) {
                    $eff = [string]$argsObj.reasoning_effort
                    if ($eff -notin @('low','medium','high','xhigh')) { throw "Unsupported reasoning_effort: $eff" }
                    $cliArgs.Add('-c'); $cliArgs.Add("model_reasoning_effort=$eff")
                }
                if (-not [string]::IsNullOrWhiteSpace($cwd) -and (Test-Path -LiteralPath $cwd -PathType Container)) {
                    $cliArgs.Add('-C'); $cliArgs.Add($cwd)
                }
                $cliArgs.Add('-o'); $cliArgs.Add($tmpOut)
                $cliArgs.Add('-')

                $res = Invoke-CodexProcess -ExePath $codexExe -ArgList $cliArgs.ToArray() -WorkingDir $cwd -StdinText $prompt
                $reply = ''
                if (Test-Path -LiteralPath $tmpOut -PathType Leaf) {
                    $reply = [System.IO.File]::ReadAllText($tmpOut, $utf8NoBom).Trim()
                    Remove-Item -LiteralPath $tmpOut -Force -ErrorAction SilentlyContinue
                }
                if ($res.ExitCode -ne 0) {
                    $errText = if (-not [string]::IsNullOrWhiteSpace($reply)) { $reply } elseif (-not [string]::IsNullOrWhiteSpace($res.Stderr)) { $res.Stderr } else { $res.Stdout }
                    Write-ToolResult $id "codex exec failed (exit $($res.ExitCode)): $errText" $true
                } else {
                    if ([string]::IsNullOrWhiteSpace($reply)) { $reply = $res.Stdout.Trim() }
                    Write-ToolResult $id $reply $false
                }
                continue
            }

            if ($toolName -eq 'codex_review') {
                $cwd = [string]$argsObj.cwd
                if ([string]::IsNullOrWhiteSpace($cwd) -or -not (Test-Path -LiteralPath $cwd -PathType Container)) {
                    throw "Valid repository directory cwd is required: $cwd"
                }
                $cliArgs = [System.Collections.Generic.List[string]]::new()
                $cliArgs.Add('review')
                $hasBase = $argsObj.PSObject.Properties['base'] -and -not [string]::IsNullOrWhiteSpace([string]$argsObj.base)
                $hasCommit = $argsObj.PSObject.Properties['commit'] -and -not [string]::IsNullOrWhiteSpace([string]$argsObj.commit)
                $hasUncommitted = if ($argsObj.PSObject.Properties['uncommitted'] -and $null -ne $argsObj.uncommitted) { [bool]$argsObj.uncommitted } else { (-not $hasBase -and -not $hasCommit) }
                if ($hasBase) { $cliArgs.Add('--base'); $cliArgs.Add([string]$argsObj.base) }
                elseif ($hasCommit) { $cliArgs.Add('--commit'); $cliArgs.Add([string]$argsObj.commit) }
                elseif ($hasUncommitted) { $cliArgs.Add('--uncommitted') }

                $stdinPrompt = $null
                if ($argsObj.PSObject.Properties['prompt'] -and -not [string]::IsNullOrWhiteSpace([string]$argsObj.prompt)) {
                    $cliArgs.Add('-')
                    $stdinPrompt = [string]$argsObj.prompt
                }

                $res = Invoke-CodexProcess -ExePath $codexExe -ArgList $cliArgs.ToArray() -WorkingDir $cwd -StdinText $stdinPrompt
                $combined = if (-not [string]::IsNullOrWhiteSpace($res.Stdout)) { $res.Stdout.Trim() } else { $res.Stderr.Trim() }
                if ($res.ExitCode -ne 0) {
                    Write-ToolResult $id "codex review failed (exit $($res.ExitCode)): $combined" $true
                } else {
                    Write-ToolResult $id $combined $false
                }
                continue
            }

            Write-JsonRpc @{
                jsonrpc = '2.0'
                id      = $id
                error   = @{ code = -32601; message = "Unknown tool: $toolName" }
            }
        } catch {
            Write-ToolResult $id "codex-bridge error: $($_.Exception.Message)" $true
        }
        continue
    }

    Write-JsonRpc @{
        jsonrpc = '2.0'
        id      = $id
        error   = @{ code = -32601; message = "Method not found: $method" }
    }
}
