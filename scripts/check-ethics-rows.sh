#!/usr/bin/env bash
# Every tier-3 mechanic must ship a measurable compliant spec. This is what makes
# "energy is forbidden" unwritable as a T3 row: a row whose own text carries no
# number, bound, cadence or named observable test fails the build instead of
# shipping as a blanket ban.
#
# What it reads. A row is a paragraph that opens with a bold label naming its
# tier, `**<label> — T3…`. Its evidence is its own block: that line and the
# lines under it up to the next bold-opening line or heading. Tier codes are
# stripped first, because "T3" contains a digit and would otherwise satisfy the
# numeric test on its own. A neighbouring row's numbers are not evidence.
#
# What it does not prove. The test is a proxy: a citation year inside the row
# satisfies the numeric test, so this shows a row is not a bare ban, not that
# its spec is a good one. That part is review.
#
# The rows live in one file per domain under references/domain-ethics/. Every
# file is checked; a file with no T3 row at all fails, because each of the six
# domains declares at least one. Row-group headings such as
# `**Compliant spec (T2b–T3) — …**` name a tier range, not a row, and are not
# counted.
#
# NEGATIVE TEST, run on every invocation before the real files are read: a
# spec-less row placed between two rows that carry numbers must fail, and the
# same row with a bound must pass. If the first passes, the window is leaking
# into its neighbours again.
set -uo pipefail
cd "$(dirname "$0")/.."
D=plugin/skills/engagement-retention-advisor/references/domain-ethics
status=0
[ -d "$D" ] || { echo "FAIL: $D missing"; exit 1; }

ROW='^\*\*[^*]+ — T3([^0-9]|$)'
# A real number, a comparison bound, a cadence, or a named observable test.
# The last four phrases are observable tests three shipped rows state in words:
# a published ceiling, same-session replenishment, a same-screen purchase
# surface, and memory the user can edit and delete.
EVIDENCE='[0-9]|≥|≤|per day|per week|per session|rolling|inventory|audit|log|enumerate|observable|test account|screenshot|replay|published|same session|same screen|edit and delete'

n=0
check_file() {  # $1 = a domain file; prints one FAIL per bad row, returns 1 on any
  local F=$1 rows line ln window rc=0
  rows=$(grep -nE "$ROW" "$F" || true)
  [ -z "$rows" ] && { echo "FAIL: $F declares no T3 rows — the tiering did not land"; return 1; }
  while IFS= read -r line; do
    ln=${line%%:*}
    n=$((n+1))
    window=$(awk -v s="$ln" 'NR==s {print; next} NR>s && /^(\*\*|#)/ {exit} NR>s {print}' "$F" \
             | sed -E 's/T[1-4][ab]?//g')
    if printf '%s' "$window" | grep -qE "$EVIDENCE"; then :; else
      echo "FAIL: T3 row at $F:$ln has no numeric or observable compliant spec"
      sed -n "${ln}p" "$F" | cut -c1-160
      rc=1
    fi
  done <<< "$rows"
  return $rc
}

# --- negative self-test ------------------------------------------------------
tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT
selftest_file() {  # $1 = the middle row
  printf '%s\n\n%s\n\n%s\n' \
    '**Streak repair — T3 — `streak-repair`.** Spec: one free repair per 7 days.' \
    "$1" \
    '**Quest stack — T3 — `quest-stack`.** Spec: at most 3 dailies, 20 minutes in total.' > "$tmp"
}
selftest_file '**Energy — T3 — `energy`.** Energy is forbidden.'
check_file "$tmp" >/dev/null && { echo "FAIL(selftest): a T3 row with no spec passed on its neighbours' numbers"; status=1; }
selftest_file '**Energy — T3 — `energy`.** Spec: refill is ≤ the session gap; the free ceiling is published.'
check_file "$tmp" >/dev/null || { echo "FAIL(selftest): a T3 row with a bound was rejected"; status=1; }
printf '%s\n' '**Compliant spec (T2b–T3) — two families.**' > "$tmp"
check_file "$tmp" >/dev/null && { echo "FAIL(selftest): a file with only a row-group heading counted as having a T3 row"; status=1; }
n=0

# --- the shipped rows --------------------------------------------------------
for F in "$D"/*.md; do
  check_file "$F" || status=1
done

[ $status -eq 0 ] && echo "OK: $n T3 rows across $(ls "$D"/*.md | wc -l | tr -d ' ') domain files, each with a numeric or observable compliant spec in its own text"
exit $status
