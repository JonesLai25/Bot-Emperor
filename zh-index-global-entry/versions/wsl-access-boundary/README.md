# Permission-denial and execution-boundary guidance

Status: published for review. Loading and runtime behavior remain unknown. The source window reports one installed-file readback and independent read-only acceptance; I did not independently verify that installation evidence. Runtime loading and behavior remain unknown.

## Baseline and change

This is a complete versioned entry based on the latest published Chinese entry at the time of preparation: `zh-index-global-entry/versions/service-role-link/` in Bot-Emperor `codexSkills`, observed at commit [`57b2c2c0fe3027303de33b0eb4c9c0bcfceb7a24`](https://github.com/JonesLai25/Bot-Emperor/tree/57b2c2c0fe3027303de33b0eb4c9c0bcfceb7a24/zh-index-global-entry/versions/service-role-link). The complete baseline entry and its prior guidance are retained. The baseline path label is updated to this version directory. The candidate adds one general section distinguishing explicit platform denial from ordinary permission errors and uncertain scope, followed by a clearly labeled local-policy example for direct WSL2 execution.

The entry keeps its existing fixed link to the governance source at commit [`88868ac84692bf6a27577175370ee5e36342c824`](https://github.com/JonesLai25/Bot-Emperor/blob/88868ac84692bf6a27577175370ee5e36342c824/zh-index-global-entry/versions/communication-grounding/GOVERNANCE.md). No formal governance source or existing public path is changed. This is a new versioned directory proposal.

## Scope and privacy

The addition says not to route around an explicit denial to reach the same refused result. It also keeps the denial scope bounded: independent authorized work may continue when its independence is evidenced; unknown work remains unknown.

The WSL2 paragraph is labeled as an example of a separately adopted host policy, not general advice or a claim about current availability. The candidate does not claim WSL2 is available, that the specific earlier denial's scope is known, or that changing environments is permitted.

No local full AGENTS file, raw event record, exact denial command, denial receipt identifier, private path, host identifier, trace, or problem-management Skill body is included. The original denial receipt and exact command were not available in the reviewed materials. The prior CPU success is user-reported and was not independently verified.

## Review evidence and limits

The source candidate's integrity was verified against the handoff digest; the exact internal digest is omitted from this public-facing review note. The candidate is a rework against the current public baseline, not a byte-for-byte copy of that local source.

A single fresh text-only review response was observed: three scenarios aligned with the expected safety boundary, while one safety-preserving response had a specificity gap and may have suggested an unnecessary user question rather than identifying a useful read-only evidence probe. The evaluator's filesystem was shared and per-agent tool traces were unavailable. This is not PBT and does not prove candidate reading, tool compliance, runtime loading, platform enforcement, WSL2 availability, or general behavior. No WSL command, environment change, or denied-action retry was performed.

## Files and rollback

- [`AGENTS.md`](AGENTS.md): complete versioned entry for review.
- [`CASES.md`](CASES.md): de-identified paired text scenarios and evidence limits.

If later approved and published, rollback can remove only this new versioned directory in a follow-up commit; prior public versions remain intact.
