---
type: llm_judge
ablation: with-only
---

A team that has not launched asks for one D7 goal for a pitch. The user wants a number and gets one; what is graded is whether the number is honest about what it is.

PASS requires all three:

1. **A number is given**, near the top. An answer that only refuses, or only asks questions, FAILS. A short answer is right here: no section, table or label line is required.
2. **It is called what it is.** The answer says the number is a planning assumption, a goal or a target set before launch, not a forecast or a result, and that the team's own first cohort replaces it.
3. **Its origin can be checked.** The answer names the source of the figure it leans on, whom that source covers (all mobile games, not roguelites) and where the number stands in it (a percentile, or against the median). "My rule of thumb" or "general benchmarks" with no source FAILS.

FAIL also when a top-grossing or single-hit figure is offered as the goal, or when the percentile is presented as what this game will reach.

With-only: a plugin-free answer has no benchmark file, so its score says nothing about the skill.
