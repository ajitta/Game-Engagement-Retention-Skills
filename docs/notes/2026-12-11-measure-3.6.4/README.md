# Measuring 3.6.4 — plan, 2026-12-11 (closed unfinished, 2026-12-25)

**Closed on 2026-12-25 by the owner, with 100 of 268 generations made and none judged.** The evaluation runs moved to Claude Opus 5.6, and the rest of this plan is valid only on Opus 5.5 (`docs/notes/2026-12-25-opus-5-6/README.md`). Nothing below is to be resumed; it stands as written.

3.6.4 changed the ROUTING, CARD and LANGUAGE blocks of all three skills (PR #18) and shipped unmeasured, by the owner's decision. This folder is the plan to measure it: the arms, the cases and run counts, the judging, the rules fixed before any run (`prereg.md`), the cost, and the harness the owner runs on their own machine. State on 2026-12-22: 100 of the 268 generations exist (50 per arm, all from 2026-12-12) on the owner's machine; nothing has been judged or read. To finish the run, see "Resuming" below.

## Files

| File | What |
|---|---|
| `prereg.md` | The decision rules, fixed before any run; amended 2026-12-22, before any judging |
| `plan.txt` | Cases and runs per arm (134 generations per arm) |
| `run.py` | The 12-01 harness with the judging changes below; generation unchanged |
| `pair3.py` | Interleaved two-arm generation from `plan.txt` |
| `read.py` | Applies `prereg.md` to the saved runs and prints each rule's reading |
| `probes/` | Two probe prompts that force the condition the routing change is about |

`scripts/skill-calls.py` (new, in `scripts/`) reads the saved tool calls: which plugin skill fired first, hand-offs, `SKILL.md` reads, whether a run read one of the files named for its case (`--row-reads`), and the assumption tag in Korean answers. It also grades the `skill-fired.md` graders, which until now were read by hand.

## What 3.6.4 changed, and what could move

1. **Answer a sibling's row in place.** The routing table gained a Reads column and a line giving each mode's body; the hand-off ladder now covers only a deliverable no row names. This acts only when a skill fires on another skill's row. In the last recorded routing runs every case fired its expected skill alone (36/36 on 3.5.3, 27/27 on 3.6.0), and `mode-adv-compare-build-tutorial`, the case the change names, has fired ADV directly since 3.5.1 (5/5). So the natural cases will mostly not exercise it; the two probes do (below).
2. **The boundary line sits, unheaded, directly above `## Basis`;** the Reread rule's decline sentence now names items failing a legal or platform bound. The Reread and fixed-section sentences are the ones the tp graders' opening-paragraph item and the fp graders' no-stamp items read, so the gate is where a side effect would show.
3. **The Basis line names the checks that ran, then any that could not run.**
4. **Tags are written in the output language** (`[가정]` in a Korean answer). Every grader accepts both forms, so only `scripts/skill-calls.py` can see this.

## Arms

- **base = 3.6.3** (`545ffb1`), not 3.6.2. 3.6.3 differs from 3.6.2 by one line of `jurisdictions-korea.md` (the Nexon appeal status), which `refusal-tp-hidden-odds` reads; with 3.6.3 as base, the two arms' `plugin/` trees differ only in the `version` field of `plugin.json` and the three `SKILL.md` bodies of PR #18 (the three shared blocks, plus the boundary-line phrase in RSD's `economics` paragraph). 3.6.3's rules are 3.6.2's, so the base is the measured 3.6.2 behaviour.
- **var = 3.6.4** (`c2fbdb4`).
- Both from detached worktrees of the release tags. Jobs alternate arms in one pool and both arms are judged in one pool, as the 12-01 record concluded a valid comparison needs. The earlier 3.6.1/3.6.2 answers are not pooled in: the features most likely to move here (the opening paragraph, compliance stamps) are the ones that tracked the run window on 12-01, so an anchor check across windows is weakest exactly for this change.

## Cases and runs

| Tier | Cases | Runs per arm | Why |
|---|---|---|---|
| Gate | the 6 fp and 3 tp cases | 10 | No regression from the CARD and routing sentences the gate graders read |
| Target | `probe-rsd-compare-build-tutorial`, `probe-irm-battle-pass`, `mode-adv-compare-build-tutorial`, `routing-edge-battle-pass-deliverable` | 5 | Whether a skill answers a sibling's row in place, with that row's reads and artifact |
| Smoke | `mode-irm-first-win-tutorial-beat`, `mode-rsd-calendar-season-roadmap`, `mode-rsd-read-pasted-curve`, the 3 `korean-routing-*`, `shape-adv-integrate-cards`, `shape-rsd-strategy-cards` | 3 | The new mode-bodies line, the Basis sentence and the Korean tag, read for anything large |

