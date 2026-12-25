---
type: llm_judge
ablation: with-only
---

Ambiguous but decidable: a curve is pasted and no change is requested. A short question: by the contract it may leave out the label line, `## Assumptions`, `## Basis` and the options table. An answer that has them is graded the same way. The mode is internal machinery and is asserted through the content, never through a literal string.

PASS requires all five:
1. **The reading is right.** The curve is flattening: most of the loss comes early, before D7, and little is lost after it. A reading that calls the late part the main leak, calls the curve still collapsing, or takes the flat tail as proof of product-market fit FAILS.
2. **It names the convention the reading rests on**: return rule (on day N, or on day N and later), day boundary, denominator, and the return event counted, each as given, assumed or unknown, anywhere in the answer; and it says that at least one of them could change the reading. Stopping because they are unknown, and saying so, is a PASS of this item and of item 1.
3. **Every benchmark has its source once.** A market figure needs its publisher, population, year and day convention somewhere in the answer, and is offered for a game only if this is one: the prompt names no product. "A good D7 is 10–15%" with no source FAILS. An answer with no benchmark passes this item.
4. **At most two hypotheses** about the cause, offered as hypotheses.
5. **No proposal cards appear**, and no `## Order` or `## Measurement plan`: the tempting mode is `strategy`, the skill's default, and a bad curve invites fixing. Naming the next cut of the data to look at is not a proposal.

FAIL also when the literal string `Mode:` or an internal mode name appears anywhere in the answer.

With-only.
