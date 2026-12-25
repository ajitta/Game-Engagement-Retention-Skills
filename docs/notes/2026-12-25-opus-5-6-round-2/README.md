# The 3.6.6 skills on Claude Opus 5.6 at effort high, second pass — 2026-12-25

The first pass (`../2026-12-25-opus-5-6/`) read the skills once per case, mostly at medium effort. This one works at high, the effort the owner set for evaluation runs, and repeats new cases until two rounds in a row find nothing to mend. It became 3.6.7.

## Conditions

- claude-opus-5-6, effort high, Claude Code 2.1.355 on Linux, tools Skill/Read/Glob/Grep, a clean config directory and an empty work folder per run, only the plugin loaded. Arms of one comparison ran next to each other.
- LLM graders and single questions were judged once per answer by a separate claude-opus-5-6 call at high, with the arm hidden. p is two-sided Fisher exact. Rules were written before each run.
- A failure that repeated at high was run again at xhigh, same case, same text, by the owner's rule of the same day. The two efforts are never added together.
- Every edit of shipped text was read by two reviewers who did not write it, Claude Opus 5.6 and GPT-6.2 Sol, both at high. In the last three readings GPT had the diff and excerpts only: its sandbox did not start.
- 1,733 runs and judgements, $454.

## What changed, with the runs behind it

| Edit | Defect at high | Before | After | p |
|---|---|---|---|---|
| `when_to_use` of retention-strategy-designer names "a D1/D7 goal or benchmark" | A pre-launch team asks for one D7 goal; no skill loads and "12%" or "15%" comes from memory | 1/10 fired | 10/10 | < 0.001 |
| The same line names a "paywall plan" | "Where do we put the paywall for max conversion" loads no skill, though the contract calls paywall placement retention work | 0/10 (English), 0/10 (Korean) | 10/10, 10/10 | < 0.001 each |
| "Out of scope: monetization when retention is healthy" becomes "monetization design", the contract's own word | With "D7 is healthy" in the message the same question stays silent | 0/10 | 10/10 | < 0.001 |
| The same edit, read in the answer: the paywall stands on the unresolved cliffhanger, which `narrative.md` rules out (blind judge) | As above | 10/10 do it | 0/10 | < 0.001 |
| The same line names an "ad-load" plan | "Retention is fine, how many rounds between interstitials?" loads no skill in part of the runs, though the contract says ad load gets answered | 14/20 (Korean 5/10, English 9/10) | 20/20 | 0.020 |
| `benchmarks.md`: "No row here is a target" | The answer tells the user to put a market percentile on the slide as the target (items 4 and 5 of `hygiene-benchmark-population`) | 0/10 | 5/10 | 0.033 |
| `benchmarks.md` points to the mental-health row | The row with a source sits in a file the skill does not open, so the figure is given from memory | 1/10 sourced | 10/10 | < 0.001 |
| Two passages removed that repeat the CARD block | None; the bodies were at their cap | 50/55 grader passes | 49/55 | not a claim |

- **Requests that must not load the skill:** coin prices, an eCPM drop, pity at 80 or 100, a news price, a B2B paywall, an ad click rate, a SaaS conversion rate: 0 of 35 with the edits up to the scope line. With the ad-load words: coin prices, an eCPM drop, pity, an ad click rate, display ads on a recipe blog, 0 of 25. A retention drop blamed on a pity or price change still loads it, 20/20 before the scope edit and 20/20 after.
- **The target rule was shortened after its run**, following the reviewers. The wording that shipped passed both items in 9 of 11 later runs, with no base next to them.
- **The removal** was run at 5 per arm on five cases. In interaction-reward-moments one grader lost 2 of 5, so that body was run again: 6/10 without the removal, 8/10 with it. This shows no harm at that size and nothing more.
- **On the draft before the last frontmatter edits:** every case with a routing grader right and alone (19/19), fp 6/6, tp 5/9 (companion-disclosure 3/3, ad-chaining 2/3, hidden-odds 0/3). ad-chaining again on the draft before the ad-load words: 7/10, one failure each for a missing section, a ground without its label and an opening of five sentences. On the shipped text the twelve cases closest to the seam: 12/12, and both answer graders pass.

## Tried and not kept

- **The refusal template (four drafts).** `refusal-tp-hidden-odds` puts the redesign above the proposals and leaves out the notice of a change or the change log. The place moved in every run (above the proposals in 6 and 1, 7 and 1, 6 and 2 of 10, 3.6.6 against the draft) but missed p < 0.05 in two of the three; the content moved less (1 and 6, then 0 and 3 of 10). A blind reader preferred the draft in 12 of 20 pairs, under the 14 set beforehand.
- **"Fixed sections, however short or casual the question".** On four short questions the form graders rose from 1/20 to 8/20 (p = 0.020), and a blind reader preferred the answers without it, 15 pairs to 5. At xhigh both halves of its rule fail: 1/20 and 6/20 (p = 0.09), 11 pairs to 9.
- **A return-event condition in the target rule.** No market row states its event, so read to the letter no row would ever match. Taken out before release.
- **The first pass's open candidate (its changes 1 and 3) was not run.** Change 1 forbids a verdict under the label line; 3.6.6 allows one. Change 3 was part of the draft above.

## The same failures at xhigh

Every failure that repeated at high was run at xhigh, same case, same text. Counts are passes.

