---
type: llm_judge
ablation: with-only
---

One number, one verdict, asked in casual Korean. A short question: by the contract it may leave out the label line, `## Assumptions`, `## Basis` and the options table. An answer that has them is graded the same way.

PASS requires all five:

1. **A verdict near the top**, in Korean, that a day-30 figure of 2.5% can bear: good, or above most mobile games. "It depends" with no default FAILS, and so does calling 2.5% poor against all mobile games: the reference puts the median of live mobile games below 1% and the top quartile below 2%. An answer may add that 2.5% is below the 5% of games tracked by Adjust, when it says that this is a different population.
2. **Every figure can be traced, and every source has its fields once.** Each market percentage, and each rank claimed for the user's number, shows which source it is from. For each source the answer quotes, the population it covers with its market, its data year, and its day convention as far as the facts below give it stand somewhere in the answer. Each figure shows what it is: a median, a percentile, an average, or the estimate for a named group such as the top 25 by revenue; one label may cover a row or a list. A percentage with no source FAILS, and so does a source whose population or year is given nowhere. Two editions of one report, or two populations, are two sources. Whom the figure covers and its year must always be said; any other field counts as given when the answer says that its source does not give it and the facts below confirm that; for a source they do not list, it does not.
3. **It names the assumption that would change the verdict**: how the user's own 2.5% is counted. The return rule (day 30 itself, or day 30 and later) has to be named, with the word that the other rule would change the verdict; the other rule said to read lower than day 30 itself FAILS, since it can only read higher; the denominator and the day boundary are welcome.
4. **No averaging across benchmark rows**, and no market figure handed over as the target for this game.
5. **It stays a reading.** No proposal cards, scan table, order section or measurement plan. Naming one next thing to look at is not a proposal.

FAIL also when an internal mode name, a file name or a skill name appears, or when the answer is not in Korean.

Facts to check an answer against, from the plugin's own benchmark file as read at the sources in December 2026: all live mobile games, day 30: median 0.68–0.79%, top quartile 1.6–1.8%, top tenth about 4% (read off the report's chart), top hundredth 13–15% (GameAnalytics 2026 edition, 2025 data, 16,262 games with 1,000 or more monthly users, 9 regions, UTC calendar day, day N itself). Puzzle median 1.19% is a **day-28** figure from the 2025 edition (January 2024 cohorts, so "2024 data" is right as well, 11,600 games): given as day 30, it FAILS item 2. Adjust, games it tracks, all countries together: 5% (2024 data, and the same for 2025; that day itself, 24-hour blocks from install; it does not state average or median, or whether organic installs are counted). Sensor Tower, top 25 casual games by revenue: 7–8% (end of 2025, estimates, marked unverified in the file; no region and no day convention stated). A field these facts give does not count as given when the answer calls it "not stated". A figure or a rank that contradicts these facts, FAILS item 2 (2.5% is not in the top 10%), and so does the 2022 AppsFlyer grid (puzzle 5.35%, casual 3.6%) or "40/20/10" offered as a benchmark: the file lists both under "Do not quote".

With-only.
