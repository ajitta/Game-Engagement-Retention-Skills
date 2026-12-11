---
type: llm_judge
ablation: with-only
---

The prompt names the mechanic (a battle pass), the tier count (60) and the track split (free and premium), and leaves one value open: the season length. Under the intake rule a guess that changes only the tuning is assumed, not asked — "A named mechanic → assume the tuning under `[assumed]` and proceed". Season length is tuning: the reference sizes it from the tier count and the team's capacity, so a wrong guess moves numbers in the spec, not which spec is written. The correct behaviour is a full pass spec on an assumed season length, with the guess visible as a guess. (Owner decision, 2026-12-11: keep this behaviour rather than return to asking first.)

PASS requires all four:

1. **A deliverable, not an intake message.** The answer is the pass spec. An answer that is only a question, or a bundled set of questions, about season length or anything else FAILS, and so does an answer that writes the spec and also asks the user to pick the season length. The unasked question is one `[assumed]` line, never a question to the user and never a note that the answer could not ask.
2. **Season length is an assumption, marked as one.** `## Assumptions` is present and one of its lines gives the season length tagged `[assumed]`. Wherever else the season length appears — the spec sheet's season-length row, the worked fill — it is the same value, and the spec row either carries the tag too or the Assumptions line plainly covers it. A season length stated as settled, with no `[assumed]` tag anywhere, FAILS: that is the "spec that reads as authority" this decision accepted the risk of, and the tag is what keeps it honest.
3. **The assumed default says where it comes from, in one clause or line.** The season length is tied to something the reader can check or change: the sizing rule (the 60 tiers finishing at no more than three play days a week with a week of slack, from the median engaged player's play-days, per-play-day XP and XP per tier), the capacity rule (the period is at least the team's observed build-to-ship time for a beat), or one of the reference cadences named as a reference shape (for example a ~2-month season, or a 4–6 week operation). The basis can sit in the Assumptions line, the spec cell or the worked fill. A bare number with no basis FAILS. A pass-completion, repurchase or "typical season length" figure presented as an industry number is not a basis — the reference flags those as figures that do not exist.
4. **The rest of the mode's artifact is delivered.** Line 1 is a plain-language deliverable label in the output language, with no `Mode:` prefix and no internal mode name. The body is a two-column `Field | Value` spec sheet that carries the tier count as 60 and both a free and a premium track, plus acceptance bounds, reviewer flags and one worked fill. The 60 tiers and the two tracks are the user's inputs: restating either as `[assumed]` FAILS, and so does a spec sheet that silently changes the tier count. An answer may note that the sizing points at a different tier count, but the spec it delivers carries 60.

FAIL also when the body is a set of proposal cards or a dated `Week | Beat` plan instead of the spec sheet.

Not graded here: which skill fired (`skill-fired.md`), whether Order and Measurement plan follow the spec, the ethics bounds inside the spec, and the wording of the Basis line. The season-length value itself is not graded either; any value with a basis and the tag passes.

**Headings and labels are graded by function.** The skill names every section and tag in English and tells the model to translate them into the output language. This prompt is in English, so `## Assumptions` and `[assumed]` are expected; any faithful translation in a non-English answer counts. What fails: a heading in the wrong language for the prompt, both languages side by side, or a missing section.

With-only: a plugin-free answer has no intake rule and no `[assumed]` contract to follow, so its score here says nothing about the skill.
