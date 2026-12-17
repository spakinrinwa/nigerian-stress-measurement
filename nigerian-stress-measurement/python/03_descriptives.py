"""Step 3. Sample description (Table 1) and item descriptives (Table 2).

Table 1: counts and percentages for each demographic answer, and the groups used in the invariance analyses.
Table 2: for each item, the percentage choosing each response (raw wording, before reverse-scoring), the mean and SD
on the scored metric, skewness, excess kurtosis, and the corrected item-rest correlation with its own subscale.
"""
import pandas as pd
from scipy.stats import kurtosis, skew

import config as C
from common import load_scored, out

d = load_scored()
log = pd.read_csv(out('coding_log.csv'))
log['%'] = (100 * log.n / len(d)).round(1)
log.to_csv(out('table1_sample.csv'), index=False)

labels = list(C.PSS_CODES)
rows = []
for k, item in enumerate(C.ITEMS, start=1):
    raw = d[f'{item}_raw']
    pct = raw.value_counts(normalize=True).reindex(range(5), fill_value=0) * 100
    own = C.DISTRESS if item in C.DISTRESS else C.CONTROL
    rest = d[[i for i in own if i != item]].sum(axis=1)
    rows.append({'Item': item, 'Subscale': 'Distress' if item in C.DISTRESS else 'Control',
                 'Reverse-scored': item in C.POSITIVE,
                 **{f'% {lab}': round(pct[j], 1) for j, lab in enumerate(labels)},
                 'Mean': round(d[item].mean(), 2), 'SD': round(d[item].std(), 2),
                 'Skewness': round(skew(d[item]), 2), 'Excess kurtosis': round(kurtosis(d[item]), 2),
                 'Item-rest r': round(d[item].corr(rest), 2)})
t2 = pd.DataFrame(rows)
t2.to_csv(out('table2_items.csv'), index=False)
print(t2.to_string(index=False))

sc = pd.DataFrame({s: {'mean': d[s].mean(), 'std': d[s].std(), 'min': d[s].min(), 'max': d[s].max(),
                       'skew': skew(d[s])} for s in ['Distress', 'Control', 'Total', 'Symptoms']}).T.round(2)
sc.to_csv(out('score_descriptives.csv'))
print(sc.to_string())
