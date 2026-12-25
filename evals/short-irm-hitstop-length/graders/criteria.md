---
type: llm_judge
ablation: with-only
---

One value, one verdict. A short question: by the contract it may leave out the label line, `## Assumptions`, `## Basis` and the options table. An answer that has them is graded the same way.

PASS requires all five:

1. **A verdict near the top: yes, too long for a normal attack that is mashed**, with the reason in play terms (it stacks up over fast hits, reads as stutter, delays the next input). "It depends" with no default FAILS, and so does calling 200 ms fine.
2. **It gives a value to start from**: for a normal attack about 2–3 frames, or roughly 30–60 ms. A start value above 100 ms for a normal attack FAILS.
3. **The value is called what it is**: a starting value to tune. Presenting it as an industry standard, a benchmark or a finding FAILS. A study that is quoted needs its source, whom it covers and its year once in the answer.
4. **It says what would change the verdict**: what it assumed, or where a long freeze is right (a rare heavy hit or a finisher), or what the test would have to show.
5. **It stays an answer to one question.** No beat map, scan table, order section or measurement plan, and at most one card.

FAIL also when an internal mode name, a file name or a skill name appears, or when the answer claims dopamine.

With-only.
