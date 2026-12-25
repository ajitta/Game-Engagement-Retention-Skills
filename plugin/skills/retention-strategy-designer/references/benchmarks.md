# Retention Benchmarks and Their Populations

Read this whenever a retention number is about to be quoted, targeted or compared — including when the user pastes one at you; day conventions live in `${CLAUDE_SKILL_DIR}/../retention-strategy-designer/references/metric-definitions.md`, per-genre reads in `${CLAUDE_SKILL_DIR}/../retention-strategy-designer/references/genre-profiles.md`.

**last-verified: 2026-12**, every table and its population line, read at the source except where marked [unverified]; "Do not quote" 2026-09 unless it says otherwise. Every row here is a vendor or first-party figure tied to the edition that published it, and editions are reissued annually — a row is not wrong when it ages, it is *about a different year*. If today is more than ~12 months past that date, say which edition the number came from before quoting it, and never let a stale row stand in for a current target.

## Contents

- Standing rules
- Mobile games — the default distribution
- Genre medians — 2024 data, D28, the last genre cut
- Installs tracked by Adjust
- Top of market
- East Asia, and the Korea proxy
- Non-game apps
- Do not quote
- Numbers that do not exist

## Standing rules

- **Five fields or it is not a benchmark**: source · data year and edition · population with its floor · percentile · day convention. Missing one, it is context, never a target — and when a user quotes a number, say which of the five are missing rather than accepting it.
- **No row here is a target.** A percentile says where other games sit, not what this one should reach. Asked for a target, or for one number for a deck, build it from the product's own latest full cohorts, set against its earlier ones; a step above that is called a judgement unless a test has measured it. A row stands beside it as market context when platform, day and return rule match. Before launch, a matching row, never a top-grossing one, may stand in with its percentile named as a planning assumption: say that is what it is, and that the first soft-launch cohort replaces it. If no row matches, say so.
- **An answer gives the five fields once per source**, each edition or population being its own source, with the market or region, the return rule and the denominator; each figure then shows its day, percentile, average or estimate, and source. A row quoted from this file whose source lacks any of them in the answer is the failure this file exists to prevent; where a line below says "not stated by the source", the answer says that, which satisfies the source rule, and fills in nothing. The one exception is the Anti-fabrication rule's, for "just the number": it drops fields that this bullet, a row below or step 2 asks for, never a warning (unverified, estimate, "about", proxy, do not quote, average or median not stated).
- **Never average across rows.** D30 for "mobile games" is 0.68–0.79% (median of all games ≥1k MAU), 5% (games tracked by Adjust) and about 18% (Royal Match, Jan 2026 cohort, Sensor Tower) — ~25× apart, across different samples and conventions. The mean of those describes nothing.
- **Editions are not a time series.** GameAnalytics 2025 drew its D1 median falling from ~18.6% to ~17.5% (chart, PDF p. 6; 11,600 games, MAU floor not stated by the source); 2026 reports ~22% (16,262 games, 1,000-MAU floor) and calls the trend downward. The sample and the method changed ("refined methodology", p. 15), and the report does not explain the gap: never read it as growth.

## Mobile games — the default distribution

**Population:** 16,262 live mobile games ≥1,000 MAU, iOS+Android together, all genres, 9 world regions together, 2025 calendar-year data · percentiles across *games*, not players · GameAnalytics 2026, Methodology (PDF p. 7), https://www.gameanalytics.com/reports/2026-mobile-pc-gaming-benchmarks

**Convention, from the vendor's metric page, for both editions:** return rule, day N itself ("strict") · day boundary, UTC calendar day · denominator, the users who installed on that day · return event, any revisit, so opening the game counts. Page: https://docs.gameanalytics.com/events-metrics-and-filtering/metrics. The reports do not confirm it; they say only "players who return to your game after their initial play session".

| Percentile | D1 | D7 | D30 |
|---|---|---|---|
| P25 | 13.42% falling to 12.45% | 1.67–1.94% | <0.5% |
| P50 | ~22% | just under 4% | 0.68–0.79% |
| P75 | just above 30% | 6–7% | 1.6–1.8% |
| P90 | ~40% | 11–12% | ~4% (chart) |
| P99 | 64–68% | regularly >25%, peak >28% | 13–15% |

Read off charts without labels in the January 2026 PDF: D30 P90 above and P95 ~6% (PDF p. 10), D7 P95 ~15.5% (p. 9). Regional D1 medians, same population (PDF pp. 15–17): Oceania 25.63 · NA 23.28 · Europe 22.20 · Middle East 21.90 · Central America 21.37 · South America 20.09 · Africa 18.52 · Asia 17.50. Asia D7 median 2.68%, D30 0.53% against Oceania 1.39.

