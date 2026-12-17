"""Step 2. Evidence and scoring audit (Phase A), run before any modelling (after 01_score.py).

Reads the restricted workbook directly (not the scored file) and writes outputs/audit/:
  item_wording.csv         administered wording of the ten stress items next to the published PSS-10 wording, with the
                           differences that need to be described as adaptations;
  response_categories.csv  every distinct raw answer to each stress and symptom item, with counts, so that the coding
                           in config.py can be checked against what respondents actually saw;
  missingness.csv          missing answers per item and per criterion;
  survey_window.csv        first and last submission, overall and for the short and extended forms, and consent;
  form_comparison.csv      respondents who completed the short form (no extended sections) against those who completed
                           the extended form: demographics and stress scores;
  sparse_categories.csv    response-category counts for each item within each group used for invariance and DIF,
                           with cells below 5 marked;
  multi_select.csv         demographic answers that combine more than one option, and how they are coded;
  audit_summary.md         a short summary of all of the above.
"""
import numpy as np
import pandas as pd
from scipy.stats import chi2_contingency, mannwhitneyu

import config as C
from common import cohen_d, out

v = pd.read_excel(C.WORKBOOK)
cols = list(v.columns)
A = lambda name: out('audit', name)  # noqa: E731
lines = ['# Evidence and scoring audit\n']


def col(start):
    hits = [c for c in cols if str(c).strip().startswith(start)]
    assert len(hits) == 1, start
    return hits[0]


# ---------------------------------------------------------------- 1. item wording
rows = []
for k, (h, orig) in enumerate(zip(C.PSS_HEADERS, C.PSS10_ORIGINAL), start=1):
    adm = str(col(h)).strip()
    notes = []
    if 'In the last month' not in adm:
        notes.append('no reference period in the item')
    if adm.split('. ', 1)[1].startswith('How often do'):
        notes.append('present tense ("do you") instead of "have you"')
    rows.append(dict(Item=f'PSS_{k}', Administered=adm.split('. ', 1)[1],
                     Published_PSS10='In the last month, how often have you ' + orig, Notes='; '.join(notes)))
w = pd.DataFrame(rows)
w.to_csv(A('item_wording.csv'), index=False)
lines.append('## Item wording\n\nAdministered wording against the published PSS-10 (see item_wording.csv). '
             'Items with a note: ' + ', '.join(f'{r.Item} ({r.Notes})' for r in w.itertuples() if r.Notes) + '.\n')

# ---------------------------------------------------------------- 2. response categories as answered
rows = []
for k, h in enumerate(C.PSS_HEADERS, start=1):
    for ans, n in v[col(h)].astype(str).str.strip().value_counts().items():
        rows.append(dict(Block='stress', Item=f'PSS_{k}', Answer=ans, n=n, Code=C.PSS_CODES.get(ans.lower())))
for k in range(1, 8):
    c = cols[C.SYM_START + k - 1]
    for ans, n in v[c].astype(str).str.strip().value_counts().items():
        rows.append(dict(Block='symptoms', Item=f'SYM_{k}', Answer=ans, n=n, Code=C.SYM_CODES.get(ans.lower())))
rc = pd.DataFrame(rows)
rc.to_csv(A('response_categories.csv'), index=False)
uncoded = rc[rc.Code.isna()]
lines.append(f'## Response categories\n\n{rc.Answer.nunique()} distinct answer labels; '
             f'{len(uncoded)} uncoded label(s){": " + ", ".join(uncoded.Answer) if len(uncoded) else ""}. '
             'Least-used stress categories: ' +
             ', '.join(f'{r.Item} "{r.Answer}" n = {r.n}' for r in rc[rc.Block == 'stress'].nsmallest(5, 'n').itertuples())
             + '.\n')

# ---------------------------------------------------------------- 3. missingness
miss = [dict(Variable=f'PSS_{k}', missing=int(v[col(h)].isna().sum())) for k, h in enumerate(C.PSS_HEADERS, 1)]
miss += [dict(Variable=f'SYM_{k}', missing=int(v[cols[C.SYM_START + k - 1]].isna().sum())) for k in range(1, 8)]
miss += [dict(Variable=n, missing=int(v[col(h)].isna().sum())) for n, (h, _, _) in C.CRITERIA.items()]
miss += [dict(Variable=g, missing=int(v[col(h)].isna().sum())) for g, h in C.DEMOGRAPHICS.items()]
miss = pd.DataFrame(miss)
miss.to_csv(A('missingness.csv'), index=False)
lines.append('## Missingness\n\n' + ', '.join(f'{r.Variable}: {r.missing}' for r in miss.itertuples() if r.missing)
             + ' (all other variables complete).\n')

# ---------------------------------------------------------------- 4. survey window and consent
ts = pd.to_datetime(v.iloc[:, 0])
ext = v[col(C.CRITERIA['Mental wellbeing'][0])].notna()
consent = v[col('CONSENT DECLARATION')].astype(str).str.strip()
sw = pd.DataFrame([dict(Form='all', n=len(v), first=ts.min(), last=ts.max()),
                   dict(Form='short (no extended sections)', n=int((~ext).sum()), first=ts[~ext].min(), last=ts[~ext].max()),
                   dict(Form='extended', n=int(ext.sum()), first=ts[ext].min(), last=ts[ext].max())])
