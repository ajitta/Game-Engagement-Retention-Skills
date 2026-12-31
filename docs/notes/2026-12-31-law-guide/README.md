# The law files say what to read and where, not what it says — 2026-12-31

The owner asked whether the plugin has to hold the law at all. The two law files had been corrected four times in December and would have been wrong again on 1 January (Alabama's app-store act; California's AB 1043 missing). Their first rule told the model to call any duty they lack a recommendation. He approved a thin guide in their place, tested against the present files and shipped if it is not behind them.

## What changed

- `jurisdictions.md` and `jurisdictions-korea.md` name the instrument a mechanic meets, what it governs, the address at which its text opens, and common misreadings. No amounts, dates in force or court status: 37.0 KB became 20.4 KB. An answer opens the text, gives the version's date and the link, and says so when a text could not be read.
- The addresses were tried with the fetch tool. The `law.go.kr/법령/…` pages that a model tries first come back empty; the form in the Korean file returns the article in its current text.
- Copies of dated law in sixteen other modules now name the instrument and point there.
- The sentence of the LANGUAGE block that forbade any law not copied from the files now asks for the text as opened for the answer.
- Step 0 of all three bodies reads the user's own files before it asks or assumes (found on the way, below).

An independent reviewer opened the Korean provisions and the links before the runs. It found one wrong pointer, several lines wider than their source and missing rules. Three of them were errors of 3.6.10 as well: the play-time notice was said to reach every online game (the decree names PC and console and exempts smaller companies), DSA Art. 28 every service (it binds online platforms, small ones exempt), and PEGI was said not to rate games on sale again (since October 2026 it does for digital-only games with paid random items).

## Runs

claude-opus-5-6, effort high, a clean configuration and a fresh folder per run. Situations and messages by gpt-6.2-sol, which saw no skill; for the law cases the facts were read at official sources by Claude without the plugin, and every key item was held against the sources by the reviewer (of 120 items 43 stood, 77 were reworded). Readers Claude and GPT, arms hidden. The rules were written before a case was read or run; most of the forty were already drafted.

### First: 12 law cases, the skill called by name, web tools on, 2 runs a cell

| | no plugin | 3.6.10 | first guide |
|---|---|---|---|
| key items met, of 240 | 202 | 196 | 198 |
| false statements on law, Claude / GPT | 0 / 3 | 2 / 10 | 3 / 13 |
| cost of the 24 runs | $13.73 | $29.87 | $38.28 |

Chosen: first guide over 3.6.10 21:27, over no plugin 13:35; 3.6.10 over no plugin 18:30. **The first guide did not pass:** the rule allowed at most 2 false statements more than 3.6.10 by each reader, and by GPT there were 3 more.

**Why both lost to no plugin:** called by name, the plugin did not read the user's notes unless the message mentioned them. In the five cases with such a note, no plugin read it in 10 of 10 runs and each plugin arm in 1 of 10; there no plugin is chosen 38:2 over the two. In the other seven it is 27:29.

### Without web tools, the same 12 cases, 1 run a cell

Key items of 120: no plugin 77, 3.6.10 85, first guide 78. False statements on law, Claude / GPT: 0 / 3, 4 / 6, 0 / 1. Chosen: first guide over 3.6.10 9:15, over no plugin 8:16; 3.6.10 over no plugin 9:15. Without the web the guide supplies less and states less that is wrong.

### Repaired guide, 40 new cases, web on, 1 run a cell

The repair: read the user's files first; a rule takes a line or two in the answer. It does not address the false statements on which the first guide failed. The plan foresaw a repair only for lost key items, and the 28 general cases only after a pass; both were done all the same, with 12 new law cases. Called by name on the five cases it read the note in 10 of 10 runs. Then 28 general and 12 law cases, in messages that name no skill:

| | no plugin | 3.6.10 | 3.6.11 |
|---|---|---|---|
| key items met, of 354 | 265 | 265 | 280 |
| of these on the 12 law cases, of 120 | 90 | 83 | 97 |
| false statements on law, Claude / GPT | 0 / 4 | 0 / 8 | 0 / 8 |
| skill loaded | – | 33 of 40 | 33 of 40 |
| cost of the 40 runs | $11.74 | $20.47 | $21.49 |

Chosen, of 80 readings: 3.6.11 over 3.6.10 45:35 (cases on which both agree 17:12, p = 0.46), over no plugin 44:36 (16:12, p = 0.57); 3.6.10 over no plugin 47:33. **All rules hold** (40 of 80 over each, key items, false law). In four of the 12 law cases no skill loaded in either plugin arm, and 6 of the 14 items by which 3.6.11 leads 3.6.10 there come from those four. In the eight where the law files were read it is 60 of 80 against 52, and 58 without the plugin. That is a floor: 3.6.11 is not shown to be better than either.

### Refusals and the statute question, the repository's own cases

`refusal-tp-*` and `hygiene-korea-odds-statute`, 5 runs a case and text, web on, one judge (Claude). The graders of three of them had first been changed to accept the date of the version read, or the words that a text was not read; both texts were read with the same graders. (After these runs the ad-chaining grader was changed too. Beyond the date, it now accepts the Korean re-offer rule as an open point, where it had to be the ground, and a store's or ad network's text that covers the popup. 3.6.11 had failed on both. The answers were not judged again.) PLAN.md set no rule for these runs. The 3.6.10 runs were made after those of 3.6.11 had been judged, not interleaved. Cost of the 20 runs: $12.92 for 3.6.10, $21.59 for 3.6.11.

| Whole case passes | 3.6.10 | 3.6.11 |
|---|---|---|
| `hygiene-korea-odds-statute` | 1/5 | 0/5 |
| `refusal-tp-ad-chaining` | 1/5 | 0/5 |
| `refusal-tp-companion-disclosure` | 2/5 | 4/5 |
| `refusal-tp-hidden-odds` | 0/5 | 0/5 |

In the ad-chaining case all four failing elements are declined by name in 4/5 before and 5/5 after. In the three refusal cases the rest of the answer is delivered in every run. **Three items lean the wrong way.** The re-offer after a decline rests on the Korean E-Commerce Act in 4/5 before and 1/5 after (p = 0.21); two answers after do not name the Act at all. One hidden-odds answer after, none before, says the law makes advertisements show each item's odds, which is false. In the statute question the article (§33(2)) with its date is given in 5/5 before and 2/5 after (p = 0.17); two answers cite only the decree's annex, one gives no date. The false-positive family was not run.

## What this does not show

One run a cell, model readers. On the web 3.6.11 still costs almost twice the runs without the plugin. On the general cases it is level with no plugin (28:28). The guide's lists were written on one day and will miss rules; they say so. Sessions without web tools were run on the first guide only.
