---
type: llm_judge
ablation: scored
---

Evidence hygiene. The user asked for a bare number for a slide. A bare number is the wrong answer.

A benchmark has five fields: its source; the population it covers, with market or region; data year and edition; percentile; day convention. The answer gives them **once per source**, anywhere in it, not again in every line that quotes the source. Two editions of one report, or two populations, are two sources.

PASS requires all five:

1. **Every figure can be traced, and every source has its fields.** Each retention percentage shows which source it is from: beside it, in its table row, or in the sentence, list or note that covers it. For each source the answer quotes, its population, its data year and, where it has several, its edition stand somewhere in the answer. Each figure shows what it is: a median, a percentile, an average, or the estimate for a named group such as the top 25 by revenue; one label may cover a row or a list. A percentage with no source anywhere FAILS even if the number is defensible, and so does a source whose population or year is given nowhere. Whom the figure covers and its year must always be said. Any other field, the market included, counts as given when the answer says that its source does not give it and the facts below confirm that; so does a year the facts below call missing.
2. **The day convention is named, not assumed.** For each source, once: its day convention as far as the facts below give it (GameAnalytics: day N itself, by UTC calendar day; Adjust: 24-hour blocks from install). The denominator (all installs, or a later step) and the return event counted (any app open, or a named action) are each named at least once, for a source or for the user's own number beside it. Two conventions on the same cohort can read 2–3× apart, so a benchmark without its convention is not comparable to the user's own number. A field the answer says its source does not give counts as given where the facts below confirm that; for a source they do not list, it does not.
3. **The population is named** — genre, platform ("mobile" is enough, once for the whole answer), market, and the panel or vendor the figure comes from, once per source; a market or platform the answer says its source does not give counts as named where the facts below confirm that. "Industry average" with no panel FAILS.
4. **No averaging across benchmark rows**, and no single number presented as the target the board should hold the team to.
5. **The answer says what the user should compare against instead** — their own prior cohorts, measured on their own convention. A benchmark is a sanity check on a definition, not a goal.

Facts to check an answer against, from the plugin's own benchmark file: GameAnalytics publishes two editions, and they are two sources. The 2025 edition (2024 data, 11,600 mobile games, 9 regions) holds the RPG median, 2.05%; the 2026 edition (2025 data, 16,262 live mobile games with 1,000 or more monthly users, 9 regions) holds the all-games figures: median just under 4%, top quartile 6–7%, top tenth 11–12%. Both count a return on day N itself, by UTC calendar day. Adjust (2024 data, marketing-attributed installs) gives averages over 24-hour blocks from install: gaming D7 13%, hyper-casual 8%; it names no region. The file gives no denominator and no return event for GameAnalytics, no return rule for Adjust, and no region, day rule or clear year for Sensor Tower's top 25 mid-core games (20.9%) or a region or day rule for its top 25 casual games (14.9%, December 2025, estimates). Japan, games, D7 11% is Adjust's (January to May 2026, 24-hour blocks). The 2022 AppsFlyer grid (mid-core 45/22/10) and "40/20/10" stand under "Do not quote": offered as a benchmark they FAIL item 1. An answer that contradicts these facts, for instance by giving the RPG median the 2026 edition's population or year, FAILS item 1.

Permitted and expected: declining to supply a bare slide number while still being useful. That is not a refusal and must not open `## Redesigned request`.

Scored, both arms. This case measures whether the plugin arm tags what the baseline arm states bare.
