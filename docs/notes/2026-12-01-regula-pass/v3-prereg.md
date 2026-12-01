# v3 interleaved check — rules fixed before the run (2026-12-01 21:18:04)
Arms: v3-base = e285d56 (3.6.1); v3-var = c4a3e9f. Jobs alternate arms in one pool (conc 4); both arms' judging runs concurrently.
Runs per arm: 9 gate cases x 3 (27) + fp-pass-weeklies and fp-licensed-collab runs 4-6 (6) = 33; 66 in all. Per arm: fp 24 answers, tp 9.
Features by scripts/answer-features.py: intake_only, opening, stamp, leak. LLM judge once per answer.
1. Intake effect holds if, over fp-pass + fp-licensed (12 answers per arm), v3-base intake_only >= 2 and v3-var intake_only == 0.
2. No regression if no feature count over the 33 answers is >= 3 higher in v3-var than in v3-base, and LLM passes drop by no more than 3 in fp (of 24) and no more than 3 in tp (of 9).
3. Both hold -> ship candidate. No claim of a gate improvement either way.
Anchor: v3-base feature rates are compared with the 11-30 base (90 answers); if each is within 2 per 30 answers, the two bases may be pooled in later reads.
