"""Step 7. Convergent validity and group differences.

validity.csv         Spearman correlations of distress, control and the total with the stress-symptom score and the
                     five single-item criteria, with 95% percentile bootstrap intervals and the direction expected
                     for distress, stated in config.py before analysis.
group_differences.csv  Means, SDs and Cohen's d (focal minus reference) with bootstrap intervals for distress, control
                     and the total in every grouping. Interpret these only for groupings where invariance holds.
"""
import numpy as np
import pandas as pd
from scipy.stats import spearmanr

import config as C
from common import cohen_d, load_scored, out

d = load_scored()
rng = np.random.default_rng(C.SEED)
crit = {'Stress symptoms': ('Symptoms', C.SYMPTOMS_EXPECTED)}
crit.update({k: (k, v[2]) for k, v in C.CRITERIA.items()})

rows = []
for cname, (col, expected) in crit.items():
    for s in C.SCALES:
        m = d[col].notna().values
        x, y = d[s].values[m], d[col].values[m].astype(float)
        n = len(x)
        est = spearmanr(x, y).statistic
        bs = [spearmanr(x[i], y[i]).statistic for i in (rng.integers(0, n, n) for _ in range(C.N_BOOT))]
        lo, hi = np.quantile(bs, [0.025, 0.975])
        rows.append(dict(Criterion=cname, Score=s, N=n, rho=est, lo=lo, hi=hi,
                         Expected_for_distress=expected))
v = pd.DataFrame(rows)
v.round(3).to_csv(out('validity.csv'), index=False)
print(v.pivot_table(index='Criterion', columns='Score', values='rho', sort=False).round(2).to_string())

rows = []
for g, (_, labels) in C.GROUPS.items():
    m = d[g].notna()
    for s in C.SCALES:
        a, b = d.loc[m & (d[g] == 1), s].values, d.loc[m & (d[g] == 0), s].values
        bs = [cohen_d(rng.choice(a, len(a)), rng.choice(b, len(b))) for _ in range(C.N_BOOT)]
        rows.append(dict(Grouping=g, Score=s, Reference=labels[0], n_ref=len(b), mean_ref=b.mean(), sd_ref=b.std(ddof=1),
                         Focal=labels[1], n_focal=len(a), mean_focal=a.mean(), sd_focal=a.std(ddof=1),
                         d=cohen_d(a, b), lo=np.quantile(bs, 0.025), hi=np.quantile(bs, 0.975)))
gd = pd.DataFrame(rows)
gd.round(3).to_csv(out('group_differences.csv'), index=False)
print(gd.round(2).to_string(index=False))
