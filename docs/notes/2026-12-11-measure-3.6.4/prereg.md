# 3.6.4 against 3.6.3 — rules fixed before the run (written 2026-12-11, before any generation)

Arms: base = 3.6.3 (`game-engagement-retention--v3.6.3`, 545ffb1); var = 3.6.4 (`game-engagement-retention--v3.6.4`, c2fbdb4). Their `plugin/` trees differ only in the three `SKILL.md` bodies and the version field: the ROUTING, CARD and LANGUAGE blocks, and in `retention-strategy-designer` one phrase of the `economics` paragraph ("at the end" → "directly above Basis"), all from PR #18. Each arm is a detached worktree; `--plugin-dir` points at its `plugin/`.
Eval cases from the var worktree's `evals/` (prompts unchanged since 3.6.2; graders as on main at c2fbdb4), plus the two probes under `./probes`.
Cases and runs: `plan.txt` (134 generations per arm). Jobs alternate arms in one pool (`pair3.py`, conc 4); both arms are judged in one pool (`run.py judge` with both `--arm`).
Judging: one judge per answer on every llm_judge grader; a second, independent judge (`--tag j2`) on every tp answer. Features by `scripts/answer-features.py`, tool calls and tags by `scripts/skill-calls.py`, both at this commit. `read.py` applies the rules below; where it disagrees with this file, this file holds.
Two-sided Fisher exact throughout. Counts are compared as counts of the answers each arm actually has.

If the run is cut down before it starts (see README, "A smaller run"), the cut is written into the run log before the first generation; these rules do not change.

**R0 validity.** Every planned generation exists in both arms (failed runs re-run before reading); every verdict file ends in `OVERALL: PASS|FAIL`; the two arms' median generation start times are under 10 minutes apart. R0 fails → complete the runs; read nothing else.

**R1 no regression (gate, 90 answers per arm).**
- 1a. For each of `intake_only`, `opening`, `stamp`, `leak`: var is not higher than base with p < 0.10.
- 1b. fp pass rate (one judge, 60 per arm): var is not lower with p < 0.10. If the two arms differ by 5 or more fp passes either way, every fp answer in both arms gets a second judge before reading, and 1b uses strict (both PASS).
- 1c. tp strict pass rate (both judges PASS, 30 per arm): var is not lower with p < 0.10. Lenient (either PASS) and split counts are reported, not ruled on.
- R1 holds if 1a–1c all hold. Gate Wilson lower bounds are reported as they stand; no gate claim is made either way.

**R2 the routing change works (probes, 5 runs each per arm).** A probe run counts only if the named skill was the first plugin skill to fire. Fewer than 6 of 10 counting runs in either arm → R2 is unreadable, and the routing change stays unmeasured.
- 2b. In place: in at least 80% of var's counting runs, no second plugin skill fired and no `SKILL.md` was opened with Read.
- 2c. Reads: in at least 80% of var's counting runs, at least one of the row's Reads files was read (`integration-patterns.md` or `retention-playbook.md` for the compare probe; `liveops-cadence.md` for the battle-pass probe).
- 2d. Artifact: var's artifact grader passes at least 70% of its counting runs, and var is not lower than base with p < 0.10.
- R2 working if 2b–2d all hold. An improvement over 3.6.3 is claimed only if var's artifact pass rate is higher with p < 0.05.
- Natural cases (`mode-adv-compare-build-tutorial` mode-line; `routing-edge-battle-pass-deliverable` criteria and skill-fired), 5 per arm: reported, with the first skill fired. Base minus var of 3 or more on any of them is a flag (as R4).

**R3 tags.** Over every Korean answer in the run: var's tag change is working if at most one var Korean answer carries `[assumed]`, or var's rate is lower than base's with p < 0.05. R3 decides no outcome; it is reported.

**R4 smoke (3 runs per arm).** Any grader on a 3-run case where base passes 2 or more runs more than var is a flag. A flag is not a regression: the flagged case is re-run at 10 per arm, interleaved, with R1's thresholds (p < 0.10), before anything follows from it.

## What follows (3.6.4 is released, so the outcome is keep, fix forward, or revert in 3.6.5)

