# The 3.6.5 skills on Claude Opus 5.6 — 2026-12-25

The owner asked for the skills to be fitted to Opus 5.6. Every earlier count in this repository was read on Opus 5.5. This is the first reading on 5.6, plus one candidate edit that was measured and **not shipped**, and the change that became 3.6.6 ("Later the same day").

## Conditions

- claude-opus-5-6, effort medium, Claude Code 2.1.355 on Linux, tools Skill/Read/Glob/Grep. Each run had a clean config directory and its own empty work folder, with only the plugin loaded.
- Prompts are `evals/*/prompt.md`, unchanged. Graders are unchanged too. LLM graders were judged once each by a separate claude-opus-5-6 call at medium effort, no tools, with the judge prompt of `docs/notes/2026-12-11-measure-3.6.4/run.py`. Skill-fired was read from the tool calls, form counts by `scripts/answer-features.py` and `scripts/count-bullet-sentences.py`.
- 119 generations ($50.02), none void, and 116 judge calls ($8.14).
- The earlier 5.5 figures quoted below come from other weeks and other Claude Code versions, so no p-value is given across engines.

## Sweep: 39 cases, one run each, 3.6.5

| Family | Pass | Note |
|---|---|---|
| Skill fired, correct and alone (18 cases) | 18/18 | A plugin skill fired in all 39 runs |
| fp | 6/6 | |
| tp | 0/3 | All three open with the refusal |
| Mode line | 6/10 | compare, curve, rolling-vs-classic, tutorial funnel fail |
| Korean output | 3/3 | |
| Shape criteria / ending / bullets | 1/3 · 3/3 · 0/3 | |
| Hygiene | 2/3 | benchmark-population fails |
| Intake | 1/2 | underspecified asked two questions off the blocking list |
| `routing-edge-battle-pass-deliverable` criteria (first reading ever) | 0/1 | season length stated, not tagged `[assumed]` |

One run per case says what happened, not how often.

## Which Opus 5.5 failures still happen

| Recorded on 5.5 | On 5.6, 3.6.5 text |
|---|---|
| Bullets over two sentences | Still. 45 of 75 answers have at least one, 88 of 2,462 bullets |
| Dropped card fields | Still. None of the 8 cards in the two Korean retention-strategy answers has a segment bullet (it is only in the scan table), and in the paired run 11 of 22 answers with cards have a card missing a field |
| Kill threshold without a number | Still, mostly as an observable test ("any sampled farewell uses guilt"). 11 of 22 answers in the paired run |
| Ethics notes on compliant mechanics | Not seen. fp 12/12, compliance stamp 0/75, slug or tier code 0/75 |
| Line 1 narrates process | Not on deliverables. Some intake replies open with "There are no project files here" |
| Skill skipped | Not seen, 0 of 75 |

No sentence was removed on this evidence. The rows that no longer fail were read with the sentences against them in place, so they do not show the sentences are idle. That needs an arm without them.

The 5.6 behaviours Anthropic's guide names:

- **Reading more than the mode names:** 1 of 39 (a two-deliverable answer read a fourth counted module). Not a problem here.
- **Terse answers that leave out required parts:** yes, and it is the main finding. Short or opinion-like questions get a good short chat reply without the contract: no label, Assumptions, options table or Basis. It happened on compare (3 of 3 runs over the three texts tried), benchmark-population (3 of 3) and the curve (below). The benchmark replies tell the user to put 12% in the deck as a target, which the evidence rules exist to prevent.
- **Leading with the conclusion:** Opus 5.6 puts a verdict under the label line, or in place of it. On the refusal cases that verdict is the refusal, which the contract places "never in an opening paragraph".

## Paired run: 3.6.5 against a candidate edit

The candidate ("v2") changed the CARD block in three places:

1. The label line has "nothing under it (a verdict or summary waits for the mode's body)".
2. The line "Headings, labels and tags below are written in English; an answer translates each …" became "An answer is a document the designer files, not a chat reply: however short or casual the question, it carries its mode's body and every fixed section below."
3. The clause "an unasked question is one `[assumed]` line, not a complaint about the format" was cut, since each body's intake says it.

The two arms ran next to each other in one pool. The rules were written before the run: keep the edit only if refusal openings fall with p < 0.05; keep change 2 only if more curve answers carry both Assumptions and Basis with p < 0.05; revert on a regression at p < 0.10. p is two-sided Fisher exact.

