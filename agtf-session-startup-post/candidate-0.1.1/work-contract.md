# AGTF Core — Task Work Contract Template

Status: `template` · version: `0.1.0` · no task is initialized by this file.

Copy this file for a real task. Replace placeholders only with observed requirements or explicit authorization. A completed contract does not itself grant authorization.

```yaml
schema_version: "0.1"
contract_version: "0.1.0"
status: draft # draft | ready | active | closed
package:
  version_label: "0.1.1"
  immutable_source_revision: null # e.g. a verified full commit ID; do not use a branch name alone.
  manifest_path: MANIFEST.sha256
  manifest_sha256: null # Record independently in the case-state copy or another trusted record.
objective: null
owner: null
executor: null
authorization:
  source: null
  scope: []
  expires_at: null
scope:
  included: []
  excluded: []
inputs: [] # Each fixed input should include a resolvable reference and hash where applicable.
outputs: []
allowed_paths: []
prohibited_paths: []
dependencies: []
acceptance:
  required: [] # Each criterion needs an observable method and pass condition.
  independent_review_required: null
stop_conditions: []
evidence:
  required: []
  refs: []
unknowns: []
```

Before marking the contract `ready`, resolve or explicitly accept every required unknown, confirm authorization and the responsible owner, and make acceptance observable. Never fill identifiers, dates, approvals, or evidence by example or guesswork.
