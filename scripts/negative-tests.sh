#!/usr/bin/env bash
# The five check scripts are trusted because each one fails when the thing it
# guards is broken. That was a list of edits in their headers, run by hand, and
# by 2026-12 the list had rotted without anyone noticing: four of check-claims'
# examples quoted wording no document carried any more, two counts in the
# documents were keyed by no pattern, and check-ethics-rows passed the one row
# its header called unwritable. A list nobody runs is a claim like any other.
#
# This script runs the list. For each edit it copies the tree (with .git, so
# tags and the default branch's ref come along), applies the one edit, runs the
# one check and requires it to fail *with the message that names this edit*. An
# exit 1 for some other reason proves nothing: two of the first fifty edits
# here failed on a neighbouring rule, and would have gone on failing with their
# own rule deleted. Outcomes are reported apart, because they need different
# fixes:
#
#   ROT          the edit applied and the check passed, or failed without the
#                expected message: the check no longer guards this. Fix the
#                check (or, if the rule moved, the expected message here).
#   STALE        the edit no longer applies: the wording it targets is gone
#                from the tree. Fix the edit here, then look at whether the
#                check still keys on anything.
#   FALSE ALARM  an edit that must NOT fail did.
#   SKIP         the edit needs a state the tree is not in. The only such state
#                is a release in flight (the declared version has no tag yet);
#                edits that need a tagged newest release are skipped then, and
#                say so.
#
# Edits are written as patterns, not as today's numbers, so adding an eval case
# or a module does not make them stale.
#
# check-no-facts-in-skills.sh, check-frontmatter.sh and check-ethics-rows.sh
# also carry a self-test they run on every invocation; the edits here test them
# on the real files, which a self-test on a sample cannot. check-claims.sh's
# header lists its edits; for the other scripts this file is the list.
#
# The last section does the same for scripts/release.sh's refusals, with
# --dry-run. It stops before the validators, so it needs no Claude Code CLI.
#
# VERBOSE=1 prints the line each check gave. JOBS=n sets how many edits run at once.
#
# Needs bash, coreutils, git and python3.
# Usage: bash scripts/negative-tests.sh [SCRIPT]   (VERBOSE=1 to see each reason)
#   SCRIPT, e.g. check-frontmatter or release, runs only that script's edits: for
#   the script you are changing. CI runs them all.
set -uo pipefail
cd "$(dirname "$0")/.."
root=$PWD
# The scratch copies must own their git data. In a linked worktree .git is a
# file pointing at the shared repository, so the tag and ref edits below would
# rewrite the real one.
[ -d .git ] || { echo "FAIL: run this from a full clone, not a linked worktree — the edits include git tags and refs"; exit 1; }
[ -n "$(git tag)" ] || { echo "FAIL: this clone has no tags (git fetch --tags); several checks skip without them and their edits would read as rot"; exit 1; }
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
status=0; ran=0; skipped=0; n=0; running=0
only=${1:-}
# Every core up to 4. The checks start hundreds of processes each, and on Windows
# the virus scanner looks at every one: 8 at once kept a 16-core machine at 97%
# CPU and still took 16 minutes, so more jobs mostly buy load.
cores=$(getconf _NPROCESSORS_ONLN 2>/dev/null || nproc 2>/dev/null || echo 2)
JOBS=${JOBS:-$(( cores < 4 ? cores : 4 ))}

# ed sub FILE REGEX REPL        replace the first match; the regex must match
# ed ins FILE REGEX TEXT        insert TEXT as a new line after the first matching line
# ed add FILE TEXT              append TEXT as a new last line
# ed cut FILE REGEX REGEX       delete from the first line matching the first regex
#                               up to (not including) the next line matching the second
ed() {
  python3 - "$@" <<'PY'
import re, sys
op, path, *a = sys.argv[1:]
s = open(path, encoding='utf-8').read()
if op == 'sub':
    s, n = re.subn(a[0], a[1], s, count=1, flags=re.M)
    if n != 1: sys.exit(f'no match for /{a[0]}/ in {path}')
elif op == 'ins':
    lines = s.split('\n')
    for i, l in enumerate(lines):
        if re.search(a[0], l):
            lines[i+1:i+1] = a[1].split('\n'); break
    else: sys.exit(f'no line matches /{a[0]}/ in {path}')
    s = '\n'.join(lines)
elif op == 'add':
    s = s.rstrip('\n') + '\n\n' + a[0] + '\n'
elif op == 'cut':
    lines = s.split('\n'); start = end = None
    for i, l in enumerate(lines):
        if start is None and re.search(a[0], l): start = i
        elif start is not None and re.search(a[1], l): end = i; break
    if start is None or end is None: sys.exit(f'no /{a[0]}/ … /{a[1]}/ range in {path}')
    del lines[start:end]
    s = '\n'.join(lines)
else: sys.exit(f'unknown op {op}')
open(path, 'w', encoding='utf-8', newline='').write(s)
PY
}

