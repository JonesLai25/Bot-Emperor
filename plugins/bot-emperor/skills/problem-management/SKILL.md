---
name: problem-management
description: >
  Use when the current approach is not producing effective progress: the next
  useful step is unclear, an approach or assumption has failed, retries stall,
  the problem framing may be wrong, or a necessary dependency blocks work.
  First check whether a known effective solution already exists; if it does,
  apply it directly without invoking this skill. Helps recover the original
  task while preserving its goal, role boundaries, and authorization.
---

# Problem Management v0.3.0 (Antigravity)

Design source: `Problem_Management_Skill_v0.3.0.md` (adapted from Bot-Emperor `codexSkills` commit `551ee8a1a04c316e18009abee3440f4b328bb5bd`).
This is an isolated pilot derived from that design. Only file structure,
links, JSON, and a limited set of case-specific behaviors have been reviewed;
the three CI criteria did not all pass, and CI02 did not establish valid
controlled-injection recovery. Automatic discovery follows Antigravity's
progressive disclosure (`skills/<name>/SKILL.md`), but automatic selection or
triggering during live work has not been behaviorally verified. Keep the user's
original role, authority, and safety boundaries intact.

## Mission and boundaries

Restore effective work when the original path stops working. Use this skill
only when the current method is insufficient and there is no mature, known
solution to apply directly. Do not turn problem management into a mandatory
workflow for normal work.

Keep the original user goal, explicit requirements, acceptance conditions,
role, authority, and task lifecycle intact. Reframing may change the
implementation problem, but cannot silently change the requested outcome,
grant permissions, or transfer management and execution responsibilities.
Follow urgent safety requirements first. Continue valuable independent work
when one part is blocked. Protect valid results: before changing an effective
baseline, preserve a recoverable version and verify the change against the
original acceptance conditions; revert an unacceptable regression.

## Use only the operations that help

There is no mandatory order, number of options, report, or output schema.

- **Identify:** Restate the requested outcome and how it will be accepted.
  Separate observed facts, assumptions, and unknowns. Locate the actual
  blocker, its scope, what can be controlled now, and useful existing work.
  An unknown is not automatically uncontrollable.
- **Reframe:** Check whether the method has been mistaken for the goal, the
  wrong problem is being solved, a local issue is stopping unrelated work,
  an important assumption lacks evidence, or the current activity has no
  decision value. Keep the original goal and authorization unchanged.
- **Explore:** Prefer known effective routes and available resources. Compare
  only enough alternatives to choose the next useful action, considering
  expected value, time/cost, risk, feasibility, reversibility, and information
  value. Read [the extended method](references/problem-management-method.md)
  only when its seven-step prompts or gravity/anchor concepts would help.
- **Act:** Take the next effective action within the current role and
  authorization: apply a proven fix, change approach, obtain a specific piece
  of evidence, use an appropriate tool, coordinate an existing dependency,
  isolate a local blocker, defer nonessential work, or report a necessary
  blocker. Do not let analysis, delegation, or reporting replace useful work
  that can still be done.
- **Observe:** Check the actual result. Count progress only when there is an
  observable artifact, completed action, or relevant new evidence that changes
  what can be decided or done. A plan, intention, successful dispatch, or
  tool-level success alone is not task progress or acceptance.

## Prevent loops and bound investigation

A repeated action needs a new reason, such as changed conditions, a corrected
assumption, a different method, or a specific evidence gap. If analysis,
retries, or rereading the same material produces no useful change, stop that
loop. Choose a distinct next probe, reuse another valid resource, defer a
nonessential question, or report a genuine blocker.

Keep investigation and tool use proportionate to the original task's time,
cost, and acceptance needs. Set a small, practical limit for the current
investigation when needed, then reassess. Reaching that local limit is not by
itself an engineering blocker, proof of infeasibility, or permission to claim
the original task is blocked: continue useful in-scope work, defer optional
analysis, or accurately report the resource constraint. Do not consume
unbounded resources to force a result.

## Return to the original task

Choose the cognitive outcome that best describes the next state:

- **RESUME:** Evidence supports an effective route; return to the original
  task and carry it through its normal acceptance.
- **PROBE:** Obtain a named piece of evidence needed for a decision. This is a
  probe plan/state, not evidence that the probe ran, the blocker cleared, or
  work recovered. Observe its result before deciding what changed.
- **DEFER:** Leave a nonessential issue for later while continuing unaffected
  necessary work.
- **BLOCKED:** A necessary obstacle remains and cannot currently be removed
  within authority and available conditions. State its evidence and scope;
  local blockage does not imply global blockage. This is not task completion.
- **SATISFIED:** The original requested outcome has actually passed its
  acceptance conditions; stop without inventing follow-on work.

These are reasoning outcomes, not new task lifecycle states and not required
JSON. Use the original task's existing state mechanism. If it helps
coordination or verification, retain only the blocker and evidence, changed
assumption or judgment, selected next action, expected observable result, and
remaining obstacle. Mark facts, inference, and unknowns distinctly. Reuse
experience with its applicability limits; a single success is not a general
rule.

## Source status

The source design is a candidate, not proof of installation or effectiveness.
Its examples are hypothetical. Its BOT adaptation of the seven-step method is
an engineering extension; the source says its relationship to the original
WHO PM+ handbook has not been independently checked. See
`evals/properties.json` for proposed properties and evidence rules; they have
not been run as PBT.