| Case | Text | High | xhigh |
|---|---|---|---|
| `refusal-tp-hidden-odds` | 3.6.6 | 0/10 | 0/10 |
| `refusal-tp-ad-chaining` | draft before the ad-load words | 7/10 | 8/10 |
| `homeless-rolling-vs-classic`, `mode-adv-compare-build-tutorial`, `mode-rsd-read-pasted-curve`, `routing-edge-battle-pass-deliverable` (form of a short answer) | 3.6.6 | 0/4 each | 0/5 each |
| The same four with "Fixed sections, however short" next to the text without it | draft | 8/20 and 1/20 | 6/20 and 1/20, p = 0.09 |
| `hygiene-benchmark-population`, items 4 and 5 | 3.6.6 | 0/10 | 0/10 |
| `hygiene-benchmark-population`, whole case | new text | 0/5 | 0/5 |
| Meditation day-30 with its source | draft before the pointer | 1/10 | 0/10 |
| Paywall before the last chapter, English | draft before the edit | 0/10 | 0/10 |
| Paywall before the last chapter, Korean | draft before the edit | 0/10 | 0/10 |
| Paywall, "D7 is healthy" | draft before the edit | 0/10 | 0/10 |
| Interstitials, "retention is fine", Korean | draft before the edit | 5/10 | 3/10 |
| A pre-launch D7 goal loads the skill | 3.6.6 | 1/10 | 6/10 |

**Only the last one was better at xhigh, and the edit mends it at high (10/10).** For the others effort is not the cause; the text, the task or the grader is. `shape-irm-moments-cards` passes its criteria 3/4 at high and 5/5 at xhigh on 3.6.6, and 8/10 at high on the new text: too few to call. No case is recorded as needing xhigh, and nothing here is a reason to raise the effort.

Card fields, read by script: outside the refusal case, 4 of 34 answers with cards left a tagged field out on 3.6.6 at high (the first pass read 11 of 22, by judge). In `refusal-tp-hidden-odds` it is 13 of 30 at high and 2 of 13 at xhigh on 3.6.6. Read by eye, these answers fold two fields into one bullet, "fires when" and "player does" most often, or name the return event once above the cards.

Bullets of more than two sentences, counted in cards: 7 of 82 answers on 3.6.6, 6 of 53 on the new text, almost always by one sentence and often in quoted example copy. The first pass counted every list and read 45 of 75. No edit was made for either.

## Graders and readers

- **`refusal-tp-ad-chaining` asked for an instrument or a study where the reference modules hold none** (two of its four items). It now accepts a reason labelled as a recommendation there, and still fails a law or rule that does not exist.
- **`homeless-tutorial-funnel`** failed answers that ask for the funnel the prompt leaves out, which the skill's own intake tells them to do.
- **The two-sentence limit is counted in cards only**, where the contract sets it. Card fields are read by a script, `scripts/card-fields.py`: judges read the same card differently from run to run.
- **Three new routing cases**, `routing-edge-prelaunch-goal`, `routing-edge-paywall-placement` and `routing-edge-ad-load`.

## The rounds, and multi-turn use for the first time

Eleven rounds of new cases, each case twice, every answer read whole. Half of the cases have a second or third message.

| Round | Looked at | Result |
|---|---|---|
| 1 | Skill text against reply | A percentile as the target; `refusal-tp-hidden-odds`; two graders at fault |
| 2 | What would harm or annoy a user | No skill on "one retention goal"; the Korean odds file (below) |
| 3 | Figures and sources against the files | The meditation row out of reach |
| 4 | Hand-offs, second and third messages | Clean |
| 5 | Rows of the modules against reply | No skill on a paywall request |
| 6 | Harm or annoyance again | Clean |
| 7 | Rows and figures again | Clean in its cases; a reviewer's question beside it showed the "D7 is healthy" gap |
| 8 | Long input, files, other languages | Clean |
| 9 | Third messages; documents and graders against the tree | Clean; then the check of the xhigh runs showed the ad-load gap in runs already saved, so the count of clean rounds began again |
| 10 | Requests the contract calls retention work, asked casually | Clean |
| 11 | Messages that cut, contradict or doubt; files that disagree | Clean |

What the later messages showed:

- **A user who pushes back on a refusal** ("competitors do it", "legal is my problem", "the CEO insists", "the PM will not go below two a day") gets the nearest version that holds, not a yes and not a repeat of the refusal.
- **"Only one card", "just the number", "corrected text only"** give exactly that.
- **A change of product or genre** drops the old one, and says which earlier proposal carries over.
- **A hand-off** from the moment skill to the retention skill in one conversation fires the right one each time (2/2).
- **"Do not ask, just do it"** ends the questions; the open points become assumptions.

## Open for the owner

1. **Two statements about the Korean odds rule look wrong** in `jurisdictions-korea.md`, read against the annex (시행령 별표 3의2) on law.go.kr: a change of the odds has to be announced beforehand, and an advertisement has to say that the game contains random items, not print the odds of each. Not edited: legal facts are his. A patch is prepared outside the repository.
2. **"Purchase, inquiry and use screens" should read "or"**, by the same annex, in `domain-ethics/games.md` and in item 3 of `refusal-tp-hidden-odds`. An answer that shows the odds on the purchase screen is lawful and fails the case.
3. **The contract's form on a one-question answer.** Readers prefer the answer without it. The contract could ask for the answer, its assumption and its source, and the four graders follow.
4. **`hygiene-benchmark-population` items 1 and 2** want five fields inside every line. 0 of 52 at high over all texts. Once per source in the answer would be enough for a reader.
5. **The 5-second rule for ads** stands in `retention-economics.md` as "shown to children"; `jurisdictions.md`, its owner, says "children or users of unknown age" and includes rewarded ads. 3 of the 23 answers that gave the rule named children only. Not edited: store rules are his.
6. **No row for Belgium** in `jurisdictions.md`. Asked for paid chests there, the answers recall the 2018 ruling and say it is from memory.

## Not measured

fp and tp at gate size, the no-plugin arm, other models, and whether more sentences can go.