# t WANT SCRIPT LABEL EXPECT EDIT…
#   WANT    fail, pass, or reach (the output must contain EXPECT, whatever the exit)
#   SCRIPT  the script under scripts/ to run, with any arguments
#   EXPECT  for fail: an extended regex the script's output must contain
#   EDIT    a function to run in the copy; return 77 to skip (print the reason)
#
# t starts the edit in the background, JOBS at a time, each in its own copy. The
# subshell has its own snapshot of the functions, so redefining `e` for the next
# edit does not touch one already started. `finish` prints the outcomes in order.
t() {
  [[ "$2" == "$only"* ]] || return 0
  n=$((n+1))
  local d="$work/$n"; mkdir "$d"
  ( one "$d" "$@" > "$d/report" 2>&1; exit 0 ) &
  running=$((running+1))
  if [ $running -ge "$JOBS" ]; then
    # bash before 4.3 has no `wait -n`: wait for the whole batch there.
    if wait -n 2>/dev/null; then running=$((running-1)); else wait; running=0; fi
  fi
}
# one DIR WANT SCRIPT LABEL EXPECT EDIT…   run one edit; the outcome goes to DIR/result
one() {
  local d=$1 want=$2 script=$3 label=$4 expect=$5; shift 5
  local res=ok
  cp -a "$root" "$d/t"
  ( cd "$d/t" && "$@" ) > "$d/edit.log" 2>&1; local erc=$?
  if [ $erc -eq 77 ]; then
    echo "SKIP: [${script%% *}] $label — $(tail -1 "$d/edit.log")"; echo skip > "$d/result"; rm -rf "$d/t"; return
  elif [ $erc -ne 0 ]; then
    echo "STALE: [${script%% *}] $label — $(tail -1 "$d/edit.log")"; echo stale > "$d/result"; rm -rf "$d/t"; return
  fi
  # shellcheck disable=SC2086
  ( cd "$d/t" && PATH="$work/bin:$PATH" bash scripts/$script ) > "$d/out.log" 2>&1; local rc=$?
  [ -n "${VERBOSE:-}" ] && printf '%s | %s\n    exit %s: %s\n' "${script%% *}" "$label" "$rc" "$(grep -m1 -E "${expect:-FAIL|OK}" "$d/out.log" | cut -c1-200)"
  if [ "$want" = reach ]; then
    grep -qE "$expect" "$d/out.log" || { echo "FALSE ALARM: [${script%% *}] $label — it stopped before /$expect/:"; grep -m2 FAIL "$d/out.log" | cut -c1-200; res=bad; }
  elif [ "$want" = fail ]; then
    if [ $rc -eq 0 ]; then
      echo "ROT: [${script%% *}] $label — the check still passed"; res=bad
    elif ! grep -qE "$expect" "$d/out.log"; then
      echo "ROT: [${script%% *}] $label — it failed, but not with /$expect/:"; grep -m2 FAIL "$d/out.log" | cut -c1-200; res=bad
    fi
  elif [ $rc -ne 0 ]; then
    echo "FALSE ALARM: [${script%% *}] $label"; head -3 "$d/out.log"; res=bad
  fi
  rm -rf "$d/t"
  echo $res > "$d/result"
}
# Wait for every edit, print the reports in order and add up the outcomes. An
# edit that left no result did not finish, and that is a failure, not a pass.
finish() {
  wait
  local i
  for i in $(seq 1 $n); do
    cat "$work/$i/report"
    case "$(cat "$work/$i/result" 2>/dev/null)" in
      ok)    ran=$((ran+1)) ;;
      bad)   ran=$((ran+1)); status=1 ;;
      skip)  skipped=$((skipped+1)) ;;
      stale) status=1 ;;
      *)     echo "FAIL: edit $i left no result"; status=1 ;;
    esac
  done
}

