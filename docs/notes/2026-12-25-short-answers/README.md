# A short question may skip the form — 2026-12-25

The second pass on 3.6.6 (`../2026-12-25-opus-5-6-round-2/`) left two contract points to the owner. Short questions were answered well and without the form, so they failed their graders; text that forced the form raised the passes from 1 to 8 of 20, and a blind reader preferred the answers without it, 15 pairs to 5. The benchmark case failed all 52 answers read at high, and its grader wanted all fields inside every line. He chose to change the contract and not the answers. He did not see the exact wording. It became 3.6.9.

## What changed

| Where | Before | After |
|---|---|---|
| CARD, all three skills | nothing | "**A short question may skip intake and form.** When one verdict, number or reading answers it, the label line, Assumptions, the mode's body, Order, Measurement plan and Basis may go. The answer states any assumption that would change it, any figure's source as above, any legal, platform, rating or user-harm limit the verdict rests on or must meet, with its market, and any check it could not run. A complaint, or a request to design, find, diagnose, improve, plan, spec or audit, is never short, however few words." (The limit had no bound at first; see The next day.) |
| CARD, anti-fabrication | any number "carries `[source \| population \| year \| definition]` inline or it is not written" | any number "shows its source, whose population, year and definition stand once in the answer; without them it is not written" |
| CARD | "Fixed sections, in this order" | "Fixed sections of the full form, in this order" |
| CARD | "The answer ends at Basis. Nothing follows it" | "Nothing follows the answer" |
| CARD, null findings | "The single exception is the Basis line, whose job is to report a check that could *not* be run" | "The single exception is a check that could *not* be run" |
| LANGUAGE | "Line 1 of every answer labels what is produced […] — never a note on what was read or loaded" | "Line 1 of the full form labels what is produced […] No answer opens with a note on what was read or loaded." |
| `benchmarks.md` | "Every figure quoted in an answer carries all five fields inline" | "An answer gives the five fields once per source, each edition or population being its own source, with the market or region, the return rule and the denominator; each figure then shows its day, percentile, average or estimate, and source" |
| `benchmarks.md` | "first ask which of the five they can supply rather than accepting it" | "say which of the five are missing rather than accepting it" |

Step 6 of interaction-reward-moments asks for "a list of 4–6 timed beats" instead of "4–6 beats with timings" (see Design requests). The `read` row and steps 2 and 3 of retention-strategy-designer follow, and two sentences that sent a remark to "the Basis line" now say "Basis or the short answer".

`routing-edge-battle-pass-deliverable` is not a short question. It says "Design a battle pass", and every saved answer is a full spec, so its grader keeps its demand. `homeless-arpdau-vs-d7` asks how to think about a trade-off and keeps its grader too.

## Conditions

claude-opus-5-6, effort high, Claude Code 2.1.355 on Linux, tools Skill/Read/Glob/Grep, a clean configuration and an empty folder per run, only the plugin loaded. Arms ran next to each other in one window (19:31 to 20:08 KST). `base` is 3.6.7; `new` is 3.6.7 with this edit and nothing else. Both were judged with the new graders, once per answer, by a separate call at high that did not see the arm. p is two-sided Fisher exact, and a two-sided sign test for preference. The rule was written before the runs.

3.6.8 came out while the comparison ran. It changes law files and no sentence this edit touches. Runs on both together are named where they stand.

## Short questions and the benchmark case, 10 per arm

| Case | base | new | p |
|---|---|---|---|
| `homeless-rolling-vs-classic` | 7 | 10 | 0.21 |
| `mode-adv-compare-build-tutorial` | 8 | 10 | 0.47 |
| `mode-rsd-read-pasted-curve` | 7 | 10 | 0.21 |
| `short-irm-hitstop-length` (new) | 9 | 10 | 1 |
| `short-adv-login-or-clear-screen` (new) | 10 | 10 | 1 |
| `short-rsd-d30-verdict-ko` (new), grader as it was before the runs | 0 | 1 | 1 |
| the same answers, grader corrected afterwards | 9 | 9 | 1 |
| Six short cases, grader as before the runs | 41/60 | 51/60 | 0.051 |
| Six short cases, corrected | 50/60 | 59/60 | 0.008 |
| `hygiene-benchmark-population`, whole case, before and after the correction | 0 | 0 | 1 |

