"""Interleaved two-arm generation from a plan file, for cases with different run counts.

Each line of the plan is `case runs`. Units are ordered run 1 of every case, then run 2
of every case still due one, and so on, so short-run cases finish early in the window
and the gate cases run through it. Every unit runs on both arms, back to back, and which
arm goes first alternates by unit (as in ../2026-12-01-regula-pass/pair.py). Reuses gen_one
from run.py in this folder; a finished run is skipped, so a stopped pool resumes.

python pair3.py --a NAME=PLUGIN --b NAME=PLUGIN --evals "EVALS;PROBES" --plan plan.txt --conc 4
"""
import argparse, concurrent.futures as cf, time
from run import gen_one

ap = argparse.ArgumentParser()
ap.add_argument("--a"); ap.add_argument("--b"); ap.add_argument("--evals"); ap.add_argument("--plan")
ap.add_argument("--conc", type=int, default=4)
x = ap.parse_args()
A = x.a.split("=", 1); B = x.b.split("=", 1)
plan = []
for line in open(x.plan, encoding="utf-8"):
    line = line.split("#", 1)[0].split()
    if line:
        plan.append((line[0], int(line[1])))
units = [(c, i) for i in range(1, max(n for _, n in plan) + 1) for c, n in plan if i <= n]
jobs = []
for k, (c, i) in enumerate(units):
    first, second = (A, B) if k % 2 == 0 else (B, A)
    jobs += [(first, c, i), (second, c, i)]
print(f"{len(units)} units, {len(jobs)} generations", flush=True)
total = 0.0
with cf.ThreadPoolExecutor(x.conc) as ex:
    futs = [ex.submit(gen_one, arm[0], arm[1], x.evals, c, i) for arm, c, i in jobs]
    for f in cf.as_completed(futs):
        c, i, st, cost = f.result(); total += cost
        print(f"{time.strftime('%H:%M:%S')} {c}.{i} {st} ${cost:.2f} total=${total:.2f}", flush=True)
