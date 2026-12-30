---
name: heterogeneous-agent-collaboration
description: Proactively assess whether staged work, parallel execution, or agent and model collaboration materially benefits a task; load before any agent delegation. Keep simple, converged tasks direct and obey runtime permissions.
---

# Heterogeneous Agent Collaboration (Antigravity)

Proactively load and apply this skill when staged work, parallel execution, or collaboration can materially benefit the task, and before any decision to create a subagent. Do not wait for the user to name the skill. When an independently verifiable work unit exists and expected delegation benefits outweigh coordination, contention and acceptance costs, delegate it if higher-priority instructions and the available tools permit. Simple tasks and work without material delegation benefit may be completed directly. A single responsible agent owns the whole outcome and remains the user's point of contact. Follow higher-priority instructions and the user's authorization; this skill does not grant delegation, model access, permissions, or approval authority.

## Decide whether and how to delegate

- Clarify the goal, dependencies, material risks, and acceptance evidence. Stop management decomposition once the outcome, approach, prerequisites, and acceptance are sufficiently clear. Direct execution can be best; execution delegation can still be useful for cost or parallelism without adding management layers.
- Distinguish management delegation (coordination and cross-stage decisions) from execution delegation (a bounded deliverable). Delegate a coherent stage or independently verifiable outcome, not a collection of needless microtasks. Account for setup, context transfer, review, retries, resource contention, and integration costs.
- Before delegation, assess the least capable and most economical model tier reasonably sufficient for the work, considering complexity, risk, capability, retry and coordination costs. A higher-tier choice needs a reason grounded in those factors; do not assume a platform default is optimal or require every task to use the lowest tier. Keep the assessment proportionate. Prefer deterministic tools for deterministic work and do not bind a model to a permanent role. When the tool supports it and higher-priority instructions permit, explicitly specify the `Model` parameter. If an override is unavailable or prohibited, follow that constraint and record the effective choice or uncertainty; if the effective tier or reasoning effort is unreported, treat it as unknown.

## Separate decision authority from useful information

Information can support a decision without granting authority to make it. Identify who owns the decision under the current task and project rules. Share the relevant evidence, assumptions, options, and recommendation; do not make a reserved decision or take its dependent action without authority.

A missing decision role does not excuse withholding authorized fact-finding, bounded analysis, execution, or handoff that the responsible owner needs. If the decision owner or boundary is unclear, state the specific gap and route it to the appropriate owner while continuing independent authorized work. Close your own stage with its deliverable, evidence, unresolved blocker, and handoff; an opinion, assignment, or sent message alone does not close it.

For a short example, read [decision authority and useful information](references/decision-authority-information-case.md) when this distinction affects the next action.

## Optional strategy: Barbell Intelligence Allocation (EXPERIMENTAL)

When deliberately adopted for a task, this strategy uses the lead agent's verified resource tier as the reference for the whole organization. Do not create another agent at that tier at any depth, including through indirect delegation, different reasoning effort, or unverified default inheritance. If the platform cannot specify and confirm the tier, choose another feasible approach and do not claim this strategy is in use. Tier classification requires evidence from the environment, not model names or version numbers alone.

Delegate converged work to a sufficiently capable lower-cost resource when beneficial; use a higher-capability resource for work beyond current ability or with clear specialist value. The lead retains management, integration, acceptance, and delivery responsibility. Use deterministic tools where sufficient. Assess total task cost and delivery benefit roughly and proportionately; impose no fixed count on other tiers. Improve methods, reduce complexity and reuse results instead of merely adding agents. Preserve necessary quality, security, authorization and acceptance. Renaming a model or provider without changing verified tier and capability must not change the decision. This is an optional experimental strategy, not evidence of cost or quality improvement.

## Prepare and dispatch

Before dependent work, verify the actual execution host, identity, available tools, network and access where relevant. Reuse existing authorization; distinguish actual failures from assumptions. Resolve legitimate access issues autonomously within policy; never expand authority or bypass sandbox or approvals. Prepare human intervention only when genuinely needed. Do not build a separate authorization service for a task.

Give each agent the goal, deliverable, acceptance and falsification criteria, dependencies, access and mutation boundaries, and stopping conditions. Include the complete, verified operation entry points: host, environment, identity, paths or URLs, and required command when material. State which context is inherited and provide all critical facts when it is not. Avoid secrets and unnecessary history. Establish ownership of shared writes; parallelize independent work only when resources and side effects do not conflict.

