"""Step 1. Score the questionnaire.

Reads the restricted workbook, codes the ten adapted perceived-stress items (0-4), reverse-scores the four
positively worded items, computes the distress, control and total scores, the seven-item stress-symptom score,
the single-item criteria and the demographic groupings, and writes outputs/scored.csv. The output holds numeric
codes only: no timestamps and no free-text answers.

Also writes outputs/coding_log.csv, which lists every raw demographic answer and the group it was assigned to.
"""
import numpy as np
import pandas as pd

import config as C
from common import out


def find(columns, start):
    hits = [c for c in columns if str(c).strip().startswith(start)]
    if len(hits) != 1:
        raise SystemExit(f'Expected one column starting with {start!r}, found {len(hits)}.')
    return hits[0]


def code(series, mapping, label):
    s = series.astype(str).str.strip().str.lower()
    coded = s.map(mapping)
    bad = s[coded.isna() & series.notna() & (s != 'nan')].unique()
    if len(bad):
        raise SystemExit(f'Unexpected answers in {label}: {list(bad)}')
    return coded


if not C.WORKBOOK.exists():
    raise SystemExit(f'Workbook not found at {C.WORKBOOK}. See data/README.md.')
v = pd.read_excel(C.WORKBOOK)
cols = list(v.columns)
d = pd.DataFrame({'Participant_ID': [f'P{i + 1:04d}' for i in range(len(v))]})

# Stress items: raw codes, then reverse-score the positively worded items.
for k, h in enumerate(C.PSS_HEADERS, start=1):
    d[f'PSS_{k}_raw'] = code(v[find(cols, h)], C.PSS_CODES, f'stress item {k}')
if d.filter(like='_raw').isna().any().any():
    raise SystemExit('Missing answers in the stress items.')
for item in C.ITEMS:
    d[item] = 4 - d[f'{item}_raw'] if item in C.POSITIVE else d[f'{item}_raw']
for name, items in C.SCALES.items():
    d[name] = d[items].sum(axis=1)

# Stress symptoms: the block of seven items after the stress items.
for k, h in enumerate(C.SYM_HEADERS, start=1):
    col = cols[C.SYM_START + k - 1]
    if not str(col).strip().startswith(h):
        raise SystemExit(f'Column {C.SYM_START + k - 1} is not symptom item {k}: {col[:60]!r}')
    d[f'SYM_{k}'] = code(v[col], C.SYM_CODES, f'symptom item {k}')
d['Symptoms'] = d[[f'SYM_{k}' for k in range(1, 8)]].sum(axis=1)

# Single-item criteria from the extended sections (missing for respondents who saw the short form).
for name, (h, mapping, _) in C.CRITERIA.items():
    d[name] = code(v[find(cols, h)], mapping, name)

# Demographic groupings; answers not in the mapping (for example other home languages) are left missing.
log = []
for g, (mapping, labels) in C.GROUPS.items():
    raw = v[find(cols, C.DEMOGRAPHICS[g])].astype(str).str.strip()
    d[g] = raw.str.lower().map(mapping)
    for ans, n in raw.value_counts().items():
        grp = mapping.get(ans.lower())
        log.append(dict(Grouping=g, Answer=ans, n=n, Group='excluded' if grp is None else labels[int(grp)]))
pd.DataFrame(log).to_csv(out('coding_log.csv'), index=False)

d.to_csv(out('scored.csv'), index=False)
print(f'{len(d)} respondents scored; extended-section criteria answered by '
      f'{int(d["Mental wellbeing"].notna().sum())}.')
print(d[['Distress', 'Control', 'Total', 'Symptoms']].describe().round(2).to_string())
print({g: (int((d[g] == 0).sum()), int((d[g] == 1).sum()), int(d[g].isna().sum())) for g in C.GROUPS},
      '(reference, focal, excluded)')
