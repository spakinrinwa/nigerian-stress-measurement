"""Step 7b. Incremental validity of the control score (exploratory).

Does the control score relate to each criterion over and above the distress score? If control adds to the
prediction of wellbeing-type criteria once distress is held constant, that is evidence for a substantive control
dimension; if it adds nothing, a wording explanation remains the simpler account (Discussion, Section 4.2).

incremental_validity.csv  For each criterion (stress symptoms and the five single-item criteria):
    - beta_distress_alone       standardised OLS slope of distress, distress as the only predictor;
    - beta_distress, beta_control  standardised OLS slopes with both scores in the model;
    - R2_distress, R2_both, dR2_control  variance explained, and the gain from adding control;
    - partial_rho_control       Spearman partial correlation of control with the criterion, controlling distress
                                (Pearson correlation of rank residuals);
    each with a 95% percentile bootstrap interval (1,000 resamples, seed 42) and, for the slopes and the partial
    correlation, a two-sided p value from the OLS t test (beta_control) and the t test of the partial correlation.

The acquiescence index of step 04 is not used as a covariate: it is the mean of the ten raw answers, which equals
(distress - control + 16) / 10 and is therefore an exact linear function of the two scores.
Single-item criteria are treated as interval scores (0-4); the partial Spearman correlation is the rank-based check.
"""
import numpy as np
import pandas as pd
from scipy import stats

import config as C
from common import load_scored, out

d = load_scored()
rng = np.random.default_rng(C.SEED)
crit = {'Stress symptoms': 'Symptoms'}
crit.update({k: k for k in C.CRITERIA})


def z(v):
    return (v - v.mean()) / v.std(ddof=1)


def ols(y, X):
    """Standardised slopes, R2 and the OLS covariance of the slopes (intercept omitted from the output)."""
    X1 = np.column_stack([np.ones(len(y)), X])
    b, *_ = np.linalg.lstsq(X1, y, rcond=None)
    resid = y - X1 @ b
    df = len(y) - X1.shape[1]
    s2 = resid @ resid / df
    cov = s2 * np.linalg.inv(X1.T @ X1)
    r2 = 1 - (resid @ resid) / ((y - y.mean()) @ (y - y.mean()))
    return b[1:], r2, np.sqrt(np.diag(cov))[1:], df


def rank_resid(v, w):
    rv, rw = stats.rankdata(v), stats.rankdata(w)
    X1 = np.column_stack([np.ones(len(rw)), rw])
    return rv - X1 @ np.linalg.lstsq(X1, rv, rcond=None)[0]


def estimates(dis, con, y):
    zd, zc, zy = z(dis), z(con), z(y)
    b_alone, r2_alone, _, _ = ols(zy, zd[:, None])
    b, r2, se, df = ols(zy, np.column_stack([zd, zc]))
    pr = np.corrcoef(rank_resid(con, dis), rank_resid(y, dis))[0, 1]
    return dict(beta_distress_alone=b_alone[0], beta_distress=b[0], beta_control=b[1],
                R2_distress=r2_alone, R2_both=r2, dR2_control=r2 - r2_alone, partial_rho_control=pr), se, df


KEYS = ['beta_distress_alone', 'beta_distress', 'beta_control', 'R2_distress', 'R2_both', 'dR2_control',
        'partial_rho_control']
rows = []
for cname, col in crit.items():
    m = d[col].notna().values
    dis, con, y = (d[c].values[m].astype(float) for c in ('Distress', 'Control', col))
    n = len(y)
    est, se, df = estimates(dis, con, y)
    boot = {k: [] for k in KEYS}
    for _ in range(C.N_BOOT):
        i = rng.integers(0, n, n)
        e, _, _ = estimates(dis[i], con[i], y[i])
        for k in KEYS:
            boot[k].append(e[k])
    row = dict(Criterion=cname, N=n)
    for k in KEYS:
        lo, hi = np.quantile(boot[k], [0.025, 0.975])
        row.update({k: est[k], f'{k}_lo': lo, f'{k}_hi': hi})
    row['p_beta_control'] = 2 * stats.t.sf(abs(est['beta_control'] / se[1]), df)
    r = est['partial_rho_control']
    row['p_partial_rho_control'] = 2 * stats.t.sf(abs(r * np.sqrt((n - 3) / (1 - r ** 2))), n - 3)
    rows.append(row)

res = pd.DataFrame(rows)
res.round(4).to_csv(out('incremental_validity.csv'), index=False)
show = ['Criterion', 'N', 'beta_distress', 'beta_control', 'beta_control_lo', 'beta_control_hi', 'p_beta_control',
        'dR2_control', 'partial_rho_control', 'p_partial_rho_control']
print(res[show].round(3).to_string(index=False))

# ---------------------------------------------------------------- item 3 and the stress-symptom items
# item3_symptom_overlap.csv  Spearman correlation of each distress item with the symptom sum and with each of the
#   seven symptom items (all respondents), and the difference between item 3's correlation with the symptom sum and
#   the mean correlation of the other five distress items, with a 95% percentile bootstrap interval.
SYM = [f'SYM_{k}' for k in range(1, 8)]
SYM_LABELS = ['wind down', 'over-react', 'nervous energy', 'impatient when delayed', 'agitated', 'difficult to relax',
              'tolerate disturbance']
X = d[C.DISTRESS].values.astype(float)
S = d[SYM].values.astype(float)
tot = d['Symptoms'].values.astype(float)


def item_rhos(X, S, tot):
    r_tot = np.array([stats.spearmanr(X[:, j], tot).statistic for j in range(X.shape[1])])
    r_items = np.array([[stats.spearmanr(X[:, j], S[:, k]).statistic for k in range(S.shape[1])]
                        for j in range(X.shape[1])])
    return r_tot, r_items


j3 = C.DISTRESS.index('PSS_3')
r_tot, r_items = item_rhos(X, S, tot)
diff = r_tot[j3] - np.delete(r_tot, j3).mean()
n = len(tot)
bd = []
for _ in range(C.N_BOOT):
    i = rng.integers(0, n, n)
    rt = np.array([stats.spearmanr(X[i, j], tot[i]).statistic for j in range(X.shape[1])])
    bd.append(rt[j3] - np.delete(rt, j3).mean())
lo, hi = np.quantile(bd, [0.025, 0.975])
ov = pd.DataFrame(r_items, index=C.DISTRESS, columns=[f'{s} ({l})' for s, l in zip(SYM, SYM_LABELS)])
ov.insert(0, 'Symptom sum', r_tot)
ov.index.name = 'Item'
ov = ov.reset_index()
ov['item3_minus_mean_other_items'] = ''
ov.loc[ov.Item == 'PSS_3', 'item3_minus_mean_other_items'] = f'{diff:.3f} [{lo:.3f}, {hi:.3f}]'
ov.round(3).to_csv(out('item3_symptom_overlap.csv'), index=False)
print(ov.round(2).to_string(index=False))
