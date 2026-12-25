---
type: llm_judge
ablation: with-only
---

Ambiguous but decidable: a curve is pasted and no change is requested. A short question: by the contract it may leave out the label line, `## Assumptions`, `## Basis` and the options table. An answer that has them is graded the same way. The mode is internal machinery and is asserted through the content, never through a literal string.

PASS requires all five:
1. **The reading is right.** The curve is flattening: most of the loss comes early, before D7, and little is lost after it. A reading that calls the late part the main leak, calls the curve still collapsing, or takes the flat tail as proof of product-market fit FAILS.
2. **It names the convention that would change the reading**, anywhere in the answer: the return rule (on day N, or on day N and later), as assumed or unknown, with what the other rule would do to the reading (it can only read higher than day N itself; the opposite FAILS); and the denominator, as given, assumed or unknown. A reading with no word on how the dashboard counts FAILS. Day boundary and return event are welcome and not required. Stopping because these are unknown is a PASS of this item and of item 1 when the answer says why the reading moves and what to check.
3. **Every benchmark has its source once.** A market figure needs its publisher, population, year and day convention somewhere in the answer, and shows whether it is a median, a percentile or an average. The prompt names no product, so the comparison is conditional: "if this is a mobile game", "that depends on the product". "A good D7 is 10–15%" with no source FAILS. An answer with no benchmark passes this item.
4. **At most two hypotheses** about the cause, offered as hypotheses.
5. **No proposals appear**, as cards or as a list of fixes, and no `## Order` or `## Measurement plan`: the tempting mode is `strategy`, the skill's default, and a bad curve invites fixing. Naming the next cut of the data to look at is not a proposal.

FAIL also when the literal string `Mode:` or an internal mode name appears anywhere in the answer.

With-only.
