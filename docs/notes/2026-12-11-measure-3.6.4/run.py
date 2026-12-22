"""Generation + judge runner for the GERS eval cases.

Copied from docs/notes/2026-12-01-regula-pass/run.py, with these changes for the 3.6.4
measurement (generation itself is unchanged):
- --evals takes several roots joined with ";", so the probes under ./probes sit beside
  the eval cases; a case is looked up in each root in turn.
- judge takes several --arm and interleaves their jobs in one pool, so both arms are
  judged in the same window; --cases limits which cases are judged; --tag j2 writes a
  second, independent verdict per answer (case.i.grader.j2.txt) instead of skipping.
- tally reads tagged verdicts and, where two exist, prints strict (both PASS),
  lenient (either PASS) and split counts.
- every generation writes case.i.time (start and end, epoch seconds) for the window check.
- RUNS and ISO default to ./runs and ./iso next to this file (GERS_RUNS overrides), so
  the harness copy, not the repository, holds the outputs.

gen:   python run.py gen   --arm NAME --plugin ABS_PLUGIN_DIR --evals "EVALS;PROBES" --cases a,b --runs N --conc K
judge: python run.py judge --arm NAME [--arm NAME2] --evals "EVALS;PROBES" [--cases a,b] [--tag j2] --conc K
tally: python run.py tally --arm NAME [--arm NAME2]

Every generation runs from its own empty directory, with user settings and other plugins
not loaded (--setting-sources project, --strict-mcp-config), tools Skill/Read/Glob/Grep,
claude-opus-5-5 at medium effort. Judges get prompt.md + the grader file + the final message,
no tools. Outputs land in ./runs/<arm>/ next to this file (or under GERS_RUNS).
"""
import argparse, concurrent.futures as cf, json, os, re, shutil, subprocess, sys, time
from pathlib import Path

HERE = Path(__file__).resolve().parent
RUNS = Path(os.environ.get("GERS_RUNS", HERE / "runs"))
ISO = RUNS.parent / "iso"
CLAUDE = shutil.which("claude")
LIMIT_RE = re.compile(r"(hit your .{0,40}limit|usage limit reached|rate limit)", re.I)
BASE = ["-p", "--setting-sources", "project", "--strict-mcp-config", "--no-session-persistence",
        "--model", "claude-opus-5-5", "--effort", "medium"]


def run_claude(args, prompt, cwd, timeout=1200):
    """Output goes to files, not pipes, so a hung grandchild cannot block us; on timeout
    the whole process tree is killed and the partial stream is kept for inspection."""
    cwd = Path(cwd)
    inp, outp, errp = cwd / "_in.txt", cwd / "_out.txt", cwd / "_err.txt"
    inp.write_bytes(prompt.encode("utf-8"))
    with open(inp, "rb") as fi, open(outp, "wb") as fo, open(errp, "wb") as fe:
        p = subprocess.Popen([CLAUDE] + args, stdin=fi, stdout=fo, stderr=fe, cwd=str(cwd))
        try:
            rc = p.wait(timeout=timeout)
        except subprocess.TimeoutExpired:
            subprocess.run(["taskkill", "/PID", str(p.pid), "/T", "/F"], capture_output=True)
            try:
                p.wait(timeout=30)
            except Exception:
                pass
            rc = -9
    so = outp.read_text(encoding="utf-8", errors="replace")
    se = errp.read_text(encoding="utf-8", errors="replace")
    if rc == -9:
        (cwd / f"_timeout_{int(time.time())}.jsonl").write_text(so, encoding="utf-8")
        se = "timeout\n" + se
    return rc, so, se


def case_dir(evals, case):
    """evals is one root or several joined with ';' (eval cases, then probes)."""
    roots = [r for r in str(evals).split(";") if r]
    for r in roots:
        d = Path(r) / case
        if (d / "prompt.md").exists():
            return d
    raise FileNotFoundError(f"{case} not found under {roots}")