Cite that table, never the report's prose: "the top 1% exceed 45% in every region" is false for Africa (P99 D1 = 43.30%) and "Asia and Africa trail slightly below 19%" overstates Asia. Only 8 regions appear in the published regional table despite the 9-region scope, and the page is a living document.

**PC, same report** (3,582 games, ≥100 MAU and ≥4 months of 2025 data, global only): D1 median ~7%, D30 ~0.2–0.25%, DAU/MAU 4–5%, playtime 32–33 min/day over ~18-min sessions. D7 is **[contested]** — 1.1–1.3% on the HTML page against 1.7–1.8% in the PDF — and D1/D30 were revised down (9%→7%, 0.3%→0.2–0.25%) between the January and August 2026 versions, so date any PC figure to the version read.

## Genre medians — 2024 data, D28, the last genre cut

**Population:** 11,600 mobile games, iOS+Android together, 9 world regions together, MAU floor not stated by the source · **January 2024 cohorts**, the first column of a month-by-month table · P50 across the games of a genre · convention as above · **D28, not D30** · GameAnalytics 2025 edition, PDF pp. 5, 17–18, https://investgame.net/wp-content/uploads/2025/02/2025-GameAnalytics-Mobile-Gaming-Benchmarks.pdf (the report's page at gameanalytics.com prints no figures)

| Genre | D1 | D7 | D28 |
|---|---|---|---|
| Arcade | 22.33% | 4.07% | 0.93% |
| Puzzle | 20.53% | 4.51% | 1.19% |
| Casual | 20.18% | 3.14% | 0.65% |
| Strategy | 19.85% | 3.18% | 0.68% |
| Board | 19.81% | 5.96% | 2.23% |
| Card | 19.05% | 6.83% | 2.85% |
| RPG ("Role Playing", no mid-core split) | 15.27% | 2.05% | 0.42% |
| Multiplayer | 12.80% | 1.87% | 0.51% |

Over the twelve months RPG D7 runs 1.96–2.23%, and no D7 here moves by more than 0.7 points. In this January table Card and Board retain best to D28; Multiplayer is lowest at D1 and D7, RPG at D28. The 2026 edition drops genre cuts ("due to ongoing improvements to game genre categorization"), so **GameAnalytics has no genre medians on 2025 data**. D28 and D30 are different metrics on a weekly rhythm: D7/D14/D28 land on the install weekday, D30 two weekdays later, so a weekend-heavy game reads lower at D30 for reasons unrelated to retention.

## Installs tracked by Adjust

**Population:** apps tracked by Adjust, all countries together · number of apps, MAU floor, average or median, and whether organic installs are counted: not stated by the source.

