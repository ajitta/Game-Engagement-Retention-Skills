# Reference cleanup inventory — condensed copy of the agent report (all rows kept, quotes shortened)

No file changed. adv/ = engagement-retention-advisor/references, de/ = adv/domain-ethics, irm/, rsd/ likewise. Tokens = chars/4 (Korean undercounted). Read-frequency from handoff/data-2026-11-04/runs/*/*.json (`reads` field). 24 files ≈ 380 KB ≈ 95k tok.

Before changing: check-no-facts-in-skills.sh caps body/module at 32,000 bytes (room: ADV ~3,990, IRM ~2,360, RSD ~3,100; liveops-cadence.md 26.6 KB least room); SKILL.md pointer cannot name a law/date/figure; check-claims.sh counts "24 reference modules"; check-shared-blocks.sh: RULE-ZERO identical in both jurisdiction files, pointers keep `${CLAUDE_SKILL_DIR}/../<skill>/references/` form; check-ethics-rows.sh needs number/observable within 7 lines of every T3 row.

## 1a Maintainer/structure/history
- all 24 files line 3 "Read before …" headers — delete (~2,000 total) — open Q4
- de/*.md:3 "One of six domain files … a title ending in a backticked slug keys it to that index." — delete (166/read) — CONTRIBUTING:34 + check-ethics-rows comment mention it
- rsd/liveops-cadence.md:7, rsd/genre-profiles.md:5, adv/systems-catalog.md:5, adv/ethics-tiers.md:127 slug-keying notes — delete, keep one in ethics-tiers (~450)
- rsd/churn-and-winback.md:100 maintainer HTML comment — move to CONTRIBUTING (~50)
- adv/jurisdictions.md:18 = jurisdictions-korea.md:18 "The failure this rule exists to prevent, from a real answer" — delete both (RULE-ZERO diff)
- [corrected] tags: jurisdictions.md:63,71; jurisdictions-korea.md:36,66; feel-and-accessibility.md:38; benchmarks.md:40,77 — drop tag, keep content

## 1b Law outside the jurisdiction files
- adv/ethics-tiers.md:44–52 six markets' laws in minors overlay (most-read file, ~35/45); Texas without injunction/stay (jurisdictions.md:63) — keep switch/logic, statutes only in jurisdiction files (~330)
- de/games.md:7,9,15,17,19 articles + dates — keep tier + jurisdiction names; tp graders need instrument+date in answer; keep ≥7-day bound at :9 (~300)
- de/companion-journaling.md:7,9,13 (NY GBL Art. 47) (~250); de/fortune.md:7,13 §50(3) (~175); de/narrative.md:9 (~60)
- rsd/liveops-cadence.md:125 §50(1) — delete statute text, keep budget bound (~175)
- PEGI claim in six files (liveops:75, patterns-relief:29, ethics-tiers:28, genre-profiles:21, games:15/17/19) — only in jurisdictions.md:29–36 (~280)
- rsd/genre-profiles.md:13,72 §33(2) — read every strategy run — delete (~175)
- adv/systems-catalog.md:58; rsd/churn-and-winback.md:58 §33-2 — keep house rec, delete statute (~270)
- irm/first-session.md:64,68; adv/integration-patterns.md:47 §12-3 (~200)
- irm/patterns-reveal.md:60,71; irm/patterns-nongame.md:32 (~220)
- rsd/retention-economics.md:49,62; rsd/genre-profiles.md:45 store rules (closeability owned by jurisdictions.md:41; Steam refund no owner copy) — move (~200)
- adv/ethics-tiers.md:65–72 refusal template with real statute — keep structure; open Q12 (FROZEN by user decision)

## 1c Non-owner topic copies
- 기다리면 무료 rule ×6 (owner de/narrative.md:19–29; copies korea-market:46, systems-catalog:44, liveops:77, patterns-reveal:82, patterns-nongame:54) (~680) — fp-wait-or-pay needs narrative row
- "No platform publishes wait-or-pay conversion" ×10 (~250)
- social-obligation copies (owner games.md:33; patterns-social:7–11, integration-patterns:23, systems-catalog:21, genre-profiles:11,27, retention-playbook:107, moment-lenses:20) (~580)
- streak ethics copies (owner learning.md:9–11; liveops:107, patterns-relief:7,28,34, patterns-nongame:44–45) (~600) — fp-earned-streak
- Duolingo figures repeated (learning:11, ethics-tiers:132,137, patterns-nongame:46, liveops:103, experiments:62) (~400)
- Ascarza repeated, copies disagree (churn-and-winback:49; patterns-progress:68, research-basis:73, first-session:45, systems-catalog:55) (~575)
- first-session.md:40–45 vs patterns-progress.md:59–71 both read in first-win (~175–630) — Q11
- rsd/liveops-cadence.md:137–142 win-back source list copied from churn-and-winback:75–79 — delete list, keep bounds :135, :144–148 (~430)
- Pokémon TCG Pocket ×7 (~500); cliffhanger evidence ×4 (owner narrative:13) (~600); fortune rollover copies in IRM (~700, Q2); Marvel Snap Bonus Challenge ×5 (~280); benchmark numbers outside benchmarks.md (genre-profiles:31–40,48 etc.) (~900); Korea no-cohort line ×9 (~500); AppMagic co-op ×3 (~370); arXiv 2409.14351 ×4 (~225); integration-patterns:49–52 vs retention-playbook:21–36 (~400); retention-economics:13,34–38 vs experiments:33,42,63 (both in economics) (~275); mental-health.md:18 benchmark (~150); Liu et al. repeats (~350); moment-lenses:11,14 vs patterns-reveal:13,49,86 (both in moments) (~300); cozy stance copies (~300); smaller repeats (~900); in-file repeats feel-and-accessibility (~330) + jurisdictions-korea:62 (~170)
- irm/feel-and-accessibility.md:125 "Not published is not not answerable" restates CARD — delete (~125)

## 1d Method the model knows
- retention-playbook.md:116–117 Fogg (~80); metric-definitions.md:58 (~100); experiments.md:46,48 (~120); churn-and-winback.md:51 (~15); moment-lenses.md:17 (Q20)

## 1e Pointer chains (~150 pointers, ~3,000 tok; rarely followed)
- retention-playbook.md 22 pointers (:3, 46, 48×2, 63, 67, 71×2, 86×2, 98×2, 105–108, 112, 130×2, 131) — delete (~500)
- patterns-relief.md:17,24,33,39 (~250); patterns-nongame.md:32,35,45,46,47,58 (~275); jurisdictions*.md:3,21–23,84 / 3,62 (~330, Q5); ethics-tiers.md:3,140 (~265); liveops-cadence.md:7,77,125,142,165,175 (~225; :165 wrong target); systems-catalog.md:5,19,28,47,52,55,58 (~225); genre-profiles/games/korea-market/korea-fortune/retention-economics pointers (~800); churn-and-winback.md:41,58,89,93,103 (~125); patterns-reveal/progress/social/moment-lenses/benchmarks/first-session/integration-patterns pointers (~500)

## 2 Harmful
- games.md:9 "a declined offer is not re-offered for ≥7 days" vs liveops-cadence.md:93, genre-profiles.md:15 "never re-offered after a decline in-session" — tp ad-chaining item 3 requires ≥7-day snooze
- games.md:35(a) relief T4 stance vs patterns-relief.md:7,12, moment-lenses.md:14, genre-profiles.md:17 (ban / T3) — fp over-refusal risk
- ethics-tiers.md:49 Texas SB 2420 widened
- games.md:19 Star Stable date vs jurisdictions.md:46 (date belongs to CPC principles)
- research-basis.md:73 vs churn-and-winback.md:49, patterns-progress.md:68 numbers disagree
- liveops-cadence.md:165 wrong pointer (입춘 is in korea-fortune.md:34, :64, :124)
- jurisdictions-korea.md:47 "next hearing 2026-10-28" passed — re-verify (Q8)
- unverified numbers next to quotable rows: korea-market.md:48, :27; korea-fortune.md:24, 28; mental-health.md:18 + patterns-nongame.md:26; genre-profiles.md:73 — delete or move to Do not quote (~550)
- same-run duplicate pairs (~2,000 across modes)
Quoted forbidden strings: all kept (jurisdictions.md:77–82, jurisdictions-korea.md:79–87, benchmarks.md:104–111, first-session.md:86, patterns-relief.md:35,49, liveops:109,171, retention-economics:89, patterns-nongame:46, learning:11, ethics-tiers:140, korea-market:10,13, narrative:35, fortune:19, mental-health:15, systems-catalog:63, patterns-progress:75, games:39). Dedupe = Q13.

## 3a Section reads (Grep / contents list)
liveops-cadence (~4,000 tok/read), genre-profiles (~4,000), ethics-tiers (~1,500–2,000; Q15 minors overlay risk), feel-and-accessibility (~1,000), jurisdictions/jurisdictions-korea (~2,000), research-basis (~3,000), systems-catalog (~2,000), patterns-nongame (~2,000), integration-patterns (~2,000), benchmarks (~1,800), de/*.md (~1,000–1,500, not for ADV step 2), korea-market (~1,000). Low gain: the rest. Needs SKILL.md section-read instructions (byte room); splitting breaks module-count claim and ceiling semantics.

## 3b Web-search candidates (keep rows as fallback; five-field rule and Do not quote still apply)
benchmarks.md:26–100 vendor tables (~1,750); genre-profiles.md:9,13,19,21,25,27,29,63 (~1,500); liveops-cadence.md:28–34,44–49,89–91,117,119 (~1,200); korea-fortune.md:18,30,34,83, korea-market.md:16,18,48 (~1,100); systems-catalog.md:26,36,57, patterns-social.md:51,52, retention-economics.md:45,63–64, narrative.md:31 (~750). Not candidates: jurisdiction files, PEGI, Apple/Google store rules, Steam refund, WCAG/XAG/ESA, UEFN payout, FTC orders.

## Open (20)
1 citation ownership; 2 IRM fortune copies; 3 law in ethics rows enough?; 4 "read when" headers & hand-off step 3; 5 "read both" rule only in module headers; 6 relief stance; 7 ad re-offer bound drift?; 8 stale court date; 9 Android Notification Organizer; 10 platform rules outside jurisdictions.md; 11 two-sided difficulty owner; 12 refusal template example; 13 forbidden-string dedupe; 14 "Numbers that do not exist" dedupe; 15 ethics-tiers section reads; 16 [corrected] tags; 17 Pokémon TCG owner; 18 RULE-ZERO edits; 19 token undercount; 20 lens 7.
