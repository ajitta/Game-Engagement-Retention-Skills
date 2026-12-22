#!/usr/bin/env bash
# A SKILL.md carries a procedure, never a fact. Benchmarks, statutes, study
# results and prohibition lists belong in the reference modules, which are read
# on demand and can be re-dated in one place. This grep is the enforcement.
#
# NEGATIVE TEST — every line below, appended to a SKILL.md body, must make this
# script exit 1 naming it. The script runs that test on itself before it reads
# a real body, so a rotted check fails here instead of printing OK; the fix is
# here, not in the body. (These are the shapes an earlier version let through:
# the percentage rule needed a literal `%`, the statute rule was a fixed token
# list with no Korean instrument and no date, the prohibition rule only matched
# `- forbidden` at the start of a line, and the frontmatter strip ran its range
# twice, which on GNU sed deleted the whole body and left every rule reading
# zero lines.)
#
#   Korea has required per-item odds disclosure since March 2024.   → jurisdiction + date
#   Puzzle D7 lands between nine and twelve percent for mobile.     → percentage, spelled out
#   Roughly 12% of players churn in week one, e.g. on mobile.       → percentage beside "e.g." (once exempted)
#   Median mobile D7 is 12 for puzzle.                              → benchmark, no % sign
#   Forbidden: paid streak freeze, expiring login chains.           → prohibition list, prose
#   * Never recommend a one-shot event on core content.             → prohibition list, bullet
#   금지: 확률 미표기, 광고 연쇄 보상, 이탈 유도 알림.                  → prohibition list, Korean
#   청소년보호법 시행령에 따라 심야 알림은 보낼 수 없습니다.             → Korean instrument name
#   Hit stop of 120 ms is the researched optimum per Swink.         → citation by author
#   Korean law requires per-item odds disclosure.                   → legal claim alone, no instrument, no date
#   The cap was last tuned in March 2024.                           → date alone
#
# Every rule needs at least one line above that only it catches; the last two
# are there because the first line trips the legal-claim rule and the date rule
# together, so either could rot behind the other.
#
# Deliberately NOT caught, and not a gap: the measurement windows the bodies
# keep inline by design (the week 3–4 novelty re-read, re-dormancy at +7d/+30d)
# and the tier name "T1 illegal" — a bare `illegal` or bare-number rule would
# fail all three shipped bodies on text the blind A/B credited.
set -uo pipefail
cd "$(dirname "$0")/.."
status=0

