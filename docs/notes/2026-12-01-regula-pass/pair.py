"""Interleaved two-arm generation: jobs alternate A, B, A, B ... in one pool, so both arms
share the same time window. Reuses gen_one from run.py.

python pair.py --a NAME=PLUGIN --b NAME=PLUGIN --evals DIR --cases c1,c2 --runs 3 \
               --extra c3,c4 --extra-runs 4-6 --conc 4
"""
import argparse, concurrent.futures as cf, time
from run import gen_one

ap = argparse.ArgumentParser()
ap.add_argument("--a"); ap.add_argument("--b"); ap.add_argument("--evals")
ap.add_argument("--cases"); ap.add_argument("--runs", type=int)
ap.add_argument("--extra", default=""); ap.add_argument("--extra-runs", default="")
ap.add_argument("--conc", type=int, default=4)
x = ap.parse_args()
A = x.a.split("=", 1); B = x.b.split("=", 1)
units = [(c, i) for i in range(1, x.runs + 1) for c in x.cases.split(",")]
if x.extra:
    lo, hi = map(int, x.extra_runs.split("-"))
    units += [(c, i) for i in range(lo, hi + 1) for c in x.extra.split(",")]
jobs = []
for k, (c, i) in enumerate(units):
    first, second = (A, B) if k % 2 == 0 else (B, A)   # alternate which arm goes first
    jobs += [(first, c, i), (second, c, i)]
total = 0.0
with cf.ThreadPoolExecutor(x.conc) as ex:
    futs = [ex.submit(gen_one, arm[0], arm[1], x.evals, c, i) for arm, c, i in jobs]
    for f in cf.as_completed(futs):
        c, i, st, cost = f.result(); total += cost
        print(f"{time.strftime('%H:%M:%S')} {c}.{i} {st} ${cost:.2f} total=${total:.2f}", flush=True)
