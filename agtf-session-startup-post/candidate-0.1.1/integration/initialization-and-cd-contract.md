# Initialization and CD candidate linkage

Status: design linkage only; no runtime or CI wiring has been implemented.

## Existing initialization candidate

`sandbox/agtf-core-ci/native-entry/REPORT.md` found no verified project-created event, initialization hook, or template in the inspected Codex UI/tool surface. The POST can only be called manually after a responsible owner has independently established exact project identity and explicit AGTF activation. A future native initializer may call it only on an observable, authorized project-created/activation event carrying a stable project ID and root. Without that event, do not infer that an opened project is newly created or enabled. Existing projects and ordinary new sessions remain untouched.

## Existing deployment/CD candidate

`sandbox/agtf-core-ci/cd-proposal/AGTF_CORE_PILOT.md` and its manifest remain the source of scope, approval, single-run limit, and rollback for the one-shot ZIP structural review. POST is a precondition record only if a separate authorized CD task explicitly adopts it. It does not select the input ZIP, satisfy owner approval, run the structural checker, or make a deployment decision. The existing v4 checker remains fixed to its accepted input; do not rerun it for POST.

## Candidate acceptance contract

An eventual runtime integration is not acceptable until an isolated, explicitly authorized test demonstrates all of the following with observable evidence:

1. Only an enabled project with exact observed project ID/root invokes POST.
2. A new managed session records pinned Core, role, constitution, DCF, first real dispatch, and persisted state evidence.
3. Deterministic integrity failures are `BLOCKED`; otherwise the script remains `DEGRADED`. A human manager may set `READY` only after reviewing authoritative runtime evidence; the script never emits `READY`.
4. A continuation caused by compaction does not rerun POST or claim handoff; an actual new manager session reconciles persisted state before taking responsibility.
5. The deployment/CD action remains separately authorized, scoped, and independently verified.

If a task requires Recovery or AIS, a claimed `behavior_test: PASS` is not accepted by the checker. Capability-dependent work remains blocked until a manager verifies authoritative evidence; unrelated authorized work may continue.

Until that test is authorized and completed, this linkage is documentation, not an implemented integration.
