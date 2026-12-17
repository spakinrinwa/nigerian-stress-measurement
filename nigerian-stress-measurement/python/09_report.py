"""Step 9. Collect every result into one file, outputs/results_summary.md, for checking and for drafting the article.

The summary contains aggregate results only (no individual responses), so it can be shared with co-authors.
It includes the R results if R/run_all.R has been run; otherwise it says which R outputs are missing.
"""
import datetime
import platform

import pandas as pd

import config as C
from common import out

FILES = [
    ('Traceability record', 'traceability.csv'),
    ('Audit: item wording', 'audit/item_wording.csv'),
    ('Audit: response categories', 'audit/response_categories.csv'),
    ('Audit: missingness', 'audit/missingness.csv'),
    ('Audit: survey window', 'audit/survey_window.csv'),
    ('Audit: short against extended form', 'audit/form_comparison.csv'),
    ('Audit: answers combining options', 'audit/multi_select.csv'),
    ('Audit: institutions and fields', 'audit/institutions_fields.csv'),
    ('Sample (Table 1)', 'table1_sample.csv'),
    ('Item descriptives (Table 2)', 'table2_items.csv'),
    ('Score descriptives', 'score_descriptives.csv'),
    ('Response quality', 'response_quality_summary.csv'),
    ('One-factor loadings from the polychoric matrix', 'loadings_python.csv'),
    ('Reliability with 95% bootstrap intervals', 'reliability.csv'),
    ('Structure summary', 'structure_summary.csv'),
    ('DIF, all tests', 'dif_results.csv'),
    ('DIF, optimiser convergence (200 models)', 'dif_convergence_diagnostics.csv'),
    ('DIF, flagged items by rest-score band', 'dif_flagged_by_rest_score.csv'),
    ('DIF, impact on group differences', 'dif_impact.csv'),
    ('Convergent validity', 'validity.csv'),
    ('Incremental validity of the control score', 'incremental_validity.csv'),
    ('Item 3 against the stress-symptom items', 'item3_symptom_overlap.csv'),
    ('Group differences', 'group_differences.csv'),
    ('Sensitivity analyses', 'sensitivity.csv'),
    ('Sensitivity: DIF without flagged respondents', 'sensitivity_dif_without_flagged_respondents.csv'),
    ('Sensitivity: extended form only', 'sensitivity_extended_form.csv'),
    ('Sensitivity: DIF, extended form only', 'sensitivity_dif_extended_form.csv'),
    ('Sensitivity: gender DIF in balanced subsamples', 'sensitivity_gender_balanced_subsamples.csv'),
    ('R: CFA fit', 'r/cfa_fit.csv'),
    ('R: CFA model comparisons', 'r/cfa_comparisons.csv'),
    ('R: CFA factor correlations', 'r/cfa_factor_correlations.csv'),
    ('R: CFA standardised loadings', 'r/cfa_loadings.csv'),
    ('R: CFA reliability', 'r/cfa_reliability.csv'),
    ('R: CFA local dependence', 'r/cfa_local_dependence.csv'),
    ('R: CFA modification indices (correlated residuals)', 'r/cfa_modification_indices.csv'),
    ('R: factor scores against sum scores', 'r/cfa_factor_scores.csv'),
    ('R: CFA warnings', 'r/cfa_warnings.csv'),
    ('R: invariance fit', 'r/invariance_fit.csv'),
    ('R: invariance tests', 'r/invariance_tests.csv'),
    ('R: invariance diagnostics', 'r/invariance_diagnostics.csv'),
    ('R: invariance, released constraints', 'r/invariance_released.csv'),
    ('R: invariance, latent means', 'r/invariance_latent_means.csv'),
    ('R: invariance, merged categories', 'r/invariance_collapsing.csv'),
    ('R: invariance warnings', 'r/invariance_warnings.csv'),
    ('R: home-language sensitivity, model status', 'r/home_language_sensitivity/model_status.csv'),
    ('R: home-language sensitivity, fit', 'r/home_language_sensitivity/fit_comparison.csv'),
    ('R: home-language sensitivity, comparisons', 'r/home_language_sensitivity/invariance_comparisons.csv'),
    ('R: home-language sensitivity, matrix eigenvalues', 'r/home_language_sensitivity/matrix_eigenvalues.csv'),
    ('R: home-language sensitivity, loadings', 'r/home_language_sensitivity/factor_loadings.csv'),
    ('R: graded response models, fit', 'r/irt_fit.csv'),
    ('R: graded response model, item parameters', 'r/irt_item_parameters.csv'),
    ('R: graded response model, factor correlation', 'r/irt_factor_correlation.csv'),
    ('R: lordif DIF check', 'r/lordif_results.csv'),
    ('R: latent correlations with the criteria', 'r/latent_validity.csv'),
    ('R: latent correlations, model fit', 'r/latent_validity_fit.csv'),
    ('R: latent correlations, warnings', 'r/latent_validity_warnings.csv'),
    ('R: robust fit indices, CFA models', 'r/robust_fit_cfa.csv'),
    ('R: robust fit indices, invariance models', 'r/robust_invariance_fit.csv'),
    ('R: invariance steps judged by robust indices', 'r/robust_invariance_tests.csv'),
    ('R: gender invariance with item 3 not assumed invariant, fit', 'r/gender_partial_fit.csv'),
    ('R: gender latent means with item 3 not assumed invariant', 'r/gender_partial_latent_means.csv'),
    ('R: robustness checks, warnings', 'r/robustness_warnings.csv'),
]

