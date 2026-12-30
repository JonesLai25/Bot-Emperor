# AGTF Core — Antigravity Review Candidate

Status: `candidate` · version: `0.1.1-antigravity` · not a release, deployment, or authorization package.

Copyright 2026 JonesLai25 (AGTF research owner). Licensed under CC BY 4.0 as specified in the repository root [`LICENSE`](../../LICENSE). Adapted from Bot-Emperor `main` commit `0e1a8fe3001c974c6ac2b1af6660eea32ff5b5d0` (combining `agtf-core` v0.1.0 and `agtf-session-startup-post/candidate-0.1.1` into one flat Antigravity-compliant `skills/agtf-core/` directory).

## Contents

- [`SKILL.md`](SKILL.md) — manual, opt-in Antigravity skill entry point and reading order.
- [`SESSION-STARTUP-POST.md`](SESSION-STARTUP-POST.md) — one-time, evidence-based self-test for a newly created AGTF management session in an already enabled project.
- [`tools/session-startup-post.ps1`](tools/session-startup-post.ps1) — deterministic file-integrity preflight; it never declares `READY` and blocks capability-dependent work when Recovery/AIS is required but unverified. `tests/session-startup-post.tests.ps1` includes false-evidence negative controls.
- [`integration/initialization-and-cd-contract.md`](integration/initialization-and-cd-contract.md) — narrow handoff points to the existing initialization and CD candidates, with no claim of runtime wiring.
- [`team-core.md`](team-core.md) — responsibility, authorization, and acceptance boundaries.
- [`adapters/antigravity.md`](adapters/antigravity.md) — manual Antigravity integration and package byte-pinning procedure.
- [`contracts/dcf-contract.md`](contracts/dcf-contract.md) — proposed capability description fields and maturity semantics.
- [`contracts/ir-resource.md`](contracts/ir-resource.md) — proposed request/result/review/resource exchange fields.
- [`work-contract.md`](work-contract.md) — empty task-scoped contract template; it grants no authority.
- [`case-state.yaml`](case-state.yaml) — empty status template; it is not evidence of a real case.
- [`.gitattributes`](.gitattributes) — keeps text files in LF form so the byte-level manifest stays verifiable on Windows checkouts.
- [`MANIFEST.sha256`](MANIFEST.sha256) — SHA-256 inventory for package files, excluding itself.
- [`domains/code-small-change.md`](domains/code-small-change.md) — generic decimal-integer parsing example.
- [`domains/animation-limited-motion.md`](domains/animation-limited-motion.md) — optional, unvalidated animation capability contract for manual use.

## Evidence and limits

`MANIFEST.sha256` identifies the bytes in this Antigravity candidate only; it is not signed and does not prove runtime discovery or behavioral compliance. Recovery remains `archived` and AIS remains `not_implemented`. Automatic initialization, runtime auto-discovery, model identity, and process/sandbox isolation remain unverified unless separately observed.
