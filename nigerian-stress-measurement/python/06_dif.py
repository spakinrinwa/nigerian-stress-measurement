"""Step 6. Differential item functioning (DIF) by ordinal logistic regression.

For each item and grouping, three proportional-odds models are compared (Swaminathan & Rogers, 1990; Zumbo, 1999):
  M1  item ~ matching score
  M2  M1 + group                      (uniform DIF: M2 vs M1, 1 df)
  M3  M2 + group x matching score     (non-uniform DIF: M3 vs M2, 1 df; combined: M3 vs M1, 2 df)
The matching score is the rest score on the item's own subscale (the sum of the other items of that subscale,
standardised), because distress and control are close to independent. Effect size is the change in Nagelkerke R2
from M1 to M3, classified with the Jodoin & Gierl (2001) thresholds; p-values for the combined test are corrected
across all item-by-grouping tests with the Benjamini-Hochberg procedure. An item is flagged when q < .05 and the
effect is at least moderate.

For each flagged item the script also writes the mean item score by group within rest-score bands, and the group
difference (Cohen's d) on the subscale with and without the item.
"""
import numpy as np
import pandas as pd
from scipy.stats import chi2

import config as C
from common import bh_qvalues, cohen_d, fit_po, load_scored, nagelkerke, out

d = load_scored()
lo_t, hi_t = C.DIF_THRESHOLDS
rows, diagnostics = [], []
for item in C.ITEMS:
    own = C.DISTRESS if item in C.DISTRESS else C.CONTROL
    rest_cols = [i for i in own if i != item]
    for g in C.GROUPS:
        # Complete-case matching score, item response, and group membership.
        m = d[[item, g] + rest_cols].notna().all(axis=1)
        sample = d.loc[m]
        y = sample[item].to_numpy()
        G = sample[g].to_numpy(dtype=float)
        rest = sample[rest_cols].sum(axis=1).to_numpy(dtype=float)
        n = len(sample)
        row = dict(Item=item, Subscale='Distress' if item in C.DISTRESS else 'Control',
                   Grouping=g, N=n, N_focal=int(np.sum(G == 1)),
                   Focal=C.GROUPS[g][1][1], Converged=False)
        try:
            if n < 10 or len(np.unique(G)) != 2 or np.std(rest) == 0:
                raise ValueError('Insufficient observations, group variation, or rest-score variation')
            if not np.isin(G, [0, 1]).all():
                raise ValueError('Grouping variable must be coded 0/1')
            s = (rest - rest.mean()) / rest.std()
            models = [('M0', np.zeros((n, 0))), ('M1', s),
                      ('M2', np.c_[s, G]), ('M3', np.c_[s, G, s * G])]
            fitted = {}
            for name, X in models:
                ll, beta, info = fit_po(y, X, return_diagnostics=True)
                fitted[name] = (ll, beta)
                diagnostics.append(dict(Item=item, Grouping=g, Model=name, N=n, **info))
            ll0, _ = fitted['M0']; ll1, _ = fitted['M1']
            ll2, b2 = fitted['M2']; ll3, _ = fitted['M3']
            if min(ll2-ll1, ll3-ll2, ll3-ll1) < -1e-4:
                raise RuntimeError('Nested-model log-likelihood ordering violated')
            r1, r2, r3 = (nagelkerke(ll, ll0, n) for ll in (ll1, ll2, ll3))
            row.update(Converged=True, logit_group=b2[1],
                       p_uniform=chi2.sf(max(0, 2*(ll2-ll1)), 1),
                       p_nonuniform=chi2.sf(max(0, 2*(ll3-ll2)), 1),
                       p_combined=chi2.sf(max(0, 2*(ll3-ll1)), 2),
                       dR2_uniform=r2-r1, dR2_combined=r3-r1)
        except (ValueError, RuntimeError, FloatingPointError) as exc:
            row['Error'] = str(exc)
            diagnostics.append(dict(Item=item, Grouping=g, Model='FAILED', N=n,
                                    converged=False, message=str(exc)))
        rows.append(row)

r = pd.DataFrame(rows)
valid = r['Converged']
r['q_combined'] = np.nan
# Adjust over the prespecified full family of tests. Failed tests are assigned p=1
# for adjustment only; their inferential results remain missing and unflagged.
if valid.any():
    p_for_fdr = r['p_combined'].fillna(1.0).to_numpy(dtype=float)
    r.loc[valid, 'q_combined'] = bh_qvalues(p_for_fdr)[valid.to_numpy()]
r['Effect'] = np.select([r.dR2_combined >= hi_t, r.dR2_combined >= lo_t],
                        ['large', 'moderate'], default='negligible')
r.loc[~valid, 'Effect'] = 'not estimated'
r['Flag'] = valid & (r.q_combined < C.FDR_Q) & (r.Effect.isin(['moderate', 'large']))
r.round(6).to_csv(out('dif_results.csv'), index=False)
pd.DataFrame(diagnostics).to_csv(out('dif_convergence_diagnostics.csv'), index=False)

print(f'{len(r)} tests; converged: {int(valid.sum())}; flagged: {int(r.Flag.sum())}')
if not valid.all():
    print('WARNING: Some tests did not converge. Do not treat the DIF results as final.')
    print(r.loc[~valid, ['Item', 'Grouping', 'Error']].to_string(index=False))
print(r.loc[r.Flag | (r.q_combined < C.FDR_Q).fillna(False)].round(4).to_string(index=False))
print('largest effects:')
print(r.sort_values('dR2_combined', ascending=False).head(5)[
    ['Item', 'Grouping', 'dR2_combined', 'p_combined', 'q_combined']].round(4).to_string(index=False))

# ------------------------------------------------------------------ description and impact of flagged items
bands, impact = [], []
for _, f in r[r.Flag].iterrows():
    item, g = f.Item, f.Grouping
    own = C.DISTRESS if item in C.DISTRESS else C.CONTROL
    m = d[g].notna()
    rest = d.loc[m, [i for i in own if i != item]].sum(axis=1)
    cut = pd.qcut(rest, 4, duplicates='drop')
    tab = d.loc[m].groupby([cut, d.loc[m, g]], observed=True)[item].agg(['mean', 'size']).unstack()
    for band, row in tab.iterrows():
        bands.append(dict(Item=item, Grouping=g, Rest_score_band=str(band),
                          **{f'{C.GROUPS[g][1][int(k)]} {stat}': round(row.get((stat, k), np.nan), 2)
                             for stat in ['mean', 'size'] for k in (0, 1)}))
    sub = 'Distress' if item in C.DISTRESS else 'Control'
    for label, items in [(f'{sub}, all items', own), (f'{sub}, without {item}', [i for i in own if i != item])]:
        sc = d.loc[m, items].sum(axis=1)
        G = d.loc[m, g]
        impact.append(dict(Item=item, Grouping=g, Score=label,
                           d_focal_minus_reference=round(cohen_d(sc[G == 1], sc[G == 0]), 3),
                           mean_reference=round(sc[G == 0].mean(), 2), mean_focal=round(sc[G == 1].mean(), 2)))
pd.DataFrame(bands).to_csv(out('dif_flagged_by_rest_score.csv'), index=False)
pd.DataFrame(impact).to_csv(out('dif_impact.csv'), index=False)
if bands:
    print(pd.DataFrame(bands).to_string(index=False))
    print(pd.DataFrame(impact).to_string(index=False))
