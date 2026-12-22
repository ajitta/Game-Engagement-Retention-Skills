#!/usr/bin/env bash
# The five check scripts are trusted because each one fails when the thing it
# guards is broken. That was a list of edits in their headers, run by hand, and
# by 2026-12 the list had rotted without anyone noticing: four of check-claims'
# examples quoted wording no document carried any more, two counts in the
# documents were keyed by no pattern, and check-ethics-rows passed the one row
# its header called unwritable. A list nobody runs is a claim like any other.
#
# This script runs the list. For each edit it copies the tree (with .git, so
# tags and origin/main come along), applies the one edit, runs the one check and
# requires exit 1. Three outcomes are reported apart, because they need
# different fixes:
#
#   ROT          the edit applied and the check still passed: the check no
#                longer guards this. Fix the check.
#   STALE        the edit no longer applies: the wording it targets is gone
#                from the tree. Fix the edit here, then look at whether the
#                check still keys on anything.
#   FALSE ALARM  an edit that must NOT fail did.
#
# Edits are written as patterns, not as today's numbers, so adding an eval case
# or a module does not make them stale.
#
# check-no-facts-in-skills.sh, check-frontmatter.sh and check-ethics-rows.sh
# also carry a self-test they run on every invocation; the edits here test them
# on the real files, which a self-test on a sample cannot.
#
# An exit 1 for the wrong reason proves nothing, so read the reasons when an
# edit is added or changed: VERBOSE=1 prints the first line each check gave.
#
# Needs bash, coreutils, git and python3.
# Usage: bash scripts/negative-tests.sh          (VERBOSE=1 to see each reason)
set -uo pipefail
cd "$(dirname "$0")/.."
root=$PWD
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
status=0; ran=0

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

# t WANT SCRIPT LABEL EDIT…   WANT is fail or pass; EDIT is a function to run in the copy
t() {
  local want=$1 script=$2 label=$3; shift 3
  rm -rf "$work/t"; cp -a "$root" "$work/t"
  if ! ( cd "$work/t" && "$@" ) > "$work/edit.log" 2>&1; then
    echo "STALE: [$script] $label — $(tail -1 "$work/edit.log")"; status=1; return
  fi
  ( cd "$work/t" && bash "scripts/$script" ) > "$work/out.log" 2>&1; local rc=$?
  ran=$((ran+1))
  [ -n "${VERBOSE:-}" ] && printf '%s | %s\n    exit %s: %s\n' "$script" "$label" "$rc" "$(grep -m1 -E 'FAIL|OK' "$work/out.log" | cut -c1-200)"
  if [ "$want" = fail ] && [ $rc -eq 0 ]; then
    echo "ROT: [$script] $label — the check still passed"; status=1
  elif [ "$want" = pass ] && [ $rc -ne 0 ]; then
    echo "FALSE ALARM: [$script] $label"; head -3 "$work/out.log"; status=1
  fi
}

# --- baseline: an edit proves nothing if the untouched tree already fails -----
for s in scripts/check-*.sh; do
  bash "$s" > "$work/base.log" 2>&1 || { echo "FAIL: $s fails on the untouched tree; fix that first"; head -5 "$work/base.log"; exit 1; }
done

