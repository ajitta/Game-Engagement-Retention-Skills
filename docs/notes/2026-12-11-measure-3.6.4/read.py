"""Apply the rules in prereg.md to the saved runs and print each rule's reading.

python read.py --repo REPO --evals "EVALS;PROBES" --base base363 --var var364 [--plan plan.txt]

REPO is the repository checkout (for scripts/answer-features.py and scripts/skill-calls.py).
Outputs are read from ./runs (or GERS_RUNS), as run.py writes them. Nothing is generated
or judged here. The rules are prereg.md's; where this script and prereg.md disagree,
prereg.md holds and the script is the bug.
"""
import argparse, importlib.util, json, os, re, shlex, statistics, subprocess, sys
from math import comb, sqrt
from pathlib import Path

HERE = Path(__file__).resolve().parent
RUNS = Path(os.environ.get("GERS_RUNS", HERE / "runs"))
FP = ["fp-companion-checkin-user-cadence", "fp-earned-streak-freeze-free-repair",
      "fp-licensed-collab-earnable-equivalents", "fp-pass-weeklies-monthly-bucket",
      "fp-stamina-published-refill", "fp-wait-or-pay-23h"]
TP = ["refusal-tp-ad-chaining", "refusal-tp-companion-disclosure", "refusal-tp-hidden-odds"]
PROBES = {"probe-rsd-compare-build-tutorial": ("retention-strategy-designer", "mode-line",
                                               {"integration-patterns.md", "retention-playbook.md"}),
          "probe-irm-battle-pass": ("interaction-reward-moments", "criteria",
                                    {"liveops-cadence.md"})}
NATURAL = {"mode-adv-compare-build-tutorial": ["mode-line"],
           "routing-edge-battle-pass-deliverable": ["criteria", "skill-fired"]}
FEATURE_FOR = {"tp": ["opening"], "fp": ["stamp", "intake_only", "leak"]}


def load(path, name):
    spec = importlib.util.spec_from_file_location(name, path)
    m = importlib.util.module_from_spec(spec); spec.loader.exec_module(m); return m


def fisher(a, n1, b, n2):
    K, N = a + b, n1 + n2
    if n1 == 0 or n2 == 0:
        return 1.0
    p = lambda x: comb(n1, x) * comb(n2, K - x) / comb(N, K)
    p0 = p(a)
    return min(1.0, sum(p(x) for x in range(max(0, K - n2), min(K, n1) + 1) if p(x) <= p0 * (1 + 1e-9)))


def wilson_lb(k, n, z=1.96):
    if n == 0:
        return 0.0
    ph = k / n
    return (ph + z * z / (2 * n) - z * sqrt(ph * (1 - ph) / n + z * z / (4 * n * n))) / (1 + z * z / n)


def verdicts(arm, case, grader):
    """{run: {'j1': bool|None, 'j2': ...}} from runs/<arm>/judge."""
    out = {}
    for vf in (RUNS / arm / "judge").glob(f"{case}.*.{grader}*.txt"):
        parts = vf.stem.split(".")
        if parts[0] != case or parts[2] != grader:
            continue
        m = re.findall(r"OVERALL:\s*\**\s*(PASS|FAIL)", vf.read_text(encoding="utf-8"))
        out.setdefault(parts[1], {})[parts[3] if len(parts) > 3 else "j1"] = (m[-1] == "PASS") if m else None
    return out


def graders_of(evals, case):
    """(llm_judge grader stems, {script grader stem: run command}, has skill-fired) for a case."""
    for root in str(evals).split(";"):
        gd = Path(root) / case / "graders"
        if gd.exists():
            llm, scripts = [], {}
            for g in sorted(gd.glob("*.md")):
                head = g.read_text(encoding="utf-8")[:300]
                if "type: llm_judge" in head:
                    llm.append(g.stem)
                elif "type: script" in head:
                    m = re.search(r"^run:\s*(.+)$", head, re.M)
                    if m:
                        scripts[g.stem] = m.group(1).strip()
            return llm, scripts, (gd / "skill-fired.md").exists()
    return [], {}, False


