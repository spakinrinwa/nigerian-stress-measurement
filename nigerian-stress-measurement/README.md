# Psychometric evaluation of adapted Perceived Stress Scale items among Nigerian university students: analysis code

Analysis code for Paper 2 of the project *Towards culturally-informed and fair mental health AI: empirical studies
and machine learning models for Nigerian university students*. The paper examines the structure, reliability,
measurement invariance, differential item functioning (DIF) and convergent validity of ten items adapted from the
10-item Perceived Stress Scale (PSS-10), answered by 314 Nigerian university students between June and August 2026.

The questionnaire responses are not included (see `data/README.md`). The scripts read them from
`data/restricted/` and write every result to `outputs/`, which is not under version control. The aggregate results of the
run reported in the paper are archived in `results/` (see below).

## Repository layout

| Folder | Contents |
| --- | --- |
| `python/` | Scoring, audit and the analyses that need only NumPy and SciPy, numbered in the order they run |
| `R/` | Confirmatory factor analysis, multi-group invariance and graded response models (lavaan, semTools, mirt, lordif) |
| `tests/` | Simulation checks of the hand-written estimators (proportional-odds model, polychoric correlation) |
| `data/` | Where the restricted workbook goes |
| `outputs/` | Created by the scripts; `outputs/results_summary.md` collects every table |
| `results/` | Aggregate outputs of the archived run (no respondent-level data) |

## Reproducing the results

```
pip install -r environment.txt
python run_all.py              # tests, then steps 01-09 (about 10 minutes; the bootstrap takes most of it)
Rscript R/00_install.R         # once
Rscript R/run_all.R            # steps R1-R8
python python/09_report.py     # rebuilds outputs/results_summary.md with the R results included
```

| Script | What it does | Main outputs |
| --- | --- | --- |
| `python/01_score.py` | Codes the items, reverse-scores items 4, 5, 7 and 8, builds scores, criteria and groupings | `scored.csv`, `coding_log.csv` |
| `python/02_audit.py` | Item wording against the published PSS-10, answer labels, missingness, survey window, short against extended form, sparse categories, institutions | `audit/` |
| `python/03_descriptives.py` | Sample (Table 1) and item descriptives (Table 2) | `table1_sample.csv`, `table2_items.csv` |
| `python/04_response_quality.py` | Straight-lining, response variability, acquiescence index, multivariate outliers | `response_quality*.csv` |
| `python/05_reliability.py` | Polychoric matrix, one-factor loadings, alpha, ordinal alpha and omega with bootstrap intervals; omega of the total under the two-factor model | `reliability.csv`, `structure_summary.csv` |
| `python/06_dif.py` | Ordinal logistic regression DIF for five groupings, Benjamini–Hochberg correction, impact of flagged items | `dif_*.csv` |
| `python/07_validity.py` | Spearman correlations with criteria; group differences | `validity.csv`, `group_differences.csv` |
| `python/07b_incremental_validity.py` | Whether the control score adds to distress in predicting each criterion; item 3 against the symptom items (exploratory) | `incremental_validity.csv`, `item3_symptom_overlap.csv` |
| `python/08_sensitivity.py` | Without DIF-flagged items; without flagged respondents; extended form only; gender-balanced subsamples | `sensitivity*.csv` |
| `python/09_report.py` | Collects every output into one Markdown file | `results_summary.md` |
| `R/01_cfa.R` | Six competing models (WLSMV): one factor, two factors, bifactor, wording factor, random intercept; local dependence; factor scores | `r/cfa_*.csv` |
| `R/02_invariance.R` | Configural, threshold, metric and scalar invariance across gender and home language | `r/invariance_*.csv` |
| `R/03_irt.R` | Graded response models and an IRT-matched DIF check (lordif) | `r/irt_*.csv`, `r/lordif_results.csv` |
| `R/04_home_language_diagnostics.R` | Identification diagnostics for the home-language configural model (diagnostic only) | `r/home_language_diagnostics/` |
| `R/05_home_language_sensitivity.R` | Home-language invariance with an alternative merge of sparse categories (exploratory) | `r/home_language_sensitivity/` |
| `R/06_latent_validity.R` | Latent correlations of the distress and control factors with the criteria (exploratory) | `r/latent_validity*.csv` |
| `R/07_robustness.R` | Robust fit indices for the CFA and invariance models; gender latent means with item 3 not assumed invariant | `r/robust_*.csv`, `r/gender_partial_*.csv` |
| `R/08_dif_curves.R` | Reruns the lordif DIF check (checks it reproduces Table 7) and plots expected item score curves by gender | `figures/fig_dif_item3_gender.*`, `figures/figS_dif_all_items_gender.*`, `figures/dif_curves_*` |
| `R/mc_invariance.R` | Monte Carlo Type I error and power of the invariance tests at the observed group sizes (1,000 replications per condition; run separately, several hours) | `r/mc_invariance/` |

## Statistical notes

- Items are treated as ordinal throughout. Confirmatory models use WLSMV on polychoric correlations; invariance
  models use the theta parameterisation with the identification of Wu and Estabrook (2016).
- Bootstrap intervals are 95% percentile intervals (1,000 replicates, seed 42).
- DIF uses the rest score on the item's own subscale as the matching variable, because the two subscales are close to
  uncorrelated. Effect sizes use the Jodoin and Gierl (2001) thresholds on the change in Nagelkerke R².
- The proportional-odds model and the polychoric correlation are implemented in NumPy/SciPy;
  `tests/test_models.py` checks that they recover known values and that the DIF test holds its nominal error rate.
- Sensitivity analyses in `08_sensitivity.py` are exploratory and are reported as such.

## Data availability

The questionnaire responses include free-text answers and submission times and are not public. They are available
from the author on reasonable request, subject to the conditions of the ethical approval [CHECK wording against the
approval]. Only aggregate results
(`outputs/results_summary.md`) are suitable for sharing.

## Licence and citation

Code: MIT licence. Documentation: CC BY 4.0. Please cite the article and the archived release (see `CITATION.cff`).

## Contact

Sadura Priscilla Akinrinwa · spakinrinwa@gmail.com · ORCID 0000-0002-0775-1128

## Archived results

`results/` holds the outputs of the run reported in the paper, with the same layout as `outputs/`. Respondent-level
files (the scored data, response-quality flags for each respondent) and the data audit are not included. The Monte
Carlo replications in `results/r/mc_invariance/` are simulated data. Running `R/mc_invariance.R` with `MC_REPS=20`
gives a quick test run.

## Citation

Please cite the article and this software archive (see `CITATION.cff`).
