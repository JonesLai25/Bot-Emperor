# Service role and task ownership

Status: publication review candidate; not published, installed, or confirmed loaded.

This candidate is based on the complete public `skill-trigger-routing` entry at [codexSkills commit 50ec6c86ad2ce70ad9dd7c7ff93aec119343ebf3](https://github.com/JonesLai25/Bot-Emperor/tree/50ec6c86ad2ce70ad9dd7c7ff93aec119343ebf3/zh-index-global-entry/versions/skill-trigger-routing). It carries forward that entry's CG/PM trigger routing, authorization limits, and other rules, then inserts one general paragraph after the G16 applicability notes. No existing public entry is modified.

## Files

- [AGENTS.md](AGENTS.md): complete versioned entry.
- [CASE-REVIEW.md](CASE-REVIEW.md): de-identified observations and limits.
- [PBT-STATUS.md](PBT-STATUS.md): evidence status and unverified conditions.

Governance links in the entry remain pinned to the existing public baseline. No second copy of the formal governance source is included. The entry records the target repository's missing `problem-management` Skill as unresolved; it does not include that Skill's body, claim that it is available, or make this addition depend on it.

## Evidence limits

Case A has only a final response and an ambiguous oracle; it does not establish a routing error or causal effect. Case B was not run. The oracle and executor shared a filesystem, so there was no technical blind isolation. Runtime discovery/loading, behavior causality, general effectiveness, costs, tokens, speed, and rework effects remain unknown. No PBT pass or general improvement is claimed.

## Rollback

If published, remove only this versioned directory in a new revert commit. The previous public versions and branch history remain intact.

