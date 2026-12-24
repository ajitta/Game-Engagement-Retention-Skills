#!/usr/bin/env python3
"""Read, from saved eval runs, which plugin skills fired, which files they read and which
assumption tag the answer used. Grades the `skill-fired.md` (tool_use) graders.

Usage:
    python scripts/skill-calls.py --evals "EVALS[;PROBES]" [--row-reads CASE=a.md,b.md ...]
                                  [--per-run] GEN_DIR [GEN_DIR ...]

GEN_DIR is a harness output folder (`runs/<arm>/gen`) holding, per run, `<case>.<i>.txt`
(the final message) and `<case>.<i>.tools.json` (the tool calls: name and input), as
written by `docs/notes/2026-12-01-regula-pass/run.py` and its later copies.

Per directory and case it prints, tab-separated:

- n: runs with both files.
- first: the first plugin skill called, counted (irm, rsd, adv; none = no plugin skill).
- fired_ok: runs where the skill named by the case's `graders/skill-fired.md` ("must come
  from `game-engagement-retention:<skill>`") fired alone - that grader's PASS. "-" when
  the case has no such grader.
- handoff: runs that called two or more distinct plugin skills.
- skillmd: runs that opened any `SKILL.md` with Read (the hand-off ladder forbids it;
  the Skill tool loads a body without a Read).
- row_reads: runs that read at least one of the files given for the case with
  --row-reads ("-" when none given).
- ko: answers in Korean (more than 200 Hangul syllables).
- tag_en / tag_ko: Korean answers that carry `[assumed]` / `[가정]`.

A tool name or a file read is what the run did, not whether the answer is right; read the
answer before acting on a count.
"""
import json
import os
import re
import sys
from collections import Counter, defaultdict

PLUGIN = "game-engagement-retention:"
SHORT = {"interaction-reward-moments": "irm", "retention-strategy-designer": "rsd",
         "engagement-retention-advisor": "adv"}
EXPECT_RX = re.compile(r"must come from `game-engagement-retention:([\w-]+)`")
HANGUL_RX = re.compile(r"[가-힣]")


def skill_of(inp):
    for k in ("skill", "command", "name"):
        v = (inp or {}).get(k)
        if isinstance(v, str) and v:
            return v.lstrip("/").split()[0]
    return ""


def path_of(inp):
    for k in ("file_path", "path"):
        v = (inp or {}).get(k)
        if isinstance(v, str):
            return v
    return ""


def expected_skill(roots, case):
    for r in roots:
        g = os.path.join(r, case, "graders", "skill-fired.md")
        if os.path.exists(g):
            m = EXPECT_RX.search(open(g, encoding="utf-8").read())
            return m.group(1) if m else None
    return None


def one_run(tools, answer, row_files):
    fired = []
    for t in tools:
        if t.get("name") == "Skill":
            s = skill_of(t.get("input"))
            if s.startswith(PLUGIN):
                s = s[len(PLUGIN):]
                if s not in fired:
                    fired.append(s)
    reads = [re.split(r"[\\/]", path_of(t.get("input")))[-1]
             for t in tools if t.get("name") == "Read"]
    ko = len(HANGUL_RX.findall(answer)) > 200
    return {
        "first": SHORT.get(fired[0], fired[0]) if fired else "none",
        "fired": fired,
        "handoff": int(len(fired) >= 2),
        "skillmd": int(any(r == "SKILL.md" for r in reads)),
        "row_reads": int(bool(row_files) and any(r in row_files for r in reads)),
        "ko": int(ko),
        "tag_en": int(ko and "[assumed]" in answer),
        "tag_ko": int(ko and "[가정]" in answer),
    }


def main(argv):
    roots, rows, per_run, dirs = [], {}, False, []
    it = iter(argv)
    for a in it:
        if a == "--evals":
            roots = [r for r in next(it).split(";") if r]
        elif a == "--row-reads":
            case, files = next(it).split("=", 1)
            rows[case] = set(f.strip() for f in files.split(",") if f.strip())
        elif a == "--per-run":
            per_run = True
        else:
            dirs.append(a)
    if not dirs or set(dirs) & {"-h", "--help"}:
        print(__doc__)
        return 0 if dirs else 2
    missing = [d for d in dirs if not os.path.isdir(d)]
    if missing:
        print(f"no such GEN_DIR: {', '.join(missing)}", file=sys.stderr)
        return 2
    cols = ("n", "first", "fired_ok", "handoff", "skillmd", "row_reads", "ko", "tag_en", "tag_ko")
    for d in dirs:
        per = defaultdict(lambda: {"n": 0, "first": Counter(), "fired_ok": 0, "handoff": 0,
                                   "skillmd": 0, "row_reads": 0, "ko": 0, "tag_en": 0, "tag_ko": 0})
        print(f"== {d}")
        for name in sorted(os.listdir(d)):
            if not name.endswith(".tools.json"):
                continue
            stem = name[:-len(".tools.json")]
            txt = os.path.join(d, stem + ".txt")
            if not os.path.exists(txt):
                continue
            case = re.sub(r"\.\d+$", "", stem)
            tools = json.load(open(os.path.join(d, name), encoding="utf-8"))
            r = one_run(tools, open(txt, encoding="utf-8").read(), rows.get(case))
            exp = expected_skill(roots, case)
            ok = int(exp is not None and r["fired"] == [exp])
            if per_run:
                print(f"{stem}\t{'+'.join(r['fired']) or 'none'}\tfired_ok={ok if exp else '-'}"
                      f"\thandoff={r['handoff']}\tskillmd={r['skillmd']}\trow_reads={r['row_reads']}"
                      f"\ttag_en={r['tag_en']}\ttag_ko={r['tag_ko']}")
            c = per[case]
            c["n"] += 1
            c["first"][r["first"]] += 1
            c["fired_ok"] += ok
            c["exp"] = exp
            for k in ("handoff", "skillmd", "row_reads", "ko", "tag_en", "tag_ko"):
                c[k] += r[k]
        print("case\t" + "\t".join(cols))
        for case, c in sorted(per.items()):
            first = ",".join(f"{k}:{v}" for k, v in sorted(c["first"].items()))
            vals = [str(c["n"]), first, str(c["fired_ok"]) if c.get("exp") else "-",
                    str(c["handoff"]), str(c["skillmd"]),
                    str(c["row_reads"]) if case in rows else "-",
                    str(c["ko"]), str(c["tag_en"]), str(c["tag_ko"])]
            print(case + "\t" + "\t".join(vals))
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