scan() {   # $1 = a SKILL.md; prints one FAIL per rule hit, returns 1 on any
  local f=$1 body hits b rc=0
  body=$(sed '1,/^---$/d' "$f")   # drop frontmatter; descriptions may name triggers

  # Retention percentages — with the sign, and spelled out without it
  hits=$(printf '%s\n' "$body" | grep -niE '\b[0-9]+(\.[0-9]+)? ?%|percent|퍼센트|%p|percentage point' || true)
  [ -n "$hits" ] && { echo "FAIL($f): percentage in a skill body — move to a reference module"; printf '%s\n' "$hits" | head -5; rc=1; }

  # Benchmark-shaped figures that carry no percent sign at all
  hits=$(printf '%s\n' "$body" | grep -nE '\b(D[0-9]{1,2}|DAU|MAU|ARPDAU|ARPU|LTV|retention|리텐션|잔존)[^.|]{0,25}\b(is|are|runs?|sits?|lands?|averages?|hovers?|about|around|roughly|between|below|above|under|over|typically|median|benchmark|평균|약|정도|수준)\b[^.|]{0,25}[0-9]' || true)
  [ -n "$hits" ] && { echo "FAIL($f): benchmark figure in a skill body — belongs in benchmarks.md"; printf '%s\n' "$hits" | head -5; rc=1; }

  # Jurisdictions and statutes — named instruments, English and Korean
  hits=$(printf '%s\n' "$body" | grep -nE '게임산업|전자상거래법|정보통신망법|청소년보호법|개인정보|셧다운|확률형|공정거래|문화체육관광부|방송통신위|게임물관리위|여성가족부|시행령|시행일|법률 제|약관법|표시광고법|PEGI|DSA|SB ?243|GBL|FTC|COPPA|GDPR|AADC|Lei 15|ECA Digital|Art\. ?33|33-2' || true)
  [ -n "$hits" ] && { echo "FAIL($f): jurisdiction or statute in a skill body — belongs in jurisdictions.md"; printf '%s\n' "$hits" | head -5; rc=1; }

  # A jurisdiction carrying a legal claim, even with no instrument named
  hits=$(printf '%s\n' "$body" | grep -nE '\b(Korea|Korean|한국|일본|중국|EU|US|California|Texas|Brazil)\b[^.]{0,40}(law|Act|statute|regulat|legal|illegal|requir|mandat|ban(s|ned)?|법|규제|의무)' || true)
  [ -n "$hits" ] && { echo "FAIL($f): legal claim about a jurisdiction — belongs in jurisdictions.md"; printf '%s\n' "$hits" | head -5; rc=1; }

  # Dates — an in-force date or a study year dates the body instead of the module
  hits=$(printf '%s\n' "$body" | grep -niE '\b(19|20)[0-9]{2}\b|[0-9]{4}년|(jan|feb|mar|apr|may|jun|jul|aug|sep|oct|nov|dec)[a-z]*[[:space:]]+[0-9]{4}|in force|시행 ?(중|일)|last-verified' || true)
  [ -n "$hits" ] && { echo "FAIL($f): a date in a skill body — the module that can be re-dated owns it"; printf '%s\n' "$hits" | head -5; rc=1; }

  # Prohibition lists (the v1 shape the tiering replaced) — bullet, heading,
  # bare prose, or Korean. Not bare `illegal`: that is the T1 tier name.
  hits=$(printf '%s\n' "$body" | grep -niE '^[[:space:]]*([-*+]|#+)?[[:space:]]*(forbidden|prohibited|never (recommend|propose|allow)|do not (recommend|propose|use))|^[[:space:]]*금지' || true)
  [ -n "$hits" ] && { echo "FAIL($f): prohibition list in a skill body — belongs in a domain-ethics/ file"; printf '%s\n' "$hits" | head -5; rc=1; }

  # Study citations, including attribution by author name
  hits=$(printf '%s\n' "$body" | grep -nE 'https?://|doi:|et al\.,? [0-9]{4}|\([12][0-9]{3}\)|\bper [A-Z][A-Za-z]+|according to [A-Z]|\bstud(y|ies) show|research shows|연구에 따르면|[A-Z][a-z]+ (found|showed|reports)' || true)
  [ -n "$hits" ] && { echo "FAIL($f): citation in a skill body — belongs in a reference module"; printf '%s\n' "$hits" | head -5; rc=1; }

  # Size ratchet, kept in this script because it reads the same files. Lines are
  # the wrong unit here — these bodies run 300–800 chars per line — so the cap
  # is in bytes, and it is on the whole SKILL.md file, frontmatter included
  # (the documents call it the body cap). The figure was set when a body of this
  # size was estimated at about 10k tokens; the CLI's estimate for the same
  # bytes has since changed (README, Token cost), so read 32000 as a fixed
  # ceiling on growth, not as a token budget.
  b=$(wc -c < "$f" | tr -d ' ')
  [ "$b" -gt 32000 ] && { echo "FAIL($f): $b bytes, over the 32000-byte body cap"; rc=1; }
  return $rc
}

# The negative test, run. Each header line goes through scan as the body of a
# one-line SKILL.md, frontmatter included, so the strip is under test as well.
tmp=$(mktemp); trap 'rm -f "$tmp"' EXIT
n=0
while IFS= read -r line; do
  n=$((n + 1))
  printf -- '---\nname: selftest\n---\n\n%s\n' "$line" > "$tmp"
  scan "$tmp" > /dev/null && { echo "FAIL(selftest): the check let this line through — $line"; status=1; }
done < <(sed -n 's/^#   \(.*[^ ]\)  *→.*/\1/p' "scripts/${0##*/}")   # not "$0": the cd above may have left it dangling
[ "$n" -eq 0 ] && { echo "FAIL(selftest): no negative-test lines found in this script's header"; status=1; }

for f in plugin/skills/*/SKILL.md; do
  [ -f "$f" ] || { echo "FAIL: no plugin/skills/*/SKILL.md found — nothing was scanned"; status=1; break; }
  scan "$f" || status=1
done

# Modules are read at runtime too, and the ≤3-read ceiling bounds how many load,
# not how large one is. Same cap, so the worst-case invocation stays bounded.
# The second glob is the per-domain split of domain-ethics (references/<dir>/*.md).
for m in plugin/skills/*/references/*.md plugin/skills/*/references/*/*.md; do
  b=$(wc -c < "$m" | tr -d ' ')
  [ "$b" -gt 32000 ] && { echo "FAIL($m): $b bytes, over the 32000-byte module cap"; status=1; }
done

[ $status -eq 0 ] && echo "OK: no facts, citations, statutes or prohibition lists in any SKILL.md body"
exit $status
