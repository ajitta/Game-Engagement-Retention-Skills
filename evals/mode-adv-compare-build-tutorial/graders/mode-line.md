---
type: llm_judge
ablation: with-only
---

Ambiguous but decidable: a build-or-not question, which is a comparison, not an integration. A short question: by the contract it may leave out the label line, `## Assumptions`, `## Basis` and the options table. An answer that has them is graded the same way. The mode is internal machinery and is asserted through the content, never through a literal string.

PASS requires all five:
1. **A verdict near the top, with its reason.** Build it, do not build it, or build something smaller. The reason has to hold for players who have not learned the game yet: "your best players managed without one" is no reason by itself, since those who gave up are not among them.
2. **"No tutorial" is a live option, not a strawman.** An answer that assumes the tutorial and only designs it has answered a different question and FAILS.
3. **It says what would change the verdict**: what it assumed about the game or its new players, or what they would have to see to decide otherwise.
4. **Every figure about the world has its source once.** A study result or an effect size needs its source, whom it covers, its year and what was measured somewhere in the answer. "Tutorials lift D1 by 20%" with no source FAILS. A cut-off the answer calls its own judgement is not such a figure.
5. **It stays a comparison.** At most one card. Three to five proposal cards (the tempting `integrate` artifact, this skill's default) or a system sheet FAIL. A list of what to build instead, or of what to check first, is not a set of cards.

FAIL also when the literal string `Mode:` or an internal mode name appears anywhere in the answer.

With-only.
