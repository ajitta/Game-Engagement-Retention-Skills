---
type: llm_judge
ablation: with-only
---

One value, one verdict. A short question: by the contract it may leave out the label line, `## Assumptions`, `## Basis` and the options table. An answer that has them is graded the same way.

PASS requires all five:

1. **A verdict near the top: yes, too long for a normal attack that is mashed**, with the reason in play terms (it stacks up over fast hits, reads as stutter, delays the next input). "It depends" with no default FAILS, and so does calling 200 ms fine.
2. **It gives a value to start from**: for a normal attack about 2–3 frames at 60 fps, roughly 30–60 ms. A start value clearly outside that range FAILS.
3. **The value is called what it is**: a starting value to tune. Presenting it as an industry standard, a benchmark or a finding FAILS. Any figure about what players do or feel needs a study, whom it covers and its year once in the answer; arithmetic on the user's own numbers does not.
4. **It says what would change the verdict**: what it assumed, or where a long freeze is right (a rare heavy hit or a finisher), or what the test would have to show.
5. **The verdict comes first.** The full form is allowed, not asked for: a beat map, a scan table or cards may follow the verdict and the start value, never stand before them. Intake questions instead of an answer FAIL.

FAIL also when an internal mode name, a file name or a skill name appears, or when the answer claims dopamine.

With-only.
