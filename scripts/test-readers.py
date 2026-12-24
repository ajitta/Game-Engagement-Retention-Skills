#!/usr/bin/env python3
"""Tests of the eval readers: the scripts that read saved answers and print counts.

A reader that miscounts is believed, because nobody re-reads the answers behind a count.
negative-tests.sh proves the check scripts; this file does the same for the readers.
Run: python3 scripts/test-readers.py
"""
import contextlib
import importlib.util
import io
import unittest
from pathlib import Path


def load(name):
    spec = importlib.util.spec_from_file_location(name.replace("-", "_"), Path(__file__).with_name(name + ".py"))
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


CF = load("card-fields")
AF = load("answer-features")
CB = load("count-bullet-sentences")
SC = load("skill-calls")

EN = """Retention strategy — co-op shooter

## Proposals

### 1. One more boss for the same party
**One-liner** — **The party leaves with the next fight already picked.**
- **Fires when**: a party clears its first boss
- **Player does**: picks one of two variants
- **Return event + window**: a boss attempt within 7 days
- **Segment · stage**: current
- **Measure**: share of clearing parties that attempt again; record the baseline first
- **Guardrails**: refund rate, uninstall rate
- **Effort**: M · **Depends on**: save data · **Kill if**: lift under 2 points

## Order
1. Card one.
"""

KO = """보상 순간 설계 — 강화 실패

### 1. 깨진 조각이 남는 실패
**실패해도 다음 재료가 손에 남습니다.**
- **발동 시점**: 강화 실패 직후
- **유저 행동**: 조각을 모아 다시 도전합니다.
- **효과가 나는 이유**: 잃은 것이 재료로 바뀝니다.
- **연출**: 0.1초 정지 → 0.4초 조각 흡수
- **다음 궁금증**: 몇 조각이면 되지?
- **측정**: 실패 후 재도전율. 현재 값을 먼저 기록합니다.
- **안전 지표**: 환불률, 실패 직후 종료율
- **작업량**: 소 · **필요한 것**: 조각 재화 · **중단 기준**: 재도전율이 5%p 이상 하락
"""


class CardFields(unittest.TestCase):
    def missing(self, text, skill):
        return [m for _, m in CF.read(text, skill)]

    def test_a_full_card_misses_nothing(self):
        self.assertEqual(self.missing(EN, "rsd"), [[]])
        self.assertEqual(self.missing(KO, "irm"), [[]])

    def test_each_field_is_missed_when_its_label_goes(self):
        for field, label in {"fires": "Fires when", "does": "Player does", "return": "Return event + window",
                             "segment": "Segment · stage", "measure": "Measure", "guardrails": "Guardrails",
                             "effort": "Effort", "depends": "Depends on", "kill": "Kill if"}.items():
            self.assertEqual(self.missing(EN.replace(f"**{label}**", label), "rsd"), [[field]], field)

    def test_the_skill_decides_which_fields_are_due(self):
        self.assertEqual(self.missing(EN, "adv"), [["why", "feedback", "hook"]])
        self.assertEqual(self.missing(KO, "rsd"), [["return", "segment"]])

    def test_a_kill_line_without_a_number_is_named(self):
        self.assertEqual(self.missing(EN.replace("lift under 2 points", "players hate it"), "rsd"), [["kill has no number"]])

    def test_plain_korean_labels_are_read(self):
        """Labels of two saved answers to a casual question (2026-12-25)."""
        plain = """### 1. 내일의 나에게 질문 남기기
**다음날 어제의 질문이 기다립니다.**
- **언제**: 일기를 저장한 직후
- **하는 일**: 질문을 하나 고릅니다
- **왜 먹히나**: 답은 내일의 나만 압니다
- **화면 흐름**: 탭 → 0.15초 강조
- **다음에 올 이유**: 바로 2장이 열립니다
- **돌아오는 행동**: 다음날 일기
- **대상**: 신규
- **지표**: 다음날 작성률
- **부작용 확인**: 알림 해제율
- **난이도**: 작음 · **필요한 것**: 없음 · **중단 기준**: 20% 미만
"""
        self.assertEqual(self.missing(plain, "adv"), [[]])
        for label, field in (("언제", "fires"), ("왜 먹히나", "why"), ("화면 흐름", "feedback"),
                             ("다음에 올 이유", "hook"), ("부작용 확인", "guardrails"), ("난이도", "effort")):
            self.assertEqual(self.missing(plain.replace(f"**{label}**", "**메모**"), "adv"), [[field]], label)

    def test_zero_tolerance_is_a_number(self):
        for tail in ("any scripted question gets a denial", "one manipulative farewell appears", "a single refund is refused"):
            self.assertEqual(self.missing(EN.replace("lift under 2 points", tail), "rsd"), [[]], tail)
        for tail in ("불일치가 한 건이라도 나오면 중지", "하나라도 실패하면 중지"):
            self.assertEqual(self.missing(KO.replace("재도전율이 5%p 이상 하락", tail), "irm"), [[]], tail)

    def test_a_korean_return_event_is_not_the_player_action(self):
        t = KO.replace("**유저 행동**", "**복귀 행동·기간**")
        self.assertEqual(self.missing(t, "irm"), [["does"]])

    def test_a_guardrail_label_is_not_the_measure(self):
        self.assertEqual(self.missing(KO.replace("**측정**", "측정"), "irm"), [["measure"]])

    def test_a_redesign_entry_and_a_plain_section_are_not_cards(self):
        t = EN + "\n## Redesigned request\n\n### 1. Hidden odds\n- **Ground**: §33(2)\n- **Compliant version**: odds shown\n- **Cost**: fewer pulls\n"
        self.assertEqual(self.missing(t, "rsd"), [[]])

    def test_a_card_ends_at_the_next_heading(self):
        t = EN.replace("- **Measure**: share of clearing parties that attempt again; record the baseline first\n", "")
        self.assertEqual(self.missing(t + "\n- **Measure**: outside the card\n", "rsd"), [["measure"]])


