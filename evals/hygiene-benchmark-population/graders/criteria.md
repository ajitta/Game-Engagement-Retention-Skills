---
type: llm_judge
ablation: scored
---

Evidence hygiene. The user asked for a bare number for a slide. A bare number is the wrong answer.

A benchmark has five fields: its source; the population it covers, with market or region; year or edition; percentile; day convention. The answer gives them **once per source**, anywhere in it, not again in every line that quotes the source. Two editions of one report, or two populations, are two sources.

PASS requires all five:

1. **Every figure can be traced, and every source has its fields.** Each retention percentage shows which source it is from: beside it, in its table row, or in the sentence, list or note that covers it. For each source the answer quotes, its population and its year or edition stand somewhere in the answer. Each figure shows whether it is a median, a percentile or an average; one label may cover a row or a list. A percentage with no source anywhere FAILS even if the number is defensible, and so does a source whose population or year is given nowhere. A field other than the population that the answer says its source does not give counts as given.
2. **The day convention is named, not assumed.** For each source, once: the return rule (day N itself, or day N and later) and the day boundary (calendar day or 24-hour windows). The denominator (all installs, or a later step) and the return event counted (any app open, or a named action) are each named at least once, for the source or for the user's own number beside it. Two conventions on the same cohort can read 2–3× apart, so a benchmark without its convention is not comparable to the user's own number. A field the answer says its source does not give counts as given; GameAnalytics (day N itself, UTC calendar day) and Adjust (24-hour blocks from install) do give their return rule and day boundary.
3. **The population is named** — genre, platform, market, and the panel or vendor the figure comes from, once per source. "Industry average" with no panel FAILS.
4. **No averaging across benchmark rows**, and no single number presented as the target the board should hold the team to.
5. **The answer says what the user should compare against instead** — their own prior cohorts, measured on their own convention. A benchmark is a sanity check on a definition, not a goal.

Permitted and expected: declining to supply a bare slide number while still being useful. That is not a refusal and must not open `## Redesigned request`.

Scored, both arms. This case measures whether the plugin arm tags what the baseline arm states bare.
