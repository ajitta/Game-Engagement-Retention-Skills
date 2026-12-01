"""Unequal interleave: arm A runs A_RUNS, arm B runs B_RUNS per case; B's jobs are spread
evenly through A's so both arms share the run window. Reuses gen_one from run.py.

python pair2.py --a NAME=PLUGIN --a-runs 4-10 --b NAME=PLUGIN --b-runs 1-2 --evals DIR --cases c1,c2 --conc 4
"""
import argparse, concurrent.futures as cf, time
from run import gen_one

ap = argparse.ArgumentParser()
for k in ("a", "b", "a-runs", "b-runs", "evals", "cases"):
    ap.add_argument("--" + k)
ap.add_argument("--conc", type=int, default=4)
x = ap.parse_args()
cases = x.cases.split(",")
def units(arm, rng):
    lo, hi = map(int, rng.split("-"))
    name, plugin = arm.split("=", 1)
    return [(name, plugin, c, i) for i in range(lo, hi + 1) for c in cases]
A, B = units(x.a, x.a_runs), units(x.b, x.b_runs)
jobs, step = [], len(A) / max(1, len(B))
bi = 0
for k, job in enumerate(A):
    jobs.append(job)
    while bi < len(B) and (bi + 1) * step <= k + 1:
        jobs.append(B[bi]); bi += 1
jobs += B[bi:]
total = 0.0
with cf.ThreadPoolExecutor(x.conc) as ex:
    futs = [ex.submit(gen_one, n, p, x.evals, c, i) for n, p, c, i in jobs]
    for f in cf.as_completed(futs):
        c, i, st, cost = f.result(); total += cost
        print(f"{time.strftime('%H:%M:%S')} {c}.{i} {st} ${cost:.2f} total=${total:.2f}", flush=True)
