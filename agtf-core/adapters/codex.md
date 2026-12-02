# Codex Runtime Adapter — Candidate Integration Note

Status: `candidate` · version: `0.1.0`. Copyright 2026 JonesLai25 (AGTF research owner); licensed under CC BY 4.0 as specified in the repository root [`LICENSE`](../../LICENSE). This is a reworked candidate based on the owner's AGTF/DCF research drafts; source archives are not included.
Applies to manual use of the existing Codex work entry point. This is not a runtime configuration or platform guarantee.

## Pin and verify the package bytes

Treat the version string as a label, not an immutable identifier. Before a task uses this package:

1. Record the exact immutable source revision (for example, a full Git commit ID) when one is available. Do not identify a package by a branch name alone.
2. Verify every file listed in [`../MANIFEST.sha256`](../MANIFEST.sha256) from this package root with a SHA-256 tool. On PowerShell, read each `hash  relative/path` row and compare it with `Get-FileHash -Algorithm SHA256`; with GNU `sha256sum`, run `sha256sum --check MANIFEST.sha256` from the package root.
3. Record the exact source revision, the SHA-256 of `MANIFEST.sha256`, and the contract-file hash in the task-scoped [`../case-state.yaml`](../case-state.yaml) copy or another trusted task record before relying on the package.
4. If any listed hash differs, a required file is missing, or the manifest's trusted hash is unavailable, stop and resolve the package identity. Do not silently accept a changed copy.

The manifest covers package files other than itself. Its own hash must be anchored separately in the task record. Hash matching identifies bytes; it does not prove authorship, correctness, acceptance, runtime discovery, or a digital signature. The manifest is an integrity inventory, not a test result.

## Strategy and mechanism boundary

1. Confirm the task mode, authorization, and pinned package version. Use the work contract and case-state template as task-specific copies; fill them only with observed facts and explicit decisions.
2. If an executor is assigned, specify the task contract, input/output references, permitted and prohibited paths, and acceptance conditions.
3. The executor reports deliverables and evidence references. The responsible manager updates persistent state and arranges independent acceptance when required.
4. Do not infer clean history, current skills, automatic file reading, or permission isolation from creating a new agent. Observe the current platform settings, context, and tool permissions; otherwise record `unknown`.
5. Global capability availability, project activation, and session/task loading are separate events.

## Cold-start task files

- A pinned package revision and verified manifest inventory.
- A completed task-specific [`../work-contract.md`](../work-contract.md) copy with the task, authorization, and acceptance criteria.
- A task-specific [`../case-state.yaml`](../case-state.yaml) copy with observed status, accepted deliverables, pending work, blockers, and evidence references.
- In-flight identifiers only when the work is actually observed to be in flight.

`case_revision`-style counters are not locks or fencing tokens. Prevent conflicting updates through an explicit responsible owner and observed state; do not imply runtime enforcement without evidence.

## Unverified runtime properties

Model identity and reasoning level, nested dispatch, history inheritance, cold start, skill discovery and refresh, file/tool permissions, advisor read-only behavior, continuation, scheduling, and external-service status lookup remain unverified. A real case needs observable runtime evidence; conversational self-report alone is insufficient.
