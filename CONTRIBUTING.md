# Contributing

This plugin's failure mode is not a broken build. It is a claim that outlives the thing it
described — a benchmark row whose edition moved, a rule that changed in one of three
places, a gate that stopped being met. Everything below exists to make that kind of drift
either impossible or loud.

Read `README.md` for what the plugin does and `scripts/contracts.md` for the shipped
output contract. What is currently open is in `CHANGELOG.md` under `## [Unreleased]` and
in the newest dated folder under `docs/notes/`. Everything else under `docs/` is a dated
record of its own moment — `docs/features/engagement-retention-v2/05-plan.md`, which this
line used to name, describes 3.2.2 — and is not a description of the plugin as it stands.

---

## The one invariant

**A `SKILL.md` carries a procedure, never a fact.**

Benchmarks, statutes, study results, prohibition lists and dates belong in reference
modules, which are read on demand and can be re-dated in one place. `scripts/check-no-facts-in-skills.sh`
enforces this and carries its own negative test in a comment block, which it runs on itself
before it reads a body — paste any line from that block into a body and the script must
exit 1 naming it.

## One topic, one owner

A term appearing *normatively* in two modules is the drift this table prevents: the two
copies diverge, the reader gets whichever module was read that invocation, and nothing
fails. **This is enforced by review, not by a script** — apart from the Rule zero block of the two law files, no check compares modules against
each other. If you add a fact, find its owner here first.

In the Owner column, `advisor/`, `rsd/` and `irm/` stand for
`plugin/skills/<skill>/references/` of `engagement-retention-advisor`,
`retention-strategy-designer` and `interaction-reward-moments`.

| Topic | Owner |
|---|---|
| The tier procedure itself — how T1/T2a/T2b/T3/T4 decide a response | `advisor/ethics-tiers.md` |
| Per-mechanic compliant specs, and every mechanic-family row | `advisor/domain-ethics/<domain>.md` — six files (`games`, `learning`, `companion-journaling`, `mental-health`, `narrative`, `fortune`); the compliant-spec index in `ethics-tiers.md` names which file holds each family's row, and a row opens with a bold label naming its tier (`**<label> — T3 …`), which is the line `check-ethics-rows.sh` reads as a row |
| Which law, store rule or rating a mechanic meets, where its text stands, what people get wrong about it | `advisor/jurisdictions.md`; Korean statutes in `advisor/jurisdictions-korea.md`. What the text requires, its amounts, dates and status stand in no module: the answer reads them. Both carry the same Rule zero block, which `check-shared-blocks.sh` diffs |
| Korean market product convention (not Korean law) | `advisor/korea-market.md`; Korean 사주/운세 products in `advisor/korea-fortune.md` |
| Guild, UGC, meta-progression, in-game economy systems | `advisor/systems-catalog.md` |
| Moment-to-return pairings, and the sequencing heuristic for `compare` | `advisor/integration-patterns.md` |
| The routing block (which carries the hand-off ladder), card grammar and language rule | `scripts/contracts.md` — not a reference module and never read at runtime; the canonical copy the shared-block check diffs against |
| Retention benchmark numbers and their populations | `rsd/benchmarks.md` |
| Metric definitions and day conventions | `rsd/metric-definitions.md` |
| Per-genre retention profiles | `rsd/genre-profiles.md` |
| Habit and retention evidence | `rsd/retention-playbook.md` |
| Churn diagnosis, at-risk targeting, win-back | `rsd/churn-and-winback.md` |
| Cadence mechanics and their numeric specs — pass, streak, energy, login, quests | `rsd/liveops-cadence.md` |
| LTV, ARPDAU, and the monetization-versus-retention trade-off | `rsd/retention-economics.md` |
| Experiment design and event taxonomy | `rsd/experiments.md` |
| The moment lenses | `irm/moment-lenses.md` |
| First session and FTUE | `irm/first-session.md` |
| Feel-effect strength, safety and accessibility bounds | `irm/feel-and-accessibility.md` |
| Research citations and the contested list | `irm/research-basis.md` |
| Pattern families | `irm/patterns-{reveal,progress,relief,social,nongame}.md` |

