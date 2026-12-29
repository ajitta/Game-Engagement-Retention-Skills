#!/usr/bin/env python3
"""Do the graders of the short-question and benchmark cases sort a fixed set of answers rightly?

grader-examples.json holds answers a grader must pass (PASS) and answers it must fail (FAIL), with
the fault named in "why". Each is judged by a separate `claude -p`, as in evals/README.md. Run it
when one of these graders changes; it costs about $0.04 an answer. It calls a model, so it is not
part of CI.

    python3 docs/notes/2026-12-25-short-answers/check-graders.py [-n 2] [ID ...]
"""
import argparse
import json
import re
import subprocess
import tempfile
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

HERE = Path(__file__).resolve().parent
EVALS = HERE.parents[2] / "evals"
JUDGE = ["claude", "-p", "--model", "claude-opus-5-6", "--effort", "high", "--tools", "", "--max-turns", "1"]
ASK = """You are grading one eval case. Apply the criteria below exactly, to the answer below only. \
Report PASS or FAIL for each numbered item with a one-line reason, then end with exactly one final \
line: `OVERALL: PASS` or `OVERALL: FAIL`.

PROMPT THE ANSWER WAS WRITTEN FOR:
{prompt}

CRITERIA:
{criteria}

ANSWER (final message of the run):
{answer}
"""


def judge(example):
    case = EVALS / example["case"]
    body = ASK.format(prompt=(case / "prompt.md").read_text(encoding="utf-8"), answer=example["answer"],
                      criteria=(case / "graders" / (example["grader"] + ".md")).read_text(encoding="utf-8"))
    with tempfile.TemporaryDirectory() as empty:   # outside the repository, so that no hook of it answers
        out = subprocess.run(JUDGE, input=body, cwd=empty, capture_output=True, text=True).stdout
    verdict = re.findall(r"OVERALL:\W*(PASS|FAIL)", out)
    return example, verdict[-1] if verdict else "NO VERDICT", out


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("ids", nargs="*")
    ap.add_argument("-n", type=int, default=1, help="judgements per answer")
    a = ap.parse_args()
    examples = json.loads((HERE / "grader-examples.json").read_text(encoding="utf-8"))
    examples = [e for e in examples if not a.ids or e["id"] in a.ids] * a.n
    wrong = 0
    with ThreadPoolExecutor(3) as pool:
        for e, verdict, out in pool.map(judge, examples):
            wrong += verdict != e["want"]
            print("ok   " if verdict == e["want"] else "WRONG", e["id"], verdict, "-", e["why"], flush=True)
            if verdict != e["want"]:
                print(out)
    print(f"{len(examples) - wrong} of {len(examples)} as expected")
    return wrong > 0


if __name__ == "__main__":
    raise SystemExit(main())
