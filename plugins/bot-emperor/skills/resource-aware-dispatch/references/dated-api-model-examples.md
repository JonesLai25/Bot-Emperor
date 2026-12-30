# Dated model and API list-price examples (illustrative, not defaults)

Checked 2026-12-02 against the official OpenAI API pricing and model pages linked below. These are Standard, short-context text-token list prices per 1 million tokens, using uncached input and output tokens, in USD:

| Example task shape | Model ID | Input / MTok | Output / MTok | Basis for this example |
|---|---|---:|---:|---|
| High-difficulty reasoning or coding, when the task benefits from the stronger capability | `gpt-6.2-astra` | $8 | $40 | The model catalog describes Astra for complex reasoning and hardest projects. |
| Everyday work where a balance of capability and API list price is suitable | `gpt-6.2-sol` | $2 | $10 | The model catalog describes Sol for everyday work and agent workloads. |
| Focused, high-volume work that passes task-specific quality and safety checks | `gpt-6-luna` | $0.10 | $0.50 | The model catalog describes Luna for cost-sensitive, high-volume workloads. |

This table is a dated, task-shape illustration using equal token counts; it is not a general capability ranking, default assignment, prescribed model tier, or configuration for any particular user. It does not establish that a model is available in a given runtime or account, or authorized or suitable for a task. Assess capability, quality, data handling, tools, availability, authorization, and acceptance independently.

These are OpenAI API list prices only. They do not state Codex, ChatGPT, platform, subscription, or plan costs or entitlements; API list price is not a proxy for those charges. Actual model/backend route requires runtime evidence, and actual billed usage requires metering or a receipt. Keep those values `unknown` unless supported by evidence.

## Update procedure

Before using this example to make a real decision, recheck the official pages for the current model IDs, processing mode, context class, token units, currency, and rates. Update the checked date and the table together. If a current source no longer supports a value, replace it with `unknown` or remove the row; do not silently carry forward stale prices. Distinguish Standard from Batch, Flex, Fast, Ultrafast, caching, long-context, and regional processing prices.

## Official sources

- [OpenAI API pricing](https://developers.openai.com/api/docs/pricing) — Standard model prices and model/processing tables.
- [OpenAI API model catalog](https://developers.openai.com/api/docs/models) — model IDs and broad task descriptions.
- [GPT-6 Luna model page](https://developers.openai.com/api/docs/models/gpt-6-luna) — Luna pricing, token units, and model details.