# --- baseline: an edit proves nothing if the untouched tree already fails -----
for s in scripts/check-*.sh; do
  b=$(basename "$s"); [[ "$b" == "$only"* ]] || continue
  ( bash "$s" > "$work/$b.log" 2>&1; echo $? > "$work/$b.rc" ) &
done
wait
for s in scripts/check-*.sh; do
  b=$(basename "$s"); [[ "$b" == "$only"* ]] || continue
  [ "$(cat "$work/$b.rc" 2>/dev/null)" = 0 ] || { echo "FAIL: $s fails on the untouched tree; fix that first"; head -5 "$work/$b.log"; exit 1; }
done
echo "The untouched tree passes. Running the edits, $JOBS at a time; only problems and skips are printed, at the end."

ADV=plugin/skills/engagement-retention-advisor
IRM=plugin/skills/interaction-reward-moments
RSD=plugin/skills/retention-strategy-designer
GIT="git -c user.name=negative-tests -c user.email=negative-tests@example.invalid -c commit.gpgsign=false -c tag.gpgsign=false"
n_modules=$(find plugin/skills/*/references -name '*.md' | wc -l | tr -d ' ')
name=$(sed -nE 's/.*"name"[[:space:]]*:[[:space:]]*"([^"]+)".*/\1/p' plugin/.claude-plugin/plugin.json | head -1)
version=$(sed -nE 's/.*"version"[[:space:]]*:[[:space:]]*"([^"]+)".*/\1/p' plugin/.claude-plugin/plugin.json | head -1)
# The default branch's remote-tracking ref, resolved the way check-claims.sh does.
default_ref=$(git symbolic-ref -q --short refs/remotes/origin/HEAD 2>/dev/null || echo origin/main)
# Edits that need the newest release to be tagged call this first.
need_tagged() {
  git rev-parse -q --verify "refs/tags/$name--v$version" >/dev/null || \
    { echo "release in flight: $name--v$version is not tagged yet"; return 77; }
}
# Put some work under [Unreleased], whatever state the section is in.
fill_unreleased() {
  if grep -q '^## \[Unreleased\]' CHANGELOG.md; then
    ed ins CHANGELOG.md '^## \[Unreleased\]' '
- An entry waiting for the next release.'
  else
    ed sub CHANGELOG.md '^(## \[[0-9])' '## [Unreleased]\n\n- An entry waiting for the next release.\n\n\1'
  fi
}
drop_unreleased() {
  if grep -q '^## \[Unreleased\]' CHANGELOG.md; then ed cut CHANGELOG.md '^## \[Unreleased\]' '^## \[[0-9]'; fi
}

# --- check-claims.sh ----------------------------------------------------------
C=check-claims.sh
e() { ed sub evals/README.md '[0-9]+ cases across' '999 cases across'; }
t fail $C 'evals/README.md: the case count' 'claims 999 eval cases' e
e() { ed sub evals/README.md 'cases across [a-z]+ families' 'cases across two families'; }
t fail $C 'evals/README.md: the family count' 'claims 2 eval families' e
e() { ed sub README.md '[0-9]+ cases, ([a-z]+ families)' '999 cases, \1'; }
t fail $C 'README.md structure diagram: the case count' 'README.md:[0-9]+ claims 999 eval cases' e
e() { ed sub README.md '(interaction-reward-moments/ +# SKILL\.md \+ )[0-9]+ modules' '\g<1>99 modules'; }
t fail $C 'README.md structure diagram: a per-skill module count' 'claims 99 modules for interaction-reward-moments' e
e() { ed sub README.md '\([0-9]+ per-domain files\)' '(99 per-domain files)'; }
t fail $C 'README.md structure diagram: the per-domain file count' 'claims 99 per-domain files' e
e() { ed sub README.md '(retention-strategy-designer/ +# SKILL\.md) \+ [0-9]+ modules' '\1 and its modules'; }
t fail $C 'README.md structure diagram: a module-count line reworded away' 'the count check has lost its lines' e
e() { ed ins CHANGELOG.md '^## \[' "
- Now $((n_modules - 1)) reference modules."; }
t fail $C 'CHANGELOG.md newest entry: a wrong "N reference modules"' "claims $((n_modules - 1)) reference modules" e
e() { ed sub CONTRIBUTING.md 'the [a-z]+ invariant scripts' 'the twelve invariant scripts'; }
t fail $C 'CONTRIBUTING.md: "the five invariant scripts"' 'claims 12 invariant scripts' e
e() { ed sub CONTRIBUTING.md 'These [a-z]+ run in CI' 'These twelve run in CI'; }
t fail $C 'CONTRIBUTING.md: "These five run in CI"' 'claims 12 scripts run in CI' e
e() { ed sub .github/workflows/checks.yml 'run: bash scripts/check-ethics-rows\.sh' 'run: echo skipped'; }
t fail $C 'checks.yml: a check script is no longer a CI step' "no step running 'bash scripts/check-ethics-rows.sh'" e
e() { ed sub .github/workflows/checks.yml 'run: bash scripts/negative-tests\.sh' 'run: echo skipped'; }
t fail $C 'checks.yml: the negative tests are no longer a CI step' "no step running 'bash scripts/negative-tests.sh'" e
e() { ed sub README.md '[a-z]+ routed skills' 'twelve routed skills'; }
t fail $C 'README.md: "three routed skills"' 'claims 12 skills' e
e() { ed sub plugin/.claude-plugin/plugin.json '"version": "[^"]+"' '"version": "99.0.0"'; }
t fail $C 'plugin.json: a version ahead of the CHANGELOG' 'declares 99.0.0 but the newest CHANGELOG entry' e
e() { need_tagged || return 77; ed add $RSD/references/benchmarks.md 'A line added with no version bump.'; }
t fail $C 'plugin/: a payload file changed under an already-tagged version' 'plugin/ differs from .* needs a version bump' e
e() { need_tagged || return 77; echo x > $IRM/references/new-module.md; }
t fail $C 'plugin/: a payload file added under an already-tagged version' 'plugin/ differs from .* needs a version bump' e
e() { python3 - <<'PY'
import re
s = open('CHANGELOG.md', encoding='utf-8').read()
m = re.search(r'^## \[\d+\.\d+\.\d+\].*?(?=^## \[)', s, flags=re.M | re.S)
entry = re.sub(r'^### (Measured|Not measured)[^\n]*\n', '### Notes\n', m.group(0), flags=re.M)
if entry == m.group(0): raise SystemExit('the newest released entry has no Measured heading to remove')
open('CHANGELOG.md', 'w', encoding='utf-8', newline='').write(s[:m.start()] + entry + s[m.end():])
PY
}
t fail $C 'CHANGELOG.md: the newest release says nothing about what was measured' "has no '### Measured' section" e
e() { python3 - <<'PY'
import re
s = open('CHANGELOG.md', encoding='utf-8').read()
heads = [m.start() for m in re.finditer(r'^## \[\d+\.\d+\.\d+\]', s, flags=re.M)]
s = s[:heads[1]] + '## [0.0.99] — 2026-01-01\n\nAn entry with no tag.\n\n' + s[heads[1]:]
open('CHANGELOG.md', 'w', encoding='utf-8', newline='').write(s)
PY
}
t fail $C 'CHANGELOG.md: an older released entry with no tag' 'documents 0\.0\.99 but there is no tag' e
e() { need_tagged || return 77; fill_unreleased && git tag -d "$name--v$version" >/dev/null; }
t fail $C 'git: the newest release lost its tag while work sits under [Unreleased]' "documents ${version//./\\.} but there is no tag" e
e() { drop_unreleased && git tag -d "$name--v$version" >/dev/null 2>&1; true; }
t pass $C 'git: a release in flight (nothing under [Unreleased], newest version not tagged yet)' '' e
e() { python3 - <<'PY'
import re
s = open('CHANGELOG.md', encoding='utf-8').read()
s = re.sub(r'^## \[Unreleased\].*?(?=^## \[)', '', s, count=1, flags=re.M | re.S)
s = re.sub(r'^(## \[\d[^\n]*\n)', '## [Unreleased]\n\n\\1\nThe twelve routed skills are listed here.\n', s, count=1, flags=re.M)
open('CHANGELOG.md', 'w', encoding='utf-8', newline='').write(s)
PY
git tag -d "$name--v$version" >/dev/null 2>&1; true; }
t fail $C 'CHANGELOG.md: a wrong count in an untagged newest entry, below an empty [Unreleased]' 'claims 12 skills' e
e() { ed add README.md 'The suite has never been executed.'; }
t fail $C 'README.md: "never been executed" is back' 'says the suite has never been executed' e
e() { ed add README.md 'Skill wins 2/2 in the blind comparison.'; }
t fail $C 'README.md: "Skill wins 2/2" is back' 'a retired claim is back: /Skill wins' e
e() { ed add README.md 'Both validators pass.'; }
t fail $C 'README.md: "Both validators pass" is back' 'a retired claim is back: /Both validators' e
e() { ed add evals/README.md 'The six cases must pass 6/6 before a release.'; }
t fail $C 'evals/README.md: the retired 6/6 gate is back' 'still states the retired all-pass 6/6 gate' e
e() { ed sub CONTRIBUTING.md '≥ [0-9]+/60' '≥ 50/60'; }
t fail $C 'CONTRIBUTING.md: the fp gate count no longer matches its Wilson bound' 'CONTRIBUTING.md:[0-9]+ states the gate as ≥ 50/60' e
e() { ed sub evals/README.md '≥ [0-9]+/30' '≥ 27/30'; }
t fail $C 'evals/README.md: the tp gate count no longer matches its Wilson bound' 'evals/README.md:[0-9]+ states the gate as ≥ 27/30' e
e() { ed sub README.md '≥ [0-9]+/60' '≥ 54/60'; }
t fail $C 'README.md: the fp gate count no longer matches its Wilson bound' 'README.md:[0-9]+ states the gate as ≥ 54/60' e
e() { need_tagged || return 77; drop_unreleased && ed ins CHANGELOG.md '^## \[[0-9]' "
Work written into a tagged entry after its tag."; }
t fail $C 'CHANGELOG.md: no [Unreleased], and the tagged newest entry edited' 'entry has changed since .* was cut' e
e() { $GIT commit -q --allow-empty -m x && $GIT tag x--v9.9.9 HEAD; }
t fail $C 'git: a tag on a commit that is not on the default branch' 'tag x--v9\.9\.9 names a commit that is not on' e
e() { local newest; newest=$(git tag --merged "$default_ref" --sort=-creatordate | head -1)
      [ -n "$newest" ] || { echo "no tag is merged into $default_ref in this clone"; return 1; }
      git update-ref "refs/remotes/$default_ref" "$(git rev-parse "$newest^{}~1")"; }
t fail $C 'git: the default branch behind the newest tag' 'names a commit that is not on' e
e() { ed sub plugin/.claude-plugin/plugin.json '"name": "[^"]+"' '"name": "ger"' &&
      ed sub .claude-plugin/marketplace.json '(      "name": )"[^"]+"' '\1"ger"' &&
      python3 -c "
import re
s = open('README.md', encoding='utf-8').read()
open('README.md', 'w', encoding='utf-8', newline='').write(s.replace('/plugin install $name@', '/plugin install ger@'))"; }
t fail $C 'plugin.json: name changed everywhere except LEGACY_NAMES' 'there is no tag ger--v' e
e() { ed sub .claude-plugin/marketplace.json '(      "name": )"[^"]+"' '\1"something-else"'; }
t fail $C 'marketplace.json: the entry names another plugin' "advertises 'something-else'" e
e() { ed sub .claude-plugin/marketplace.json '"source": "\./plugin"' '"source": "https://example.invalid/x.git"'; }
t fail $C 'marketplace.json: source is a URL' "source is 'https://example.invalid" e
e() { ed sub .claude-plugin/marketplace.json '^(  "name": )"[^"]+"' '\1"renamed-marketplace"'; }
t fail $C 'marketplace.json: marketplace renamed, README install line left behind' "never prints '/plugin install" e
e() { rm .claude-plugin/marketplace.json; }
t fail $C 'marketplace.json: missing' 'marketplace.json is missing' e
e() { mkdir evals/results; }
t pass $C 'evals/results/ exists (a results directory is not a case)' '' e

# --- check-shared-blocks.sh ---------------------------------------------------
C=check-shared-blocks.sh
e() { ed ins $IRM/SKILL.md '<!-- ROUTING -->' 'A sentence only this body carries.'; }
t fail $C 'one body: ROUTING block edited' 'interaction-reward-moments/SKILL.md ROUTING block diverges' e
e() { ed ins $RSD/SKILL.md '<!-- CARD -->' 'A sentence only this body carries.'; }
t fail $C 'one body: CARD block edited' 'retention-strategy-designer/SKILL.md CARD block diverges' e
e() { ed ins $ADV/SKILL.md '<!-- LANGUAGE -->' 'A sentence only this body carries.'; }
t fail $C 'one body: LANGUAGE block edited' 'engagement-retention-advisor/SKILL.md LANGUAGE block diverges' e
e() { ed ins scripts/contracts.md '<!-- CARD -->' 'A sentence only the canonical copy carries.'; }
t fail $C 'contracts.md edited alone' 'CARD block diverges from scripts/contracts.md' e
e() { for s in $IRM $RSD $ADV; do ed ins $s/SKILL.md '<!-- ROUTING -->' 'The same new sentence in all three bodies.' || return 1; done; }
t fail $C 'all three bodies edited, contracts.md left behind' 'ROUTING block diverges from scripts/contracts.md' e
e() { ed sub $IRM/SKILL.md '\n(<!-- /CARD -->)' '\n\n\1'; }
t fail $C 'one body: a blank line added before a closing marker' 'interaction-reward-moments/SKILL.md CARD block diverges' e
e() { ed sub $RSD/SKILL.md '<!-- /LANGUAGE -->' ''; }
t fail $C 'one body: a closing marker removed' 'retention-strategy-designer/SKILL.md LANGUAGE block diverges' e
e() { ed ins $ADV/references/jurisdictions-korea.md '<!-- RULE-ZERO -->' 'A sentence only the Korean file carries.'; }
t fail $C 'RULE-ZERO edited in one law file' 'RULE-ZERO diverges' e
e() { ed add $RSD/references/benchmarks.md 'See `${CLAUDE_SKILL_DIR}/references/metric-definitions.md`.'; }
t fail $C 'a reference module with an own-directory pointer' 'must not use own-directory paths' e
e() { ed sub $RSD/references/churn-and-winback.md '(\$\{CLAUDE_SKILL_DIR\}/[^` ]*/)([a-z-]+)\.md' '\1\2-old.md'; }
t fail $C 'a module: one full reference path that resolves to nothing' 'does not exist — .*churn-and-winback.md: \$\{CLAUDE_SKILL_DIR\}' e
e() { ed sub $IRM/SKILL.md '`moment-lenses\.md`' '`moment-lens.md`'; }
t fail $C 'a body: a backticked module name that no file has' 'moment-lens.md \(no reference module has this name\)' e
e() { ed sub $ADV/SKILL.md '<!-- CARD -->' '<!-- CARD --> A sentence on the marker line.'; }
t fail $C 'one body: text added on a marker line' "text on a block marker's line" e
e() { git mv $RSD/references/liveops-cadence.md $RSD/references/cadence.md; }
t fail $C 'a reference module renamed, its mentions left behind' 'a named reference file does not exist — .*liveops-cadence' e
e() { for f in scripts/contracts.md $IRM/SKILL.md $RSD/SKILL.md $ADV/SKILL.md; do ed sub $f '`RSD/benchmarks`' '`RSD/benchmark-table`' || return 1; done; }
t fail $C 'the routing block names a file that does not exist, in all four copies' 'a named reference file does not exist — .*RSD/benchmark-table' e

# --- check-no-facts-in-skills.sh ----------------------------------------------
# These append to the two bodies with room under the byte cap, so the cap rule
# cannot stand in for the rule under test.
C=check-no-facts-in-skills.sh
e() { ed add $RSD/SKILL.md 'Median mobile D7 is 12 for puzzle.'; }
t fail $C 'a benchmark figure in a body' 'benchmark figure in a skill body' e
e() { ed add $RSD/SKILL.md 'Roughly 12% of players churn in week one, e.g. on mobile.'; }
t fail $C 'a percentage beside "e.g." in a body' 'percentage in a skill body' e
e() { ed add $ADV/SKILL.md 'Korean law requires per-item odds disclosure.'; }
t fail $C 'a legal claim in a body' 'legal claim about a jurisdiction' e
e() { python3 -c "open('$ADV/SKILL.md','a').write('\n' + 'word ' * 400)"; }
t fail $C 'a SKILL.md over the byte cap' 'engagement-retention-advisor/SKILL.md\): [0-9]+ bytes, over the 32000-byte' e
e() { python3 -c "open('$RSD/references/benchmarks.md','a').write('x' * 33000)"; }
t fail $C 'a reference module over the byte cap' 'benchmarks.md\): [0-9]+ bytes, over the 32000-byte module cap' e
e() { python3 -c "open('$ADV/references/domain-ethics/games.md','a').write('x' * 33000)"; }
t fail $C 'a per-domain module over the byte cap' 'domain-ethics/games.md\): [0-9]+ bytes, over the 32000-byte module cap' e

# --- check-frontmatter.sh -----------------------------------------------------
C=check-frontmatter.sh
e() { ed sub $IRM/SKILL.md '^name: .*' 'name: some-other-name'; }
t fail $C 'name differs from the directory' 'differs from directory' e
e() { ed sub $ADV/SKILL.md '^description: "' "description: \"$(printf 'x%.0s' $(seq 1 1100)) "; }
t fail $C 'description over 1,024 characters' 'description is [0-9]+ chars \(limit 1,024\)' e
e() { ed sub $RSD/SKILL.md '\A---\n' ''; }
t fail $C 'frontmatter does not open on line 1' 'frontmatter does not open on line 1' e

# --- check-ethics-rows.sh -----------------------------------------------------
C=check-ethics-rows.sh
ROW='^\*\*[^*]+ — T3'
BARE='has no numeric or observable compliant spec'
e() { ed add $ADV/references/domain-ethics/games.md '**Energy — T3 — `energy`.** Energy is forbidden.

**Quest stack — T3 — `quest-stack`.** Spec: at most 3 dailies, 20 minutes in total.'; }
t fail $C 'a spec-less T3 row with a numbered row under it (games)' "$BARE" e
e() { ed ins $ADV/references/domain-ethics/learning.md "$ROW" '
**Energy — T3 — `energy`.** Energy is forbidden.'; }
t fail $C 'a spec-less T3 row with a numbered row under it (learning)' "$BARE" e
e() { ed ins $ADV/references/domain-ethics/learning.md "$ROW" '
**Energy / stamina — T2b / T3 — `energy`.** Energy is forbidden.'; }
t fail $C 'a spec-less row spanning two tiers' "$BARE" e
e() { ed ins $ADV/references/domain-ethics/learning.md "$ROW" '
**Login energy — T3 — `login-energy`.** Energy is forbidden.'; }
t fail $C 'a spec-less row whose slug contains an evidence word' "$BARE" e
e() { ed ins $ADV/references/domain-ethics/learning.md "$ROW" '
**T3 — Energy — `energy`.** Energy is forbidden.'; }
t fail $C 'a T3 label that opens with the tier' 'names T3 in a bold label that is neither a row' e
e() { ed ins $ADV/references/domain-ethics/learning.md "$ROW" '
**Compliant spec (energy, T3).** Energy is forbidden.'; }
t fail $C 'a row dressed as the row-group heading' 'names T3 in a bold label that is neither a row' e
e() { ed ins $ADV/references/domain-ethics/learning.md "$ROW" '
**Energy (T3 — the house rule).** Energy is forbidden.'; }
t fail $C 'a T3 label in a form the script does not read as a row' 'names T3 in a bold label that is neither a row' e
e() { python3 - "$ADV/references/domain-ethics/fortune.md" <<'PY'
import re, sys
p = sys.argv[1]; s = open(p, encoding='utf-8').read()
open(p, 'w', encoding='utf-8', newline='').write(re.sub(r'— T3', '— tier three', s))
PY
}
t fail $C 'a domain file with no T3 row' 'declares no T3 rows' e

# --- all five: nothing to read ------------------------------------------------
e() { mv plugin/skills plugin/skillz; }
t fail check-claims.sh             'plugin/skills/ is not where the script looks' 'plugin/skills/ has 0|references/ has 0' e
t fail check-shared-blocks.sh      'plugin/skills/ is not where the script looks' 'is missing the ROUTING block' e
t fail check-no-facts-in-skills.sh 'plugin/skills/ is not where the script looks' 'nothing was scanned' e
t fail check-frontmatter.sh        'plugin/skills/ is not where the script looks' 'nothing was checked' e
t fail check-ethics-rows.sh        'plugin/skills/ is not where the script looks' 'domain-ethics missing' e

# --- scripts/release.sh: what it refuses --------------------------------------
# Each case commits the copy's state, moves to a local branch named after the
# default branch, then breaks one precondition. --dry-run pushes and tags
# nothing, and every refusal tested here comes before the validators, so no
# Claude Code CLI is needed; a stub `gh` answers `auth status` in case a run
# gets that far.
R='release.sh --dry-run test-message'
mkdir -p "$work/bin"
printf '#!/bin/sh\n[ "$1 $2" = "auth status" ] && exit 0\nexit 1\n' > "$work/bin/gh"; chmod +x "$work/bin/gh"
default_name=${default_ref#origin/}
on_default() { git add -A && $GIT commit -q --allow-empty -m 'state under test' && git checkout -q -B "$default_name"; }
bump() {  # a new version with its own entry, as a release commit would carry
  ed sub plugin/.claude-plugin/plugin.json '"version": "[^"]+"' '"version": "99.0.0"' &&
  ed sub CHANGELOG.md '^(## \[[0-9])' '## [99.0.0] — 2026-01-01\n\n### Changed\n\n- A test release.\n\n### Measured\n\nNothing.\n\n\1'
}
e() { on_default && echo x > untracked-file; }
t fail "$R" 'release: a dirty tree' 'dirty tree' e
e() { on_default && git checkout -q -B some-work-branch; }
t fail "$R" 'release: not on the default branch' "not '$default_name'" e
e() { $GIT tag "$name--v$version" >/dev/null 2>&1; on_default; }
t fail "$R" 'release: the declared version is already tagged' 'already exists' e
e() { ed add $RSD/references/benchmarks.md 'A payload change.' && bump && fill_unreleased && on_default; }
t fail "$R" 'release: entries still under [Unreleased]' "still has entries under '## \[Unreleased\]'" e
e() { local prev; prev=$(git describe --tags --abbrev=0 --match "$name--v*" HEAD) || { echo "no release tag reachable from HEAD"; return 1; }
      git checkout -q "$prev" -- plugin/ && bump && drop_unreleased && on_default; }
t fail "$R" 'release: nothing under plugin/ changed since the last release' 'plugin/ is identical to .* apart from the version' e

# --dry-run after the message was ignored, and the rehearsal of 3.6.6 published it.
# A dirty tree stops the script right after the arguments, should they be accepted.
e() { on_default && echo x > untracked-file; }
t fail 'release.sh test-message --dry-run' 'release: --dry-run after the message' 'usage: ' e
e() { on_default && echo x > untracked-file; }
t fail 'release.sh --dryrun' 'release: an option it does not know' 'usage: ' e

# And two releases it must not refuse. They run on into the checks and the
# validators, which may or may not complete here (CI has no Claude Code CLI),
# so each is required only to get past every guard above.
e() { ed add $RSD/references/benchmarks.md 'A payload change.' && bump && drop_unreleased && on_default; }
t reach "$R" 'release: a bump with a payload change is not refused' '==> Invariant scripts' e
# Windows has no executable bit in the file system, so the index carries it too.
e() { chmod +x plugin/LICENSE && git update-index --chmod=+x plugin/LICENSE && bump && drop_unreleased && on_default; }
t reach "$R" 'release: a bump whose only payload change is a file mode is not refused' '==> Invariant scripts' e

finish
[ $n -gt 0 ] || { echo "FAIL: no edits for a script named '$only'"; exit 1; }
[ $status -eq 0 ] && echo "OK: $ran edits${only:+ for $only}, each caught by its check with the message that names it (or, for those that must pass, passed)$([ $skipped -gt 0 ] && echo "; $skipped skipped, see above")"
exit $status
