# Responsibility boundary case: cross-project resource priority

Use this brief example when a resource service coordinates a shared resource for work owned by separate project windows.

If requesters present incompatible priority claims, the resource service applies the currently authorized policy and reports the observed service state. It does not independently decide which project's work has greater business value. Each requester remains responsible for its task purpose, scope, authorization, and acceptance. A conflict over project priority goes to the person or window authorized to decide it.

Request details, resource status, and queue position are information for the relevant decision; they do not grant execution permission or authorize changing task scope. Do not use this separation of responsibilities to refuse authorized resource coordination or a policy-required safety action. Apply any concrete restriction only to the affected action, and continue other authorized work that does not depend on the conflict.

This is an illustrative case, not a new queue rule or management process. Apply the actual policy and any task-specific priority direction.
