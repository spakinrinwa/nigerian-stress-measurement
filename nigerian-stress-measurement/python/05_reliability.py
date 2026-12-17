"""Step 5. Polychoric correlations, loadings and reliability.

Writes:
  polychoric.csv         ten-item polychoric correlation matrix (two-step maximum likelihood);
  loadings_python.csv    one-factor (minres) loadings for all ten items and within each subscale;
  reliability.csv        Cronbach's alpha, ordinal alpha and ordinal omega (one-factor) for distress, control and the
                         total, and for the total also omega under the two correlated factors model (the appropriate
                         coefficient, since the one-factor model fits the ten items poorly), each with a 95% percentile
                         bootstrap interval;
  structure_summary.csv  mean polychoric correlation within and between subscales, and the correlation between the
                         distress and control sum scores, with bootstrap intervals.
The confirmatory models, with fit indices, are estimated in R (R/01_cfa.R).
"""
import numpy as np
import pandas as pd
from scipy.stats import pearsonr

import config as C
from common import (cronbach_alpha, load_scored, one_factor_loadings, ordinal_alpha, ordinal_omega,
                    ordinal_omega_two_factor, out, polychoric_matrix)

d = load_scored()
X = d[C.ITEMS].values.astype(int)
R = polychoric_matrix(X, C.ITEMS)
R.round(4).to_csv(out('polychoric.csv'))

load = pd.DataFrame(index=C.ITEMS)
load['All ten items'] = one_factor_loadings(R.values)
for name in ['Distress', 'Control']:
    it = C.SCALES[name]
    load.loc[it, f'Within {name.lower()}'] = one_factor_loadings(R.loc[it, it].values)
load.round(3).to_csv(out('loadings_python.csv'))


def stats(Xb, Rb):
    res = {}
    for name, it in C.SCALES.items():
        idx = [C.ITEMS.index(i) for i in it]
        Rs = Rb[np.ix_(idx, idx)]
        res[f'{name}|alpha'] = cronbach_alpha(Xb[:, idx])
        res[f'{name}|ordinal alpha'] = ordinal_alpha(Rs)
        res[f'{name}|ordinal omega'] = ordinal_omega(Rs)
    di = [C.ITEMS.index(i) for i in C.DISTRESS]
    ci = [C.ITEMS.index(i) for i in C.CONTROL]
    res['Total|ordinal omega, two-factor'] = ordinal_omega_two_factor(Rb, di, ci)
    res['mean polychoric within distress'] = Rb[np.ix_(di, di)][np.triu_indices(len(di), 1)].mean()
    res['mean polychoric within control'] = Rb[np.ix_(ci, ci)][np.triu_indices(len(ci), 1)].mean()
    res['mean polychoric between subscales'] = Rb[np.ix_(di, ci)].mean()
    res['Pearson r, distress with control sum scores'] = pearsonr(Xb[:, di].sum(axis=1), Xb[:, ci].sum(axis=1)).statistic
    return res


est = stats(X, R.values)
rng = np.random.default_rng(C.SEED)
boot = []
for b in range(C.N_BOOT):
    i = rng.integers(0, len(X), len(X))
    Xb = X[i]
    boot.append(stats(Xb, polychoric_matrix(Xb, C.ITEMS).values))
    if (b + 1) % 100 == 0:
        print(f'  bootstrap {b + 1}/{C.N_BOOT}')
B = pd.DataFrame(boot)
ci = pd.DataFrame({'estimate': pd.Series(est), 'lo': B.quantile(0.025), 'hi': B.quantile(0.975)})

rel = ci[ci.index.str.contains(r'\|')].copy()
rel.index = pd.MultiIndex.from_tuples([tuple(s.split('|')) for s in rel.index], names=['Scale', 'Coefficient'])
rel = rel.round(3)
rel.to_csv(out('reliability.csv'))
struct = ci[~ci.index.str.contains(r'\|')].round(3)
struct.to_csv(out('structure_summary.csv'))
print(load.round(2).to_string())
print(rel.to_string())
print(struct.to_string())
