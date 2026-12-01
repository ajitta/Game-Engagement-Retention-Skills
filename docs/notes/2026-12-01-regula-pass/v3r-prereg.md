# v3 to 10 runs per gate case — rules fixed before the run (2026-12-01 22:28:51)
Release candidate body: 57b3fd0 (= c4a3e9f with the relief-stance lines in patterns-relief, moment-lenses and the genre-profiles roguelite lever back to 3.6.1; no gate prompt is about a roguelite or a paid revive).
New runs, interleaved in one pool (conc 4), judged concurrently:
- v3r: 57b3fd0, gate cases x runs 4-10 (63).
- v3b2 (anchor): e285d56, gate cases x runs 1-2 (18).
Variant data = v3-var (c4a3e9f, 33) + v3r (63) = 96 answers, >= 10 per gate case.
Base data = base 11-30 (90) + v3-base (33) + v3b2 (18) = 141 answers, if R0 holds; otherwise v3-base + v3b2 only (51).
Features: scripts/answer-features.py (main @ 214752f). LLM verdict: one judge per answer.
R0 anchor: for each feature, v3b2's count per 30 answers is within 2 of the earlier base's (base 11-30 + v3-base, 123 answers). Else no pooling of the 11-30 base.
R1 no regression: for fp LLM pass rate, tp LLM pass rate and each of the four features, the variant is not worse than base with two-sided Fisher p < 0.10.
R2 targeted: fp-pass-weeklies intake_only, variant vs base, Fisher p reported.
R3 no gate-improvement claim unless fp or tp pass rate is higher with p < 0.05; gates (fp >= 55/60, tp >= 29/30 Wilson) reported as they stand.
R1 holds -> request approval for 3.6.2 release. R1 fails -> no release; report which measure moved.
