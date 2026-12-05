---
name: resource-aware-dispatch
description: Select task-appropriate execution resources using current evidence about capability, cost, authorization, availability, and acceptance; distinguish requested models and prices from observed routes and actual usage.
---

# Resource-aware dispatch

Use this Skill when choosing among deterministic tools, local compute, hosted services, models, agents, or other execution resources. Resource catalogs and past success describe possible capabilities; they do not prove current availability, authorization, suitability, or live capacity.

## Decide what the task needs

Before selecting a resource, identify:

- required capability and quality bar;
- data sensitivity, permitted data boundary, and execution location constraints;
- actions authorized for this task and any approval requirements;
- current availability or live-state evidence needed;
- acceptance criteria and how the result will be checked.

Prefer a deterministic tool when it meets the acceptance criteria and collaboration adds no material value. Otherwise compare feasible resources by expected total cost and delivery quality, including setup, compute, transfer, contention, coordination, verification, and likely failure or rework. Do not assume local compute or an existing subscription is free. Keep the estimate proportionate; do not invent prices or quantitative savings.

## Verify resource and model facts

Check only the facts material to the choice, using current authoritative or runtime evidence where available. Record unknowns as `unknown` rather than inferring them from a catalog, role label, model name, prior run, or successful command.

For model-backed execution, keep these facts separate:

1. requested model, provider, and effort;
2. the actual model/provider/backend route, which requires runtime or tool evidence;
3. account or product-plan entitlement, which is account-specific and is not inferable from API list prices;
4. public API list price, with official source, model, currency, unit, and checked date;
5. actual usage or billed amount, which requires metering evidence or a receipt.

A requested model does not establish which model served the task. A catalog, plan, or historical success does not establish live availability, authorization, or actual route. Do not place personal, account, credential, or billing identifiers in a shared register.

For a dated, non-default comparison of model use cases and API list prices, see [illustrative API model examples](references/dated-api-model-examples.md). Recheck its official sources before using it; it does not describe Codex or account-specific costs, or prove model availability or execution route.

## Authorization and execution boundary

Tool availability, a resource catalog entry, a queue position, a reservation, or a previous approval does not itself authorize execution. Verify authorization and live state for the current task and intended action. Follow higher-priority instructions, user/project constraints, and required approval paths. Do not route around a denial or expand authority to make a resource usable.

If a resource depends on local policy, host-specific admission, or a separate resource catalog, consult that approved source only when it is available and its identity/version can be verified. Resolve references relative to the relevant Skill or project where possible; do not substitute guessed paths or stale host data. If required policy or evidence is unavailable, keep dependent facts unknown, avoid the dependent action, and continue independent work.

For a short example of applying these boundaries when separate projects dispute priority for a shared resource, see [responsibility-boundary case](references/responsibility-boundary-case.md). It illustrates role boundaries only; follow the actual policy and task-specific direction, and do not infer a general queue order.

## Execute and accept

Record the selected resource, reason, material live checks, authorization basis, result, acceptance evidence, and actual resource use when observable. A successful command or a sent request is not by itself task acceptance. Reconcile uncertain process, result, or resource state before retrying, stopping, or releasing resources when those actions could have side effects.

For shared documentation, use the portable [resource register](references/local-execution-resource-register.md). It is a record schema only: it does not provide authorization, current availability, prices, or an execution procedure. If the reference is absent or unreadable, preserve unknowns rather than inventing values.