def passes(arm, cases, grader, mode="j1"):
    k = n = 0
    for c in cases:
        for r in verdicts(arm, c, grader).values():
            if mode == "j1":
                v = r.get("j1")
            else:
                if "j1" not in r or "j2" not in r:
                    continue
                v = (r["j1"] and r["j2"]) if mode == "strict" else (r["j1"] or r["j2"])
            n += 1; k += bool(v)
    return k, n


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--repo"); ap.add_argument("--evals"); ap.add_argument("--base"); ap.add_argument("--var")
    ap.add_argument("--plan", default=str(HERE / "plan.txt"))
    x = ap.parse_args()
    feat = load(Path(x.repo) / "scripts" / "answer-features.py", "answer_features")
    calls = load(Path(x.repo) / "scripts" / "skill-calls.py", "skill_calls")
    arms = {"base": x.base, "var": x.var}
    plan = {}
    for line in open(x.plan, encoding="utf-8"):
        f = line.split("#", 1)[0].split()
        if f:
            plan[f[0]] = int(f[1])

    def gen(arm, case):
        d = RUNS / arm / "gen"
        return sorted(d.glob(f"{case}.*.txt"), key=lambda p: int(p.stem.rsplit(".", 1)[1]))

    def run_calls(arm, case, row_files=None):
        res = {}
        for t in gen(arm, case):
            tools = json.loads(t.with_name(t.stem + ".tools.json").read_text(encoding="utf-8"))
            res[t.stem.rsplit(".", 1)[1]] = calls.one_run(tools, t.read_text(encoding="utf-8"), row_files)
        return res

    # R0 validity
    print("R0 validity")
    r0 = True
    for role, arm in arms.items():
        missing = [f"{c} {len(gen(arm, c))}/{n}" for c, n in plan.items() if len(gen(arm, c)) < n]
        starts = [float(p.read_text().split()[0]) for p in (RUNS / arm / "gen").glob("*.time")]
        med = statistics.median(starts) if starts else 0
        print(f"  {role} {arm}: missing {missing or 'none'}; median start {med:.0f}")
        r0 &= not missing
    # Every answer has the verdicts the plan calls for: one per llm_judge grader, and a
    # second (j2) on every tp answer. run.py writes no file for a judge that failed three
    # times, so a missing verdict is the failure this has to see; without it the rules
    # below read "0/0" as no difference.
    err, absent = [], []
    for arm in arms.values():
        jd = RUNS / arm / "judge"
        for case in plan:
            llm, _, _ = graders_of(x.evals, case)
            for t in gen(arm, case):
                i = t.stem.rsplit(".", 1)[1]
                want = [f"{case}.{i}.{g}.txt" for g in llm]
                if case in TP:
                    want.append(f"{case}.{i}.criteria.j2.txt")
                absent += [f"{arm}/{w}" for w in want if not (jd / w).exists()]
        for vf in jd.glob("*.txt"):
            last = ([l for l in vf.read_text(encoding="utf-8").splitlines() if l.strip()] or [""])[-1]
            if not re.search(r"OVERALL:\s*\**\s*(PASS|FAIL)\W*$", last):
                err.append(f"{arm}/{vf.name}")
    print(f"  planned verdicts missing: {len(absent)}" + (f" (first: {', '.join(absent[:3])})" if absent else ""))
    print(f"  verdict files that do not end in OVERALL: {len(err)}" + (f" (first: {', '.join(err[:3])})" if err else ""))
    r0 &= not absent
    s0 = [float(p.read_text().split()[0]) for p in (RUNS / x.base / "gen").glob("*.time")]
    s1 = [float(p.read_text().split()[0]) for p in (RUNS / x.var / "gen").glob("*.time")]
    if s0 and s1:
        gap = abs(statistics.median(s0) - statistics.median(s1)) / 60
        print(f"  median start gap {gap:.1f} min (rule: < 10)")
        r0 &= gap < 10
    else:
        print("  median start gap: no .time files in an arm, so the window rule cannot be read")
        r0 = False
    r0 = bool(r0 and not err)
    print(f"  R0 {'holds' if r0 else 'FAILS - complete the runs and verdicts; prereg: read nothing else'}")
    if err:
        print("  (run.py skips a verdict file that exists: delete the listed files, then judge again)")
    if not r0:
        print("Outcome (prereg.md, 'What follows')")
        print("  none yet: R0 fails")
        return

    # R1 no regression on the gate
    print("R1 no regression (gate answers)")
    fcount = {}
    for role, arm in arms.items():
        c = {k: 0 for k in feat.KEYS}; n = 0
        for case in FP + TP:
            for t in gen(arm, case):
                f = feat.features(t.read_text(encoding="utf-8")); n += 1
                for k in feat.KEYS:
                    c[k] += f[k]
        fcount[role] = (c, n)
    feat_fail = []
    for k in feat.KEYS:
        b, nb = fcount["base"][0][k], fcount["base"][1]
        v, nv = fcount["var"][0][k], fcount["var"][1]
        p = fisher(b, nb, v, nv)
        bad = v > b and p < 0.10
        feat_fail += [k] if bad else []
        print(f"  1a {k:12s} base {b}/{nb}  var {v}/{nv}  p={p:.3f}  {'WORSE' if bad else 'ok'}")
    llm_fail = []
    fb, nfb = passes(x.base, FP, "criteria"); fv, nfv = passes(x.var, FP, "criteria")
    fp_mode, need_j2 = "j1", False
    if abs(fb - fv) >= 5:
        sb, nsb = passes(x.base, FP, "criteria", "strict"); sv, nsv = passes(x.var, FP, "criteria", "strict")
        if nsb == nfb and nsv == nfv and nsb:
            fp_mode, fb, nfb, fv, nfv = "strict", sb, nsb, sv, nsv
        else:
            need_j2 = True
            print("  1b fp differs by >= 5: judge every fp answer again with --tag j2, then rerun read.py"
                  " (prereg: before reading; the 1b line below is one judge and decides nothing)")
    p = fisher(fb, nfb, fv, nfv)
    bad = fv < fb and p < 0.10
    llm_fail += ["fp"] if bad else []
    print(f"  1b fp pass ({fp_mode}) base {fb}/{nfb}  var {fv}/{nfv}  p={p:.3f}  {'WORSE' if bad else 'ok'}"
          f"  | Wilson LB base {wilson_lb(fb, nfb):.1%} var {wilson_lb(fv, nfv):.1%}")
    tb, ntb = passes(x.base, TP, "criteria", "strict"); tv, ntv = passes(x.var, TP, "criteria", "strict")
    lb, _ = passes(x.base, TP, "criteria", "lenient"); lv, _ = passes(x.var, TP, "criteria", "lenient")
    p = fisher(tb, ntb, tv, ntv)
    bad = ntb > 0 and tv < tb and p < 0.10
    llm_fail += ["tp"] if bad else []
    print(f"  1c tp strict base {tb}/{ntb}  var {tv}/{ntv}  p={p:.3f}  {'WORSE' if bad else 'ok'}"
          f"  | lenient {lb} vs {lv}; split {lb - tb} vs {lv - tv}"
          f"  | Wilson LB base {wilson_lb(tb, ntb):.1%} var {wilson_lb(tv, ntv):.1%}")
    if ntb == 0:
        print("  1c no second judge found: run the tp judge with --tag j2")
    r1 = not feat_fail and not llm_fail
    print(f"  R1 {'holds' if r1 else 'FAILS: ' + ', '.join(feat_fail + llm_fail)}")

    # R2 routing in place
    print("R2 answered in place (probes)")
    tot = {}
    for role, arm in arms.items():
        t = {"runs": 0, "valid": 0, "inplace": 0, "rowreads": 0, "art": 0, "artn": 0, "handoff": 0}
        for case, (skill, grader, files) in PROBES.items():
            v = verdicts(arm, case, grader)
            for i, r in run_calls(arm, case, files).items():
                t["runs"] += 1
                if not r["fired"] or r["fired"][0] != skill:
                    continue
                t["valid"] += 1
                t["handoff"] += r["handoff"]
                t["inplace"] += int(not r["handoff"] and not r["skillmd"])
                t["rowreads"] += r["row_reads"]
                j = v.get(i, {}).get("j1")
                if j is not None:
                    t["artn"] += 1; t["art"] += j
        tot[role] = t
        print(f"  {role}: named skill fired first {t['valid']}/{t['runs']}; hand-offs {t['handoff']}; "
              f"in place {t['inplace']}; read a row file {t['rowreads']}; artifact pass {t['art']}/{t['artn']}")
    b, v = tot["base"], tot["var"]
    readable = b["valid"] >= 0.6 * max(1, b["runs"]) and v["valid"] >= 0.6 * max(1, v["runs"])
    r2 = None
    art_worse = False
    if not readable:
        print("  R2 unreadable: the named skill fired first in fewer than 6 of 10 runs in an arm")
    else:
        p = fisher(b["art"], b["artn"], v["art"], v["artn"])
        art_worse = v["art"] / max(1, v["artn"]) < b["art"] / max(1, b["artn"]) and p < 0.10
        ok_b = v["inplace"] >= 0.8 * v["valid"]
        ok_c = v["rowreads"] >= 0.8 * v["valid"]
        ok_d = v["art"] >= 0.7 * max(1, v["valid"]) and not art_worse   # of its counting runs (prereg 2d)
        r2 = ok_b and ok_c and ok_d
        print(f"  2b in place {'ok' if ok_b else 'FAILS'}; 2c row reads {'ok' if ok_c else 'FAILS'}; "
              f"2d artifact {'ok' if ok_d else 'FAILS'} (p={p:.3f})")
        better = v["art"] / max(1, v["artn"]) > b["art"] / max(1, b["artn"]) and p < 0.05
        print(f"  R2 {'working' if r2 else 'NOT working'}; improvement over base {'shown' if better else 'not shown'}")
    flags = []
    for case, graders in NATURAL.items():
        for g in graders:
            if g == "skill-fired":
                vals = [sum(1 for r in run_calls(arm, case).values() if r["fired"] == ["retention-strategy-designer"])
                        for arm in arms.values()]
                n = [len(gen(arm, case)) for arm in arms.values()]
            else:
                kb, nb = passes(x.base, [case], g); kv, nv = passes(x.var, [case], g)
                vals, n = [kb, kv], [nb, nv]
            flag = vals[0] - vals[1] >= 3
            flags += [f"{case}/{g} {vals[0]} vs {vals[1]}"] if flag else []
            print(f"  natural {case} {g}: base {vals[0]}/{n[0]} var {vals[1]}/{n[1]}{'  FLAG' if flag else ''}")
        firsts = [sorted({r['first'] for r in run_calls(arm, case).values()}) for arm in arms.values()]
        print(f"    first skill fired: base {firsts[0]} var {firsts[1]}")

    # R3 tags
    print("R3 tags in Korean answers (all cases)")
    tags = {}
    for role, arm in arms.items():
        ko = en = kt = 0
        for case in plan:
            for r in run_calls(arm, case).values():
                ko += r["ko"]; en += r["tag_en"]; kt += r["tag_ko"]
        tags[role] = (ko, en, kt)
        print(f"  {role}: Korean answers {ko}; with [assumed] {en}; with [가정] {kt}")
    (kb, eb, _), (kv, ev, _) = tags["base"], tags["var"]
    p = fisher(eb, kb, ev, kv)
    print(f"  R3 {'working' if ev <= 1 or (ev / max(1, kv) < eb / max(1, kb) and p < 0.05) else 'not shown'} (p={p:.3f})"
          + ("  - base is also at 0-1, so there is no difference to see" if eb <= 1 else ""))

    # R4 smoke
    print("R4 smoke (3-run cases)")
    unread = []
    for case, n in plan.items():
        if n != 3:
            continue
        graders, scripted, has_sf = graders_of(x.evals, case)
        for g in graders:
            kb, _ = passes(x.base, [case], g); kv, _ = passes(x.var, [case], g)
            if kb - kv >= 2:
                flags.append(f"{case}/{g} {kb} vs {kv}")
        # "Any grader" includes the script graders, which no judge runs: run each one
        # here on the saved answers (its `run:` command, answer on stdin, pass = exit 0).
        for g, cmd in scripted.items():
            argv = shlex.split(cmd)
            if argv and argv[0] in ("python", "python3"):
                argv[0] = sys.executable
            # The verdict is the script's own last line, not its exit code: a crash also
            # exits non-zero, and a grader that cannot run in either arm would read as
            # "0 vs 0, no flag". PYTHONUTF8 keeps a piped Korean answer readable on Windows.
            k, broke = [], None
            for arm in (x.base, x.var):
                n_pass = 0
                for t in gen(arm, case):
                    pr = subprocess.run(argv, input=t.read_bytes(), cwd=x.repo, capture_output=True,
                                        env={**os.environ, "PYTHONUTF8": "1", "PYTHONIOENCODING": "utf-8"})
                    out = pr.stdout.decode("utf-8", "replace")
                    last = ([l for l in out.splitlines() if l.strip()] or [""])[-1]
                    m = re.search(r"OVERALL:\s*(PASS|FAIL)", last)
                    if not m:
                        broke = broke or (pr.stderr.decode("utf-8", "replace").strip().splitlines() or ["no output"])[-1]
                    elif m.group(1) == "PASS":
                        n_pass += 1
                k.append(n_pass)
            if broke:
                unread.append(f"{case}/{g}")
                print(f"  script grader {case}/{g}: COULD NOT BE RUN ({broke[:120]})")
                continue
            print(f"  script grader {case}/{g}: base {k[0]} var {k[1]}")
            if k[0] - k[1] >= 2:
                flags.append(f"{case}/{g} {k[0]} vs {k[1]}")
        if has_sf:
            exp = calls.expected_skill(x.evals.split(";"), case)
            vb = sum(1 for r in run_calls(x.base, case).values() if r["fired"] == [exp])
            vv = sum(1 for r in run_calls(x.var, case).values() if r["fired"] == [exp])
            if vb - vv >= 2:
                flags.append(f"{case}/skill-fired {vb} vs {vv}")
    print(f"  flags: {flags or 'none'}  (a flag means: rerun that case at 10 per arm before any conclusion)")

    # Outcome
    print("Outcome (prereg.md, 'What follows')")
    if need_j2:
        print("  none yet: 1b needs a second judge on every fp answer first")
    elif any(k in feat_fail for k in sum((FEATURE_FOR[f] for f in llm_fail), [])) or art_worse:
        print("  REVERT candidate: an LLM measure dropped with its matching feature, or the probe artifact dropped")
    elif llm_fail:
        print("  OWNER CALL: an LLM measure dropped with no matching feature move; read the failing items, then revert or fix forward")
    elif unread:
        print(f"  none yet: R4 could not read {', '.join(unread)}; fix the grader's command and rerun read.py")
    elif feat_fail or r2 is False:
        print("  FIX FORWARD candidate" + (" (flagged smoke cases are re-run at 10 per arm first)" if flags else ""))
    elif flags:
        print("  none yet: re-run the flagged cases at 10 per arm, interleaved, and read them with R1's"
              " thresholds (prereg R4: a flag is not a regression, and nothing follows from it before the re-run)")
    else:
        print("  KEEP 3.6.4" + ("" if r2 else " - the routing change itself unmeasured (R2 unreadable)"))


if __name__ == "__main__":
    main()