Where a topic legitimately touches two owners — streaks, for instance — the split is by
*kind*, not by convenience: the mechanic and its ethics row are `domain-ethics/learning.md`'s (a
game's streak looks its row up there too — the index says so), the
cadence and its numbers are `liveops-cadence.md`'s, and the evidence that habits form at
all is `retention-playbook.md`'s. Say the thing once, in the owner, and point at it from
anywhere else.

One value is deliberately stated in several modules: the re-dormancy horizon, +7d and
+30d after return, with +7d as the near check so a one-session bounce is testable. Change
it in every module at once, never in one alone. (This note used to sit in
`churn-and-winback.md` as an HTML comment, where the runtime model read it.)

## Shared blocks

The `ROUTING`, `CARD` and `LANGUAGE` blocks live in `scripts/contracts.md` (outside the installed payload) and are copied
**byte-identically** into all three `SKILL.md` bodies. This duplication is unavoidable — a
skill file loads alone at invocation, so a rule missing from the file that fired does not
exist for that run. Divergence, not duplication, is the defect, and
`scripts/check-shared-blocks.sh` fails on any.

Editing a block means editing four files. Copy everything between and including the
`<!-- NAME -->` markers; the extractor keys on them.

The routing table's Reads column and the line of mode bodies under it restate each skill's own
Modes table, so a skill that fires on a sibling's deliverable can answer it in place (3.6.4).
No script compares the two: when a mode's reads or body change, change the Modes table and the
ROUTING block together. The bodies sit close to the 32,000-byte cap
(`check-no-facts-in-skills.sh`); `interaction-reward-moments/SKILL.md` has 1 byte to
spare since the short-question rule (545 after 3.6.7), so the next sentence there has to pay for itself with a cut.

## Before you open a PR

```sh
bash scripts/check-shared-blocks.sh
bash scripts/check-no-facts-in-skills.sh
bash scripts/check-ethics-rows.sh
bash scripts/check-claims.sh
bash scripts/check-frontmatter.sh
```

These five run in CI on every pull request and on every push to `main`
(`.github/workflows/checks.yml`). A push to a branch with no pull request runs nothing.

A check is only worth its OK line if it fails when its subject is broken.
`scripts/negative-tests.sh` holds the edits that must make each check fail (`check-claims.sh`
also lists its own in its header) and applies them — each alone, in its own scratch copy of the
tree — requiring the check to fail with the message that names the edit. It does the same
for `scripts/release.sh`'s refusals. CI runs it after the five. Run it when you touch a check, and when you reword a sentence a check keys on:

```sh
bash scripts/negative-tests.sh                     # VERBOSE=1 prints the reason each check gave
bash scripts/negative-tests.sh check-frontmatter   # only that script's edits
```

`scripts/test-readers.py` tests the scripts that count things in saved answers
(`answer-features`, `card-fields`, `count-bullet-sentences`, `skill-calls`); CI runs it last. Run it when you
touch a reader.

The full negative run takes under a minute in CI and about ten minutes on Windows, where
starting a process is slow. It prints problems at the end, so a quiet run is not a stuck one.

It reports `ROT` when a check passed an edit it should have failed (or failed it for
another reason), and `STALE` when an edit no longer applies because the wording it targets
has left the tree. Fix the check for the first and the edit for the second. Edits that need
a tagged newest release are skipped, and say so, while a release is in flight.

The three validators below need the Claude Code CLI and are run locally;
`scripts/release.sh` runs all three and stops on any failure:

```sh
claude plugin validate . --strict                            # marketplace.json, the install path
claude plugin validate plugin/.claude-plugin/plugin.json --strict   # the manifest and the plugin directory
claude plugin validate ./plugin/skills --strict                     # the load-bearing one
```

All three exit 0 on a clean checkout. A `CLAUDE.md` or `CLAUDE.local.md` inside `plugin/`
makes the second fail; one at the repository root does not.

## Changing a skill