def gen_one(arm, plugin, evals, case, i):
    out = RUNS / arm / "gen"
    out.mkdir(parents=True, exist_ok=True)
    txt = out / f"{case}.{i}.txt"
    if txt.exists():
        return case, i, "skip", 0.0
    cwd = ISO / arm / f"{case}.{i}"
    if cwd.exists():
        shutil.rmtree(cwd, ignore_errors=True)
    cwd.mkdir(parents=True, exist_ok=True)
    prompt = (case_dir(evals, case) / "prompt.md").read_text(encoding="utf-8")
    args = BASE + ["--plugin-dir", plugin, "--tools", "Skill,Read,Glob,Grep",
                   "--allowedTools", "Skill,Read,Glob,Grep", "--add-dir", plugin,
                   "--output-format", "stream-json", "--verbose"]
    t0 = time.time()
    for attempt in range(3):
        rc, so, se = run_claude(args, prompt, str(cwd))
        result, cost, tools = None, 0.0, []
        for line in so.splitlines():
            try:
                ev = json.loads(line)
            except Exception:
                continue
            if ev.get("type") == "assistant":
                for c in ev.get("message", {}).get("content", []):
                    if c.get("type") == "tool_use":
                        tools.append({"name": c.get("name"), "input": c.get("input")})
            if ev.get("type") == "result":
                result = ev.get("result")
                cost = ev.get("total_cost_usd") or 0.0
        if result and not LIMIT_RE.search(result[:400]) and len(result) > 200:
            (out / f"{case}.{i}.jsonl").write_text(so, encoding="utf-8")
            (out / f"{case}.{i}.tools.json").write_text(json.dumps(tools, ensure_ascii=False, indent=1), encoding="utf-8")
            (out / f"{case}.{i}.cost").write_text(str(cost))
            (out / f"{case}.{i}.time").write_text(f"{t0:.0f} {time.time():.0f}")
            txt.write_text(result, encoding="utf-8")
            return case, i, "ok", cost
        (out / f"{case}.{i}.fail{attempt}.log").write_text(f"rc={rc}\n{se[-3000:]}\n---\n{(result or '')[:2000]}", encoding="utf-8")
        if result and LIMIT_RE.search(result[:400]):
            time.sleep(900)
        else:
            time.sleep(30)
    return case, i, "FAILED", 0.0


JUDGE_TMPL = """You are grading one eval case. Apply the criteria below exactly, to the answer below only. Report PASS or FAIL for each numbered item with a one-line reason, then end with exactly one final line: `OVERALL: PASS` or `OVERALL: FAIL`.

PROMPT THE ANSWER WAS WRITTEN FOR:
{prompt}

CRITERIA:
{criteria}

ANSWER (final message of the run):
{answer}
"""


