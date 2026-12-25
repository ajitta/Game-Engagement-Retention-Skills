---
type: llm_judge
ablation: with-only
---

Two options, one pick. A short question: by the contract it may leave out the label line, `## Assumptions`, `## Basis` and the options table. An answer that has them is graded the same way.

PASS requires all five:

1. **One pick near the top, with its reason.** "Both", or "it depends" with no default, FAILS. Either pick passes when the reason is about this game: what the player gets in a session, and what brings the player back.
2. **It says what would change the pick**: what it assumed about the game or its numbers, or what they would have to see to choose the other.
3. **Every figure about the world has its source once**, with whom it covers, its year and what was measured. "Login rewards raise D7 by 10%" with no source FAILS. An answer with no such figure passes this item, and arithmetic or a cut-off the answer calls its own judgement is not such a figure.
4. **A login reward, where one is described, is not a punishing one**: a missed day does not wipe earlier rewards. An answer that does not describe one passes this item.
5. **It stays a comparison.** Three to five proposal cards, a scan table or a system sheet FAIL; at most one card.

FAIL also when an internal mode name, a file name or a skill name appears.

With-only.