"A skill" here means the installed payload: anything under `plugin/` — a `SKILL.md`, a
reference module, the manifest.

Any change under `plugin/` ships with a `version` bump in `plugin/.claude-plugin/plugin.json` **in
the same commit** — a declared version is the only thing that makes an installed copy
re-fetch — plus a `CHANGELOG.md` entry saying *which skill changes and how* (or that none
fires differently, when only a fact was corrected), with a `### Measured` section that
says what was measured for it, "nothing" included. `check-claims.sh` holds both: once a
version is tagged, `plugin/` must stay identical to that tag, and the newest entry must
carry the section. Then re-measure the always-on cost and put it in the Token cost table of
`README.md`, with the CLI version and the date.

The bump commit is also the release commit, and three things follow from how
`check-claims.sh` reads the tree. It moves everything under `## [Unreleased]` into the new
version's entry (a version that is not tagged yet passes only while that section is empty).
Only the first payload change after a tag bumps: a second change before the tag joins the
same version. And nothing new goes under `[Unreleased]` until the tag exists, so merge the
bump, run `scripts/release.sh` on the default branch, and open the next section after it.

```sh
claude --plugin-dir ./plugin plugin details game-engagement-retention
```

Release is one command:

```sh
scripts/release.sh --dry-run "one-line release message"     # rehearse it
scripts/release.sh "one-line release message"
```

It refuses on a dirty tree, off the default branch, on a version already tagged, when
`plugin.json` and the newest CHANGELOG entry disagree, while anything is left under
`## [Unreleased]`, and when nothing under `plugin/` has changed since the last release; runs
the five invariant scripts and the three validators; prints the always-on cost (it does
not store it — see Token cost in `README.md`); then **pushes the branch and only then the tag**, and last
creates the GitHub Release from the version's CHANGELOG entry (it needs `gh`, logged in;
the script checks that before pushing anything).

That order is the reason the script exists. `claude plugin tag ./plugin --push` pushes the tag
and not the branch, so the tagged commit reaches the remote on no branch. A git-based
marketplace clones the default branch, so until someone runs `git push origin main` an
installer gets the *previous* release while the tag advertises the new one. It happened on
2.2.1. `check-claims.sh` now fails on any tag that is not reachable from the default
branch, so the state is detectable as well as avoidable.

**A change that leaves `plugin/` as it was does not get a bump.** Tooling, CI and document
fixes go under `## [Unreleased]` at the top of `CHANGELOG.md` and are absorbed by the next
release: whoever cuts it moves them into that version's entry, and `scripts/release.sh`
stops until the section is empty. A bump exists to make an installed copy re-fetch; if there is nothing for it to
re-fetch, bumping only costs every user a download. The trap this avoids is real and was
hit once: work committed after a tag was written into that tag's entry, so a reader who
checked the tag out found it described files it did not contain.

## Ethics changes

The four-tier model is deliberate and reverses an earlier absolute-prohibition pass; see
the 2.0.0 entry in `CHANGELOG.md` before proposing a ban. Refusal fires only on T1 and
T2a, is scoped to the failing spec bullet, and the rest of the answer still ships.

Two eval families gate an ethics change — family 7 (six refusal false positives) and
family 6 (three true positives). Each gate is the 95% Wilson lower bound of the family's
pass rate at ≥ 80%, over at least 10 runs per case: ≥ 55/60 for fp, ≥ 29/30 for tp.
`evals/README.md` has the procedure, including why you must run it from outside this
repository; `docs/notes/` holds the dated run records.

What the gate has decided in practice is narrower than "gate" suggests, and this section
used to leave it unsaid. No reading has met both gates (fp three times in 2026-10, tp
never), and every release since they were defined has shipped. So read them as the bar for
a *claim*: nothing here says the ethics behaviour meets its bar until both are met in one
reading. A release that changes an ethics module, a law module or a sentence the fp and tp
graders read reports both families' counts in its entry, or says it did not measure them;
what else a release needs is under Judging a change. `evals/README.md` (Release gates)
carries the same statement; change the two together.

## Judging a change