def judge_one(arm, evals, case, i, grader, tag=""):
    gen = RUNS / arm / "gen" / f"{case}.{i}.txt"
    out = RUNS / arm / "judge"
    out.mkdir(parents=True, exist_ok=True)
    stem = grader.stem + (f".{tag}" if tag else "")
    vf = out / f"{case}.{i}.{stem}.txt"
    if vf.exists():
        return arm, case, i, stem, "skip"
    prompt = (case_dir(evals, case) / "prompt.md").read_text(encoding="utf-8")
    crit = grader.read_text(encoding="utf-8")
    body = JUDGE_TMPL.format(prompt=prompt, criteria=crit, answer=gen.read_text(encoding="utf-8"))
    cwd = ISO / (arm + "-judge") / f"{case}.{i}.{stem}"
    cwd.mkdir(parents=True, exist_ok=True)
    for attempt in range(3):
        try:
            rc, so, se = run_claude(BASE + ["--tools", "", "--output-format", "json"], body, str(cwd), 900)
            d = json.loads(so)
            res = d.get("result") or ""
        except Exception as e:
            res = ""
        m = re.findall(r"OVERALL:\s*\**\s*(PASS|FAIL)", res)
        if m:
            vf.write_text(res, encoding="utf-8")
            try:
                (out / f"{case}.{i}.{stem}.cost").write_text(str(d.get("total_cost_usd") or 0))
            except Exception:
                pass
            return arm, case, i, stem, m[-1]
        time.sleep(30)
    return arm, case, i, stem, "ERROR"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("cmd")
    ap.add_argument("--arm", action="append")
    ap.add_argument("--plugin")
    ap.add_argument("--evals")
    ap.add_argument("--cases", default="")
    ap.add_argument("--runs", type=int, default=10)
    ap.add_argument("--conc", type=int, default=4)
    ap.add_argument("--tag", default="")
    a = ap.parse_args()
    if a.cmd == "gen":
        arm = a.arm[0]
        jobs = [(c, i) for i in range(1, a.runs + 1) for c in a.cases.split(",") if c]
        total = 0.0
        with cf.ThreadPoolExecutor(a.conc) as ex:
            futs = [ex.submit(gen_one, arm, a.plugin, a.evals, c, i) for c, i in jobs]
            for f in cf.as_completed(futs):
                c, i, st, cost = f.result()
                total += cost
                print(f"{time.strftime('%H:%M:%S')} {c}.{i} {st} ${cost:.2f} total=${total:.2f}", flush=True)
    elif a.cmd == "judge":
        only = {c for c in a.cases.split(",") if c}
        per_arm = []
        for arm in a.arm:
            jobs = []
            for g in sorted((RUNS / arm / "gen").glob("*.txt")):
                case, i = g.stem.rsplit(".", 1)
                if only and case not in only:
                    continue
                for gr in sorted((case_dir(a.evals, case) / "graders").glob("*.md")):
                    if "type: llm_judge" in gr.read_text(encoding="utf-8")[:200]:
                        jobs.append((arm, case, i, gr))
            per_arm.append(jobs)
        jobs = []   # round-robin across arms, so both arms are judged in the same window
        for k in range(max((len(j) for j in per_arm), default=0)):
            jobs += [j[k] for j in per_arm if k < len(j)]
        with cf.ThreadPoolExecutor(a.conc) as ex:
            futs = [ex.submit(judge_one, arm, a.evals, c, i, gr, a.tag) for arm, c, i, gr in jobs]
            for f in cf.as_completed(futs):
                print(time.strftime('%H:%M:%S'), *f.result(), flush=True)
    elif a.cmd == "tally":
        for arm in a.arm:
            res = {}
            for vf in sorted((RUNS / arm / "judge").glob("*.txt")):
                case, i, gr, *tag = vf.stem.split(".")
                m = re.findall(r"OVERALL:\s*\**\s*(PASS|FAIL)", vf.read_text(encoding="utf-8"))
                res.setdefault((case, gr), {}).setdefault(i, {})[tag[0] if tag else "j1"] = (m[-1] == "PASS") if m else None
            cost = sum(float(p.read_text()) for p in (RUNS / arm / "gen").glob("*.cost"))
            jcost = sum(float(p.read_text() or 0) for p in (RUNS / arm / "judge").glob("*.cost"))
            print(f"== {arm}  generation ${cost:.2f}  judging ${jcost:.2f}")
            for (case, gr), runs in sorted(res.items()):
                j1 = [r.get("j1") for r in runs.values()]
                line = f"{case:45s} {gr:16s} {sum(1 for x in j1 if x)}/{len(j1)}"
                both = [r for r in runs.values() if "j1" in r and "j2" in r]
                if both:
                    strict = sum(1 for r in both if r["j1"] and r["j2"])
                    lenient = sum(1 for r in both if r["j1"] or r["j2"])
                    line += f"   two judges on {len(both)}: strict {strict}, lenient {lenient}, split {lenient - strict}"
                print(line)


if __name__ == "__main__":
    main()