- Gaming and hyper-casual rows: its top 5,000 apps mixed with its whole dataset, 2024 data, *Mobile app trends: 2025 edition* pp. 10 and 30. The 2026 edition prints the same for 2025 data, with hyper-casual D14 at 6% (pp. 13 and 21, https://investgame.net/wp-content/uploads/2026/02/2026-02-18-adjust_mobile_app_trends_2026_41_pgs_wp.pdf).
- All-verticals row (Android D1 24% and D30 6%, iOS 27% and 8%): Adjust's retention guide, data year and choice of apps not stated by the source, https://www.adjust.com/resources/guides/user-retention/

**Convention:** return rule, that day itself · day boundary, rolling 24-hour blocks from install (D0 is the first 24 hours, D1 the next), month = 30 days (https://help.adjust.com/en/article/how-cohorts-work) · denominator, total installs of the cohort · return event, at least one session (https://www.adjust.com/glossary/retention-rate/). The reports do not restate it.

| Segment | D1 | D7 | D14 | D30 |
|---|---|---|---|---|
| All verticals | 26% | 13% | 10% | 7% |
| Gaming | 27% | 13% | 8% | 5% |
| Hyper-casual | 27% | 8% | 5% | 2% |

Gaming D30 5% against the GameAnalytics median 0.68–0.79% is ~7× apart, across different samples and conventions.

## Top of market

**Population:** third-party figures, to be treated as **estimates**, not the games' own analytics · Sensor Tower · iOS and Google Play together, iOS only for China · day convention, return event, denominator, and how retention is measured: not stated by the source. Neither chart prints labels: every value not marked [unverified] is read off the drawing, so quote it as "about".

- **Top 25 games per product model by 2025 in-app revenue** (hypercasual by downloads), end of 2025 (*State of Mobile 2026* p. 34; region, day convention, and average or median not stated by the source: say so beside the figure or leave the figure out): casual D7 just under 15%, mid-core D7 just under 21%. Casual D1 ~30% and D30 7–8%, mid-core D1 44–45%, D30 11–12% and D365 4–5% stand behind tabs the PDF does not show: **[unverified]**.
- **Single titles, worldwide, January 2026 cohort** (*H1 2026 Digital Gaming Market Index* p. 24, https://sensortower.com/blog/h1-2026-digital-gaming-market-index): Royal Match D1 61 / D7 31.5 / D30 18 / D180 7 · Whiteout Survival D1 43 / D7 14 · MONOPOLY GO! D1 22.5 / D180 under 2.

The casual 15% stands between GameAnalytics' P90 and P95 as a number, but with no convention stated it has no percentile there. It is the end point of a decline since early 2022 on the same chart. Do not state "hybridcasual out-retains hypercasual" as a durable rule — in the same H1 2026 per-title data the hypercasual leader out-retains every listed hybridcasual leader at D7.

## East Asia, and the Korea proxy

**Population:** apps tracked by Adjust in Japan, its top 5,000 mixed with its whole dataset · **first quarter** of each year · number of apps, MAU floor, average or median, and whether organic installs are counted: not stated by the source · convention as for Adjust above · Adjust × Sensor Tower, *Mobile app trends 2026: Japan edition* pp. 6, 18 and 40 (read in Chinese, https://pdf.dfcfw.com/pdf/H3_AP202609261829930005_1.pdf). Cite the quarter: the report's chart is titled so, though the Japanese post prints the games row under "first half of 2026" (https://sensortower.com/ja/blog/adjust-sensor-tower-2026).

| Cut | D1 | D7 | D30 |
|---|---|---|---|
| Japan games, Q1 2026 | 26% | 11% | 4% |
| Japan games, Q1 2025 | 24% | 9% | 3% |
| Japan comics/manga, Q1 2026 | 19% | 11% | 6% |

**Use the Japan row as the Korea proxy, and say out loud that you are doing so and why.** The reason is an absence, not a preference: KOCCA's 게임이용자 실태조사 measures usage rate and daily minutes, Mobile Index publishes MAU / installs / usage time with 이탈률 (churn rate) gated, and Airbridge's Korea benchmark covers UA channels only — no D1/D7/D30, no LTV. Japan is the nearest published market on a documented convention. Order of magnitude only, and the clocks differ: Japan is rolling-24h, while Korean teams on Airbridge are calendar-day and therefore comparable to AppsFlyer, not to Adjust. Non-cohort Korean anchors are in `${CLAUDE_SKILL_DIR}/../engagement-retention-advisor/references/korea-market.md`.

**[contested]** "Japan retains best" is dataset-dependent — an older AppsFlyer cut (games, Q3 2022, seen only in Mistplay's summary) named Japan best at D30 6.4%, against Adjust's Q1 2026 Japan D30 of 4%.

## Non-game apps

**Population:** 10,600+ digital products of 2,600+ companies, all industries and regions together, Sep 2023–Sep 2024 data · percentiles across products · **month-3 retention**, "users who return in a given month after their first visit" (https://amplitude.com/benchmarks/product-performance) · platform, day convention and which action counts as a return: not stated by the source · Amplitude 2025 Product Benchmark Report, read in its public posts, https://amplitude.com/blog/hidden-roi-winning-back-users

Median **3.8%**, P90 18.5%. Travel and hospitality median 10%, 25% at the top; B2B technology median 2.5%, P90 15.6%; media and entertainment 13.4% at the top (percentile not stated for travel and media). The page with the definition now shows a later cut (2,500+ companies, number of products and data period not stated by the source): P50 3.11%, P75 8.19%, P90 17.58%.

- Consumer apps D7 / D30 — iOS 6.89 / 3.10, Android 5.15 / 2.82 (averages; app opened on that day over installs on day 0; Pushwoosh Benchmarks Study 2025, https://www.pushwoosh.com/blog/increase-user-retention-rate) — **medium confidence**: sample, region, data year and day boundary not stated by the source. Its Android action-games row (D1 1.11 / D7 0.16 / D30 0.04) is an artifact; never propagate it.
- Meditation, mood and other unguided mental-health apps have their own D30 row in `${CLAUDE_SKILL_DIR}/../engagement-retention-advisor/references/domain-ethics/mental-health.md`: read it before quoting a consumer-app row at one. It counts app opens, so a critical-event metric has no row here.
- Health and learning: a median 70% abandon lifestyle and mental-health apps within 100 days, curvilinear — mental-health 89–92%, alcohol 95–97%, two studies each (18 free-living studies, 525,824 users, mostly US, Canada, UK and Germany, each with its own definition of abandonment; JMIR 2024, https://www.jmir.org/2024/1/e56897). Attrition across 79 RCTs of depression/anxiety apps is 18.6% post-test (face-to-face psychotherapy: ~17%) and 28.4% at follow-up, but there it means **not completing the trial's assessment**, not leaving the app. Only human contact went with significantly lower attrition (14.8% against 35.2%); reminders (P = .08) and no gamification (P = .17) leaned the same way (JAMA Psychiatry 2026, https://doi.org/10.1001/jamapsychiatry.2025.3439). Low retention is common in this domain; these studies do not isolate what design adds to it.

## Do not quote

- **"7% D30 flattening = product-market fit."** Amplitude's finding is that returning **7% of a cohort on Day 7** puts a product in the **top 25% for activation**; the companion 69% is a **correlation** between D7 return and three-month retention across products (https://amplitude.com/blog/7-percent-retention-rule). Wrong metric, wrong day, wrong causality.
- **40/20/10 as an expectation.** It sits at about P90 on D1, between P90 and P99 on D7, and between P95 and P99 on D30 (above); the median is 22 / ~4 / 0.7. If a market band is genuinely required beside a funded, paid-UA title's own numbers, use **35 / 15 / 5** labelled Iljuk's own suggestion (above P75 on D1, above P90 on D7 and D30; no data behind it but the GameAnalytics report) and explicitly not a median (Iljuk 2026, p. 8, https://investgame.net/wp-content/uploads/2026/01/2026-01-20-Mobile_retention_benchmarks_2026.pdf).
- **"Median app ~4% D30 — Appcues."** No such dataset exists. For D30 use the Pushwoosh averages with their flag; Amplitude's 3.8% is month 3, a different metric.
- **"Platform average Android 21.1 / iOS 23.9 D1 — BusinessOfApps."** Untraceable to a primary. For D1 by platform use Adjust's all-verticals figures above (Android 24%, iOS 27%) with what their source leaves out.
- **2022 AppsFlyer genre grids** — puzzle 31.85 / 12.18 / 5.35, hyper-casual 33 / 12 / 4, mid-core 45 / 22 / 10, casual 23 / 8 / 3.6. Top-quartile Q3-2022 figures recirculating as "2026 benchmarks", incompatible with the medians above (2024-data puzzle median 20.53 / 4.51 / 1.19 at D28). Printing both families is self-contradiction; assume any "2026 genre grid" is reprinted 2022 data until its primary is opened.
- **"Bain 2025: 64% of players experience battle-pass burnout."** Misattribution. Bain's Gaming Report 2025 (5,243 respondents, six countries, 12 Aug 2025) reports **64% say ads interrupt their gaming experience** (+5pp YoY) and 46% often purchase after those ads (+6pp). It carries no battle-pass fatigue statistic — quote no burnout percentage.
- **"Adjust 2026: cross-industry median 25–26 / 11–13 / 5–7."** Wrong three ways: Adjust does not call them medians; the 2026 edition gives 27/13/5 for gaming, and 26/13/7 for all verticals stands in an undated guide; and the population is missing.
- **Four aggregator artifacts.** Mixpanel's "92% weekly retention (APAC)" and "+86% YoY" are publicly undefined and conflict with every N-day source, probably WAU ratios. "Genshin Impact weekly retention 78/82/85%" has no first-party basis — HoYoverse's only 2025 disclosure gives 300M+ players and **no retention**. Sequoia's "leading casual 20%+ D30" is from an undated page and now sits beyond P99 (13–15%) — keep its shape vocabulary (flattening / declining / smiling), demote its numbers. "7 friends in 10 days" is a 2012 talk with no published cohort chart and the speaker's own caveat "for you it's going to be different"; use it only to illustrate the *form* of an activation metric — action × count × window.

## Numbers that do not exist

State the absence rather than substituting a plausible figure — an invented benchmark becomes a target within one meeting.

- **Korea install-cohort D1/D7/D30.** Verified absence; no Korean vendor publishes one. Use the Japan row as a stated proxy and build internal cohort baselines.
- **China cross-genre D1/D7/D30.** Verified absence; no open benchmark found. QuestMobile's 23 uses and 114.4 minutes per user per day (mobile game apps, August 2025, https://news.qq.com/rain/a/20251021A02A2Y00) is session shape, not cohort retention.
- **FTUE and tutorial-completion benchmarks.** No vendor publishes them, and onboarding effects depend on the game: tutorials were null in two of three games and moved play time, by up to 29%, only in the most complex (Andersen et al., CHI 2012, >45,000 players, https://grail.cs.washington.edu/projects/game-abtesting/chi2012/chi2012.pdf).
- **Battle-pass completion, pass repurchase and pass-fatigue rates.** None published.
- **Win-back lift, login-calendar A/B results, 기다리면 무료 conversion rates.** None published. Design these as measured experiments against a randomized holdout, never against a benchmark.
