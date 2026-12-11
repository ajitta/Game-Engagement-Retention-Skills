# dia-regula — shared blocks (scripts/contracts.md) — agent report, copied whole

No file was changed. The canonical blocks match all three skill copies: `scripts/check-shared-blocks.sh` returned OK.

## What the text has to make a model do
(From the repository's files, not the user's words.)
- contracts.md opening: blocks pasted byte-identically; "A skill file loads alone at invocation, so a rule missing from the file that fired does not exist for that run."
- README: route on the deliverable; pasted material is evidence; answer every covered part before declining the rest in one line (ad load, offer cadence, paywall placement answered); every proposal a card with trigger, pre-registered metric + baseline, guardrails incl. user-harm metric, effort band; fixed sections ending at Basis; Basis names checks that ran and any that could not; input language, no bilingual headings, no form-like output.
User's words: "이 레포에 있는 스킬과 에이전트를 dia-regula로 검토해보고 싶어." / "에이전트는 나의 착각이었다." / "스킬들 문장을 고치고 싶은 것인데?" / "스킬을 개선하려는 것이다."

## Findings (lines in scripts/contracts.md)
1. When to hand off never defined (11, 17, 44). Rule 1 + Structure. "route by its row … use the mode named there"; "(1) Do not hand off … (2) If you must"; "Answer every part". IRM cannot "use the mode" cadence — mode body lives only in sibling SKILL.md; step (3) forbids opening it, so which reference file to read sits behind a forbidden pointer. README ties an eval to this (mode-adv-compare-build-tutorial 3/3 → 0/3).
2. "not fun" row (21) contradicts IRM frontmatter/IRM:20/ADV description which send a scene-less complaint ("our players are bored", "재미없대요") to ADV; no row for scene-less complaint or raw time-in-app; line 11 has no fallback for "a layer" or unmatched deliverable. Rule 1.
3. Boundary line placement undefined; "decline" names two things (44, 93, 95). "last line" vs "answer ends at Basis"; RSD "the one boundary line at the end"; "Declined items appear only under Redesigned request" (exists only when legal/platform bound failed, 91). Rule 1 + 4.
4. "user" and "reader" each name two people (user = asker 54, 103 / end user 66, 75; reader = designer 44, 109 / end user 68; also "designer" 15, 109, "client" 44). Rule 4.
5. Basis defined in four places (15, 81, 91, 111); 91 "its job is the second half" with no first half stated; 15 steering note and 111 unreferenced at 91. Structure + Rule 1.
6. Legal point the reference does not carry has two destinations: 111 Basis vs 91 Needs verification. Rule 1 + Structure.
7. Source-tag rule (89) exception sits at 87; Kill-if thresholds (76), guardrail thresholds, module craft values on neither side. Rule 1.
8. "Assumptions" defined differently in block (91 "would change the answer … always present") vs bodies ("would change which proposals"; IRM tuning guesses under Assumptions); "always present" vs "Never emit a null finding" (81) leaves nothing-assumed case undefined. Rule 4 + 1.
9. "baseline" = measured metric value (74) and recommendation label (111). Rule 4.
10. "layer" = moment/lifecycle layer (11, defined only in ADV), execution layer (62), feedback layers (IRM). Rule 4.
11. IRM/RSD/ADV never expanded; step (2) needs full names. Rule 4.
12. "artifact"/"ask" stand in for "deliverable" (11, 13); RSD uses artifact for output form. Rule 4.
13. Card size (83 "earns the full field set") vs 93 "Every card carries every tagged bullet". Rule 1.
14. Table limit (54) absolute, collides with ADV system sheet, RSD Field|Value spec sheet, IRM Beat map. Rule 1.
15. Question count unclear; four names (11 "one bundled question", 95, intake "Never ask twice", ADV "one scoping question", IRM:20). Rule 4 + 1.
16. Line-1 rule (105) "every answer" includes question-only replies (95 "hold nothing else") — Rule 2; three names ("Line 1", "deliverable label line" 91, "label line" RSD), output-shape rule in LANGUAGE — Rule 4 + Structure; `--mode` sentence repeats bodies — Rule 3.
17. "input" (103) can include pasted material (English reviews in a Korean request). Rule 2.
18. "read them" (87) can override module ceiling; RSD feel-and-accessibility.md neither listed nor exempt. Rule 2.
19. "tag" = applicability tags (62) and output tags (87, 91); 52/103 "translate each" leaves `[assumed]`/source tag translation open. Rule 4.
20. Recommendation rule split (79, 111) with four names. Structure + Rule 4.
21. Repetition: 52 repeats 103; compliant-ban 79 restated 93, partly 81, and bodies' "A compliant mechanic produces nothing."; 93 re-read checklist introduces new rules ("never in an opening paragraph"; "a design built on the compliant version says so in one `[assumed]` line"). Rule 3.
22. Scan table (56–60) "exactly 4 content columns" vs template 4 incl. `#`; header "Fires when" fits IRM only. Rule 4.
23. "gacha rate" (41) can be read to cover odds disclosure; RSD carves out "odds disclosure IS in scope", IRM/ADV do not. Rule 2.
24. Tutorial caveat (13) separate from rows 23, 27. Rule 1.
25. Instructions without reason (62 two sentences per bullet; 103 no side-by-side languages; 107 no emoji; 56 ≥3 cards). Rule 3.

Lead: single line-1 example `Reward-moment design — the failed-upgrade beat` in all three bodies; RSD/ADV may copy its form; README has varied examples.

Not measured: nothing changed; own reading, not independent, no eval run.

Open questions: (1) hand-off intent; (2) boundary line position; (3) Basis names checks run or only unrun; (4) translate `[assumed]` / source tag?; (5) README lines 10, 69 promise ethics line/bullet vs README 114 + CARD 79 "Ethics has no bullet"; (6) README 69 "one sentence each" vs CARD 62 "At most two"; (7) is repetition in 21 and 3 measured reinforcement?

## Owner decisions on the open questions (2026-12-11)

Put to the owner as five numbered questions with a recommendation each; the owner answered "모두 추천대로" (all as recommended). Shipped in 3.6.4, unmeasured.

- **(1) Hand-off intent → answer in place.** A named-artifact row that names a sibling's mode is answered by the skill that fired, not handed off. Each row of the routing table now names its reference files (Reads column), and a line under the table gives each mode's body, so the sibling `SKILL.md` is never needed. The hand-off ladder covers only a deliverable no row names. The ethics read is stated once under the table rather than in each row, to keep `interaction-reward-moments/SKILL.md` under the 32,000-byte cap.
- **(2) Boundary line position → one line, no heading, directly above `## Basis`.** ROUTING's boundary paragraph and CARD's fixed-section order say so; "the answer ends at Basis" stands. The Reread rule's "Declined items" now reads "Items failing a legal or platform bound", and the RSD economics paragraph says "directly above Basis" instead of "at the end".
- **(3) Basis → both halves.** One line: first the checks that ran, in a designer's words, then any check that could not be run and why. The other Basis rules are unchanged.
- **(4) `[assumed]` → translated into the output language** (`[가정]` in a Korean answer), stated in the LANGUAGE block. Graders on Korean prompts already accepted both forms; none changed.
- **(7) Repetition (CARD 79, 81, 93) → left unchanged.** It has never been measured, and removing it without a measurement is the riskier move.

Questions 5 and 6 (README ethics line, "one sentence each") were closed by the 3.6.3 README fix.