sw.to_csv(A('survey_window.csv'), index=False)
lines.append(f'## Survey window and consent\n\nSubmissions from {ts.min():%d %B %Y} to {ts.max():%d %B %Y}. '
             f'Short form: n = {(~ext).sum()}, {ts[~ext].min():%d %B %H:%M} to {ts[~ext].max():%d %B %H:%M}; '
             f'extended form: n = {ext.sum()}, from {ts[ext].min():%d %B %H:%M}. '
             f'Consent answers: {consent.value_counts().to_dict()}.\n')

# ---------------------------------------------------------------- 5. short against extended form
d = pd.read_csv(out('scored.csv')) if out('scored.csv').exists() else None
rows = []
if d is not None:
    for g in C.GROUPS:
        tab = pd.crosstab(d[g], ext.values)
        p = chi2_contingency(tab)[1] if tab.shape == (2, 2) else np.nan
        rows.append(dict(Variable=g, Statistic='% focal group, short / extended',
                         Short=round(100 * d.loc[~ext.values, g].mean(), 1),
                         Extended=round(100 * d.loc[ext.values, g].mean(), 1), p=round(p, 4)))
    for s in list(C.SCALES) + ['Symptoms']:
        a, b = d.loc[~ext.values, s], d.loc[ext.values, s]
        rows.append(dict(Variable=s, Statistic='mean, short / extended', Short=round(a.mean(), 2),
                         Extended=round(b.mean(), 2), p=round(mannwhitneyu(a, b).pvalue, 4),
                         d=round(cohen_d(a, b), 3)))
fc = pd.DataFrame(rows)
fc.to_csv(A('form_comparison.csv'), index=False)
if len(fc):
    lines.append('## Short against extended form\n\n' + '; '.join(
        f'{r.Variable}: {r.Short} vs {r.Extended} (p = {r.p})' for r in fc.itertuples()) + '.\n')
else:
    lines.append('## Short against extended form\n\nRun 01_score.py first.\n')

# ---------------------------------------------------------------- 6. sparse categories by group
rows = []
if d is not None:
    for g, (_, labels) in C.GROUPS.items():
        for item in C.ITEMS:
            for grp in (0, 1):
                cnt = d.loc[d[g] == grp, item].value_counts().reindex(range(5), fill_value=0)
                for cat, n in cnt.items():
                    rows.append(dict(Grouping=g, Group=labels[grp], Item=item, Scored_category=cat, n=int(n),
                                     Below_5=n < 5))
sp = pd.DataFrame(rows)
sp.to_csv(A('sparse_categories.csv'), index=False)
if len(sp):
    s5 = sp[sp.Below_5]
    lines.append('## Sparse categories (scored metric, cells below 5)\n\n' + (
        '; '.join(f'{g}: {len(x)} cells, {int((x.n == 0).sum())} empty' for g, x in s5.groupby('Grouping'))
        or 'none') + '. Empty cells are merged with a neighbouring category in R/02_invariance.R.\n')

# ---------------------------------------------------------------- 7. multi-select demographic answers
rows = []
for g, h in C.DEMOGRAPHICS.items():
    for ans, n in v[col(h)].astype(str).str.strip().value_counts().items():
        if ',' in ans or ' and ' in ans.lower():
            grp = C.GROUPS[g][0].get(ans.lower())
            rows.append(dict(Grouping=g, Answer=ans, n=n,
                             Coded_as='excluded' if grp is None else C.GROUPS[g][1][int(grp)]))
ms = pd.DataFrame(rows)
ms.to_csv(A('multi_select.csv'), index=False)
lines.append('## Answers combining more than one option\n\n' + (
    '; '.join(f'{r.Grouping} "{r.Answer}" (n = {r.n}) coded as {r.Coded_as}' for r in ms.itertuples()) or 'none') +
    '. This suggests the age and home-language questions allowed more than one choice; confirm the question format.\n')

# ---------------------------------------------------------------- 8. institutions and fields (extended form only)
rows = []
for label, h in [('University', '6. Which university do you currently attend?'),
                 ('University type', '7. What type of university do you attend?'),
                 ('Field of study', '8. What is your field of study?')]:
    s = v[col(h)].dropna().astype(str).str.strip().str.lower()
    vc = s.value_counts()
    if label == 'University':   # only the largest institution is named; smaller ones are counted, not listed
        rows.append(dict(Variable=label, Category=vc.index[0], n=int(vc.iloc[0]), answered=len(s),
                         note=f'{len(vc)} distinct answers; {int((vc < 5).sum())} with fewer than 5 respondents'))
    else:
        rows += [dict(Variable=label, Category=k, n=int(n), answered=len(s), note='') for k, n in vc.items() if n >= 5]
        rows.append(dict(Variable=label, Category='other answers (each < 5)', n=int(vc[vc < 5].sum()), answered=len(s),
                         note=f'{int((vc < 5).sum())} distinct answers'))
inst = pd.DataFrame(rows)
inst.to_csv(A('institutions_fields.csv'), index=False)
u = inst[inst.Variable == 'University'].iloc[0]
lines.append(f'## Institutions and fields (extended form, n = {u.answered})\n\n'
             f'Largest institution: {u.Category} (n = {u.n}, {100 * u.n / u.answered:.0f}%); {u.note}. '
             'University type and field of study are in institutions_fields.csv. These questions were not asked on '
             'the short form.\n')

A('audit_summary.md').write_text('\n'.join(lines), encoding='utf-8')
print('\n'.join(lines))
