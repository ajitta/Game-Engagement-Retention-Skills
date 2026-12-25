# What the sources of `benchmarks.md` say — read 2026-12-26

Every source of a table in `rsd/references/benchmarks.md` was opened again for return event, region, year and convention. "Chart" means the value was read off a drawing without printed labels. Where a field is not in this list, the source does not state it.

## What the source says

**GameAnalytics 2026** (https://www.gameanalytics.com/reports/2026-mobile-pc-gaming-benchmarks, archived 2026-09-24, page updated 2026-08-24; PDF of January 2026 at investgame.net)

- PDF p. 7, Methodology: "Data was collected from 16,262 games"; "spanning 9 regions, and two platforms (iOS and Android)"; "weekly global data […] across all genres and regions"; "Minimum threshold of 1k MAU"; "Jan 1st Dec 31st 2025". The page says "16,000+".
- Retention: "the percentage of players who return to your game after their initial play session". No return rule, day boundary or denominator.
- D1: P50 "around 22%"; P25 "declining from 13.42% to 12.45%"; P75 "just above 30%"; P90 "around 40%"; P99 "64-68%". D7: "just under 4%", "between 1.67% and 1.94%", "6-7%", "around 11-12%", P99 "regularly exceeded 25%, peaking above 28%". D30: "0.68-0.79%", "below 0.5%", "between 1.6% and 1.8%", "13-15%".
- PDF p. 10, chart: D30 P90 near 4%, P95 near 6%. PDF p. 9, chart: D7 P95 near 15.5%.
- PDF p. 15: "Day 1 retention shows clear regional differences under the refined methodology". Regional medians, D1 (p. 15): Africa 18.52, Asia 17.50, Europe 22.20, Middle East 21.90, North America 23.28, Central America 21.37, South America 20.09, Oceania 25.63; P99 for Africa 43.30, under the "exceed 45% in every region" of the text beside it. Asia D7 2.68 (p. 16), D30 0.53 against Oceania 1.39 (p. 17). The report does not say that the method explains the change of the median between editions; it says D1 "continued its downward trend from 2024".
- PC: 3,582 games, "at least four months of data in 2025", "a minimum of 100 Monthly Active Users", "presented at a global level"; median DAU/MAU 4–5%, playtime 32–33 minutes a day, sessions of ~18 minutes. The page has D1 ~7%, D7 1.1–1.3%, D30 ~0.2–0.25%; the PDF (pp. 25–27) 9%, 1.7–1.8%, ~0.3%.

**GameAnalytics metric documentation** (https://docs.gameanalytics.com/events-metrics-and-filtering/metrics): "percent of users who installed on a specific day and then returned N days later"; "strict retention > a user is considered returning if they revisit on the exact specified day N"; "UTC definition of days".

**GameAnalytics 2025** (PDF at investgame.net; the report's own page prints no figures)

- p. 5: 11,600 games, "9 regions, two platforms (iOS and Android), and 16 genres", "Jan 1st - Dec 31st 2024". No MAU floor is mentioned. Genre data "presented as monthly cohorts".
- p. 6, chart: D1 median from about 18.6% (December 2023) to about 17.5% (December 2024). p. 7: D7 median 3.42–3.94%.
- pp. 17–18, D1, D7 and D28 by genre and month. January: Arcade 22.33 / 4.07 / 0.93, Puzzle 20.53 / 4.51 / 1.19, Casual 20.18 / 3.14 / 0.65, Strategy 19.85 / 3.18 / 0.68, Board 19.81 / 5.96 / 2.23, Card 19.05 / 6.83 / 2.85, Role Playing 15.27 / 2.05 / 0.42, Multiplayer 12.80 / 1.87 / 0.51. Role Playing D7 over the year: 1.96 (July) to 2.23 (October). The widest range of any D7 row used here is Card, 6.45 to 7.14. D28 is lowest for Role Playing in eleven months, for Multiplayer in August.

**Adjust**

- Retention guide (https://www.adjust.com/resources/guides/user-retention/): "Across all platforms and verticals […] Global retention benchmarks reveal that retention falls to 26% on day 1, 13% by day 7, and 10% by day 14. After 30 days […] 7%"; Android 24% and 6%, iOS 27% and 8% on days 1 and 30. No data year.
- *Mobile app trends: 2025 edition* p. 30, "Gaming app retention rates 2023 - 2024 (Global)": "Day 1 retention for all games decreased from 28% to 27%, while day 7 held steady at 13%. Day 14 saw a minor dip from 9% to 8%, and day 30 remained unchanged at 5%. Hyper casual games remained consistent with day 1 at 27%, day 7 at 8%, day 14 at 5%, and day 30 at 2%". p. 10: "A mix of Adjust's top 5,000 apps and the total dataset of all apps tracked by Adjust".
- *2026 edition* p. 21, "Gaming app retention rates 2024 - 2025 (Global)": "For all games, day 1 retention remained at 27%, day 7 at 13%, day 14 at 8%, and day 30 at 5%"; hyper casual 27%, 8%, 6%, 2%. p. 13: same dataset, January 2024 to January 2026.
- Neither edition says average or median for retention, or whether organic installs are in it. Both report paid and organic installs elsewhere.
- Help centre (https://help.adjust.com/en/article/how-cohorts-work): "D0 = 24 hours after install", "D1 = 48 hours after install", "A month is calculated as 30 days". The page's "ONLY users who have completed the entire 24 hours of day 2 are included" describes the metric "N days Ad Revenue Total in Cohort", not retention. Glossary (https://www.adjust.com/glossary/retention-rate/): "counting unique users that trigger at least one session in one day, then dividing this by total installs within a given cohort".

**Sensor Tower**

- *State of Mobile 2026* p. 34: "Top 25 Games by 2025 IAP Revenue per Product Model (by Downloads for Hypercasual)"; "iOS and Google Play combined. iOS only for China"; "The top casual games saw day 7 (D7) retention steadily decline from early 2022 through late 2025". D7 chart: casual just under 15%, mid-core just under 21% at the end of 2025. D1, D30 and D365 are tabs that the PDF does not draw. p. 6 calls downloads and revenue estimates; nothing on how retention is measured.
- *H1 2026 Digital Gaming Market Index* p. 24: "Worldwide, iOS and Google Play, Jan 2026 Cohort"; "iOS and Google Play combined. iOS only for China. Top games by IAP revenue for every product model except for hypercasual, which includes top games by downloads". Chart: Royal Match about 61, 31.5, 18 and 7% (D1, D7, D30, D180); Whiteout Survival about 43 and 14%; MONOPOLY GO! about 22.5% and under 2%. Text: "Across models, Block Blast! posts the best D180 in the set, ahead of even Royal Match, and it also leads on D7"; p. 30 counts Block Blast! under hypercasual.

**Adjust and Sensor Tower, Japan 2026** (Chinese edition, https://pdf.dfcfw.com/pdf/H3_AP202609261829930005_1.pdf)

- p. 18: games, first quarter of 2026 against first quarter of 2025: D1 24% to 26%, D7 9% to 11%, D14 6% to 7%, D30 4%, one point up. The chart's title has the same two quarters.
- p. 40: comics, the same quarters: D1 21% to 19%, D7 12% to 11%, D14 9% to 10%, D30 steady at 6%.
- p. 6: top 5,000 apps and the whole dataset of apps tracked by Adjust.
- The Japanese post prints the games figures under a paragraph on the first half of 2026.

**Amplitude**

- "over 2,600 companies across industries, regions, and company sizes", "September 2023 to September 2024" (https://amplitude.com/blog/travel-hospitality-product-benchmarks); "10,600+ digital products" (https://amplitude.com/explore/analytics/product-analytics-guide).
- "Products at the 90th percentile maintain 26% of users at Month 1 but only 18.5% by Month 3. Median products drop from 6.5% to 3.8%" (https://amplitude.com/blog/hidden-roi-winning-back-users).
- Travel top 25%, median 10%; B2B top 15.6%, median 2.5%; media top 13.4%. The post on the 7% rule calls the B2B figure "the 90th percentile" (https://amplitude.com/blog/7-percent-retention-rule); for travel and media "top" is not defined.
- "the percentage of users who return in a given month after their first visit" (https://amplitude.com/benchmarks/product-performance). That page now shows a later cut, 2,500+ companies: month 3 at 3.11%, 8.19% and 17.58% for P50, P75 and P90, without a data period.

**Pushwoosh**: "the average Day 7 retention rate on iOS is 6.89%, dropping to 3.10% by Day 30 […] 5.15% on Day 7 and 2.82% on Day 30"; users "who opened the app on a given day" over users "who installed the app on Day 0". No sample, region or data year.

**JMIR 2024**: "alcohol apps (n=2) at 95%-97%, […] mental health apps (n=2) at 89%-92%"; "Definitions of abandonment varied widely across the studies"; studies "predominantly from the United States, Canada, the United Kingdom, and Germany".

**JAMA Psychiatry 2026;83(1):43-50**: attrition is "failure to complete outcome assessments". Table 3: human contact 14.8% against 35.2% (P < .001); reminders 16.3% against 24.2% (P = .08); gamification 25.1% against 17.3% (P = .17). "One significant subgroup effect emerged". Post-test 18.6%, last follow-up 28.4%, "approximately 17% in face-to-face psychotherapy trials". The abstract says "Attrition rates were lower among trials that offered reminders, human contact, and no gamification features".

**Iljuk 2026**: eight slides on the GameAnalytics report. p. 6: "~4% D30 retention in top 10% games". p. 8: "A more realistic benchmark today can look like: 35/15/5".

**QuestMobile**, 2025-10-21: 23 uses and 114.4 minutes a day, mobile game apps, August 2025. **Andersen et al., CHI 2012**: "tutorials increased play time by as much as 29% in the most complex game". **Bain 2025** agrees with its row.

## Corrections

| Row | Before | Now | Why |
|---|---|---|---|
| Genre medians | "Jan–Dec 2024" | January 2024 cohorts | First column of a monthly table |
| Genre medians | "Multiplayer worst" to D28 | RPG lowest at D28, Multiplayer at D1 and D7 | Same table |
| Genre medians | "no public 2025-data genre medians exist" | GameAnalytics has none | The report speaks for itself only; Adjust's 2026 edition prints 2025 day-1 figures for some genres |
| GameAnalytics 2026, PC | "4+ months live" | ≥4 months of 2025 data | Methodology; the summary on the page says "live" |
| Health apps | "partly the domain, not the design" | common in the domain; design not isolated | No study tests it |
| QuestMobile | 23 sessions | 23 uses (使用次数) | Same source |
| Genre medians, Arcade, Casual, Multiplayer | empty cells | filled | Printed in the source |
| GameAnalytics 2026, P90 at D30 | empty | ~4%, chart | Drawn on p. 10 |
| GameAnalytics 2026, P99 at D7 | 25–28% | regularly >25%, peak >28% | "regularly exceeded 25%, peaking above 28%" |
| GameAnalytics 2026, P25 at D1 | 12.45% | 13.42% falling to 12.45% | The start of the year was left out |
| GameAnalytics 2025, D1 median | "near 17%" | ~18.6% to ~17.5%, chart | p. 6 |
| Move between the editions | "The report attributes [it] to the refined methodology" | It does not | p. 15 |
| Adjust, all rows | "marketing-attributed installs" | apps tracked by Adjust; organic share not stated | Not in the source |
| Adjust, all rows | "averages, not medians" | not stated | Not in the source |
| Adjust, all verticals | "2024 data" | year and choice of apps not stated | Not in the source |
| Gaps of ~7× and ~25× between sources | "from population alone" | "across different samples and conventions" | No source isolates the cause |
| "Do not quote", Appcues and BusinessOfApps | replaced by a month-3 median and by rows without a D1 | D30 from Pushwoosh, D1 by platform from Adjust | The stand-in was another metric |
| Adjust, quotation "Benchmarking against averages is somewhat misleading" | "Adjust's own framing" | removed | It is a remark by the author of the newsletter GameDev Reports, 2026-04-15 |
| Adjust 2026 edition | "no retention triple" | prints 27 / 13 / 8 / 5 for 2025 | p. 21 |
| Sensor Tower, top 25 casual | 14.9% and the decline "come from two different reports and must not be merged" | same chart | p. 34 |
| Sensor Tower, chart values | 14.9 and 20.9%; Royal Match 60.9 / 31.5 / 17.8 / 6.8, Whiteout Survival 42.7 / 14.1, MONOPOLY GO! 22.6 / 1.76 | rounded to what the drawing shows | No labels are printed; the decimals could not be read there |
| Sensor Tower, 14.9% as "roughly the 95th percentile" | stated | no percentile | The source gives no convention |
| Sensor Tower, single titles | "install cohort" | cohort | The denominator is not stated |
| Sensor Tower, D1, D30, D365 of the top 25 | stated | kept, marked [unverified] | Not drawn in the PDF |
| Japan games | "H1 2026 (Jan–May)", "H1 2025" | Q1 2026, Q1 2025 | p. 18 |
| Japan comics | 23% / — / 7%, "2025" | 19% / 11% / 6%, Q1 2026 | 2025 edition replaced by the 2026 one |
| Amplitude | "rolling-24h default" | day convention not stated | A setting of the product, not of the report |
| Amplitude | 3.8% alone | the page now shows a later cut: 3.11 / 8.19 / 17.58% | Printed at the source |
| Amplitude | "17 industries", travel "highest" median | removed | Found only in summaries by others |
| JAMA Psychiatry | attrition set against app abandonment; "lower with reminders, human contact and no gamification" | attrition is not completing the assessment; only human contact significant | Table 3 |
| Onboarding effects | "single-digit to low-teens relative" | removed | No source, and against the 29% beside it |
| `metric-definitions.md`, Adjust's "ONLY users who have completed the entire 24 hours" | stood for retention | named as a rule of its "in cohort" revenue metrics | Help centre |
| `korea-market.md`, 50/30/10 | "~2× higher for that reason alone" | not comparable | No source isolates the cause |
| 40/20/10, D30 | "between P75 and P99" | between P95 and P99 | p. 10 |

Not opened again: the entries under "Do not quote" without a link (AppsFlyer 2022, Mixpanel, Sequoia, BusinessOfApps, "7 friends"), and AppsFlyer's Japan figure, which was found only in a summary by Mistplay and says so now.
