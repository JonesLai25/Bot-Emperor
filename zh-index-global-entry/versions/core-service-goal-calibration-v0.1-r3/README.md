# Core service objective calibration r3 — review candidate

This is an isolated, review-only candidate for the versioned path `zh-index-global-entry/versions/core-service-goal-calibration-v0.1-r3/` in `JonesLai25/Bot-Emperor`. It is not published, installed, activated, or deployed.

## Contents

- [AGENTS.md](AGENTS.md): versioned Chinese index and conditional direction-calibration entry. Its first paragraphs distinguish the governance baseline from the r3 supplement.
- [GOVERNANCE.md](GOVERNANCE.md): governance text with the G01 r3 addition explicitly marked as a candidate supplement.
- [VERIFICATION.md](VERIFICATION.md): bounded review results and remaining unknowns.
- [SHA256SUMS](SHA256SUMS): hashes for the two governance files in this package.

Original isolated r3 source hashes: AGENTS.md `D41219008BA704B386F0168190BBA6283A3D56F0847F917EB00F058D5E4CC4D4`; GOVERNANCE.md `CCC8E9DE4DEBC37ECBE981D548D1972E3782F78E86B66ED3D8B3C187FD564CE4`. The packaged GOVERNANCE.md remains byte-identical to its source; the packaged AGENTS.md has corrected scope and source-description paragraphs, so its package hash is different.

The source governance baseline is Bot-Emperor `main` commit [`dd84feafc6214c10546cd1611e2803a247d3101f`](https://github.com/JonesLai25/Bot-Emperor/tree/dd84feafc6214c10546cd1611e2803a247d3101f). The r3 G01 supplement is candidate material and is not represented as part of that source commit. Skill references in AGENTS are version-pinned: the shared Skill set uses commit `3e1011ec18557417b81ce97efeadba49681a5fb7`, and `communication-grounding` uses commit `0496e2daea28080c8c82bc7e0c01f18c9c2283f2`. The links are preserved from the candidate; this package review checked their pin syntax and paths, not remote availability.

## Scope

This package contains only the two governance files and this review documentation. It excludes all CI cases and fixtures, manager-only or raw evidence, prior baselines, local provenance records, and internal identifiers. It has no license declaration; do not infer or add one from this review package.