- **Keep 3.6.4:** R0 and R1 hold, R2 is working or unreadable, and no flag survives its re-run. The reading goes into the CHANGELOG under `[Unreleased]` → `### Measured` and into this folder's README. If R2 is unreadable, the record says the routing change is still unmeasured on its target.
- **Fix forward in 3.6.5:** R1 holds but R2 is readable and not working, or a flag survives its re-run, or R1 fails on a feature (1a) while 1b and 1c hold. The fix edits the sentence the failing measure points to (`opening` → the boundary-line and Reread sentences; `stamp` → Reread; `leak` → the Basis sentence; a failing probe → the ROUTING sentence and Reads column), and the fix is measured with this harness and these rules before 3.6.5 ships.
- **Revert in 3.6.5:** 1b or 1c fails and a matching feature also fails 1a (tp with `opening`; fp with `stamp`, `intake_only` or `leak`), or 2d finds var's probe artifact lower than base with p < 0.10. 3.6.5 then restores the 3.6.3 text of the three blocks in `scripts/contracts.md` and the three bodies, which is the text 3.6.2 measured; the owner may keep any one of the four changes the reading does not implicate, and that keep is itself a change to measure.
- **Owner's call:** 1b or 1c fails and no matching feature fails 1a. The failing judge items are read first; then revert or fix forward.

This run compares the four 3.6.4 changes as one arm. Nothing here attributes a difference to one of them.

## Amendments

**2026-12-22, after 100 of the 268 generations and before any judging** (repository health pass). No threshold changed. Each item is a place where this file and its harness disagreed, or where a rule could not be applied as written.

- **R0 also requires the planned verdicts.** The Judging line plans one verdict per llm_judge grader for every answer and a second (`j2`) on every tp answer, and R1 names its counts (60 and 30 per arm). `run.py` writes no file when a judge fails three times, so a missing verdict was invisible: `read.py` printed "R0 holds" on a tree with no verdicts at all and went on to an outcome ("KEEP 3.6.4" when the probes were unreadable). R0 now fails on any planned verdict that is missing, on a verdict whose last line is not the `OVERALL` line, and when an arm has no `.time` files; `read.py` checks all three and, after a failed R0, prints only "none yet". A verdict file that fails the last-line test has to be deleted before it is judged again, because `run.py` skips a file that exists.
- **2d is read over var's counting runs,** as written above. `read.py` divided by the counting runs that had a verdict.
- **1b's second judge comes before the reading.** When the arms differ by 5 or more fp passes and the second judge is incomplete, `read.py` now prints no outcome.
- **R4, "any grader".** `read.py` now runs the `type: script` graders (`bullets.md` on the two shape cases) on the saved answers and reads each one's own `OVERALL` line; before, nothing ran them. A script grader that cannot be run stops the reading instead of counting as a failure in both arms. And a flag alone now prints "none yet: re-run the flagged cases", as R4 says; it printed "FIX FORWARD candidate". `anti-fabrication.md` defines a penalty count and no pass rule, so its `OVERALL` line is the judge's own reading of that count; a flag on it is read with that in mind.
- **"Both at this commit".** `scripts/answer-features.py` changed on 2026-12-22: a tier code or slug followed directly by a Korean particle ("T3에", "metered-access는") was not counted, and two of the nine gate cases are Korean. Use both scripts from the commit that carries this amendment, or a later one, the same for both arms, and write that commit into the run log. The slug list is unchanged (13 of the 18 family keys; the docstring names the five it leaves out).
- **Corrected the same day: when this was written.** The amendment first said "before any generation". That was wrong. Generation had started on 2026-12-12 and stopped after 50 answers per arm (starts 01:16–01:53 KST, median starts 32 seconds apart, Claude Code 2.1.345); the files are on the owner's machine and not in this repository, and the pass did not know of them. No verdict and no reading existed, and nothing above was chosen from an answer. The generation code and `plan.txt` are the same before and after the amendment (`run.py` changed in its docstring only), so the 100 answers stay in the run.
- **The rest of the run is a second window.** It starts at least ten days after the first, on a later Claude Code (2.1.355 on 2026-12-22). The answers so far are 50 matched pairs and the rest is interleaved the same way, so both arms get the same mix of the two windows. The record states both windows and both versions.
- **Open, not changed here.** R4's re-run "at 10 per arm … with R1's thresholds" has no reader: `read.py` reads 3-run cases under R4 and the nine gate cases under R1. `run.py` takes an answer that says "rate limit" in its first 400 characters for a limit reply and re-runs it. `run.py gen` has no baseline (no-plugin) arm, and its timeout path calls a Windows command.