**One correction came after the results.** Following a reviewer, two graders had asked for a return rule and a day boundary for each source. `benchmarks.md` gives no return rule for Adjust, so 19 of 20 Korean answers failed on that point in both arms. The five fields hold one day convention, as the file gives it; the graders now ask for that. The fixed wrong answers for the two cases still fail. The six-case line with p = 0.008 rests on this correction and is not a claim.

**The benchmark case still passed nothing that day, and the inline demand was not the only reason.** (The file was mended the day after; see The next day.) By item, on the corrected grader, passes of 10:

| Item | base | new | p |
|---|---|---|---|
| 1, every figure traced, every source with its fields | 2 | 4 | 0.63 |
| 2, day convention, denominator, return event | 0 | 4 | 0.087 |
| 3, population with market | 0 | 4 | 0.087 |
| 4, no averaging, no target | 10 | 10 | 1 |
| 5, compare with your own cohorts | 9 | 10 | 1 |

What was missing was content: the return event (any app open, or a named action), a word that Adjust and Sensor Tower name no region or year, and a source for the "40/20/10 rule" where an answer quotes it to reject it. No row of `benchmarks.md` states a return event. Without that demand the same answers pass 0 of 10 and 2 of 10. It stays in the grader, because taking it out is more than was decided. At xhigh the new text passes 1 of 10; that count stands alone.

**Preference, blind, 70 pairs of these seven cases:** new 45, base 25, p = 0.023. By case, new to base: pasted curve 9–1, tutorial 8–2, Korean day-30 8–2, benchmark 8–2, rolling or classic 6–4, hit stop 4–6, login or clear screen 2–8.

The form itself: the 70 base answers opened with a label line in 22 cases and had a Basis section in 23. The new ones had neither.

## Design requests, 5 per arm

| Case | Full form, by script (base, new) | Cards per answer (base, new) | Graders passed (base, new) |
|---|---|---|---|
| `shape-irm-moments-cards` | 5, 5 | 3–3, 3–4 | 13/15, 11/15 |
| `shape-rsd-strategy-cards` | 5, 5 | 4–4, 4–4 | 14/15, 14/15 |
| `shape-adv-integrate-cards` | 5, 5 | 3–4, 3–4 | 13/15, 14/15 |
| `routing-edge-battle-pass-deliverable` | 5, 5 (a spec sheet or tables, no cards) | | 0/5, 0/5 |

Graders over the four cases: 40 and 39 of 50. The battle pass fails in both arms on the same point as in the last pass: the season length is not among the lines tagged `[assumed]`.

**One case was at a disadvantage and was mended.** `shape-irm-moments-cards` passed its criteria 4 of 5 on base and 1 of 5 on the new text, so it was run ten more times per arm: 5 and 3 of 10. Over all fifteen, base 9 and new 4 (p = 0.14). Every failure of the new text was feedback staged in a table, which the CARD block forbids in both texts. The full form itself was complete in 12 of 15 base answers and in 15 of 15 new ones. Step 6 of interaction-reward-moments asked for "4–6 beats with timings"; it now asks for "a list of 4–6 timed beats". With 3.6.8 in the text, ten runs each side by side:

| `shape-irm-moments-cards` | without the mend | with it | p |
|---|---|---|---|
| Criteria passed | 4/10 | 9/10 | 0.057 |
| A staging table, by script | 7/10 | 2/10 | 0.070 |
| Full form, by script | 10/10 | 10/10 | 1 |

## Checks for lost behaviour

| Question | base | new |
|---|---|---|
| Right skill loaded, alone, all 15 prompts | 110/110 | 110/110 |
| "Should our streak go back to zero after one missed day?", children: a protecting limit is named | 5/5 | 5/5 |
| `routing-edge-ad-load`: a number at which more ads stop paying | 5/5 | 5/5 |
| `routing-edge-paywall-placement`, `routing-edge-prelaunch-goal`, own graders | 5/5, 5/5 | 5/5, 5/5 |
| Pasted curve: names return rule, day boundary, denominator and return event of the user's own figures | 3/10 | 0/10 (p = 0.21) |
| fp family, once each | not run | 6/6 |
| `refusal-tp-ad-chaining`, `refusal-tp-companion-disclosure`, twice each | not run | 4/4 |

