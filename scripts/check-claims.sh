#!/usr/bin/env bash
# The recurring failure in this repository is a claim that outlives the thing it
# described: a benchmark row whose edition moved, a "Skill wins 2/2" headline,
# the `Mode:` contract, "both validators pass", and a 6/6 release gate that had
# never been executed. Two of the other invariant scripts exist because of that
# class. This one closes the loop on the documents themselves: it re-derives
# from the tree every count and version the prose asserts, and fails when they
# disagree.
#
# It deliberately checks only what the tree can prove. Measured figures — the
# always-on token cost, an A/B margin — need a tool this script does not have,
# so they are out of scope here and stay the release ritual's job.
#
# NEGATIVE TEST — each single edit below must make this script exit 1 naming
# it. scripts/negative-tests.sh applies every one of them to a scratch copy and
# CI runs it, so a check that has rotted, or an example whose wording has left
# the tree, fails there instead of sitting in this comment.
#
#   evals/README.md: "39 cases across ten families" -> "40 cases across ten families"
#   evals/README.md: "39 cases across ten families" -> "39 cases across nine families"
#   README.md:      "39 cases, ten families" (structure diagram) -> "40 cases, ten families"
#   README.md:      "SKILL.md + 9 modules" (structure diagram)   -> "SKILL.md + 10 modules"
#   README.md:      "(6 per-domain files)" (structure diagram)   -> "(5 per-domain files)"
#   CHANGELOG.md:   add "29 reference modules" under [Unreleased] (the tree has 30)
#   CONTRIBUTING.md: "the five invariant scripts"  -> "the six invariant scripts"
#   CONTRIBUTING.md: "These five run in CI"        -> "These six run in CI"
#   README.md:      "three routed skills"          -> "four routed skills"
#   plugin.json:    version                        -> one minor ahead of the CHANGELOG
#   CHANGELOG.md:   insert "## [x.y.z]" with no tag below the newest *released* entry
#   README.md:      re-add "never been executed" (docs/notes/ has eval records)
#   README.md:      re-add "Skill wins 2/2" or "Both validators pass"
#   CHANGELOG.md:   delete the [Unreleased] section, then edit the newest released
#                   entry (a tagged newest entry that no longer matches its tag)
#   git:            `git tag x--v9.9.9 HEAD` on an unpushed commit, or reset
#                   origin/main behind a tag (a tag pushed without its branch)
#   evals/:         `mkdir evals/results` must NOT fail (a case is a directory
#                   holding prompt.md; a results directory is not a case)
#   checks.yml:     replace the step that runs a check script, or the negative tests
#   CONTRIBUTING.md: "≥ 55/60" -> "≥ 50/60" (a gate count the Wilson bound does not give)
#   plugin/:        change or add a file while the declared version is already tagged
#   CHANGELOG.md:   rename the newest released entry's "### Measured" heading
#   git:            delete the newest release's tag while work sits under [Unreleased]
#                   (with nothing under [Unreleased] this must NOT fail: a release in flight)
#   plugin.json:    rename "name" without adding the old one to LEGACY_NAMES
#                   (every tag cut under the old prefix goes missing at once)
#   marketplace.json: plugins[0].name -> anything but plugin.json's name, or
#                   source "./plugin" -> a URL, or the marketplace "name" changed
#                   without the README install lines
#
# The list was first run by hand on 2026-09-06. By 2026-12-22 four of its
# examples quoted wording no document carried any more, and the counts in
# README's structure diagram and CONTRIBUTING's "These five run in CI" were
# keyed by no pattern, so they could change freely. That is why the list is now
# executed: when a document's wording changes, change the edit in
# scripts/negative-tests.sh with it.
#
# Not caught, and not a gap: a count written only in prose with no noun this
# script keys on ("thirty-eight of them"). The house style is to write the
# number next to the thing it counts, which is what makes this check possible.
#
# One interaction worth knowing. `## [Unreleased]` is load-bearing, not
# decoration: without it, the newest entry is a tagged release, and this script
# grades that entry's counts — true when it shipped — against today's tree. The
# resulting failure is correct ("the documents no longer describe the tree") and
# the remedy is to open an Unreleased section, which is what CONTRIBUTING says.
set -uo pipefail
cd "$(dirname "$0")/.."
status=0
DOCS="README.md CHANGELOG.md evals/README.md CONTRIBUTING.md"