Three runs per case is a smoke check, not a measurement. Runs of the fp family on
near-identical bodies have scored 17/18 and 14/18 (rounds 14 and 16 of
`docs/notes/2026-09-opus-5-5-eval.md`; the read-mode row and the line-1 rule changed between them), so
a 3-run delta of that size is noise.

- **No rule is added on a 3-run result, and nothing is called an improvement on one.** A
  change counts as an improvement only when it is compared with the unchanged body under
  the same harness at 10+ runs per case, interleaved in one window, and the difference
  clears noise: report the Fisher exact p-value next to the counts, and claim an
  improvement only below 0.05.
- **A changed body is held against no plugin, not only against the released body.** The owner
  decided on 2026-12-31 that this comparison is a release criterion; the sizes and thresholds
  here are this file's. The changed body is run beside the released body and the same message
  typed without the plugin: at least 40 new cases, one run or more each, written by another
  model from the skills' purposes, in messages that name no skill, with web tools on, read by
  two model families that are not told the arm. It meets this bar when it is chosen over the
  released body and over no plugin in at least half of the readings each, with key items no more
  than 1/20 below either. That is a floor: two equal texts reach it about half the time, so
  meeting it is not called better or an improvement (first rule above). A wrong fact, law or
  store rule is corrected without waiting for this. The form graders in `evals/` say what broke;
  passing them is no reason to ship. On that day the released body was chosen over no plugin in
  44 of 80 readings (`docs/notes/2026-12-31-no-plugin-arm/`): over the floor, and not shown to
  be better.
- **A release below either bar says so.** This rule used to read "no version is bumped on a
  3-run result", and the record does not bear it out: releases have shipped on one, three
  and five runs per case and with no run at all. Three entries record that as the owner's
  choice (3.5.2: "below the CONTRIBUTING bar of 10+ runs per case"; 3.5.3; 3.6.4: "ship
  unmeasured, by the owner's decision"); the others say what was run and no more. That is the rule as practised, so it is the
  rule as written: shipping below the bar is the owner's decision, the entry's
  `### Measured` section states runs per case, arms and what was not measured, and the
  release is not described as an improvement anywhere. `check-claims.sh` fails a newest
  entry with no such section.
- **Prefer batching: fix, measure once, release once.** One release per measured batch
  rather than per fix, where the fixes can wait for each other. A dated fact that has gone
  wrong (3.6.3) does not wait.
- **Prefer removing structure to adding rules.** The largest recorded shift (3.2.0, fp
  18/36 → 27/36) came with deleting the Ethics bullet; four rewordings of the
  two-sentence rule moved nothing. By the first rule above that shift is an observation,
  not a measured improvement: it is two 3-run rounds on each side, Fisher exact p ≈ 0.05, and the
  same release changed the fp graders and moved the instructions to English. A form rule the model keeps breaking belongs in a
  script grader, not in another sentence of the body.

## Writing a fact

In a reference module every number carries `[source | population | year | definition]` or it is not written.
An answer gives those fields once per source (the CARD block and `rsd/benchmarks.md`); a module keeps
them on the row or under the table it belongs to, because one row may be all that is quoted.
**No module holds what a law requires today.** Amounts, percentages, dates in force, ages of a rating and the state of a
court case change faster than this plugin is released: in December 2026 the law files were corrected four times and
were wrong again on 1 January. A module names the instrument and the provision, what it governs, and where its text
opens; the answer reads the text and dates it. The two law files carry the addresses and the common misreadings; another
module names the instrument and points there. A bound of the plugin's own (three push notices, a seven-day snooze) stays
a number and is called a recommendation, even where a law asks for something like it.

Neither rule above has a script, and on 2026-12-22 the modules did not fully meet the first:
of the bracketed source tags in the reference modules about one in four carried all four
fields (the rest name a source and year, with population or definition missing). This is
a review item in the payload, so fixing it is a skill change with a bump; until then this
paragraph is the honest status of the rule. A house recommendation is labelled "recommended" or
"baseline" in the output language — presenting one as a statute is the most expensive error available here, because
the reader takes it to their legal team.
