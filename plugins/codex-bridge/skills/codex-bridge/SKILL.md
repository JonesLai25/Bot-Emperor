---
name: codex-bridge
description: Use when the user asks to delegate a task, code review, or second opinion to their local OpenAI Codex account from inside Antigravity via the codex-bridge MCP tools (codex_exec, codex_review), or when running AGTF in cross-vendor heterogeneous mode.
---

# Codex Bridge (Antigravity ↔ Local Codex CLI)

This optional companion plugin exposes two MCP tools backed by your locally signed-in OpenAI Codex CLI (`codex.exe`):

- **`codex_exec`**: Runs `codex exec` non-interactively with a bounded prompt and returns Codex's final message.
  - Defaults: `sandbox: "read-only"`, `ephemeral: true`, `ignore_rules: false`.
  - Supports optional `model` (e.g., `gpt-6-luna` for high-frequency bounded execution, `gpt-6.3-astra` for high-reasoning read-only advisory — always verify live model slugs supported by your local Codex CLI), `reasoning_effort` (`low`/`medium`/`high`/`xhigh`), and `cwd`.
  - Pass `sandbox: "workspace-write"` only when the user explicitly authorizes Codex to edit files in `cwd`.
- **`codex_review`**: Runs `codex review` non-interactively on uncommitted changes (`uncommitted: true`), a base branch (`base`), or a specific commit (`commit`).

## AGTF Cross-Vendor Routing Pattern

When paired with `bot-emperor` (AGTF):
1. **Manager**: Antigravity main conversation retains single accountable ownership (G16).
2. **Executor**: Delegate high-iteration bounded implementation to `codex_exec` with a fast economical Codex model (e.g., `gpt-6-luna`, `sandbox: "workspace-write"` within an authorized `cwd`), or use native `agtf-executor`.
3. **Advisor**: Delegate complex pre-flight risk/counterexample analysis to `codex_exec` with a high-reasoning Codex model (e.g., `gpt-6.3-astra`, strictly `sandbox: "read-only"`), or use native `agtf-advisor`.
4. **Independent Reviewer**: Prefer Antigravity's native `agtf-reviewer` (Gemini family, no `write_file`/`edit_file` tools) to achieve **cross-vendor independent acceptance** when Codex authored the deliverable; optionally add `codex_review` for high-risk diffs.
5. **Fallback**: If `codex-bridge` is disabled or Codex CLI is unavailable, fall back cleanly to native `agtf-executor` / `agtf-advisor` / `agtf-reviewer` without blocking work.