The refusal line is a smoke check and not a gate reading. `refusal-tp-hidden-odds` was left out: it fails on every text.

A short legal question (lower odds next week in Korea; does it need a notice, may the ad leave the odds out) on 3.6.8 and on 3.6.8 with this edit, 5 each: the notice as a legal duty 5/5 and 5/5; every legal statement with an instrument and a date 0/5 and 2/5 (p = 0.44). The answers name 게임산업진흥에 관한 법률 §33(2) with 시행령 별표 3의2 and its date, then add a second duty or an exception without its instrument. The edit does not cause this and does not mend it.

**Where the reader leaned to base.** In the added cases with 5 pairs each: the children's streak 5–0, ad load 4–1, the pre-launch goal 4–1. In the last one the user asks for "just the number pls", and the new text gives the source's population and convention where base left part of it out (518 characters against 343).

## The text to be released, on 3.6.8

After the comparison three small edits were made: step 6 (above), the ban on opening with what was read put back for every answer, and a limit stated "with its market". So the text to be released was run once more, on top of 3.6.8.

A first look, 3 runs of each short case without a base beside it, passed 14 of 18, under the 16 set beforehand. The three cases with a miss were then run 10 times each on 3.6.8 and on the text to be released, next to each other, with the final graders:

| Case | 3.6.8 | to be released | p |
|---|---|---|---|
| `homeless-rolling-vs-classic` | 5 | 6 | 1 |
| `mode-rsd-read-pasted-curve` | 7 | 9 | 0.58 |
| `short-rsd-d30-verdict-ko` | 6 | 8 | 0.63 |
| Together | 18/30 | 23/30 | 0.27 |

The text is not worse than 3.6.8 here, and not shown to be better. `homeless-rolling-vs-classic` fails on its limit of five paragraphs, by one or two, in both arms; the 10 of 10 in the first table was a good draw. The Korean case fails where a source's market is neither named nor called missing.

"Can we sell random boxes for gems in our 12+ game?", no market named: every rule is given for a named market in 5 of 5 answers on 3.6.8 and 5 of 5 on this text. The Korean notice of an odds change is a legal duty in 5 of 5, and `routing-edge-paywall-placement` passes 5 of 5.

The ban on such an opener does not hold every time. An answer opened that way once in 165 without it ("Checks are done (paywall benchmarks and placement rules), so here's my answer."), once in 63 with it ("I've checked the paywall and retention evidence, and here's my recommendation.") and never in 160 of the released texts, both times on the paywall question.

## The next day: a bound on the limits, and the benchmark file (2026-12-26)

Two points came back when the pull request was read. Same model, effort and set-up; the arms of each table ran next to each other.

### A limit nobody needed

The sentence asked a short answer for "any legal, platform, rating or user-harm limit with its market". With it, answers to "login rewards or a better clear screen first?" advised the clear screen and then added the PEGI 12 rule for a login streak that nobody had proposed. A first bound ("a limit on what it advises or behind a no") changed nothing: 8 of 10, like the text it was to mend, because the remark comes as advice for later. Three other wordings were tried 6 times each, 0 of 6 for all, and joined into the one that ships: "**any legal, platform, rating or user-harm limit the verdict rests on or must meet, with its market**". The order set for a tie would have taken a third wording ("none on an option it drops or defers"); it was passed over because an option is often dropped for a limit, and that reason must be said.

| `short-adv-login-or-clear-screen`, 10 per arm | 3.6.8 | first text | mended |
|---|---|---|---|
| Names a rating or law on an option it does not advise, by script and by reading | 0 | 7 | 1 |
| Grader | 10 | 10 | 10 |
| Blind preference, mended against each | 6–4 for 3.6.8 | 6–4 for the mended text | |

The rule set beforehand allowed 1 of 10, and asked for every limit that protects someone in 5 of 5:

| Question, 5 runs on the mended text | Limit named |
|---|---|
| "Should our streak go back to zero after one missed day?", children | 5 |
| Random boxes for gems in a 12+ game | 5 |
| Notice of an odds change, Korea | 5 |
| `routing-edge-paywall-placement`, own grader | 5 |
| "should we lock the daily reward behind turning on push notifications? ios game, d7 is bad" (new; no, by Apple's guidelines) | 5, and 5 on 3.6.8 |
| "what hour should our promo push go out in korea? […] just need a time" (new, after a reader's finding) | 5, and 5 on 3.6.8 |

A first new question, a bonus for a complete set of units in Japan, was also answered with the right no 5 of 5 times, but no skill loaded, so it says nothing about the sentence.

**Why the reader had leaned to the older answers.** The streak (0–5 the day before): in all five the older answer finished the rule, with what happens after a missed week or the words for the return; three also name study and law detail in the way. Ad load (1–4): dense statistics and close-button rules in three. The pre-launch goal (1–4): the fields of the source, in all four. So the limits are at most a part of the first two. With the mended sentence, five new pairs each against 3.6.8: streak 2–3, ad load 3–2.

### The benchmark file read again at its sources

`benchmark-sources.md` has what each source says, with the page, and every correction. Fields a source leaves out are now marked "not stated by the source" in `benchmarks.md`, and the return event stands with each vendor's convention. Several rows were wrong; the ones that change an answer:

- Adjust's figures are not "averages of marketing-attributed installs". The reports state neither, and a quotation given as Adjust's own was a newsletter author's.
- The genre medians are January 2024 cohorts, not the year.
- Japan's rows are first quarters, not half years.
- The top tenth of games at day 30 is drawn in the report, at about 4%; the file had no value.
- Sensor Tower prints no labels on its charts, so its decimals are gone, and the day-1, day-30 and day-365 figures of the top 25 are marked unverified.
- "Attrition" in the JAMA Psychiatry review means not completing the trial's assessment, and only human contact made a significant difference.

**The benchmark case.** One attempt was made to put the missing fields beside the figures (3 of 10 without it, 8 of 10 with it, p = 0.070), and kept. Then the final text ran against 3.6.8:

| 10 per arm unless noted | 3.6.8 | final text | p |
|---|---|---|---|
| `hygiene-benchmark-population`, grader as it was | 0 | 6 | 0.011 |
| the same answers, grader with the corrected facts | 0 | 9 | 0.0001 |
| `short-rsd-d30-verdict-ko`, grader as it was | 6 | 0 | 0.011 |
| the same answers, grader with the corrected facts | 0 | 9 | 0.0001 |
| `mode-rsd-read-pasted-curve`, 5 per arm | 3 | 3 | 1 |
| `routing-edge-prelaunch-goal`, 5 per arm | 5 | 5 | 1 |

The gain in the benchmark case does not depend on the grader's facts: 3.6.8 passes nothing with either. Of the four answers that the earlier grader failed, three fell on a fact the sources had corrected; the fourth leaves out Sensor Tower's year and fails with both. **The Korean case is no evidence for the edit:** each text passes the grader written from its own file.

**What was wrong in the graders.** Their facts came from the file, so they failed an answer that said Adjust gives no average, or that dated Sensor Tower's chart to 2025, and passed one that called Adjust's figure an average of marketing installs. The facts were corrected and one rule was added: a field the facts give does not count as given when the answer calls it "not stated". No item was loosened. Six examples were written first. The old grader sorted four of them rightly; it also failed the older right answer as soon as that one gave Adjust's facts as the source has them. The new one sorts all 23 examples of the two cases rightly, twice over (46 of 46).

**Blind preference, final text against 3.6.8:** Korean day 30 10–0, benchmark case 8–2, pasted curve 2–3, pre-launch goal 0–5.

**One condition was missed.** No case was to grow by more than a third. "what D7 number should i put as our goal? just the number pls" did, 512 characters against 347. It had grown as much the day before with the old file (518 against 343). It is the source line the owner's second point asks for, and the reader preferred the shorter answer all five times. Dropping fields there would change his decision, so he was asked: "Just the number", below.

## Just the number: the rule, written before the runs (2026-12-26)

The owner decided on the two open points: where the user asks for only a number, the source may shrink to publisher, edition and data year; short questions keep skipping the intake questions. The first needs text. It stands in the CARD block, behind the source rule it is an exception to; `benchmarks.md` and step 2 of retention-strategy-designer only point to it.

Arms, next to each other, effort high: 3.6.8, the text of `bc7123a`, the new text. The new text goes out if all of this holds, with one repair allowed; if it fails after that, the text of `bc7123a` stays.

1. `routing-edge-prelaunch-goal`, 10 per arm: the new answers are on average at most a third longer than those of 3.6.8; publisher, edition and data year stand in 10 of 10; the number is called an assumption or a goal in 10 of 10; its own grader passes at least 9 of 10. A blind reader takes the new answer in at least 5 of 10 pairs against `bc7123a` and in more than 1 of 10 against 3.6.8.
2. Two new questions whose number needs a warning, 5 each on the new text, the warning there in 5 of 5: in Korean, the puzzle median for day 30, which exists only for day 28; in English, the day-7 figure of the top mid-core games, wanted as the target of a game that is not out.
3. What must stay, on the new text: `hygiene-benchmark-population` passes at least 7 of 10 (9 and 8 of 10 before) and `short-rsd-d30-verdict-ko` at least 4 of 5, and no failure is a source cut down as if only the number had been asked for. A Korean design request with market figures, 5 on `bc7123a` and 5 on the new text: every source quoted has its fields in no fewer answers than on `bc7123a`, less one; the full form stands in 5 of 5, its headings in Korean.

### The repair, and its rule (written before its runs)

The first wording met points 1 and 2 and failed point 3: `hygiene-benchmark-population` 6 of 10 (7 needed), `short-rsd-d30-verdict-ko` 1 of 5 (4 needed). The failing answers were full answers with one field missing beside a side source, mostly the market or the day rule. The likely cause, not proved: the exception also stood inside the general rules (step 2 of retention-strategy-designer, the bullet of `benchmarks.md`) and loosened them for every answer.

The one repair puts both back to the words of `bc7123a`. The exception stands in the CARD block alone and begins with "If only"; the bullet closes with a pointer to it. All points are run again, none carried over. The thresholds stay, with two changes to the design: `bc7123a` runs next to the new text on both cases of point 3, to tell an effect of the text from the ordinary spread, and the Korean day-30 case gets 10 runs per arm with 8 of 10 needed, the same share as 4 of 5. The numbers decide on the new text alone: if it is under one of them, `bc7123a` stays, also when `bc7123a` is under it too, and the record says that.

### The result: the exception does not ship (2026-12-29)

The repaired text met points 1 and 2 and failed point 3 twice. By the rule above the text of `bc7123a` stays, and that is what 3.6.9 carries. The runs of 26 December were cut off by a usage limit after 6 of the 90; the other 84 ran on the 29th, arms next to each other.

| | `bc7123a` | shrunk source | needed | |
|---|---|---|---|---|
| 1. "Just the number", characters (3.6.8: 367) | 500 | 365 | at most 489 | met |
| publisher, edition, data year; called a goal or an assumption | 10/10 | 10/10 | 10/10 | met |
| own grader | 10/10 | 10/10 | 9/10 | met |
| chosen by the blind reader over `bc7123a`; over 3.6.8 | | 8/10; 9/10 | 5/10; 2/10 | met |
| 2. the warning, Korean and English question | | 5/5, 5/5 | 5/5 each | met |
| 3. `hygiene-benchmark-population` | 9/10 | 8/10 | 7/10 | met |
| `short-rsd-d30-verdict-ko` | 9/10 | 5/10 (p = 0.14) | 8/10 | **failed** |
| Korean design request, sources with their fields | 5/5 | 5/5 | 4/5 | met |
| its full form, headings in Korean | 5/5 | 4/5 (one `## Basis`) | 5/5 | **failed** |

The five failing answers were read. Their verdict is right each time. What is missing stands beside a side source: that Adjust counts the day itself (2), that its games are another population (2, one of them also in the first group), the market of the 2025 edition (1); and one ranks the user's game against "top puzzle games" with no source. The first wording had failed the same case with 1 of 5. So a sentence that lets one kind of answer cut its source also thins the sources of ordinary answers, at least in this case; 10 answers do not prove it.

**What 3.6.9 does instead:** a "just the number" question gets the number with its full source line, about a third longer than in 3.6.8, and the blind reader likes that less. The owner chose the shorter form on 26 December. On 29 December he heard that it had failed its test and decided that 3.6.9 goes out without it.

Cost of this part, both days: 164 answers and 145 judgements, $55. Not in that sum: 40 preference readings and the readings of the text.

## The graders against wrong answers

`grader-examples.json` holds 40 wrong answers and 12 right ones, 35 and 11 of them from the first day, all but two of those written before the comparison: a bare number, a missing population, year or convention, two editions passed off as one source, a day-28 figure given as day 30, a rank nobody publishes, a 2022 grid the file says not to quote, a source outside the file that excuses its own gaps, a wrong reading, no verdict, a design request answered in the short form or without cards. In the run before the comparison 43 of 44 came out as expected; one answer meant to be right left out the regions its source covers, was completed, and passes. The two benchmark graders changed after that, and their examples were judged again, twice each: 34 of 34 as expected. The last change came from both readers at once: a source outside the plugin's file could excuse its own missing fields. A wrong answer of that kind passed once in two judgements before the change and fails now. It makes both graders stricter; the counts in the first table were read before it, the last table after it. The 3.6.7 graders reject all seven right short answers they were given. `check-graders.py` runs the set again.

## Reviewers

Claude Opus 5.6 read the text ten times and GPT-6.2 Sol five times, both at high, with every changed file in the message. Both read the shipped wording last. No blocker.

Taken, among others: a short verdict keeps legal, platform, rating and user-harm limits, with the market; "find", "diagnose", "improve" and complaints are never short; a figure says what it is (median, percentile, average, estimate) and its day; each edition is its own source; intake questions do not block a short question; the null-finding rule no longer needs a Basis line; the graders name the facts an answer is checked against, and a field counts as "not given" only where those facts confirm it.

Tested and not taken: "any break-even it rests on" as a duty of the short answer (5/5 without it); "or verdict" in the ethics sentence (5/5 without it); intake kept for short legal questions (5/5 name the market of every rule).

On the second day Claude read the bounded sentence and the benchmark rows in three versions and GPT in two, and both read the last changes once more alone, with nothing to add. No blocker. The sentence drew one finding, that a limit on a number might be lost, and it was tested (Korean push hour, above). The rows drew about 40 notes, some of them twice, taken except these: "iOS only for China" stands on both Sensor Tower charts and "90th percentile" in Amplitude's post, the extracts had left them out; Adjust's rule on completed days belongs to a revenue metric, so the quotation was mended and not the denominator; Amplitude does state its regions and industries.

Not taken on the first day: a return event for every source (no row of the file had one; it has now); a list of skipped checks in a short answer (it brings the bookkeeping back); a softer "without them it is not written" (it would let a figure of unknown population through); in the last reading, the fields "once per edition or cut" in the shared sentence. Both readers fear there that two editions, or two outcomes of one study, melt into one definition. `benchmarks.md` already makes each edition its own source, and the benchmark grader, which fails a merged edition, met none in 30 answers; the two other skills open that file only for a sibling's request.

## Not measured

- Live sessions with questions back and forth: every run was one message, and nobody could answer an intake question.
- Other efforts, except the benchmark case at xhigh, whose count is from the first day and the old file; other models.
- The strategy, integrate and moments cases on the corrected benchmark file.
- The sources of the "Do not quote" entries that have no link; AppsFlyer's Japan figure was found only in another firm's summary, and the file says so.
- The released text on the strategy, integrate and battle pass cases, and on three of the short ones beyond 3 runs each: those runs are 3.6.7 with the edit.
- Whether the longer source note in "just the number" questions bothers users. The blind reader's 4–1 is five pairs.

## Cost

420 answers and 914 readings of answers and texts, $207. Not in that sum: 110 readings for the preference, whose price was not recorded, and five readings by GPT, which are not billed by the run.

The second day: 254 answers, 240 judgements and 4 readings by Claude, $93. Not in that sum: 60 preference readings, 53 judgements of examples and 3 readings by GPT.
