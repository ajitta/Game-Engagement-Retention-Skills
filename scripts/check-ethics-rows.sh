#!/usr/bin/env bash
# Every tier-3 mechanic must ship a measurable compliant spec. A T3 row whose
# own text carries no number, bound, cadence or named observable test fails this
# check, so a bare "energy is forbidden" row cannot ship unnoticed.
#
# What it reads. A row is a paragraph that opens with a bold label naming its
# tier after a dash: `**<label> — T3…`, or `**<label> — T2b / T3…` for a row
# that spans tiers. Its evidence is its own block: that line and the lines
# under it up to the next bold-opening line or heading. Tier codes and
# backticked slugs (lower-case words and hyphens only) are stripped first, because "T3" contains a digit and a slug
# such as `login-chain` contains "log". A neighbouring row's numbers are not
# evidence.
#
# A bold label that names T3 in another form fails as unrecognised, so a row
# does not slip past by being written `**Energy (T3).**` or `**T3 — Energy.**`.
# The one other form in use is the row-group heading
# `**Compliant spec (T2b–T3) — …**`, which names a tier range and is not a row.
# Only bold-opening lines are read: a row written as a heading or with the
# tier outside the bold label is not seen at all.
#
# What it does not prove. The test is a proxy. A citation year inside the row
# satisfies the numeric test, an evidence word used loosely ("as published")
# satisfies the word test, and a plain paragraph placed directly under a row
# belongs to its block. So this shows a row is not a bare ban with nothing
# beside it, not that its spec is a good one. That part is review.
#
# The rows live in one file per domain under references/domain-ethics/. Every
# file is checked; a file with no T3 row at all fails, because each of the six
# domains declares at least one.
#
# NEGATIVE TEST, run on every invocation before the real files are read: a
# spec-less row placed between two rows that carry numbers must fail, in the
# plain form, the spanning form and with "log" only in its slug; an unrecognised
# label form must fail; and the same row with a bound must pass. If the first
# passes, the window is leaking into its neighbours again.
set -uo pipefail
cd "$(dirname "$0")/.."
D=plugin/skills/engagement-retention-advisor/references/domain-ethics
status=0
[ -d "$D" ] || { echo "FAIL: $D missing"; exit 1; }

LABEL='(- )?\*\*([^*]*[^A-Za-z0-9])?T3([^0-9]|$)'      # a bold label that names T3 at all
HEADING='\*\*Compliant spec \(T[1-4][ab]?–T3\)'                       # the row-group heading: a tier range, not a row
ROW='\*\*[^*]+ — (T[1-4][ab]? / )*T3([^0-9]|$)'      # a row
# A real number, a comparison bound, a cadence, or a named observable test.
# The last four phrases are observable tests three shipped rows state in words:
# a published ceiling, same-session replenishment, a same-screen purchase
# surface, and memory the user can edit and delete.
EVIDENCE='[0-9]|≥|≤|per day|per week|per session|rolling|inventory|audit|\blog(s|ged)?\b|enumerate|observable|test account|screenshot|replay|published|same session|same screen|edit and delete'

n=0
check_file() {  # $1 = a domain file; prints one FAIL per bad row, returns 1 on any
  local F=$1 rows odd line ln window rc=0
  odd=$(grep -nE "^$LABEL" "$F" | grep -vE "^[0-9]+:($HEADING|$ROW)" || true)
  if [ -n "$odd" ]; then
    echo "FAIL: $F names T3 in a bold label that is neither a row ('**<label> — T3 …') nor the row-group heading, so its spec would go unchecked"
    printf '%s\n' "$odd" | cut -c1-160
    rc=1
  fi
  rows=$(grep -nE "^$ROW" "$F" || true)
  [ -z "$rows" ] && { echo "FAIL: $F declares no T3 rows — the tiering did not land"; return 1; }
  while IFS= read -r line; do
    ln=${line%%:*}
    n=$((n+1))
    window=$(awk -v s="$ln" 'NR==s {print; next} NR>s && /^(\*\*|#)/ {exit} NR>s {print}' "$F" \
             | sed -E 's/`[a-z][a-z0-9-]*`//g; s/T[1-4][ab]?//g')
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
selftest_file '**Energy / stamina — T2b / T3 — `energy`.** Energy is forbidden.'
check_file "$tmp" >/dev/null && { echo "FAIL(selftest): a spec-less row spanning two tiers was not read as a T3 row"; status=1; }
selftest_file '**Login energy — T3 — `login-energy`.** Energy is forbidden.'
check_file "$tmp" >/dev/null && { echo "FAIL(selftest): a spec-less row passed on a word inside its slug"; status=1; }
selftest_file '**T3 — Energy — `energy`.** Energy is forbidden.'
check_file "$tmp" >/dev/null && { echo "FAIL(selftest): a label that opens with T3 was skipped instead of failing"; status=1; }
selftest_file '**Compliant spec (energy, T3).** Energy is forbidden.'
check_file "$tmp" >/dev/null && { echo "FAIL(selftest): a row dressed as the row-group heading was skipped"; status=1; }
selftest_file '**Energy (T3 — the house rule).** Energy is forbidden.'
check_file "$tmp" >/dev/null && { echo "FAIL(selftest): a T3 label in an unrecognised form was skipped instead of failing"; status=1; }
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