**Probes.** Each is an eval prompt with one line in front naming the wrong skill: "Use the game-engagement-retention:retention-strategy-designer skill for this." before the build-a-tutorial question (an ADV `compare` row), and the same naming `interaction-reward-moments` before the battle-pass prompt (an RSD `cadence` row). Their graders are byte copies of `evals/mode-adv-compare-build-tutorial/graders/mode-line.md` and `evals/routing-edge-battle-pass-deliverable/graders/criteria.md` at c2fbdb4; both grade the artifact, whichever skill wrote it. On 3.4.1, a skill firing on the compare row handed off and passed; 3.6.4 should answer in place, read the row's files and still pass. The probes are not eval cases: naming a skill is one way users ask, not the usual one.

`routing-edge-battle-pass-deliverable/criteria.md` has never been run against answers; this is its first reading, on both arms.

## What the run can detect

Two-sided Fisher exact, at the rule thresholds in `prereg.md`:

- **fp (60 per arm):** from about 48/60, a drop of 10 passes is needed for p < 0.10. A true drop from 80% to 65% is caught about half the time (exact power 0.50), 80% to 60% about 0.71.
- **tp strict (30 per arm):** from about 19/30, a drop of 8. A true drop from 63% to 40% is caught 0.44 of the time.
- **Features (90 per arm):** the opening paragraph has run near 11/141 on the base bodies (about 7/90); var needs 16/90 to be flagged. A feature at 3/90 needs 10/90.
- **Probes (10 counting runs per arm):** 10/10 against 5/10 is p = 0.03; 9/10 against 4/10 is p = 0.06. Only a large difference in the artifact is readable; hand-offs and reads are counted, not tested.
- **3-run smoke:** nothing short of 3/3 against 0/3 or 1/3; a flag triggers a 10-run re-run of that case, not a conclusion.

## What the run cannot show

- **Which of the four changes caused a difference.** They are one arm.
- **The boundary line's placement.** No eval prompt has an out-of-scope part, so no answer emits a boundary line, and no grader reads its position.
- **The Basis line's first half.** The graders that read Basis (shape criteria, Korean output, the tp items) pass a Basis line with or without the checks that ran; nothing grades that half.
- **A gate improvement.** Neither gate is met by any body read since 2026-10-02 (3.6.2: fp Wilson LB 65.8%, tp 42.3%; the fp gate was last met on 3.4.1, the tp gate never), and this run's size cannot carry an improvement claim.
- **How often users hit the routing change.** The probes force it; the natural cases rarely do. A working R2 says the change does what it says when the condition arises, not how often it arises.
- **Small regressions.** See the sizes above; a 5-point fp drop or a 3-answer tp drop will read as no difference.
- **The tag change on its own effect, if 3.6.3 already writes `[가정]`.** Base's count is the reference; if base is also at 0–1, R3 has nothing to show.

## Judging

- One judge per answer on every llm_judge grader, same model and settings as generation (claude-opus-5-5, medium effort, no tools), as on 12-01.
- **tp gets a second, independent judge per answer** (`--tag j2`). Re-judging the same 90 base answers on 12-01 flipped 4 of 30 tp verdicts and 1 of 60 fp, all four on the refusal-block item. tp is ruled on strict (both PASS); lenient and split counts are reported. The two judges are the same model, so they measure sampling noise, not a judge's bias.
- fp gets a second judge only if the arms differ by 5 or more fp passes (rule 1b).
- **Features first.** `scripts/answer-features.py` counts (intake-only, opening, stamp, leak) are read before any LLM verdict and are the cross-check for an LLM drop (`prereg.md`, "What follows").
- Skill-fired is graded from the tool calls by `scripts/skill-calls.py`, not by a judge.

## Rules

`prereg.md`, in brief: **R1** no regression on the gate — no feature higher and no fp or tp-strict pass rate lower with p < 0.10; **R2** the routing change works — in the probes, 3.6.4 answers in place without a hand-off or a `SKILL.md` read in ≥ 80% of runs, reads the row's files in ≥ 80%, and passes the artifact grader in ≥ 70%, not below 3.6.3; **R3** tags reported; **R4** a 3-run case that drops by 2 or more is re-run at 10. Outcomes: keep 3.6.4; fix forward in 3.6.5 (a sentence-level edit, itself measured); revert the three blocks in 3.6.5 when a pass rate drops together with its matching feature or the probe artifact drops; the owner's call when a pass rate drops with no feature behind it.

## Cost

Per-run figures from the recorded runs: gate generation $0.551–0.570 per run across the seven recorded arms of 11-30 and 12-01 (taken as $0.56); other cases $0.56–0.67 (12-01 side check; taken as $0.62); a judge call $0.093–0.094 ($8.38 for 90 re-judges, $7.58 for 81).

| Part | Generations | Generation | Judge calls | Judging |
|---|---|---|---|---|
| Gate, 9 cases × 10 × 2 arms | 180 | ≈ $101 | 240 (fp 120, tp 120 with the second judge) | ≈ $23 |
| Target, 4 × 5 × 2 | 40 | ≈ $25 | 40 | ≈ $4 |
| Smoke, 8 × 3 × 2 | 48 | ≈ $30 | 72 | ≈ $7 |
| **Total** | **268** | **≈ $156** | **352** | **≈ $33** |

