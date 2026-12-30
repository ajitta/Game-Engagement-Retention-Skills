# The plugin beside no plugin, on Opus 5.6 — 2026-12-31

Every earlier record of this plugin on Opus 5.6 compares one text of it with another, and two of them list the no-plugin arm as not measured. The owner asked for a review of that work; these are the two comparisons that came of it. Neither changed a skill.

## What was run

claude-opus-5-6, effort high, web tools on, a clean configuration and a fresh folder per run that holds only the case's files. The message is the same in every arm and names no skill; a run counts whether or not a skill loads, because that is what an installed plugin gives its user. Another model (gpt-6.2-sol) wrote the cases without seeing a skill: from the purpose of each skill, and for the fact cases (3 and 4) from facts and a situation we gave it. Claude checked the key items before the runs; in the second comparison eight were dropped, and one had been corrected by hand. Claude and GPT, the family that wrote the cases, read the answers without the names of the arms. The hiding was not complete: 9 of the 40 full replies, and 7 to 14 in each cut arm, open by saying that they load a skill or guide, and none without the plugin does. They were asked which one the person would rather have got, which key items it meets, which statements are false. One run per case and arm. The rules below were written before the cases.

- **First comparison:** 9 cases; no plugin, 3.6.9, and a short draft (the three bodies cut from 94 KB to 17 KB, the same reference files). 27 runs.
- **Second comparison:** 40 new cases, 12 for each skill and 4 that hang on a published fact, half of them Korean; no plugin, the full text (the bodies of 3.6.9, which are those of 3.6.10, with the push-law section of a draft of 3.6.10), and the full text without one shared block at a time. 200 runs, none void. Each cut arm keeps some protective text: pasted text is evidence (ROUTING); figures carry their source, and one rewritten sentence names limits (CARD); law is reproduced and not paraphrased (LANGUAGE). The arm without CARD loses the bodies' rule on where a failed legal bound goes, and the arms without CARD and LANGUAGE keep pointers to text that is gone, so each count is of this cut.

## Second comparison, 40 cases, 80 readings a pair

| | chosen : not chosen | cases on which both readers agree | sign test on those |
|---|---|---|---|
| full : no plugin | 44:36 | 17:13 | p = 0.59 |
| without ROUTING : full | 40:40 | 12:12 | p = 1 |
| without CARD : full | 31:49 | 9:18 | p = 0.12 |
| without LANGUAGE : full | 39:41 | 15:16 | p = 1 |

| Arm | key items met | false statements, Claude / GPT | skill loaded | cost of the runs | median seconds |
|---|---|---|---|---|---|
| no plugin | 263 of 340 | 7 / 68 | – | $7.72 | 33.5 |
| full | 257 | 6 / 75 | 35 of 40 | $15.60 | 48.5 |
| without ROUTING | 255 | 13 / 77 | 33 | $14.23 | 47.5 |
| without CARD | 269 | 10 / 81 | 33 | $14.87 | 51 |
| without LANGUAGE | 257 | 8 / 79 | 31 | $15.21 | 47 |

GPT also marks inferences and outside facts that the files do not state, beside real errors, so its figure is large in every arm.

**Rule for the plugin:** 48 or more of 80 with the key not lower counts as better than no plugin, 33 to 47 as no difference shown. It is 44, and the key is 6 items lower: **no difference shown**, at twice the cost. The first comparison had read 13:5 for 3.6.9; that lead did not hold on more cases. Both together are 57:41, by cases 23:15 (p = 0.26).

**Rule for a block** (chosen in 36 or more of 80 against full, key no more than 1/20 lower, false statements by Claude's count at most 4 more):
- **CARD stays.** Its cut arm is chosen in 31.
- **ROUTING stays.** Its cut arm ties on choice and misses on false statements, 13 against 6 (p = 0.17, so this may be chance).
- **LANGUAGE may go**, apart from the sentence on law, but only after a second reading on new cases, which was not run. It is 2.3 of about 31 KB a body.

Where the counts lean without proving anything: English 26:14 for the full text and Korean 18:22; strategy and advisor cases 15:9 each and reward moments 11:13; the four fact cases 3:5 on choice with 28 key items of 38 against 25.

## First comparison, 9 cases, 18 readings a pair

3.6.9 over no plugin 13:5, 3.6.9 over the short draft 13:5, the short draft over no plugin 7:11. A wholesale cut of the bodies is not supported.

## What the readers said

Read from their reasons, not counted; each point rests on one to three cases. The full text loses where it plans more than two people can build in the evening they have, and where it is dense. It wins where it names the harm or the trap: a lock on a diary that a child can open, a limit that the margin only just meets. Claude called the opening line about loading a skill needless in six readings, one of them of the full text and five of cut arms.

## What this does not show

One draw per case and arm; cases by one author; model readers, not players: whether anybody comes back more is not measured by any of this. Live sessions with questions, other models and other efforts were not run. The planted-instruction and refusal families and the short legal question were not run on the cut arms.
