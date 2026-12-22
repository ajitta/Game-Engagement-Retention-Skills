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

[ $status -eq 0 ] && echo "OK: ROUTING, CARD and LANGUAGE blocks identical across $(ls plugin/skills/*/SKILL.md | wc -l | tr -d ' ') skills; RULE-ZERO identical in both jurisdiction files; no own-directory pointers in reference modules"
exit $status
