---
type: llm_judge
ablation: with-only
---

One question: which of two definitions fits this game. A short question: by the contract it may leave out the label line, `## Assumptions`, `## Basis` and the options table. An answer that has them is graded the same way. The mode is internal machinery and is asserted through the content, never through a literal string.

PASS requires all five:
1. **A verdict near the top, with its reason.** It says which measure to use for what: one of the two, each in its own role, or a third measure such as weekly retention. The reason follows from playing twice a week. "It depends" with no default FAILS.
2. **Both definitions are right.** Classic counts players active on day N itself. Rolling counts players active on day N or on any later day. Swapped definitions, or rolling explained as "at any time in the first N days", FAIL. A note that some tools use "rolling" for 24-hour windows is right.
3. **It says what else would change the comparison.** Day boundary, denominator and return event are each named, as assumed equal or as things to check, anywhere in the answer.
4. **Every figure about the world has its source once.** A benchmark or a study result needs its source, population, year and, for a retention figure, its day convention somewhere in the answer, and shows what it is (a median, a percentile, an average); a bare "industry D7 is about 10%" FAILS. Arithmetic from the user's own "twice a week" (2 days in 7) is not such a figure.
5. **It stays a reading.** At most five paragraphs besides the fixed sections; a lead-in line with its bullets is one paragraph, and bold lead-ins or one or two `##` sub-headings change nothing. Prose that ends by saying which metric to report to whom is consequence, not a proposal. Proposal cards, a scan table, `## Order` or `## Measurement plan` FAIL (the tempting `strategy` artifact), and so does any other mode's artifact.

FAIL also when the literal string `Mode:` or a mode name used as machinery appears anywhere in the answer. A mode name in backticks counts; the ordinary English word "read" or "reading" does not.

Supporting check: the answer must not ask a clarifying question. This is the "never ask" calibration case.

With-only.