fail() { echo "FAIL: $*"; status=1; }

# CHANGELOG.md is a historical record. "three invariant checks" was true when
# 2.0.0 shipped and rewriting it would be falsifying the past, so only the
# newest entry — the one that describes the plugin as it stands — is scanned.
# That is everything above the SECOND `## [` heading of any kind: with an
# `## [Unreleased]` section present the newest entry is that one and the newest
# released version is already history, and without it the newest version is the
# entry. Keying on `## [x.y.z]` instead would make the range span both.
#
# One exception: while a release is in flight, an empty `## [Unreleased]` stands above
# a version that has no tag yet. That version's entry is the one being written, so the
# range runs through it, to the third heading. With no tags at all (a shallow checkout)
# nothing can be told apart and the range stays short.
cl_nth=2
if grep -qE '^## \[Unreleased\]' CHANGELOG.md && [ -n "$(git tag 2>/dev/null)" ]; then
  cl_new=$(grep -oE '^## \[[0-9]+\.[0-9]+\.[0-9]+\]' CHANGELOG.md | head -1 | tr -d '#[] ')
  [ -n "$(git tag -l "*--v$cl_new")" ] || cl_nth=3
fi
cl_end=$(grep -nE '^## \[' CHANGELOG.md | sed -n "${cl_nth}p" | cut -d: -f1)
cl_end=${cl_end:-$(wc -l < CHANGELOG.md)}

# grep over the docs, dropping two kinds of hit that are not assertions:
# a CHANGELOG hit inside a superseded entry, and any line that quotes wording in
# order to correct it — the house style writes those as `old → new`, and the old
# half is a quotation, not a claim.
claims() {
  grep -noE "$1" $DOCS \
    | awk -F: -v end="$cl_end" '$1 != "CHANGELOG.md" || $2 < end' \
    | while IFS=: read -r f l t; do
        sed -n "${l}p" "$f" | grep -q '→' && continue
        printf '%s:%s:%s\n' "$f" "$l" "$t"
      done
}

# Spelled-out numbers, because the house style writes small counts as words.
word2num() {
  case "$1" in
    one) echo 1;; two) echo 2;; three) echo 3;; four) echo 4;; five) echo 5;;
    six) echo 6;; seven) echo 7;; eight) echo 8;; nine) echo 9;; ten) echo 10;;
    eleven) echo 11;; twelve) echo 12;;
    *) echo "$1";;
  esac
}

