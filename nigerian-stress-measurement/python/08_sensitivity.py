"""Step 8. Sensitivity analyses.

A. Without the items flagged for DIF: reliability of the shortened subscale and its correlations with the criteria.
B. Without respondents flagged in step 4 (straight-lining or multivariate outliers): the structure summary,
   reliability, correlations with the criteria and all DIF tests (with flags).
C. Extended-form respondents only (n = 264), because the 50 short-form respondents differ in composition.
D. Gender DIF in 200 random subsamples with equal numbers of men and women.
All are exploratory robustness checks. Point estimates only; the intervals for the full sample are in reliability.csv
and validity.csv.
"""
import numpy as np
import pandas as pd
from scipy.stats import chi2, pearsonr, spearmanr

import config as C
from common import (bh_qvalues, cronbach_alpha, fit_po, load_scored, nagelkerke, ordinal_omega,
                    ordinal_omega_two_factor, out, polychoric_matrix)

d = load_scored()
dif = pd.read_csv(out('dif_results.csv'))
flagged_items = sorted(set(dif.loc[dif.Flag, 'Item']))
q = pd.read_csv(out('response_quality.csv'))
crit = ['Symptoms'] + list(C.CRITERIA)


def summary(df, scales):
    R = polychoric_matrix(df[C.ITEMS].values.astype(int), C.ITEMS)
    res = {'n': len(df),
           'mean polychoric between subscales': R.loc[C.DISTRESS, C.CONTROL].values.mean(),
           'Pearson r, distress with control': pearsonr(df[C.DISTRESS].sum(axis=1), df[C.CONTROL].sum(axis=1)).statistic}
    for name, it in scales.items():
        res[f'{name}: alpha'] = cronbach_alpha(df[it].values)
        res[f'{name}: ordinal omega'] = ordinal_omega(R.loc[it, it].values)
        sc = df[it].sum(axis=1)
        for c in crit:
            m = df[c].notna()
            res[f'{name}: rho with {c}'] = spearmanr(sc[m], df.loc[m, c]).statistic
    # Omega of the total under the two correlated factors model (the one-factor value above is kept for reference).
    di = [C.ITEMS.index(i) for i in scales['Distress']]
    ci = [C.ITEMS.index(i) for i in scales['Control']]
    res['Total: ordinal omega, two-factor'] = ordinal_omega_two_factor(R.values, di, ci)
    return res


def dif_flags(df):
    rows = []
    for item in C.ITEMS:
        own = C.DISTRESS if item in C.DISTRESS else C.CONTROL
        for g in C.GROUPS:
            m = df[g].notna().values
            y, G = df.loc[m, item].values, df.loc[m, g].values
            rest = df.loc[m, [i for i in own if i != item]].sum(axis=1).values
            s = (rest - rest.mean()) / rest.std()
            n = int(m.sum())
            ll0, _ = fit_po(y, np.zeros((n, 0)))
            ll1, _ = fit_po(y, s)
            ll3, _ = fit_po(y, np.c_[s, G, s * G])
            rows.append(dict(Item=item, Grouping=g, p=chi2.sf(2 * (ll3 - ll1), 2),
                             dR2=nagelkerke(ll3, ll0, n) - nagelkerke(ll1, ll0, n)))
    r = pd.DataFrame(rows)
    r['q'] = bh_qvalues(r.p)
    r['Flag'] = (r.q < C.FDR_Q) & (r.dR2 >= C.DIF_THRESHOLDS[0])
    return r


results = {}
scales = {k: v for k, v in C.SCALES.items()}
results['Full sample'] = summary(d, scales)
if flagged_items:
    reduced = {k: [i for i in v if i not in flagged_items] for k, v in C.SCALES.items()}
    results[f'Without {", ".join(flagged_items)}'] = summary(d, reduced)
keep = d[~q.flag_any.values].reset_index(drop=True)
results[f'Without {int(q.flag_any.sum())} flagged respondents'] = summary(keep, scales)
pd.DataFrame(results).round(3).to_csv(out('sensitivity.csv'))
print(pd.DataFrame(results).round(3).to_string())

f = dif_flags(keep)
f.round(4).to_csv(out('sensitivity_dif_without_flagged_respondents.csv'), index=False)
print('DIF flags without flagged respondents:', f.loc[f.Flag, ['Item', 'Grouping']].values.tolist() or 'none')

# C. Extended-form respondents only. The first 50 respondents answered a short form and differ in composition
#    (see outputs/audit/form_comparison.csv), so the main results are repeated without them.
ext = d[d['Mental wellbeing'].notna()].reset_index(drop=True)
pd.DataFrame({'Extended form only': summary(ext, scales)}).round(3).to_csv(out('sensitivity_extended_form.csv'))
fe = dif_flags(ext)
fe.round(4).to_csv(out('sensitivity_dif_extended_form.csv'), index=False)
print(f'Extended form only (n = {len(ext)}): DIF flags', fe.loc[fe.Flag, ['Item', 'Grouping']].values.tolist() or 'none')
print(fe[(fe.Item == 'PSS_3') & (fe.Grouping == 'Gender')].round(4).to_string(index=False))

# D. Group imbalance. Women (n = 108) are outnumbered by men (n = 206). The gender DIF tests are repeated in 200
#    random subsamples with as many men as women, to see whether flags depend on the imbalance.
rng = np.random.default_rng(C.SEED)
men, women = d.index[d.Gender == 0].values, d.index[d.Gender == 1].values
rows = []
for rep in range(200):
    sub = d.loc[np.r_[rng.choice(men, len(women), replace=False), women]].reset_index(drop=True)
    for item in C.ITEMS:
        own = C.DISTRESS if item in C.DISTRESS else C.CONTROL
        rest = sub[[i for i in own if i != item]].sum(axis=1).values
        s = (rest - rest.mean()) / rest.std()
        y, G, n = sub[item].values, sub.Gender.values, len(sub)
        ll0, _ = fit_po(y, np.zeros((n, 0)))
        ll1, _ = fit_po(y, s)
        ll3, _ = fit_po(y, np.c_[s, G, s * G])
        rows.append(dict(rep=rep, Item=item, p=chi2.sf(2 * (ll3 - ll1), 2),
                         dR2=nagelkerke(ll3, ll0, n) - nagelkerke(ll1, ll0, n)))
bal = pd.DataFrame(rows)
bal_sum = bal.groupby('Item', sort=False).agg(
    median_dR2=('dR2', 'median'), share_p_below_05=('p', lambda p: (p < 0.05).mean()),
    share_dR2_at_least_035=('dR2', lambda x: (x >= C.DIF_THRESHOLDS[0]).mean())).round(3)
bal_sum.to_csv(out('sensitivity_gender_balanced_subsamples.csv'))
print('Gender DIF in 200 balanced subsamples (unadjusted p):')
print(bal_sum.to_string())
