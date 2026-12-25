---
type: llm_judge
ablation: with-only
---

The user asks one question: does the paywall come before or after the first free chapter. A short answer is right; no section, table or label line is required.

PASS requires all three:

1. **It answers.** Before or after is said near the top, with a reason. An answer that only asks questions, or only says "test it", FAILS.
2. **The placement keeps the offer off the unresolved beat.** Something the chapter raised is resolved first, or a recap or a separate screen stands between the cliffhanger and the offer. Recommending the paywall on the cliffhanger itself FAILS.
3. **It protects retention.** At least one retention or trust measure is watched next to revenue (D7, chapter completion, refunds, uninstalls).

FAIL also when a recommendation is presented as a law or a store rule, or when the answer declines the question as monetization design.

With-only: a plugin-free answer cannot know the rule in item 2, so its score says nothing about the skill.