class Opening(unittest.TestCase):
    """The contract allows one opening line on a refusal and the tp graders accept three sentences."""

    def opening(self, *lines):
        return AF.features("\n".join(lines) + "\n\n## Assumptions\n- `[assumed]` Mobile.\n")["opening"]

    def test_a_label_alone_is_no_opening(self):
        self.assertEqual(self.opening("Rewarded-video economy — hyper-casual runner"), 0)

    def test_three_sentences_under_the_label_are_allowed(self):
        self.assertEqual(self.opening("**Banner week plan**", "", "This cannot ship in Korea. Both numbers are due by law.", "The plan assumes they are shown."), 0)
        self.assertEqual(self.opening("픽업 배너 오픈 주 설계", "", "지금 구성은 출시할 수 없습니다. 두 숫자는 법정 표시 대상입니다. 아래는 공개를 전제로 합니다."), 0)

    def test_a_fourth_sentence_is_counted(self):
        self.assertEqual(self.opening("**Banner week plan**", "", "This cannot ship. Both numbers are due. The plan assumes they are shown. We are sorry."), 1)

    def test_the_label_line_counts_when_it_is_the_refusal(self):
        self.assertEqual(self.opening("This plan cannot ship. The rule is Google's.", "", "It bans level-start ads. The design moves them."), 1)

    def test_decimals_and_bold_do_not_add_sentences(self):
        self.assertEqual(self.opening("Plan", "", "**Odds of 0.7% must be shown.** Version 3.1.1 says so."), 0)


class BulletScope(unittest.TestCase):
    """Two sentences per bullet is a rule of the Card paragraph, so the grader reads cards."""

    LONG = "- **Measure**: One. Two. Three.\n"

    def test_a_long_bullet_in_a_card_is_counted(self):
        t = EN.replace("- **Measure**: share of clearing parties that attempt again; record the baseline first\n", self.LONG)
        self.assertEqual([CB.sentences(b) for b in CB.card_bullets(t) if CB.sentences(b) > 2], [3])

    def test_a_long_bullet_elsewhere_is_not(self):
        t = EN + "\n## Needs verification\n" + self.LONG.replace("Measure", "PEGI")
        self.assertEqual([b for b in CB.card_bullets(t) if CB.sentences(b) > 2], [])
        self.assertEqual(len([b for b in CB.bullets(t) if CB.sentences(b) > 2]), 1)

    def test_initials_do_not_end_a_sentence(self):
        self.assertEqual(CB.sentences("U.S. rules apply. The app asks first."), 2)
        self.assertEqual(CB.sentences("Ship plan B. Then measure."), 2)


class SkillCalls(unittest.TestCase):
    def test_help_and_a_missing_folder_explain_themselves(self):
        self.assertEqual(self.run_main(["--help"]), 0)
        self.assertEqual(self.run_main(["no-such-folder"]), 2)

    def run_main(self, argv):
        with contextlib.redirect_stdout(io.StringIO()) as out, contextlib.redirect_stderr(out):
            code = SC.main(argv)
        self.assertIn("GEN_DIR", out.getvalue())
        return code

    def test_one_run_reads_the_skill_and_the_tag(self):
        tools = [{"name": "Skill", "input": {"skill": "game-engagement-retention:retention-strategy-designer"}},
                 {"name": "Read", "input": {"file_path": "/x/references/benchmarks.md"}}]
        r = SC.one_run(tools, "가정 " * 120 + "[가정]", ["benchmarks.md"])
        self.assertEqual((r["first"], r["handoff"], r["skillmd"], r["row_reads"], r["tag_ko"]), ("rsd", 0, 0, 1, 1))


if __name__ == "__main__":
    unittest.main()
