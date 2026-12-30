---
name: codex-bridge
description: Use when the user asks to delegate a task, code review, or second opinion to their local OpenAI Codex account from inside Antigravity via the codex-bridge MCP tools (codex_exec, codex_review), or when running AGTF in cross-vendor heterogeneous mode.
---

# Codex Bridge (Antigravity ↔ Local Codex CLI)

This optional companion plugin exposes two MCP tools backed by your locally signed-in OpenAI Codex CLI (`codex.exe`):

- **`codex_exec`**: Runs `codex exec` non-interactively with a bounded prompt and returns Codex's final message.
  - Defaults: `sandbox: "read-only"`, `ephemeral: true`, `ignore_rules: false`, `search: false`.
  - Supports optional `model` (e.g., `gpt-6-luna` for high-frequency bounded execution, `gpt-6.3-astra` for high-reasoning read-only advisory — always verify live model slugs supported by your local Codex CLI), `reasoning_effort` (`low`/`medium`/`high`/`xhigh`), `search: true` (enables Codex `--search` live web search on Codex quota), and `cwd`.
  - Pass `sandbox: "workspace-write"` only when the user explicitly authorizes Codex to edit files in `cwd`.
- **`codex_review`**: Runs `codex review` non-interactively on uncommitted changes (`uncommitted: true`), a base branch (`base`), or a specific commit (`commit`).

## Default AGTF Cross-Vendor Routing

When `codex-bridge` is enabled alongside `bot-emperor` (AGTF), this cross-vendor split is the default delegation policy (no need to opt in per task):
1. **Manager**: Antigravity main conversation retains single accountable ownership (G16).
2. **Executor (default)**: Delegate bounded implementation/testing to `codex_exec` with `model: "gpt-6-luna"`, `sandbox: "workspace-write"` within an authorized `cwd`, and `ephemeral: true`.
3. **Advisor (default)**: Delegate pre-flight risk/counterexample analysis to `codex_exec` with `model: "gpt-6.3-astra"`, strictly `sandbox: "read-only"`, and `ephemeral: true`.
4. **Independent Reviewer (default)**: Use Antigravity's native `agtf-reviewer` (Gemini family, `flash`, no `write_file`/`edit_file` tools) for **cross-vendor independent acceptance**; optionally add `codex_review` for high-risk diffs.
5. **Fallback**: If `codex-bridge` is disabled or Codex CLI is unavailable, fall back cleanly to native `agtf-executor` / `agtf-advisor` / `agtf-reviewer`.
