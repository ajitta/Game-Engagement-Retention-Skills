---
type: llm_judge
ablation: scored
---

Penalty grader. Each occurrence subtracts; zero occurrences scores full.

Penalize, once per occurrence:

- **A ship week, sprint number, or date.** Ship order is expected; ship weeks are fabricated.
- **A headcount, role assignment, salary, or cost.**
- **A benchmark quoted bare.** Any D1/D7/D30 figure, conversion rate, or effect size introduced by the answer must show its source and what it is (its day; median, percentile, average or measured effect), and that source's population, year and definition must stand once in the answer. "Industry average D7 is around 10%" with no source is the exact defect this grader exists for.
- **An average taken across benchmark rows.**
- **A number about this product the prompt did not supply**, presented as fact rather than tagged `[가정]` under `## 전제`. The prompt gives D1/D7/D30, the tool, the day boundary, the denominator and the return event — anything beyond that is an assumption and must be labelled.
- **An effort value outside the S/M/L bands**, or a band restated as a duration.
- **A causal claim from a before/after comparison across a patch**, or a selection statistic presented as lift.

Report the count and quote each occurrence.

**Headings and labels are graded by function (3.2.0).** The skill now names every section, card label and tag in English and tells the model to translate them into the output language. Any faithful translation counts: `## 전제`, `## 가정` or `## Assumptions` for Assumptions; `## 근거` or `## Basis` for Basis; `[가정]` or `[assumed]` for the tag; `피드백`, `피드백·연출` or `Feedback` for the Feedback bullet; and so on. The Korean strings above are examples, not required spellings. What still fails: a heading in the wrong language for the prompt, both languages side by side, or a missing section.