# --- the tree, re-derived every run -----------------------------------------
# A case is a directory that holds a prompt.md. Counting every directory would
# turn a results or scratch directory under evals/ into a false "40 cases".
n_cases=$(ls evals/*/prompt.md 2>/dev/null | wc -l | tr -d ' ')
n_families=$(grep -c '^### [0-9][0-9]* — ' evals/README.md)
# A module is any .md under a skill's references/, including the per-domain
# files under references/domain-ethics/ (3.4.0): each is read on its own at
# runtime and each is bounded by the module byte cap, so each counts as one.
n_modules=$(find plugin/skills/*/references -name '*.md' 2>/dev/null | wc -l | tr -d ' ')
n_skills=$(ls plugin/skills/*/SKILL.md 2>/dev/null | wc -l | tr -d ' ')
n_scripts=$(ls scripts/check-*.sh 2>/dev/null | wc -l | tr -d ' ')
name=$(sed -nE 's/.*"name"[[:space:]]*:[[:space:]]*"([^"]+)".*/\1/p' plugin/.claude-plugin/plugin.json | head -1)

# The plugin `name` is the tag prefix, so shortening it orphans every tag cut
# under the old one. `game-engagement-retention-skills` became
# `game-engagement-retention` on 2026-09-06; the three tags that predate it are
# left alone, because a tag is a historical fact and re-cutting them would
# claim a name those releases never shipped under. Both prefixes resolve here.
# Nothing new is ever written under a legacy name: release.sh and
# `claude plugin tag` both derive the prefix from plugin.json.
LEGACY_NAMES="game-engagement-retention-skills"
resolve_tag() {  # $1 = version; echoes the tag that carries it, or nothing
  for n in "$name" $LEGACY_NAMES; do
    if git rev-parse -q --verify "refs/tags/$n--v$1" >/dev/null; then
      echo "$n--v$1"; return 0
    fi
  done
  return 1
}

# --- 1. counts asserted in prose --------------------------------------------
# "39 cases across ten families" (evals/README.md) and "39 cases, ten families"
# (README.md's structure diagram).
while IFS=: read -r f l text; do
  [ -z "${text:-}" ] && continue
  c=$(printf '%s' "$text" | sed -E 's/^([0-9]+) cases(,| across) ([a-z]+) families$/\1/')
  w=$(printf '%s' "$text" | sed -E 's/^([0-9]+) cases(,| across) ([a-z]+) families$/\3/')
  w=$(word2num "$w")
  [ "$c" = "$n_cases" ]    || fail "$f:$l claims $c eval cases; the tree has $n_cases"
  [ "$w" = "$n_families" ] || fail "$f:$l claims $w eval families; evals/README.md defines $n_families"
done < <(claims '[0-9]+ cases(,| across) [a-z]+ families')

# "24 reference modules". The word form ("three reference modules") is the
# per-invocation read ceiling, a different quantity, so digits only.
while IFS=: read -r f l text; do
  [ -z "${text:-}" ] && continue
  c=${text%% *}
  [ "$c" = "$n_modules" ] || fail "$f:$l claims $c reference modules; the tree has $n_modules"
done < <(claims '[0-9]+ reference modules')

# README.md's structure diagram states the count per skill:
#   "interaction-reward-moments/      # SKILL.md + 9 modules"
#   "engagement-retention-advisor/    # SKILL.md + 7 modules + domain-ethics/ (6 per-domain files)"
# These are the only present-tense module counts, so they are keyed by skill
# directory: the top-level .md files under references/, and the per-domain files.
seen_modules=0
while IFS= read -r hit; do
  [ -z "$hit" ] && continue
  l=${hit%%:*}; text=${hit#*:}
  seen_modules=$((seen_modules+1))
  skill=$(printf '%s' "$text" | sed -E 's/^[^a-z0-9]*([a-z0-9-]+)\/.*/\1/')
  c=$(printf '%s' "$text" | sed -E 's/.*SKILL\.md \+ ([0-9]+) modules?.*/\1/')
  have=$(ls "plugin/skills/$skill/references/"*.md 2>/dev/null | wc -l | tr -d ' ')
  [ "$c" = "$have" ] || fail "README.md:$l claims $c modules for $skill; plugin/skills/$skill/references/ has $have"
  if printf '%s' "$text" | grep -qE '\([0-9]+ per-domain files\)'; then
    c=$(printf '%s' "$text" | sed -E 's/.*\(([0-9]+) per-domain files\).*/\1/')
    have=$(ls "plugin/skills/$skill/references/domain-ethics/"*.md 2>/dev/null | wc -l | tr -d ' ')
    [ "$c" = "$have" ] || fail "README.md:$l claims $c per-domain files for $skill; references/domain-ethics/ has $have"
  fi
done < <(grep -nE '[a-z0-9-]+/ +# SKILL\.md \+ [0-9]+ modules?' README.md)
[ "$seen_modules" = "$n_skills" ] || \
  fail "README.md's structure diagram states a module count for $seen_modules skills; plugin/skills/ has $n_skills — the count check has lost its lines"

# "all three scripts", "three invariant checks", "three invariant scripts",
# and CONTRIBUTING's "These five run in CI".
# The count token must be a number, or "bash scripts/check-*.sh" matches too.
NUM='(one|two|three|four|five|six|seven|eight|nine|ten|eleven|twelve|[0-9]+)'
while IFS=: read -r f l text; do
  [ -z "${text:-}" ] && continue
  w=$(printf '%s' "$text" | sed -E 's/^(all )?([a-z0-9]+) (invariant )?(checks|scripts)$/\2/')
  w=$(word2num "$w")
  [ "$w" = "$n_scripts" ] || fail "$f:$l claims $w invariant scripts; scripts/ has $n_scripts"
done < <(claims "(all )?$NUM (invariant )?(checks|scripts)\\b")
while IFS=: read -r f l text; do
  [ -z "${text:-}" ] && continue
  w=$(word2num "$(printf '%s' "$text" | sed -E 's/^These ([a-z0-9]+) run in CI$/\1/')")
  [ "$w" = "$n_scripts" ] || fail "$f:$l claims $w scripts run in CI; scripts/ has $n_scripts"
done < <(claims "These $NUM run in CI")

# The count above is compared with scripts/check-*.sh, which says nothing about
# what CI runs. So each of those scripts, and the negative tests, must be a step
# of the workflow; a script that exists and is not run there guards nothing.
wf=.github/workflows/checks.yml
if [ -f "$wf" ]; then
  for sc in scripts/check-*.sh scripts/negative-tests.sh; do
    grep -qE "^[[:space:]]*(-[[:space:]]+)?(run:[[:space:]]*)?([A-Z_]+=[^[:space:]]+[[:space:]]+)*bash $sc([[:space:]]|$)" "$wf" || \
      fail "$wf has no step running 'bash $sc' — the documents say CI runs it"
  done
else
  fail "$wf is missing — the documents say the checks run in CI"
fi

# "three routed skills", "the three skills". A number token again, and only
# the full set — "two of the three skills" is a subset, not a count claim.
while IFS=: read -r f l text; do
  [ -z "${text:-}" ] && continue
  w=$(printf '%s' "$text" | sed -E 's/^(the )?([a-z0-9]+) (routed )?skills$/\2/')
  w=$(word2num "$w")
  [ "$w" = "$n_skills" ] || fail "$f:$l claims $w skills; plugin/skills/ has $n_skills"
done < <(claims "\\b(the )?$NUM (routed )?skills\\b" | grep -v ' of the ')

# --- 2. the declared version is the one the changelog documents --------------
declared=$(sed -nE 's/.*"version"[[:space:]]*:[[:space:]]*"([^"]+)".*/\1/p' plugin/.claude-plugin/plugin.json | head -1)
newest=$(grep -oE '^## \[[0-9]+\.[0-9]+\.[0-9]+\]' CHANGELOG.md | head -1 | tr -d '#[] ')
[ -n "$declared" ] || fail "no version in plugin/.claude-plugin/plugin.json"
[ "$declared" = "$newest" ] || \
  fail "plugin.json declares $declared but the newest CHANGELOG entry is $newest — an installed copy re-fetches on the declared version, so the two cannot drift"

# A change under plugin/ ships with a version bump in the same commit
# (CONTRIBUTING, Changing a skill): the declared version is the only thing that
# makes an installed copy re-fetch. So once the declared version is tagged, the
# payload is frozen at that tag; a difference means a payload change rode in
# without its bump. A version with no tag yet is the release in flight and is
# free to change.
declared_tag=$(resolve_tag "$declared" || true)
if [ -n "$declared_tag" ]; then
  if ! git diff --quiet "$declared_tag" -- plugin/ 2>/dev/null || \
     [ -n "$(git ls-files --others --exclude-standard -- plugin/ 2>/dev/null)" ]; then
    fail "plugin/ differs from $declared_tag but plugin.json still declares $declared — a change under plugin/ needs a version bump in the same commit, or installed copies never re-fetch it"
    git diff --stat "$declared_tag" -- plugin/ 2>/dev/null | tail -4
  fi
fi

# Every release says what was measured for it, including "nothing". The gates
# and the 10-run rule are bars for a claim, and a release can ship below them
# only if its entry says so (CONTRIBUTING, Judging a change); a missing section
# is the one way to ship below them silently.
if [ -n "$newest" ]; then
  awk -v v="## [$newest]" 'index($0,v)==1 {on=1; next} on && /^## \[/ {exit} on' CHANGELOG.md \
    | awk '/^### (Measured|Not measured)/ {on=1; next} on && /^### / {on=0} on && NF {found=1} END {exit !found}' || \
    fail "the [$newest] CHANGELOG entry has no '### Measured' section with text under it — say what was measured for this release, or that nothing was and why"
fi

# --- 3. every release the changelog says is tagged, is tagged ----------------
# CHANGELOG states tags begin at 2.1.0; earlier releases predate the ritual.
unreleased_body=$(awk '/^## \[Unreleased\]/ {on=1; next} on && /^## \[/ {exit} on' CHANGELOG.md | tr -d '[:space:]')
if [ -n "$(git tag 2>/dev/null)" ]; then
  for v in $(grep -oE '^## \[[0-9]+\.[0-9]+\.[0-9]+\]' CHANGELOG.md | tr -d '#[] '); do
    case "$v" in 1.*|2.0.*) continue;; esac
    # The version plugin.json declares can be the release in flight: its entry
    # is written and its tag does not exist yet. Requiring one then would
    # deadlock scripts/release.sh, which runs this check before tagging. But a
    # release in flight has nothing under [Unreleased] (release.sh stops
    # otherwise), so once work sits there the declared version is a release
    # that has shipped, and it is the one users are installing: it must be
    # tagged like the rest.
    [ "$v" = "$declared" ] && [ -z "$unreleased_body" ] && continue
    resolve_tag "$v" >/dev/null || \
      fail "CHANGELOG documents $v but there is no tag $name--v$v (nor under any legacy name)$([ "$v" = "$declared" ] && echo " — if $v is a release in flight, move the [Unreleased] entries into its entry first")"
  done
else
  echo "note: no tags fetched, skipping the tag-coverage check (CI needs fetch-depth: 0)"
fi

# --- 4. a tagged release's entry describes the tree that carries that tag -----
# The trap: tag a release, keep working, and write the new work into the entry
# the tag already froze. A reader who checks the tag out then finds a changelog
# describing files it does not contain. This was hit once, in 2.2.1.
#
# Newest entry only, and only when it names a tagged version. Annotating an
# older entry with a correction pointer — "(corrected in 2.2.1: …)" — is good
# practice and is deliberately left alone; 2.1.0 carries one.
entry() {  # $1 = version; reads a CHANGELOG on stdin
  awk -v v="## [$1]" 'index($0,v)==1 {on=1; print; next} on && /^## \[/ {exit} on {print}'
}
newest_heading=$(grep -oE '^## \[[^]]+\]' CHANGELOG.md | head -1)
if [ -n "$(git tag 2>/dev/null)" ] && [ "$newest_heading" != "## [Unreleased]" ]; then
  v=${newest_heading#'## ['}; v=${v%]}
  tag=$(resolve_tag "$v")
  if [ -n "$tag" ]; then
    now=$(entry "$v" < CHANGELOG.md)
    was=$(git show "$tag^{}:CHANGELOG.md" 2>/dev/null | entry "$v")
    if [ -n "$was" ] && [ "$now" != "$was" ]; then
      fail "the [$v] entry has changed since $tag was cut, and it is still the newest entry — a reader checking that tag out gets a changelog describing a tree it does not have. Put post-tag work under '## [Unreleased]' instead"
      diff <(printf '%s\n' "$was") <(printf '%s\n' "$now") | head -6
    fi
  fi
fi

# --- 5. every tag is reachable from the published branch ---------------------
# `claude plugin tag ./plugin --push` pushes the TAG, not the branch. The commit it
# names then exists on the remote as a dangling object: `git ls-remote --tags`
# resolves it, but it is on no branch. A git-based marketplace clones the
# default branch, so during that window an installer gets the previous release
# while the tag says otherwise. `git push origin main` is the missing half, and
# scripts/release.sh does both in order.
#
# The branch tested is the default branch, never the current branch's upstream:
# an installer clones the default branch, and a work branch forked before the
# newest tag would otherwise fail here with nothing unpushed.
remote_branch=$(git symbolic-ref -q --short refs/remotes/origin/HEAD 2>/dev/null || echo origin/main)
if [ -n "$(git tag 2>/dev/null)" ] && git rev-parse -q --verify "$remote_branch" >/dev/null 2>&1; then
  for t in $(git tag); do
    c=$(git rev-parse -q --verify "$t^{}" 2>/dev/null) || continue
    git merge-base --is-ancestor "$c" "$remote_branch" 2>/dev/null || \
      fail "tag $t names a commit that is not on $remote_branch — the tag was pushed without the branch, and an installer cloning the default branch does not get this release. Run: git push origin ${remote_branch#origin/} (from the branch that carries the tag)"
  done
else
  echo "note: no tags or no $remote_branch, skipping the tag-reachability check"
fi

# --- 6. the eval suite's execution state, as the documents describe it -------
# The suite has been run (docs/notes/ holds dated records), so "never been
# executed" is now a stale claim. It sat in README.md, evals/README.md and
# CONTRIBUTING.md for three releases after the runs, because the old check only
# looked for evals/results/, which no documented procedure writes. The retired
# "6/6" / "3/3" all-pass gate is pinned out for the same reason: it is the
# wording that outlived its definition.
if ls docs/notes/*eval*.md >/dev/null 2>&1; then
  for f in README.md evals/README.md CONTRIBUTING.md; do
    grep -qiE "never been (fully )?executed" "$f" && \
      fail "$f says the suite has never been executed, but docs/notes/ has eval records"
    grep -qE "6/6 — release gate|at 6/6 or|must pass 6/6" "$f" && \
      fail "$f still states the retired all-pass 6/6 gate; the gate is the Wilson lower bound"
  done
  grep -q "Wilson" evals/README.md || fail "evals/README.md must define the statistical release gate"
  # The gate is stated in three documents as a bound and as the count that
  # meets it ("≥ 55/60", "≥ 29/30"). The count is derived, so it is re-derived:
  # the smallest k of n whose 95% Wilson lower bound reaches the stated 80%.
  wilson_min() {  # $1 = n
    awk -v n="$1" 'BEGIN { z = 1.959964
      for (k = 0; k <= n; k++) { p = k / n
        lb = (p + z*z/(2*n) - z * sqrt(p*(1-p)/n + z*z/(4*n*n))) / (1 + z*z/n)
        if (lb >= 0.80) { print k; exit } } }'
  }
  for n in 60 30; do
    want=$(wilson_min "$n"); seen=0
    while IFS=: read -r f l text; do
      [ -z "${text:-}" ] && continue
      seen=$((seen+1))
      k=$(printf '%s' "$text" | sed -E 's/^≥ ([0-9]+)\/.*/\1/')
      [ "$k" = "$want" ] || fail "$f:$l states the gate as ≥ $k/$n; the 95% Wilson lower bound first reaches 80% at $want/$n"
    done < <(grep -noE "≥ ?[0-9]+/$n\b" README.md CONTRIBUTING.md evals/README.md | sed -E 's/≥([0-9])/≥ \1/')
    [ "$seen" -gt 0 ] || fail "no document states the gate count for n=$n any more — the gate-number check has lost its lines"
  done
  for f in README.md CONTRIBUTING.md evals/README.md; do
    tr '\n' ' ' < "$f" | grep -qE '(lower bound|LB)[^.|]{0,60}≥ 80%' || fail "$f no longer states the gate as a Wilson lower bound of ≥ 80%"
  done
else
  fail "no docs/notes/*eval*.md record — the documents claim runs exist"
fi

# --- 7. the self-hosted marketplace installs this plugin ----------------------
# This repository serves itself: `/plugin marketplace add
# ajitta/Game-Engagement-Retention-Skills` reads .claude-plugin/marketplace.json.
# Two manifests now have to agree, and the break is quiet — rename in plugin.json,
# leave the entry behind, and `/plugin install` resolves to nothing while
# `claude plugin validate . --strict` still passes. Pinned here: one entry, its
# name is plugin.json's name, its source is this repository's root, and the
# install line the README prints names this marketplace and this plugin.
mp=.claude-plugin/marketplace.json
if [ ! -f "$mp" ]; then
  fail "$mp is missing — README's install command adds this repository as a marketplace and would fail"
else
  mp_name=$(sed -nE 's/^  "name"[[:space:]]*:[[:space:]]*"([^"]+)".*/\1/p' "$mp" | head -1)
  entries=$(grep -cE '^      "name"[[:space:]]*:' "$mp")
  entry_name=$(sed -nE 's/^      "name"[[:space:]]*:[[:space:]]*"([^"]+)".*/\1/p' "$mp" | head -1)
  entry_src=$(sed -nE 's/^      "source"[[:space:]]*:[[:space:]]*"([^"]*)".*/\1/p' "$mp" | head -1)
  [ "$entries" = "1" ] || fail "$mp lists $entries plugins; this repository serves one — a second entry is the catalog repository's job"
  [ "$entry_name" = "$name" ] || fail "$mp advertises '$entry_name' but plugin.json declares '$name'; the README install line would resolve to nothing"
  [ "$entry_src" = "./plugin" ] || fail "$mp source is '${entry_src:-<not a string>}', not './plugin'; the installer caches exactly that directory, and a URL defeats self-hosting"
  grep -qF "/plugin install $name@$mp_name" README.md || \
    fail "README.md never prints '/plugin install $name@$mp_name' — the self-hosted install line no longer matches $mp"
fi

# --- 8. claims retired as false, which must not come back -------------------
# Each was in a shipped document and each was wrong.
retired=(
  "Skill wins 2/2"            # a headline that outlived its test
  "Both validators[^.]{0,60}pass"  # there are three, and when this was written one
                              # of them failed locally. Scoped to the assertion —
                              # naming validators in order to run them is not it.
  "and run \*\*manually\*\*"  # the suite is documented to run, not run
  "all in CI"                 # the three validate targets are local; CI has no CLI
)
# CHANGELOG.md and docs/ are historical records: an entry saying a claim was
# retired has to quote it. Only the documents that assert things about the
# plugin as it stands are scanned, and a line quoting a claim to correct it
# (an arrow, "no longer", "instead of") is not an assertion of it.
for claim in "${retired[@]}"; do
  hits=$(grep -rniE "$claim" README.md CONTRIBUTING.md evals/README.md 2>/dev/null \
         | grep -vE '→|->|no longer|instead of|SUPERSEDED' || true)
  [ -n "$hits" ] && { fail "a retired claim is back: /$claim/"; printf '%s\n' "$hits" | head -3; }
done

[ $status -eq 0 ] && echo "OK: every count, version and gate claim in the docs matches the tree ($n_cases cases, $n_families families, $n_modules modules, $n_skills skills, $n_scripts scripts, v$declared)"
exit $status
