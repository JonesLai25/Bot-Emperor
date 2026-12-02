# AGTF Core — Review Candidate

Status: `candidate` · version: `0.1.0` · not a release, deployment, or authorization package.

Copyright 2026 JonesLai25 (AGTF research owner). This package is licensed under CC BY 4.0 as specified in the repository root [`LICENSE`](../LICENSE). Attribution: JonesLai25; prepared with ChatGPT research and drafting assistance. This candidate was reorganized and rewritten from the owner's AGTF/DCF research drafts. No source archives, third-party research excerpts, or source media are included.

This opt-in package contains shared responsibility guidance, proposed contracts, a Codex skill entry, task/state templates, and generic code and animation examples. It does not configure roles, permissions, models, or runtime behavior.

## Contents

- [`SKILL.md`](SKILL.md) — manual, opt-in entry point and reading order.
- [`team-core.md`](team-core.md) — responsibility, authorization, and acceptance boundaries.
- [`adapters/codex.md`](adapters/codex.md) — manual integration and package byte-pinning procedure.
- [`contracts/dcf-contract.md`](contracts/dcf-contract.md) — proposed capability description fields and maturity semantics.
- [`contracts/ir-resource.md`](contracts/ir-resource.md) — proposed request/result/review/resource exchange fields.
- [`work-contract.md`](work-contract.md) — empty task-scoped contract template; it grants no authority.
- [`case-state.yaml`](case-state.yaml) — empty status template; it is not evidence of a real case.
- [`MANIFEST.sha256`](MANIFEST.sha256) — SHA-256 inventory for package files, excluding itself.
- [`domains/code-small-change.md`](domains/code-small-change.md) — generic decimal-integer parsing example; not an implementation or repository-specific change.
- [`domains/animation-limited-motion.md`](domains/animation-limited-motion.md) — optional, unvalidated animation capability contract for manual use; no assets or source media are included.

Some included files share names with local research drafts but were reworked and reorganized; they are not byte-for-byte copies of those source files. `MANIFEST.sha256` identifies the bytes in this candidate only. It does not prove source identity, authorship, correctness, or acceptance. The manifest itself is excluded from its inventory; record its SHA-256 in a trusted task record or pin an immutable source commit. The manifest is not signed.

Original source documents are not included, so this package does not claim source-level auditability. The attribution and license above cover this candidate's project-owner-authored content; they do not purport to license third-party material outside the candidate.

## Manual staging and domain scope

To stage the skill, place the complete package directory under a Codex skill location approved for the intended scope, with `SKILL.md` at its root. Confirm the supported location and discovery behavior in the target runtime. Staging or reading this package does not prove it was discovered, activated, or followed. No global configuration or project settings were changed or tested here.

The Animation DCF is not a Core dependency: Team Core and the DCF/IR contracts define domain-neutral responsibilities and exchange boundaries. An optional animation capability draft is included for manual use; it is not validated, and its source documents and media are not included. The included code DCF is only a generic example. Any real task requires authorized inputs and verified available capabilities; no image, audio, storyboard, or third-party research excerpt is included.

## Evidence and limits

A limited Core CI checked one fixed candidate archive for structure and manifest completeness: 12 item entries and four required supporting entries. Missing or empty entries were rejected; the checker correction and its failure propagation passed an independent regression review. This is limited evidence about that input and checker behavior. The private input archive and underlying CI reports are not included, so this summary is not self-contained evidence. It does not establish general AGTF Core validity, content quality, asset rights, or approval of the input.

The controlled CD task was not run: no qualifying new input, owner, and applicable task contract were confirmed. Recovery remains archived after native P0 did not pass; AIS has not been implemented. Automatic initialization of new projects or runtime auto-discovery has not been established. Model identity, runtime behavior, and OS/process isolation remain unknown.

No private source archives, source media, raw command output, private project records, or CI work directories are included. This candidate has not been installed, adopted, deployed, or behaviorally verified.
