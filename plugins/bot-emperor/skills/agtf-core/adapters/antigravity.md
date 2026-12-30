# Antigravity Runtime Adapter — Candidate Integration Note

Status: `candidate` · version: `0.1.1-antigravity`. Copyright 2026 JonesLai25 (AGTF research owner); licensed under CC BY 4.0 as specified in the repository root [`LICENSE`](../../../LICENSE). Adapted from Bot-Emperor `codexSkills` / `main` commit `0e1a8fe3001c974c6ac2b1af6660eea32ff5b5d0`.
Applies to manual, opt-in use inside Antigravity (global plugin `~/.gemini/config/plugins/bot-emperor/skills/agtf-core/` or workspace `.agents/plugins/bot-emperor/skills/agtf-core/` / `.agents/skills/agtf-core/`). This is not a runtime configuration or platform guarantee.

## Pin and verify the package bytes

Treat the version string as a label, not an immutable identifier. Before a task uses this package:

1. Record the exact immutable source revision (a full Git commit ID) when one is available. Do not identify a package by a branch name alone.
2. Verify every file listed in [`../MANIFEST.sha256`](../MANIFEST.sha256) from this package root with a SHA-256 tool. On Windows PowerShell 5.1, read each `hash  relative/path` row and compare it with `Get-FileHash -Algorithm SHA256`; in WSL/Unix, run `sha256sum --check MANIFEST.sha256` from the package root.
3. Record the exact source revision, the SHA-256 of `MANIFEST.sha256`, and the contract-file hash in the task-scoped [`../case-state.yaml`](../case-state.yaml) copy or another trusted task record before relying on the package.
4. If any listed hash differs, a required file is missing, or the manifest's trusted hash is unavailable, stop and resolve the package identity. Do not silently accept a changed copy.

The manifest covers package files other than itself. Its own hash must be anchored separately in the task record. Hash matching identifies bytes; it does not prove authorship, correctness, acceptance, runtime discovery, or a digital signature. The manifest is an integrity inventory, not a test result.

## Strategy and mechanism boundary (Antigravity)

1. Confirm the task mode, authorization, and pinned package version. Use the work contract and case-state template as task-specific copies; fill them only with observed facts and explicit decisions.
2. If an executor, advisor, or reviewer subagent is assigned via `invoke_subagent`, use the plugin-registered native subagents (`agtf-executor`, `agtf-advisor`, `agtf-reviewer` under `plugins/bot-emperor/agents/`) or define a bounded session role with `define_subagent`, specifying the task contract, input/output references, permitted and prohibited paths, `Model` tier (`flash_lite`/`flash`/`pro`/`inherit`), workspace isolation mode (`inherit`, `share`, or `branch`), and acceptance conditions in `Prompt`.
3. The executor reports deliverables and evidence references. The responsible manager integrates any `share`/`branch` workspace changes before calling `manage_subagents(kill)`, updates persistent state, and arranges independent acceptance via `agtf-reviewer` (which excludes `write_file`/`edit_file`) or another fresh independent reviewer when required.
4. Do not infer clean history, current skills, automatic file reading, sandbox boundaries, or permission isolation from creating a new subagent. Observe the current Antigravity session settings, declared tools, sandbox behavior (`BypassSandbox: false` vs `true`), and tool receipts; otherwise record `unknown`.
5. Global plugin installation (`~/.gemini/config/plugins/`), workspace registration (`.agents/plugins.json`), project activation, and progressive-disclosure skill loading (`read_file` on `SKILL.md`) are separate events.

## Optional cross-vendor bridge (`codex-bridge` MCP)

When the optional companion plugin `codex-bridge` is installed and enabled (`codex-bridge_codex-bridge` MCP exposing `codex_exec` and `codex_review`), the Antigravity manager may route AGTF roles across model families while preserving single accountable ownership (G16):

- **Executor (Codex)**: `codex_exec` with an economical high-throughput Codex model verified in the local CLI (for example `gpt-6-luna`), `sandbox: "workspace-write"` strictly scoped to an authorized `cwd`, and `ephemeral: true`.
- **Advisor (Codex, read-only)**: `codex_exec` with a high-reasoning Codex model verified in the local CLI (for example `gpt-6.3-astra`), strictly `sandbox: "read-only"`.
- **Independent Reviewer (Cross-family)**: Prefer Antigravity's native `agtf-reviewer` (Gemini family, no `write_file`/`edit_file` tools) when Codex authored the deliverable so implementation and acceptance are separated across both role and model family; optionally run `codex_review` as a secondary diff audit for high-risk changes.
- **No hard dependency & model verification**: Never assume `codex-bridge` is installed or that a model slug exists without live tool evidence; when absent or unavailable, fall back cleanly to native `agtf-executor`, `agtf-advisor`, and `agtf-reviewer`.

## Cold-start task files

- A pinned package revision and verified manifest inventory.
- A completed task-specific [`../work-contract.md`](../work-contract.md) copy with the task, authorization, and acceptance criteria.
- A task-specific [`../case-state.yaml`](../case-state.yaml) copy with observed status, accepted deliverables, pending work, blockers, and evidence references.
- In-flight identifiers (`conversationId` / `TaskId`) only when the work is actually observed to be in flight.

`case_revision`-style counters are not locks or fencing tokens. Prevent conflicting updates through an explicit responsible owner and observed state; do not imply runtime enforcement without evidence.

## Unverified runtime properties

Effective model identity and reasoning level behind tier labels (`flash_lite`/`flash`/`pro`/`inherit`), nested dispatch, history inheritance, cold start, skill discovery and refresh, sandbox/tool enforcement, advisor read-only behavior, compaction continuation, `schedule` reliability, and external-service status lookup remain unverified. A real case needs observable runtime evidence; conversational self-report alone is insufficient.