# Traceability record: for each output, the script that writes it, the analysis population and the estimator.
CORE, EXT = 'all respondents (n = 314)', 'extended-form respondents (n = 264)'
TRACE = [
    ('scored.csv', '01_score.py', CORE, 'coding and sum scores'),
    ('audit/*', '02_audit.py', 'workbook as exported', 'counts; chi-square and Mann-Whitney tests'),
    ('table1_sample.csv, table2_items.csv', '03_descriptives.py', CORE, 'descriptive statistics'),
    ('response_quality*.csv', '04_response_quality.py', CORE, 'longstring, IRV, Mahalanobis distance'),
    ('polychoric.csv, reliability.csv, structure_summary.csv', '05_reliability.py', CORE,
     'two-step ML polychoric; alpha, ordinal alpha, minres omega; percentile bootstrap (1,000, seed 42)'),
    ('dif_*.csv', '06_dif.py', CORE + '; home language n = 298 (English, Yoruba); age n = 313',
     'proportional-odds ordinal logistic regression; LR tests; Nagelkerke delta R2; Benjamini-Hochberg'),
    ('validity.csv', '07_validity.py', 'symptoms: ' + CORE + '; single-item criteria: ' + EXT,
     'Spearman rho; percentile bootstrap (1,000, seed 42)'),
    ('incremental_validity.csv, item3_symptom_overlap.csv', '07b_incremental_validity.py',
     'symptoms and item overlap: ' + CORE + '; single-item criteria: ' + EXT,
     'standardised OLS, delta R2, partial Spearman (rank residuals); percentile bootstrap (1,000, seed 42) (exploratory)'),
    ('group_differences.csv', '07_validity.py', CORE + ' (groupings as in dif_*.csv)', "Cohen's d; percentile bootstrap"),
    ('sensitivity*.csv', '08_sensitivity.py', 'as labelled in each file', 'as in steps 05-07 (exploratory)'),
    ('r/cfa_*.csv', 'R/01_cfa.R', CORE, 'lavaan CFA, WLSMV, ordered indicators, std.lv'),
    ('r/invariance_*.csv', 'R/02_invariance.R', 'gender n = 314; home language n = 298',
     'multi-group CFA, WLSMV, theta parameterisation, Wu-Estabrook identification (semTools::measEq.syntax)'),
    ('r/irt_*.csv', 'R/03_irt.R', CORE, 'mirt graded response models, MML; M2* fit'),
    ('r/home_language_diagnostics/*', 'R/04_home_language_diagnostics.R', 'home language n = 298',
     'configural model of R/02_invariance.R; information and vcov eigenvalue diagnostics (diagnostic only)'),
    ('r/home_language_sensitivity/*', 'R/05_home_language_sensitivity.R', 'home language n = 298',
     'as R/02_invariance.R; baseline and common merge of the top control-item category (exploratory)'),
    ('r/latent_validity*.csv', 'R/06_latent_validity.R', 'symptoms: ' + CORE + '; single-item criteria: ' + EXT,
     'two-factor CFA plus one criterion factor, WLSMV, ordinal indicators (exploratory)'),
    ('r/robust_*.csv, r/gender_partial_*.csv', 'R/07_robustness.R', 'as R/01_cfa.R and R/02_invariance.R',
     'robust (Savalei) CFI, TLI, RMSEA; invariance refitted with simple equality constraints; gender partial invariance for item 3'),
    ('r/lordif_results.csv', 'R/03_irt.R', 'gender n = 314; home language n = 298', 'lordif, GRM-matched ordinal logistic regression'),
]
pd.DataFrame(TRACE, columns=['Output', 'Script', 'Analysis population', 'Estimator']).to_csv(out('traceability.csv'),
                                                                                            index=False)


def md(t):
    cells = [[str(c) for c in t.columns]] + [['' if pd.isna(x) else str(x) for x in r] for r in t.values]
    rows = ['| ' + ' | '.join(r) + ' |' for r in cells]
    return '\n'.join([rows[0], '|' + ' --- |' * len(t.columns)] + rows[1:])


lines = [f'# Results summary\n\nGenerated {datetime.datetime.now():%Y-%m-%d %H:%M} with Python '
         f'{platform.python_version()}, seed {C.SEED}, {C.N_BOOT} bootstrap replicates.\n']
missing = []
for title, f in FILES:
    p = out(f)
    if not p.exists():
        missing.append(f)
        continue
    t = pd.read_csv(p)
    lines.append(f'## {title}\n\n`{f}`\n\n' + (md(t) if len(t) else '(empty)') + '\n')
if missing:
    lines.append('## Not yet produced\n\n' + '\n'.join(f'- `{m}`' for m in missing) + '\n')
si = out('r', 'session_info.txt')
if si.exists():
    lines.append('## R session\n\n```\n' + si.read_text() + '\n```\n')
out('results_summary.md').write_text('\n'.join(lines), encoding='utf-8')
print(f'Wrote outputs/results_summary.md ({len(FILES) - len(missing)} tables; {len(missing)} not yet produced).')
