# Session Startup Self-Test (POST) — candidate

Status: `candidate / manual only` · candidate version: `0.1.1` · base package: AGTF Core `0.1.0`, public candidate commit `392a25b0691c69f3a954360ec0d8c524856d9012`.

## Purpose and trigger

Run once as a **pre-dispatch check** when a new AGTF management session starts inside a project whose AGTF activation is expected to have been explicitly authorized. The check records fixed inputs and what still needs a runtime observation. It does not require a dispatch to have happened yet.

This procedure is not an initializer or hook. A responsible owner must establish the project identity and activation from a suitable runtime/source record; a JSON boolean is only a claim. The session invokes this procedure explicitly. It does not create an agent for its own test. Record the first real task dispatch after it actually occurs, then update the task state; do not block otherwise authorized work merely because that first event is pending. Do not rerun POST because a conversation was compacted, summarized, or continued. Do not infer a handoff or claim management ownership from compaction. A distinct, explicitly authorized new management session may perform a fresh evidence review before taking ownership.

## Required evidence fields

Create a task-scoped JSON snapshot following `examples/session-startup-observation.json`. The checker can verify actual package, constitution, DCF and state-file paths/hashes. It ignores behavior booleans and arbitrary `evidence_ref` file existence as proof.

1. **Project activation and identity:** the exact registered project ID/root and explicit activation decision from an authoritative runtime/project source. The checker can only verify that the claimed root exists; it cannot authenticate the project ID or enabled state.
2. **Package version and integrity:** immutable source commit, package manifest path and pinned manifest hash, and verification of every manifest entry. The expected base is the published Core candidate commit above. A branch name or version label alone is insufficient.
3. **Role:** record the assigned role and actual runtime-visible evidence; record model identity separately. The checker cannot prove behavior from matching role strings or an `OBSERVED` field.
4. **Constitution and DCF entries:** exact authoritative source paths and SHA-256 values. The checker recomputes bytes and confines relative paths to the package; it cannot determine whether a file is truly the approved constitution/DCF. The manager must verify source identity/content as well as the hash.
5. **First real dispatch:** start with `pending` during pre-dispatch. After the first task dispatch actually occurs, record its scope and runtime event evidence. Do not create an agent merely to test POST. If direct work needs no dispatch, record the reason in the task contract for manual review.
6. **Persistence:** record an actual task-state file path and SHA-256; the checker recomputes the hash. This proves only the bytes currently at that path, not durable write/read behavior across sessions. Confirm cross-session persistence separately from runtime evidence.
7. **Recovery and AIS:** state the maturity and whether this task requires either capability. The known candidate baseline is Recovery `archived` and AIS `not_implemented`; behavior is `NOT_TESTED`. If not required, these explicit limits do not block Core readiness. If required for the task, an untested/unavailable capability blocks that task.
8. **Runtime/continuation limits:** model identity, tool permissions, history inheritance, nested dispatch semantics, and compression behavior are `NOT_TESTED` unless separately observed with suitable evidence. This POST does not test those properties.

## Decision rules

The script is an **integrity preflight only**. It can return `BLOCKED` for a deterministic mismatch (nonexistent package/project root, wrong pinned commit, missing/out-of-root package entry, manifest/hash mismatch, missing constitution/DCF entry, or state-file/hash mismatch). Otherwise it returns `DEGRADED`, lists behavior claims that still need review, and allows already authorized work to proceed while the first dispatch is pending. It never returns `READY`.

If the task marks Recovery or AIS as required, the checker ignores any supplied `behavior_test: PASS` claim and returns a capability-specific dependent-work blocker. Work depending on that capability must wait for authoritative evidence review; independent authorized work may continue.

A responsible manager may manually set the case to:

- **`BLOCKED`** when authoritative evidence shows a required prerequisite is false or a deterministic check fails.
- **`DEGRADED`** when required runtime evidence is missing, untrusted, incomplete, or not yet observed. A matching boolean, a handwritten note, or an arbitrary existing file is not sufficient.
- **`READY`** only after manually checking authoritative, task-scoped runtime sources for project activation/identity, role, required package and DCF reads, actual first dispatch (if delegation is required), and state readback/persistence. Record the source, observation method, time, and artifact hash for each. Any unresolved required item keeps the session `DEGRADED`.

The checker output is not the manager's final verdict. Status is task-scoped and expires when project, package, task contract, role, or required inputs change.

## Candidate integration points

- **Initialization candidate:** call this only after project identity and explicit activation are established. The existing `sandbox/agtf-core-ci/native-entry/REPORT.md` found no verified native project-created hook/template or creation event. Therefore there is no automatic initialization implementation in this package.
- **Deployment/CD candidate:** this check is a preflight before any separately authorized deployment or CD action. It does not authorize, trigger, or replace `sandbox/agtf-core-ci/cd-proposal/AGTF_CORE_PILOT.md`; that proposal remains candidate/not activated. The fixed ZIP CI checker is unchanged and must not be rerun as a POST test.
- **Compression/continuation:** persist the original POST result and continue the existing task without rerunning the test or handing off management. If the runtime creates a distinct new manager session, require an explicit handoff decision and a fresh read-back/reconciliation first.

## Validation and limits

Run the deterministic fixture suite with:

```powershell
& '.\tests\session-startup-post.tests.ps1'
```

Evaluate a task-scoped observation with:

```powershell
& '.\tools\session-startup-post.ps1' -InputPath '.\path\to\session-startup-observation.json'
```

The checker verifies package/entry/state file bytes only and conservatively remains `DEGRADED` absent a mismatch. The fixture suite includes false-evidence negative controls. Neither proves automatic startup, runtime discovery, model identity, context isolation, permission enforcement, cross-session persistence, native handoff, Recovery, or AIS. Keep those items `NOT_TESTED` until measured in an authorized runtime trial.
