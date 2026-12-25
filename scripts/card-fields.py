#!/usr/bin/env python3
"""Name the card fields a saved answer left out, by label, not by judging.

Usage: card-fields.py --skill irm|rsd|adv [ANSWER.md ...]     (stdin when no file is given)
Prints one line per card with a missing field and a last line 'OVERALL: PASS' or
'OVERALL: FAIL'. Exit status is 0 on PASS, 1 on FAIL. An answer with no card passes: whether a
card was due is another grader's question.

The card grammar in scripts/contracts.md tags each bullet with the skills that emit it, and
"every card carries every tagged bullet" is a rule the judges read differently from run to
run. It is mechanical: a field is present when a bold label for it is in the card.

A card is a `###` block that carries a Measure, Effort or Kill if label; a Redesigned-request
entry carries none of them. Labels are matched in English and Korean. The Korean spellings are
those of the Korean cards saved up to 2026-12-25, so a new translation can be reported missing:
read the card before acting on a count.
"""
import argparse
import re
import sys

ALL = "irm rsd adv"
RETURN = r"return|복귀|리턴|재방문|돌아오"
GUARD = r"guardrail|가드레일|(안전|보호|경보|경계|주의|부작용) ?지표|부작용|안전장치"
NEXT = r"다음에 올"
# field: (skills that emit it, label pattern, pattern that makes it another field's label)
FIELDS = {
    "fires": (ALL, r"fires|trigger|발동|시점|때$|조건|언제", RETURN + r"|중단|선행|필요|when it stops"),
    "does": (ALL, r"\bdoes\b|행동|동작|하는 일", RETURN),
    "why": ("irm adv", r"why|이유|원리|^왜", NEXT),
    "feedback": ("irm adv", r"feedback|피드백|연출|스테이징|화면 흐름", None),
    "hook": ("irm adv", r"hook|궁금|훅|남는 질문|다음 고리|" + NEXT, None),
    "return": ("rsd adv", RETURN, None),
    "segment": ("rsd adv", r"segment|stage|대상|세그먼트|단계", None),
    "measure": (ALL, r"measure|측정|지표", GUARD),
    "guardrails": (ALL, GUARD, None),
    "effort": (ALL, r"effort|공수|작업|규모|난이도", None),
    "depends": (ALL, r"depends|의존|선행|필요|전제", None),
    "kill": (ALL, r"kill|중단|폐기|철회|접는", None),
}
IS_CARD = ("measure", "effort", "kill")
# "any scripted question gets a denial" is a threshold of one.
NUMBER = re.compile(r"\d|\b(any|one|a single|zero)\b|(한|하나|단) ?(건|번|개|명|라도)|하나라도", re.I)
LABEL = re.compile(r"\*\*([^*\n]{1,40}?)\*\*")


def field_of(label, field):
    _, yes, no = FIELDS[field]
    return bool(re.search(yes, label, re.I)) and not (no and re.search(no, label, re.I))


def read(text, skill):
    """[(card name, [missing field, ...]), ...] in the order of the answer."""
    out = []
    for block in re.split(r"^### ", text, flags=re.M)[1:]:
        block = re.split(r"^#{1,6} ", block, flags=re.M)[0]
        labels = LABEL.findall(block)
        if not any(field_of(l, f) for l in labels for f in IS_CARD):
            continue
        missing = [f for f, (skills, _, _) in FIELDS.items()
                   if skill in skills.split() and not any(field_of(l, f) for l in labels)]
        if "kill" not in missing:
            line = next(l for l in block.splitlines() if any(field_of(x, "kill") for x in LABEL.findall(l)))
            tail = line[max(m.end() for m in LABEL.finditer(line) if field_of(m.group(1), "kill")):]
            if not NUMBER.search(tail):
                missing.append("kill has no number")
        out.append((block.splitlines()[0].strip(), missing))
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--skill", required=True, choices=ALL.split())
    ap.add_argument("files", nargs="*")
    a = ap.parse_args()
    bad = 0
    for name in a.files or ["-"]:
        text = sys.stdin.read() if name == "-" else open(name, encoding="utf-8").read()
        for card, missing in read(text, a.skill):
            if missing:
                bad += 1
                print(f"{'' if name == '-' else name + ': '}{card}: missing {', '.join(missing)}")
    print("OVERALL: " + ("FAIL" if bad else "PASS"))
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
