"""Step 4. Response-quality screening and response-style indices.

Because six items are negatively and four positively worded, careless or acquiescent answering could produce or hide
a two-factor structure. This script computes, for each respondent:
  longstring   longest run of identical consecutive answers to the ten stress items (raw coding);
  irv          intra-individual response variability (SD of the ten raw answers);
  acquiescence mean of (mean raw answer to the negatively worded items, mean raw answer to the positively worded
               items); high values mean frequent "often" answers whatever the item's direction;
  mahal_p      p-value of the Mahalanobis distance on the ten scored items (chi-square, 10 df).
A respondent is flagged if all ten raw answers are identical or the Mahalanobis p is below the set threshold.
The flags are used by 08_sensitivity.py; nobody is removed from the main analyses.
"""
import numpy as np
import pandas as pd
from scipy.stats import chi2, spearmanr

import config as C
from common import load_scored, out

d = load_scored()
raw = d[[f'{i}_raw' for i in C.ITEMS]].values


def longest_run(row):
    best = run = 1
    for a, b in zip(row[:-1], row[1:]):
        run = run + 1 if a == b else 1
        best = max(best, run)
    return best


neg = [C.ITEMS.index(i) for i in C.ITEMS if i not in C.POSITIVE]
pos = [C.ITEMS.index(i) for i in C.POSITIVE]
q = pd.DataFrame({'Participant_ID': d.Participant_ID,
                  'longstring': [longest_run(r) for r in raw],
                  'irv': raw.std(1, ddof=1),
                  'acquiescence': (raw[:, neg].mean(1) + raw[:, pos].mean(1)) / 2})
X = d[C.ITEMS].values.astype(float)
diff = X - X.mean(0)
md = np.einsum('ij,jk,ik->i', diff, np.linalg.pinv(np.cov(X, rowvar=False)), diff)
q['mahal_p'] = chi2.sf(md, X.shape[1])
q['flag_straightline'] = q.longstring >= C.LONGSTRING_MAX
q['flag_outlier'] = q.mahal_p < C.MAHAL_ALPHA
q['flag_any'] = q.flag_straightline | q.flag_outlier
q.to_csv(out('response_quality.csv'), index=False)

summary = {
    'n': len(q),
    'straight-lining (all ten raw answers identical)': int(q.flag_straightline.sum()),
    f'multivariate outliers (p < {C.MAHAL_ALPHA})': int(q.flag_outlier.sum()),
    'flagged by either': int(q.flag_any.sum()),
    'longstring, median (max)': f'{q.longstring.median():.0f} ({q.longstring.max()})',
    'acquiescence index, mean (SD)': f'{q.acquiescence.mean():.2f} ({q.acquiescence.std():.2f})',
}
# If answers followed content only, people agreeing with the negatively worded items would disagree with the
# positively worded ones, giving a negative correlation between the two raw means. A correlation near zero or above
# is compatible with acquiescence offsetting that; the random-intercept model in R/01_cfa.R tests this formally.
summary['Spearman rho, raw negative-item mean with raw positive-item mean'] = round(
    spearmanr(raw[:, neg].mean(1), raw[:, pos].mean(1)).statistic, 3)
pd.Series(summary).to_csv(out('response_quality_summary.csv'), header=['value'])
for k, val in summary.items():
    print(f'{k}: {val}')
