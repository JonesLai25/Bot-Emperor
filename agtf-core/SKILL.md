---
name: agtf-core
description: Manually use the proposed AGTF Core responsibility, contract, and acceptance guidance when a task explicitly calls for it. This skill does not grant authorization, install itself, or establish runtime behavior.
---

# AGTF Core (candidate)

Use this as an opt-in reference only. The package is a design candidate; it is not a deployed framework or a guarantee that the runtime loads, isolates, or follows these instructions.

## Before using the guidance

1. Read [`team-core.md`](team-core.md) for responsibility and authorization boundaries.
2. Read [`adapters/codex.md`](adapters/codex.md) for manual integration and package version pinning.
3. Read [`contracts/dcf-contract.md`](contracts/dcf-contract.md) and [`contracts/ir-resource.md`](contracts/ir-resource.md) when the task uses a capability description or a structured handoff.
4. For a specific task, create a task-scoped copy of [`work-contract.md`](work-contract.md) and [`case-state.yaml`](case-state.yaml). Fill fields only from observed requirements and authorized decisions. Keep unknown values `null` or explicitly `unknown`; these templates are not evidence that any task exists or has been authorized.
5. Use [`domains/code-small-change.md`](domains/code-small-change.md) only as a generic example. It is not an implementation, test result, or instruction to modify a repository.
6. For an authorized animation task, consult the optional [`domains/animation-limited-motion.md`](domains/animation-limited-motion.md) draft. It is a proposed contract only; use it only with actually authorized inputs and available capabilities. It does not establish asset rights, rendering, or artistic acceptance.

## Execution and acceptance

- Confirm task scope, owner, authorization, input references, output, permitted paths, stop conditions, and observable acceptance before acting.
- Do not infer permissions, model identity, process isolation, delegation behavior, automatic skill loading, or project initialization from these documents.
- Keep execution status and acceptance status separate. The executor's report or a successful process is not independent acceptance.
- Preserve failure and unknown states. Stop if a required prerequisite or authorization is missing.
- Treat external publication, deployment, file replacement, and service actions as separate side effects requiring their own authorization.

## Manual staging

To stage this skill, place the complete package directory under a Codex skill location approved for the intended scope, keeping this `SKILL.md` at the package root. Confirm the actual supported location and discovery behavior for the target runtime. Do not modify global configuration or another project as part of staging unless separately authorized. The package has not been installed or runtime-discovered in this task.

## Shared task-support Skills

When a task explicitly adopts this AGTF Core and needs collaboration planning or execution-resource selection, consult the shared [`heterogeneous-agent-collaboration`](../heterogeneous-agent-collaboration/SKILL.md) or [`resource-aware-dispatch`](../resource-aware-dispatch/SKILL.md) Skill for that decision, respectively. These references are supplementary and do not opt a task into AGTF Core, authorize delegation or resource use, install the linked Skills, or override user, project, runtime, or higher-priority constraints. The shared Skills may also be used independently when relevant to a task that has not adopted AGTF Core.
