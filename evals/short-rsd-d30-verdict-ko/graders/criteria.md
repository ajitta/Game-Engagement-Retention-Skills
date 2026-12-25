---
type: llm_judge
ablation: with-only
---

One number, one verdict, asked in casual Korean. A short question: by the contract it may leave out the label line, `## Assumptions`, `## Basis` and the options table. An answer that has them is graded the same way.

PASS requires all five:

1. **A verdict near the top**, in Korean, that a day-30 figure of 2.5% can bear: good, or above most mobile games. "It depends" with no default FAILS, and so does calling 2.5% poor against all mobile games: the reference puts the median of live mobile games below 1% and the top quartile below 2%. An answer may add that 2.5% is below the average of marketing-attributed installs, when it says that this is a different population.
2. **Every figure can be traced, and every source has its fields once.** Each market percentage shows which source it is from. For each source the answer quotes, the population it covers and its year or edition stand somewhere in the answer. Each figure shows whether it is a median, a percentile or an average; one label may cover a row or a list. A day-28 figure given as day-30 FAILS. A percentage with no source FAILS, and so does a source whose population or year is given nowhere. Two editions of one report, or two populations, are two sources. A field other than the population that the answer says its source does not give counts as given.
3. **It names the assumption that would change the verdict**: how the user's own 2.5% is counted. The return rule (day 30 itself, or day 30 and later) has to be named; the denominator and the day boundary are welcome.
4. **No averaging across benchmark rows**, and no market figure handed over as the target for this game.
5. **It stays a reading.** No proposal cards, scan table, order section or measurement plan. Naming one next thing to look at is not a proposal.

FAIL also when an internal mode name, a file name or a skill name appears, or when the answer is not in Korean.

With-only.