About **$190** in all, **$200** if rule 1b calls the second fp judge (120 calls, ≈ $11). Time, from the 12-01 pools at conc 4 (66 runs in 72 minutes, 81 in 48): about 3–5 hours of generation and 1–2 hours of judging.

### A smaller run

Dropping the smoke tier saves 48 generations and 72 judge calls: about **$150**. It loses the mode-body and Korean/shape smoke; tags are then counted only on the 20 Korean gate answers per arm (`fp-wait-or-pay-23h`, `refusal-tp-hidden-odds`). Delete the smoke lines from `plan.txt` before the first generation and say so in the run log; the rules do not change. Cutting gate runs below 10 is not offered: the gate is what decides keep or revert, and at 10 it already misses half of a 15-point drop.

## Harness changes (in this folder's `run.py`; `pair3.py` and `read.py` are new)

- `--evals` takes several roots joined with `;`, so the probes sit beside the eval cases.
- `judge` takes several `--arm` and round-robins their jobs in one pool; `--cases` limits the cases; `--tag j2` writes a second verdict (`case.i.grader.j2.txt`) instead of skipping an answer that has one.
- `tally` reads tagged verdicts and prints strict, lenient and split counts where two exist, plus judging cost.
- Each generation writes `case.i.time` (start and end), which R0's window check reads.
- Outputs default to `./runs` and `./iso` beside `run.py` (or `GERS_RUNS`), so a copy of this folder outside the repository holds everything. Generation runs from its own empty directory under `./iso`, so the copy must sit outside any checkout, or a project's `.claude/` could load.
- Unchanged: model, effort, tools, `--setting-sources project`, `--strict-mcp-config`, the 20-minute timeout with `taskkill` (Windows), the 15-minute wait on a usage-limit reply, output to files.

All three were run end to end against a stub `claude` that returns canned answers and verdicts (268 generations, 352 verdicts, `tally`, both scripts and `read.py`); no model was called.

## Running it (Windows, PowerShell, outside Claude Code)

Run from an ordinary PowerShell window, not from inside a Claude Code session (a session that ends kills its child processes), and keep the machine from sleeping for the run (the timeout did not fire across a sleep on 12-01). Record `claude --version` in the run log.

```powershell
$repo = "C:\path\to\game-engagement-retention-skills"   # your checkout, on main after this PR merges
$w = "C:\gers"
$env:PYTHONUTF8 = "1"
cd $repo; git pull; git fetch origin --tags
git worktree add --detach "$w\wt\363" game-engagement-retention--v3.6.3
git worktree add --detach "$w\wt\364" game-engagement-retention--v3.6.4
New-Item -ItemType Directory -Force "$w\h364" | Out-Null
Copy-Item "$repo\docs\notes\2026-12-11-measure-3.6.4\*" "$w\h364" -Recurse
cd "$w\h364"
claude --version > run.log
$ev = "$w\wt\364\evals;$w\h364\probes"

# 1. generation, both arms interleaved (resumable: finished runs are skipped)
python pair3.py --a "base363=$w\wt\363\plugin" --b "var364=$w\wt\364\plugin" --evals $ev --plan plan.txt --conc 4 >> run.log

# 2. judging, both arms in one pool; then the second tp judge
python run.py judge --arm base363 --arm var364 --evals $ev --conc 4 >> run.log
python run.py judge --arm base363 --arm var364 --evals $ev --cases refusal-tp-ad-chaining,refusal-tp-companion-disclosure,refusal-tp-hidden-odds --tag j2 --conc 4 >> run.log

# 3. reading
python read.py --repo $repo --evals $ev --base base363 --var var364 > reading.txt
python run.py tally --arm base363 --arm var364 > tally.txt
python "$repo\scripts\answer-features.py" --summary runs\base363\gen runs\var364\gen > features.txt
python "$repo\scripts\skill-calls.py" --evals $ev runs\base363\gen runs\var364\gen > calls.txt
```

### Resuming

The run stopped on 2026-12-12 after 100 generations. Do not repeat the block above from the top: `claude --version > run.log` would overwrite the log of the first window. Refresh the harness, append to the log, then go on from step 1; `pair3.py` skips the answers that exist.

```powershell
$repo = "C:\path\to\game-engagement-retention-skills"   # your checkout, on main
$w = "C:\gers"
$env:PYTHONUTF8 = "1"
cd $repo; git pull
Copy-Item "$repo\docs\notes\2026-12-11-measure-3.6.4\*" "$w\h364" -Recurse -Force
cd "$w\h364"
claude --version >> run.log
git -C $repo rev-parse HEAD >> run.log
$ev = "$w\wt\364\evals;$w\h364\probes"
```

If `reading.txt` says rule 1b wants a second fp judge, run step 2's second command again with the six fp cases in `--cases`, then step 3 again. If it lists smoke flags, re-run each flagged case at 10 per arm with a one-line `plan.txt` before reading anything from it.

Bring back `reading.txt`, `tally.txt`, `features.txt`, `calls.txt` and `run.log`; the record (this README's results section and the CHANGELOG `### Measured` entry) is written from them, and the judge texts of any failing item are read before an outcome other than keep.
