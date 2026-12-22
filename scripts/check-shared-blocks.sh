#!/usr/bin/env bash
# Every SKILL.md must carry the ROUTING, CARD and LANGUAGE blocks byte-identically.
# A skill file loads alone at invocation, so a rule missing from the file that
# fired does not exist for that run. Duplication is unavoidable; divergence is
# the defect, and this script removes the mechanism.
set -uo pipefail
cd "$(dirname "$0")/.."
CONTRACTS=scripts/contracts.md
status=0

# Prints the lines between a marker pair, then a closing sentinel line. $(…)
# drops trailing newlines, so without the sentinel a blank line added just
# before a closing marker compared equal and "byte-identical" was not quite true.
extract() { # $1=file $2=block name
  awk -v b="$2" '
    $0 ~ "<!-- " b " -->"        { on=1; found=1; next }
    $0 ~ "<!-- /" b " -->"       { on=0 }
    on                            { print }
    END                           { if (found) print "<!-- end -->" }
  ' "$1"
}

for block in ROUTING CARD LANGUAGE; do
  ref=$(extract "$CONTRACTS" "$block")
  if [ -z "$ref" ]; then
    echo "FAIL: $CONTRACTS has no $block block"; status=1; continue
  fi
  for skill in plugin/skills/*/SKILL.md; do
    got=$(extract "$skill" "$block")
    if [ -z "$got" ]; then
      echo "FAIL: $skill is missing the $block block"; status=1
    elif [ "$got" != "$ref" ]; then
      echo "FAIL: $skill $block block diverges from $CONTRACTS"
      diff <(printf '%s\n' "$ref") <(printf '%s\n' "$got") | head -20
      status=1
    fi
  done
done

# A marker stands alone on its line. The extractor skips marker lines whole, so
# words added on one would be compared in no copy.
for f in "$CONTRACTS" plugin/skills/*/SKILL.md plugin/skills/engagement-retention-advisor/references/jurisdictions*.md; do
  [ -f "$f" ] || continue
  odd=$(grep -nE '<!-- /?(ROUTING|CARD|LANGUAGE|RULE-ZERO) -->' "$f" | grep -vE '^[0-9]+:<!-- /?(ROUTING|CARD|LANGUAGE|RULE-ZERO) -->$' | grep -vE '`<!--' || true)
  [ -n "$odd" ] && { echo "FAIL: $f has text on a block marker's line — it would be compared in no copy"; printf '%s\n' "$odd" | cut -c1-120; status=1; }
done

# Rule zero of the law files: jurisdictions.md and jurisdictions-korea.md are each
# read alone (a Korea-only answer reads only the Korean file), so each carries the
# whole rule. Same defect as above: divergence, not duplication.
J=plugin/skills/engagement-retention-advisor/references
rz_core=$(extract "$J/jurisdictions.md" RULE-ZERO)
rz_kr=$(extract "$J/jurisdictions-korea.md" RULE-ZERO)
if [ -z "$rz_core" ] || [ -z "$rz_kr" ]; then
  echo "FAIL: a jurisdiction file is missing the RULE-ZERO block"; status=1
elif [ "$rz_core" != "$rz_kr" ]; then
  echo "FAIL: RULE-ZERO diverges between jurisdictions.md and jurisdictions-korea.md"
  diff <(printf '%s\n' "$rz_core") <(printf '%s\n' "$rz_kr") | head -20
  status=1
fi

# A reference module cannot assume which skill is reading it: ${CLAUDE_SKILL_DIR}
# resolves to the FIRING skill's directory, so an own-directory pointer inside a
# module breaks the moment a sibling skill reads it. Modules must always name the
# owning skill (`${CLAUDE_SKILL_DIR}/../<skill>/references/<file>.md`), which
# resolves correctly for a same-skill read too. SKILL.md bodies are exempt —
# there the own-directory form is the correct one. The split modules under
# references/<dir>/ are modules too and get the same check.
if grep -rn '\${CLAUDE_SKILL_DIR}/references/' plugin/skills/*/references/*.md plugin/skills/*/references/*/*.md; then
  echo "FAIL: reference modules must not use own-directory paths — a module cannot assume which skill is reading it" >&2
  status=1
fi

# The reference files a body, the routing block or a module names must exist.
# A path that resolves to nothing fails silently at runtime: the skill reads
# nothing and answers without the module. Three written forms are read:
#   `${CLAUDE_SKILL_DIR}/…/<file>.md`   resolved from the skill whose file names it;
#   `IRM/<file>`, `RSD/<file>`, `ADV/<file>`   the routing block's shorthands;
#   a backticked bare `<file>.md`       must be the name of some reference module
#                                       (a bare name does not say which skill's,
#                                       so only a misspelt or renamed file is caught;
#                                       3.5.5 fixed a bare name that was right and
#                                       sat in the wrong skill, which this cannot see).
# A path with a placeholder (`<domain>`, `<file>`) is a pattern, not a file, and
# is skipped. A path in a sentence saying a file is gone would fail; write the
# name without backticks there.
PY=$(command -v python3 || command -v python)
if [ -z "$PY" ]; then
  echo "FAIL: python3 is required to resolve the reference paths"; status=1
else
"$PY" - <<'PYEOF' || status=1
import glob, os, re, sys
short = {'IRM': 'interaction-reward-moments', 'RSD': 'retention-strategy-designer', 'ADV': 'engagement-retention-advisor'}
# glob returns backslashes on Windows; everything below reads the path with '/'.
files = sorted(f.replace(os.sep, '/') for f in glob.glob('plugin/skills/*/SKILL.md') + glob.glob('plugin/skills/*/references/**/*.md', recursive=True))
bad, seen = [], 0
for p in files:
    skill_dir = os.path.join('plugin/skills', p.split('/')[2])
    text = open(p, encoding='utf-8').read()
    for m in re.finditer(r'\$\{CLAUDE_SKILL_DIR\}(/[A-Za-z0-9_./<>*{},-]+\.md)', text):
        rel = m.group(1)
        if re.search(r'[<>*{}]', rel):
            continue
        seen += 1
        if not os.path.isfile(os.path.normpath(skill_dir + rel)):
            bad.append(f'{p}: ${{CLAUDE_SKILL_DIR}}{rel}')
    if p.endswith('SKILL.md'):
        for m in re.finditer(r'`(IRM|RSD|ADV)/([A-Za-z0-9_/-]+)`', text):
            seen += 1
            if not os.path.isfile(f'plugin/skills/{short[m.group(1)]}/references/{m.group(2)}.md'):
                bad.append(f'{p}: {m.group(1)}/{m.group(2)}')
known = {os.path.basename(f) for f in files} | {'SKILL.md'}
for p in files:
    for m in re.finditer(r'`([A-Za-z0-9_-]+\.md)`', open(p, encoding='utf-8').read()):
        seen += 1
        if m.group(1) not in known:
            bad.append(f'{p}: {m.group(1)} (no reference module has this name)')
for b in sorted(set(bad)):
    print(f'FAIL: a named reference file does not exist — {b}')
if seen == 0:
    print('FAIL: no reference paths found in plugin/skills — the path check has nothing to read'); sys.exit(1)
sys.exit(1 if bad else 0)
PYEOF
fi

[ $status -eq 0 ] && echo "OK: ROUTING, CARD and LANGUAGE blocks identical across $(ls plugin/skills/*/SKILL.md | wc -l | tr -d ' ') skills; RULE-ZERO identical in both jurisdiction files; no own-directory pointers in reference modules; every \${CLAUDE_SKILL_DIR} path, routing shorthand and backticked module name resolves"
exit $status