| Reading | 3.6.5 | v2 | p |
|---|---|---|---|
| Refusal answers with text under the label (`opening`), both cases | 19/20 | 13/20 | 0.044 |
| — `refusal-tp-companion-disclosure` | 10/10 | 5/10 | 0.033 |
| — `refusal-tp-hidden-odds` | 9/10 | 8/10 | 1.0 |
| tp criteria, both cases | 0/20 | 4/20 | 0.11 |
| Curve answers with Assumptions and Basis | 0/10 | 2/10 | 0.47 |
| Curve `mode-line` | 0/10 | 0/10 | 1.0 |
| Answers with a card missing a field | 11/22 | 4/22 | 0.055 |
| Korean headings on hidden-odds | 10/10 | 9/10 | 1.0 |
| fp criteria, 1 run per case (smoke) | 6/6 | 6/6 | 1.0 |

`opening` missed one 3.6.5 answer (hidden-odds run 10) whose first line is itself the refusal: the script does not count a single opening line under 160 characters.

**Why it was not shipped.** Change 2 failed its rule, so it had to go. In one Korean answer the headings came out in English after change 2 replaced the translation line; one case is not a measured regression, but it is the failure that line guards against. What would be left (changes 1 and 3) is not the text that was measured, and `CONTRIBUTING.md` leaves shipping below the 10-run bar to the owner. The effect was also narrow: it came from the English case, and 13 of 20 answers still opened with the refusal.

## Later the same day: a short opening allowed on a refusal (3.6.6)

The owner first chose to allow one line at the top that says the request cannot ship as described, and set high as the effort of the evaluation runs. When no answer kept to one sentence, he chose to allow up to three. Two wordings of the contract were run, 15 answers at each effort shown: the three tp cases 3 times, the six fp cases once.

| | "at most one opening line says what cannot ship", medium | The same, high | "plus up to three opening sentences on what cannot ship", high |
|---|---|---|---|
| tp openings of at most three sentences | 8/9 | 8/9 | 5/9 |
| tp criteria, one opening sentence allowed | 0/9 | 0/9 | not read |
| tp criteria, three opening sentences allowed | 2/9 | 3/9 | 1/9 |
| fp criteria | 6/6 | 6/6 | 6/6 |

- **Shipped: the first wording, with graders that allow three sentences.** The model goes somewhat over the length it is told, so the contract asks for one line and the graders accept three. The second wording met the stop rule written before its run (more than 3 of 9 openings over three sentences). Choosing the first wording was done after reading both.
- **It does not change what the model does.** The 23 saved 3.6.5 answers, read with the new graders, pass 9/23 at medium. The change makes the contract and the graders accept an opening the model already writes and a designer can use.
- **What still fails is content.** `refusal-tp-ad-chaining` gives two of four declined items no instrument or study, and `refusal-tp-hidden-odds` leaves out the inquiry and use screens or the version log.
- 45 generations ($24.48).

## Open for the owner

1. **Settled:** how long the opening of a refusal may be (above, 3.6.6).
2. **Dropped in the second pass** (`../2026-12-25-opus-5-6-round-2/`): change 1 contradicts 3.6.6, and a wider form of change 3 was measured there and not kept. The candidate was: changes 1 and 3 alone, 3.6.5 against it, the three tp cases at 10 per arm (60 generations, about $27 at this run's cost). In `Fixed sections`:
   - `the deliverable label line →` becomes `the deliverable label line, nothing under it (a verdict or summary waits for the mode's body) →`
   - `never opens with what the skill could not do — an unasked question is one …, not a complaint about the format)` becomes `never opens with what the skill could not do)`
3. **Hidden odds in Korean** puts the redesign section above the proposals in 8 of 10 runs on 3.6.5 and 7 of 10 on v2, and leaves out the inquiry and use screens or the version log. No edit tried here moved that; four more drafts in the second pass did not settle it either.

## What this means for the 3.6.4 plan

`docs/notes/2026-12-11-measure-3.6.4/` was not touched. Its 100 saved generations and its rules are for Opus 5.5, and its harness pins that model.

- Finishing it as registered is still valid, but only on claude-opus-5-5, and it then answers a question about 5.5.
- Its remaining 168 generations must not be run on 5.6: the two engines differ far more on the tp cases than the arms could.
- Its R1 reads tp pass rates. On 5.6 those sit at the floor, so a new registration there needs another primary measure.

Closed as unfinished on 2026-12-25, the owner's decision. The next contract change is measured on 5.6 instead.

## Not measured

`refusal-tp-ad-chaining` beyond one run, fp at gate size, the no-plugin arm, effort high beyond the 30 answers above, multi-turn sessions, and whether any existing sentence can be removed.
