---
type: script
ablation: scored
run: python3 scripts/card-fields.py --skill adv
---

"Every card carries every tagged bullet; every Kill if has a number", read by
`scripts/card-fields.py` on the final assistant message (stdin). PASS when the script's last
line is `OVERALL: PASS`.

The script looks for a bold label per field, in English or Korean, and takes "any" or "one" as
a number. It cannot tell a new translation from a missing field, so read the card it names
before counting a FAIL. Where it and item 3 of `criteria.md` disagree on a field, the script
decides; whether three cards were due is still `criteria.md`'s.