ADV=plugin/skills/engagement-retention-advisor
IRM=plugin/skills/interaction-reward-moments
RSD=plugin/skills/retention-strategy-designer
n_modules=$(find plugin/skills/*/references -name '*.md' | wc -l | tr -d ' ')

# --- check-claims.sh ----------------------------------------------------------
C=check-claims.sh
e() { ed sub evals/README.md '[0-9]+ cases across' '999 cases across'; }
t fail $C 'evals/README.md: the case count' e
e() { ed sub evals/README.md 'cases across [a-z]+ families' 'cases across two families'; }
t fail $C 'evals/README.md: the family count' e
e() { ed sub README.md '[0-9]+ cases, ([a-z]+ families)' '999 cases, \1'; }
t fail $C 'README.md structure diagram: the case count' e
e() { ed sub README.md '(interaction-reward-moments/ +# SKILL\.md \+ )[0-9]+ modules' '\g<1>99 modules'; }
t fail $C 'README.md structure diagram: a per-skill module count' e
e() { ed sub README.md '\([0-9]+ per-domain files\)' '(99 per-domain files)'; }
t fail $C 'README.md structure diagram: the per-domain file count' e
e() { ed sub README.md '(retention-strategy-designer/ +# SKILL\.md) \+ [0-9]+ modules' '\1 and its modules'; }
t fail $C 'README.md structure diagram: a module-count line reworded away' e
e() { ed ins CHANGELOG.md '^## \[Unreleased\]' "
- Now $((n_modules - 1)) reference modules."; }
t fail $C 'CHANGELOG.md [Unreleased]: a wrong "N reference modules"' e
e() { ed sub CONTRIBUTING.md 'the [a-z]+ invariant scripts' 'the twelve invariant scripts'; }
t fail $C 'CONTRIBUTING.md: "the five invariant scripts"' e
e() { ed sub CONTRIBUTING.md 'These [a-z]+ run in CI' 'These twelve run in CI'; }
t fail $C 'CONTRIBUTING.md: "These five run in CI"' e
e() { ed sub README.md '[a-z]+ routed skills' 'twelve routed skills'; }
t fail $C 'README.md: "three routed skills"' e
e() { ed sub plugin/.claude-plugin/plugin.json '"version": "[^"]+"' '"version": "99.0.0"'; }
t fail $C 'plugin.json: a version ahead of the CHANGELOG' e
e() { python3 - <<'PY'
import re
s = open('CHANGELOG.md', encoding='utf-8').read()
heads = [m.start() for m in re.finditer(r'^## \[\d+\.\d+\.\d+\]', s, flags=re.M)]
s = s[:heads[1]] + '## [0.0.99] — 2026-01-01\n\nAn entry with no tag.\n\n' + s[heads[1]:]
open('CHANGELOG.md', 'w', encoding='utf-8', newline='').write(s)
PY
}
t fail $C 'CHANGELOG.md: a released entry with no tag' e
e() { ed add README.md 'The suite has never been executed.'; }
t fail $C 'README.md: "never been executed" is back' e
e() { ed add README.md 'Skill wins 2/2 in the blind comparison.'; }
t fail $C 'README.md: "Skill wins 2/2" is back' e
e() { ed add README.md 'Both validators pass.'; }
t fail $C 'README.md: "Both validators pass" is back' e
e() { ed add evals/README.md 'The six cases must pass 6/6 before a release.'; }
t fail $C 'evals/README.md: the retired 6/6 gate is back' e
e() { ed cut CHANGELOG.md '^## \[Unreleased\]' '^## \[[0-9]' && ed ins CHANGELOG.md '^## \[[0-9]' "
Work written into a tagged entry after its tag."; }
t fail $C 'CHANGELOG.md: no [Unreleased], and the tagged newest entry edited' e
e() { git -c user.name=t -c user.email=t@example.invalid commit -q --allow-empty -m x && git tag x--v9.9.9 HEAD; }
t fail $C 'git: a tag on a commit that is not on the default branch' e
e() { local newest; newest=$(git tag --merged origin/main --sort=-creatordate | head -1)
      git symbolic-ref -q refs/remotes/origin/HEAD >/dev/null && git symbolic-ref -d refs/remotes/origin/HEAD
      git update-ref refs/remotes/origin/main "$(git rev-parse "$newest^{}~1")"; }
t fail $C 'git: origin/main behind the newest tag' e
e() { ed sub plugin/.claude-plugin/plugin.json '"name": "[^"]+"' '"name": "ger"'; }
t fail $C 'plugin.json: name changed without LEGACY_NAMES' e
e() { ed sub .claude-plugin/marketplace.json '(      "name": )"[^"]+"' '\1"something-else"'; }
t fail $C 'marketplace.json: the entry names another plugin' e
e() { ed sub .claude-plugin/marketplace.json '"source": "\./plugin"' '"source": "https://example.invalid/x.git"'; }
t fail $C 'marketplace.json: source is a URL' e
e() { ed sub .claude-plugin/marketplace.json '^(  "name": )"[^"]+"' '\1"renamed-marketplace"'; }
t fail $C 'marketplace.json: marketplace renamed, README install line left behind' e
e() { rm .claude-plugin/marketplace.json; }
t fail $C 'marketplace.json: missing' e
e() { mkdir evals/results; }
t pass $C 'evals/results/ exists (a results directory is not a case)' e

# --- check-shared-blocks.sh ---------------------------------------------------
C=check-shared-blocks.sh
e() { ed ins $IRM/SKILL.md '<!-- ROUTING -->' 'A sentence only this body carries.'; }
t fail $C 'one body: ROUTING block edited' e
e() { ed ins $RSD/SKILL.md '<!-- CARD -->' 'A sentence only this body carries.'; }
t fail $C 'one body: CARD block edited' e
e() { ed ins $ADV/SKILL.md '<!-- LANGUAGE -->' 'A sentence only this body carries.'; }
t fail $C 'one body: LANGUAGE block edited' e
e() { ed ins scripts/contracts.md '<!-- CARD -->' 'A sentence only the canonical copy carries.'; }
t fail $C 'contracts.md edited alone' e
e() { for s in $IRM $RSD $ADV; do ed ins $s/SKILL.md '<!-- ROUTING -->' 'The same new sentence in all three bodies.' || return 1; done; }
t fail $C 'all three bodies edited, contracts.md left behind' e
e() { ed sub $IRM/SKILL.md '\n(<!-- /CARD -->)' '\n\n\1'; }
t fail $C 'one body: a blank line added before a closing marker' e
e() { ed sub $RSD/SKILL.md '<!-- /LANGUAGE -->' ''; }
t fail $C 'one body: a closing marker removed' e
e() { ed ins $ADV/references/jurisdictions-korea.md '<!-- RULE-ZERO -->' 'A sentence only the Korean file carries.'; }
t fail $C 'RULE-ZERO edited in one law file' e
e() { ed add $RSD/references/benchmarks.md 'See `${CLAUDE_SKILL_DIR}/references/metric-definitions.md`.'; }
t fail $C 'a reference module with an own-directory pointer' e

# --- check-no-facts-in-skills.sh ----------------------------------------------
C=check-no-facts-in-skills.sh
e() { ed add $RSD/SKILL.md 'Median mobile D7 is 12 for puzzle.'; }
t fail $C 'a benchmark figure in a body' e
e() { ed add $IRM/SKILL.md 'Roughly 12% of players churn in week one, e.g. on mobile.'; }
t fail $C 'a percentage beside "e.g." in a body' e
e() { ed add $ADV/SKILL.md 'Korean law requires per-item odds disclosure.'; }
t fail $C 'a legal claim in a body' e
e() { python3 -c "open('$RSD/references/benchmarks.md','a').write('x' * 33000)"; }
t fail $C 'a reference module over the byte cap' e
e() { python3 -c "open('$ADV/references/domain-ethics/games.md','a').write('x' * 33000)"; }
t fail $C 'a per-domain module over the byte cap' e

# --- check-frontmatter.sh -----------------------------------------------------
C=check-frontmatter.sh
e() { ed sub $IRM/SKILL.md '^name: .*' 'name: some-other-name'; }
t fail $C 'name differs from the directory' e
e() { ed sub $ADV/SKILL.md '^description: "' "description: \"$(printf 'x%.0s' $(seq 1 1100)) "; }
t fail $C 'description over 1,024 characters' e
e() { ed sub $RSD/SKILL.md '\A---\n' ''; }
t fail $C 'frontmatter does not open on line 1' e

# --- check-ethics-rows.sh -----------------------------------------------------
C=check-ethics-rows.sh
ROW='^\*\*[^*]+ — T3'
e() { ed add $ADV/references/domain-ethics/games.md '**Energy — T3 — `energy`.** Energy is forbidden.

**Quest stack — T3 — `quest-stack`.** Spec: at most 3 dailies, 20 minutes in total.'; }
t fail $C 'a spec-less T3 row with a numbered row under it (games)' e
e() { ed ins $ADV/references/domain-ethics/learning.md "$ROW" '
**Energy — T3 — `energy`.** Energy is forbidden.'; }
t fail $C 'a spec-less T3 row with a numbered row under it (learning)' e
e() { python3 - "$ADV/references/domain-ethics/fortune.md" <<'PY'
import re, sys
p = sys.argv[1]; s = open(p, encoding='utf-8').read()
open(p, 'w', encoding='utf-8', newline='').write(re.sub(r'— T3', '— tier three', s))
PY
}
t fail $C 'a domain file with no T3 row' e

# --- all five: nothing to read ------------------------------------------------
e() { mv plugin/skills plugin/skillz; }
for C in check-claims.sh check-shared-blocks.sh check-no-facts-in-skills.sh check-frontmatter.sh check-ethics-rows.sh; do
  t fail $C 'plugin/skills/ is not where the script looks' e
done

[ $status -eq 0 ] && echo "OK: $ran edits, each caught by its check (or, for the one that must pass, passed)"
exit $status