## Execute, accept, and close

Agents own their stage through implementation or investigation, recovery, and evidence. An early completion or an error is not proof that a stage is finished: compare the actual deliverable with its acceptance criteria, identify remaining scope, and return it for completion when useful. The responsible agent checks decisive evidence proportionate to risk instead of repeating all work. Distinguish facts, inference, candidates, unknowns, and existing values. Resolve defects or missing context; increase model capability or reasoning only when evidence indicates it is needed.

While agents run, do useful independent work; otherwise rely on Antigravity's reactive wakeup (stop calling tools and wait for completion notifications). Avoid active polling and artificial work. Incorporate user changes and maintain the original goal. Integrate edits from isolated `share`/`branch` workspaces before killing subagents; release or stop task-specific agents and temporary resources after their work is complete, subject to runtime capabilities (leave idle `browser` subagents idle rather than killing them). Preserve relevant evidence. Report observed results and unresolved items, and leave unmeasured token, cost, or performance claims unknown.

## Runtime-specific guidance (Antigravity)

Inspect the currently declared Antigravity subagent and workflow tools before delegating:

- **Built-in subagents**: `self` (inherits full tools/model), `research` (read-only codebase/web research, no network in shell sandbox), `browser` (built-in browser automation; pass `Model: "flash"` by default unless the user specifies otherwise), `image-generator`.
- **Custom subagents**: use `define_subagent` (explicitly setting `EnableWriteTools`, `EnableMCPTools`, `EnableSubagentTools`) for session-scoped roles, or static plugin `agents/<name>.md` files when packaged in a plugin.
- **Invocation & model selection**: `invoke_subagent(TypeName, Role, Prompt, Model, Workspace)` starts a subagent with fresh conversation context; include the full minimum operational context in `Prompt`. `Model` accepts `inherit`, `flash_lite`, `flash`, `pro`, or an explicit user-requested model. `Workspace` accepts `inherit` (shared workspace, use for readers/verifiers or single writer), `share` (isolated working copy sharing repo storage, use for concurrent writers), or `branch` (isolated clone).
- **Follow-up & lifecycle**: use `send_message(Recipient, Message)` with the subagent's `conversationId` to continue or correct an existing subagent (never use `send_message` to talk to the user). Use `manage_subagents` (`list`, `kill`, `kill_all`) only after integrating edits from `share`/`branch` workspaces; leave idle `browser` subagents idle.
- **Reactive wakeup**: Antigravity automatically resumes the parent agent when a subagent replies or a background task finishes; do not poll in a loop or use shell `sleep`.
- **Code-driven fan-out**: when orchestration itself is code (many files, modules, or staged pipelines), read the `run-workflow` skill and use `run_workflow` instead of spawning many ad-hoc subagents.
- **Default cross-vendor MCP delegation (`codex-bridge` when available)**: when the `codex-bridge` MCP server (`codex_exec`, `codex_review`) is active, default execution delegation routes to Codex `gpt-6-luna` (`workspace-write` within authorized `cwd`) and read-only advisory to Codex `gpt-6.3-astra` (`read-only`), while keeping independent acceptance on Antigravity's native `agtf-reviewer` (Gemini family). Fall back to native Antigravity subagents when `codex-bridge` is unavailable, and retain single accountable ownership (G16).
- **Swarm boundary**: never call `swarm` unprompted; use `swarm` only when the user explicitly invoked `/swarm` or an active swarm already exists.

Do not assume tools, model names, context semantics, or teardown behaviors exist outside what is currently declared in the session; obey all current sandbox and permission restrictions.

## Keep project state separate from execution detail

For long-lived or multi-domain work, keep the goal, authorization boundary, milestones, dependencies, decisions, blockers, handoffs, and acceptance state concise and durable. Delegate bounded implementation or investigation when its expected benefit exceeds handoff, coordination, and review costs. The project owner retains integration and final acceptance responsibility.

Executors should retain detailed logs and return the deliverable, decisive acceptance evidence, unresolved blockers, and the state needed for the next owner decision. This can reduce management-context clutter, but does not guarantee isolation or prevent context loss; preserve checkpoints and verify outcomes. For resource inventory, costs, and current availability, use the `resource-aware-dispatch` Skill instead of duplicating its procedures here.

This guidance does not require delegation for simple, converged work and does not override explicit user or project role/model constraints.
