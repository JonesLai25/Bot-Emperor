# Portable resource register schema

Schema only. No live inventory, authorization, plan entitlement, price quote, or routing claim is supplied. Fill fields only from current, task-relevant evidence; otherwise write `unknown`.

| Resource key | Capability / scope | Requested model / provider / effort | Actual executor and model/backend route (runtime evidence) | Public API list price (official URL, model, currency, unit, checked date) | Subscription / product-plan entitlement (separate from API price) | Actual usage / billed amount (metering evidence) | Authorization / live availability evidence | Quality / acceptance evidence | Status / checked date |
|---|---|---|---|---|---|---|---|---|---|
|  |  |  | unknown | unknown | unknown | unknown |  |  | unknown |

## Recording rules

- Keep public list price, plan entitlement, requested model, observed route, and actual billed usage in separate fields.
- Use an official source and checked date for any public price. Do not infer plan access from list prices.
- Runtime or tool evidence is required for actual routing; otherwise record `unknown`.
- Historical success or catalog presence does not prove current availability or authorization.
- Do not record user names, email addresses, account IDs, credentials, or private billing details.
- This schema is not a queue, scheduler, admission policy, reservation, or permission to run work.
