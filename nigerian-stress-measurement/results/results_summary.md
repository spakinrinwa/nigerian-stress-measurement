# Results summary

Generated 2026-11-20 11:41 with Python 3.14.7, seed 42, 1000 bootstrap replicates.

## Traceability record

`traceability.csv`

| Output | Script | Analysis population | Estimator |
| --- | --- | --- | --- |
| scored.csv | 01_score.py | all respondents (n = 314) | coding and sum scores |
| audit/* | 02_audit.py | workbook as exported | counts; chi-square and Mann-Whitney tests |
| table1_sample.csv, table2_items.csv | 03_descriptives.py | all respondents (n = 314) | descriptive statistics |
| response_quality*.csv | 04_response_quality.py | all respondents (n = 314) | longstring, IRV, Mahalanobis distance |
| polychoric.csv, reliability.csv, structure_summary.csv | 05_reliability.py | all respondents (n = 314) | two-step ML polychoric; alpha, ordinal alpha, minres omega; percentile bootstrap (1,000, seed 42) |
| dif_*.csv | 06_dif.py | all respondents (n = 314); home language n = 298 (English, Yoruba); age n = 313 | proportional-odds ordinal logistic regression; LR tests; Nagelkerke delta R2; Benjamini-Hochberg |
| validity.csv | 07_validity.py | symptoms: all respondents (n = 314); single-item criteria: extended-form respondents (n = 264) | Spearman rho; percentile bootstrap (1,000, seed 42) |
| incremental_validity.csv, item3_symptom_overlap.csv | 07b_incremental_validity.py | symptoms and item overlap: all respondents (n = 314); single-item criteria: extended-form respondents (n = 264) | standardised OLS, delta R2, partial Spearman (rank residuals); percentile bootstrap (1,000, seed 42) (exploratory) |
| group_differences.csv | 07_validity.py | all respondents (n = 314) (groupings as in dif_*.csv) | Cohen's d; percentile bootstrap |
| sensitivity*.csv | 08_sensitivity.py | as labelled in each file | as in steps 05-07 (exploratory) |
| r/cfa_*.csv | R/01_cfa.R | all respondents (n = 314) | lavaan CFA, WLSMV, ordered indicators, std.lv |
| r/invariance_*.csv | R/02_invariance.R | gender n = 314; home language n = 298 | multi-group CFA, WLSMV, theta parameterisation, Wu-Estabrook identification (semTools::measEq.syntax) |
| r/irt_*.csv | R/03_irt.R | all respondents (n = 314) | mirt graded response models, MML; M2* fit |
| r/home_language_diagnostics/* | R/04_home_language_diagnostics.R | home language n = 298 | configural model of R/02_invariance.R; information and vcov eigenvalue diagnostics (diagnostic only) |
| r/home_language_sensitivity/* | R/05_home_language_sensitivity.R | home language n = 298 | as R/02_invariance.R; baseline and common merge of the top control-item category (exploratory) |
| r/latent_validity*.csv | R/06_latent_validity.R | symptoms: all respondents (n = 314); single-item criteria: extended-form respondents (n = 264) | two-factor CFA plus one criterion factor, WLSMV, ordinal indicators (exploratory) |
| r/robust_*.csv, r/gender_partial_*.csv | R/07_robustness.R | as R/01_cfa.R and R/02_invariance.R | robust (Savalei) CFI, TLI, RMSEA; invariance refitted with simple equality constraints; gender partial invariance for item 3 |
| r/lordif_results.csv | R/03_irt.R | gender n = 314; home language n = 298 | lordif, GRM-matched ordinal logistic regression |

## Audit: item wording

`audit/item_wording.csv`

| Item | Administered | Published_PSS10 | Notes |
| --- | --- | --- | --- |
| PSS_1 | How often do you get upset because of something unexpected happened? | In the last month, how often have you been upset because of something that happened unexpectedly? | no reference period in the item; present tense ("do you") instead of "have you" |
| PSS_2 | How often have you felt unable to control the important things in your life? | In the last month, how often have you felt that you were unable to control the important things in your life? | no reference period in the item |
| PSS_3 | How often have you felt nervous and stressed? | In the last month, how often have you felt nervous and "stressed"? | no reference period in the item |
| PSS_4 | How often have you felt confident about your ability to handle your personal problems? | In the last month, how often have you felt confident about your ability to handle your personal problems? | no reference period in the item |
| PSS_5 | How often have you felt that things were going your way? | In the last month, how often have you felt that things were going your way? | no reference period in the item |
| PSS_6 | How often have you found that you could not cope with all the things you had to do? | In the last month, how often have you found that you could not cope with all the things that you had to do? | no reference period in the item |
| PSS_7 | How often have you been able to control irritations in your life? | In the last month, how often have you been able to control irritations in your life? | no reference period in the item |
| PSS_8 | How often have you felt that you were on top of things? | In the last month, how often have you felt that you were on top of things? | no reference period in the item |
| PSS_9 | How often have you been angered because of things that happened outside of your control? | In the last month, how often have you been angered because of things that were outside of your control? | no reference period in the item |
| PSS_10 | How often do you feel overwhelmed? | In the last month, how often have you felt difficulties were piling up so high that you could not overcome them? | no reference period in the item; present tense ("do you") instead of "have you" |

## Audit: response categories

`audit/response_categories.csv`

| Block | Item | Answer | n | Code |
| --- | --- | --- | --- | --- |
| stress | PSS_1 | Sometimes | 175 | 2 |
| stress | PSS_1 | Fairly Often | 65 | 3 |
| stress | PSS_1 | Very Often | 34 | 4 |
| stress | PSS_1 | Almost Never | 25 | 1 |
| stress | PSS_1 | Never | 15 | 0 |
| stress | PSS_2 | Sometimes | 141 | 2 |
| stress | PSS_2 | Fairly Often | 83 | 3 |
| stress | PSS_2 | Almost Never | 44 | 1 |
| stress | PSS_2 | Very Often | 34 | 4 |
| stress | PSS_2 | Never | 12 | 0 |
| stress | PSS_3 | Sometimes | 112 | 2 |
| stress | PSS_3 | Fairly Often | 94 | 3 |
| stress | PSS_3 | Very Often | 75 | 4 |
| stress | PSS_3 | Almost Never | 27 | 1 |
| stress | PSS_3 | Never | 6 | 0 |
| stress | PSS_4 | Very Often | 115 | 4 |
| stress | PSS_4 | Fairly Often | 93 | 3 |
| stress | PSS_4 | Sometimes | 92 | 2 |
| stress | PSS_4 | Almost Never | 13 | 1 |
| stress | PSS_4 | Never | 1 | 0 |
| stress | PSS_5 | Sometimes | 141 | 2 |
| stress | PSS_5 | Fairly Often | 92 | 3 |
| stress | PSS_5 | Very Often | 52 | 4 |
| stress | PSS_5 | Almost Never | 25 | 1 |
| stress | PSS_5 | Never | 4 | 0 |
| stress | PSS_6 | Sometimes | 163 | 2 |
| stress | PSS_6 | Fairly Often | 63 | 3 |
| stress | PSS_6 | Almost Never | 37 | 1 |
| stress | PSS_6 | Very Often | 32 | 4 |
| stress | PSS_6 | Never | 19 | 0 |
| stress | PSS_7 | Sometimes | 119 | 2 |
| stress | PSS_7 | Fairly Often | 97 | 3 |
| stress | PSS_7 | Very Often | 63 | 4 |
| stress | PSS_7 | Almost Never | 33 | 1 |
| stress | PSS_7 | Never | 2 | 0 |
| stress | PSS_8 | Sometimes | 149 | 2 |
| stress | PSS_8 | Fairly Often | 69 | 3 |
| stress | PSS_8 | Very Often | 47 | 4 |
| stress | PSS_8 | Almost Never | 43 | 1 |
| stress | PSS_8 | Never | 6 | 0 |
| stress | PSS_9 | Sometimes | 138 | 2 |
| stress | PSS_9 | Fairly Often | 74 | 3 |
| stress | PSS_9 | Almost Never | 47 | 1 |
| stress | PSS_9 | Very Often | 46 | 4 |
| stress | PSS_9 | Never | 9 | 0 |
| stress | PSS_10 | Sometimes | 143 | 2 |
| stress | PSS_10 | Fairly Often | 78 | 3 |
| stress | PSS_10 | Very Often | 55 | 4 |
| stress | PSS_10 | Almost Never | 32 | 1 |
| stress | PSS_10 | Never | 6 | 0 |
| symptoms | SYM_1 | Sometimes | 190 | 1 |
| symptoms | SYM_1 | Not at all | 85 | 0 |
| symptoms | SYM_1 | Often | 25 | 2 |
| symptoms | SYM_1 | Most of the time | 14 | 3 |
| symptoms | SYM_2 | Sometimes | 149 | 1 |
| symptoms | SYM_2 | Not at all | 108 | 0 |
| symptoms | SYM_2 | Often | 41 | 2 |
| symptoms | SYM_2 | Most of the time | 16 | 3 |
| symptoms | SYM_3 | Sometimes | 160 | 1 |
| symptoms | SYM_3 | Not at all | 78 | 0 |
| symptoms | SYM_3 | Often | 52 | 2 |
| symptoms | SYM_3 | Most of the time | 24 | 3 |
| symptoms | SYM_4 | Sometimes | 160 | 1 |
| symptoms | SYM_4 | Often | 65 | 2 |
| symptoms | SYM_4 | Not at all | 60 | 0 |
| symptoms | SYM_4 | Most of the time | 29 | 3 |
| symptoms | SYM_5 | Sometimes | 175 | 1 |
| symptoms | SYM_5 | Not at all | 91 | 0 |
| symptoms | SYM_5 | Often | 39 | 2 |
| symptoms | SYM_5 | Most of the time | 9 | 3 |
| symptoms | SYM_6 | Sometimes | 126 | 1 |
| symptoms | SYM_6 | Not at all | 125 | 0 |
| symptoms | SYM_6 | Often | 41 | 2 |
| symptoms | SYM_6 | Most of the time | 22 | 3 |
| symptoms | SYM_7 | Sometimes | 178 | 1 |
| symptoms | SYM_7 | Often | 55 | 2 |
| symptoms | SYM_7 | Not at all | 50 | 0 |
| symptoms | SYM_7 | Most of the time | 31 | 3 |

## Audit: missingness

`audit/missingness.csv`

| Variable | missing |
| --- | --- |
| PSS_1 | 0 |
| PSS_2 | 0 |
| PSS_3 | 0 |
| PSS_4 | 0 |
| PSS_5 | 0 |
| PSS_6 | 0 |
| PSS_7 | 0 |
| PSS_8 | 0 |
| PSS_9 | 0 |
| PSS_10 | 0 |
| SYM_1 | 0 |
| SYM_2 | 0 |
| SYM_3 | 0 |
| SYM_4 | 0 |
| SYM_5 | 0 |
| SYM_6 | 0 |
| SYM_7 | 0 |
| Physical exhaustion | 50 |
| Sleep quality | 50 |
| Mental wellbeing | 50 |
| Quality-of-life satisfaction | 50 |
| Social support | 50 |
| Age | 0 |
| Gender | 0 |
| Level | 0 |
| Accommodation | 0 |
| Home language | 0 |

## Audit: survey window

`audit/survey_window.csv`

| Form | n | first | last |
| --- | --- | --- | --- |
| all | 314 | 2026-06-11 09:55:25.569 | 2026-08-19 08:31:07.675 |
| short (no extended sections) | 50 | 2026-06-11 09:55:25.569 | 2026-06-12 10:13:16.357 |
| extended | 264 | 2026-06-12 17:32:37.246 | 2026-08-19 08:31:07.675 |

## Audit: short against extended form

`audit/form_comparison.csv`

| Variable | Statistic | Short | Extended | p | d |
| --- | --- | --- | --- | --- | --- |
| Gender | % focal group, short / extended | 58.0 | 29.9 | 0.0002 |  |
| Home language | % focal group, short / extended | 67.3 | 50.6 | 0.0465 |  |
| Level | % focal group, short / extended | 90.0 | 50.4 | 0.0 |  |
| Age | % focal group, short / extended | 78.0 | 47.5 | 0.0001 |  |
| Accommodation | % focal group, short / extended | 14.0 | 26.5 | 0.0878 |  |
| Distress | mean, short / extended | 14.62 | 14.02 | 0.3655 | 0.158 |
| Control | mean, short / extended | 5.54 | 5.57 | 0.8326 | -0.011 |
| Total | mean, short / extended | 20.16 | 19.58 | 0.4946 | 0.125 |
| Symptoms | mean, short / extended | 7.82 | 6.89 | 0.1038 | 0.259 |

## Audit: answers combining options

`audit/multi_select.csv`

| Grouping | Answer | n | Coded_as |
| --- | --- | --- | --- |
| Age | 21-25, 26-30 | 2 | 21 years and over |
| Age | 16-20, 21-25 | 1 | excluded |
| Home language | Both English and yoruba | 1 | excluded |

## Audit: institutions and fields

`audit/institutions_fields.csv`

| Variable | Category | n | answered | note |
| --- | --- | --- | --- | --- |
| University | federal university of technology akure (futa) | 197 | 264 | 38 distinct answers; 35 with fewer than 5 respondents |
| University type | public university | 209 | 264 |  |
| University type | state university | 34 | 264 |  |
| University type | private university | 21 | 264 |  |
| University type | other answers (each < 5) | 0 | 264 | 0 distinct answers |
| Field of study | computing / information technology | 119 | 264 |  |
| Field of study | engineering | 27 | 264 |  |
| Field of study | health sciences | 20 | 264 |  |
| Field of study | agriculture | 14 | 264 |  |
| Field of study | information systems | 11 | 264 |  |
| Field of study | education | 6 | 264 |  |
| Field of study | computer science | 5 | 264 |  |
| Field of study | other answers (each < 5) | 62 | 264 | 42 distinct answers |

## Sample (Table 1)

`table1_sample.csv`

| Grouping | Answer | n | Group | % |
| --- | --- | --- | --- | --- |
| Gender | Male | 206 | Men | 65.6 |
| Gender | Female | 108 | Women | 34.4 |
| Home language | Yoruba | 159 | Yoruba | 50.6 |
| Home language | English | 139 | English | 44.3 |
| Home language | Igbo | 5 | excluded | 1.6 |
| Home language | Hausa | 4 | excluded | 1.3 |
| Home language | Ijaw | 1 | excluded | 0.3 |
| Home language | Both English and yoruba | 1 | excluded | 0.3 |
| Home language | Igbira | 1 | excluded | 0.3 |
| Home language | Igala | 1 | excluded | 0.3 |
| Home language | Eloyi | 1 | excluded | 0.3 |
| Home language | Tiv | 1 | excluded | 0.3 |
| Home language | Ebira | 1 | excluded | 0.3 |
| Level | 200 LVL | 98 | 100-200 level | 31.2 |
| Level | 500 LVL | 67 | 300 level and above | 21.3 |
| Level | 300 LVL | 53 | 300 level and above | 16.9 |
| Level | 100 LVL | 38 | 100-200 level | 12.1 |
| Level | 400 LVL | 31 | 300 level and above | 9.9 |
| Level | POSTGRADUATE | 27 | 300 level and above | 8.6 |
| Age | 16-20 | 149 | 16-20 years | 47.5 |
| Age | 21-25 | 131 | 21 years and over | 41.7 |
| Age | 26-30 | 31 | 21 years and over | 9.9 |
| Age | 21-25, 26-30 | 2 | 21 years and over | 0.6 |
| Age | 16-20, 21-25 | 1 | excluded | 0.3 |
| Accommodation | Off-campus Hostel | 209 | Off campus or with family | 66.6 |
| Accommodation | On-campus Hostel | 77 | On-campus hostel | 24.5 |
| Accommodation | With Family | 25 | Off campus or with family | 8.0 |
| Accommodation | My house | 2 | Off campus or with family | 0.6 |
| Accommodation | Off-campus apartment | 1 | Off campus or with family | 0.3 |

## Item descriptives (Table 2)

`table2_items.csv`

| Item | Subscale | Reverse-scored | % never | % almost never | % sometimes | % fairly often | % very often | Mean | SD | Skewness | Excess kurtosis | Item-rest r |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| PSS_1 | Distress | False | 4.8 | 8.0 | 55.7 | 20.7 | 10.8 | 2.25 | 0.92 | -0.05 | 0.47 | 0.44 |
| PSS_2 | Distress | False | 3.8 | 14.0 | 44.9 | 26.4 | 10.8 | 2.26 | 0.96 | -0.07 | -0.14 | 0.44 |
| PSS_3 | Distress | False | 1.9 | 8.6 | 35.7 | 29.9 | 23.9 | 2.65 | 1.0 | -0.25 | -0.51 | 0.55 |
| PSS_4 | Control | True | 0.3 | 4.1 | 29.3 | 29.6 | 36.6 | 1.02 | 0.93 | 0.37 | -0.86 | 0.37 |
| PSS_5 | Control | True | 1.3 | 8.0 | 44.9 | 29.3 | 16.6 | 1.48 | 0.91 | -0.03 | -0.33 | 0.51 |
| PSS_6 | Distress | False | 6.1 | 11.8 | 51.9 | 20.1 | 10.2 | 2.17 | 0.97 | -0.06 | 0.16 | 0.43 |
| PSS_7 | Control | True | 0.6 | 10.5 | 37.9 | 30.9 | 20.1 | 1.41 | 0.95 | 0.04 | -0.73 | 0.38 |
| PSS_8 | Control | True | 1.9 | 13.7 | 47.5 | 22.0 | 15.0 | 1.66 | 0.96 | -0.16 | -0.37 | 0.43 |
| PSS_9 | Distress | False | 2.9 | 15.0 | 43.9 | 23.6 | 14.6 | 2.32 | 0.99 | 0.05 | -0.4 | 0.44 |
| PSS_10 | Distress | False | 1.9 | 10.2 | 45.5 | 24.8 | 17.5 | 2.46 | 0.96 | 0.04 | -0.4 | 0.53 |

## Score descriptives

`score_descriptives.csv`

| Unnamed: 0 | mean | std | min | max | skew |
| --- | --- | --- | --- | --- | --- |
| Distress | 14.11 | 3.82 | 0.0 | 24.0 | -0.1 |
| Control | 5.56 | 2.59 | 0.0 | 16.0 | -0.02 |
| Total | 19.68 | 4.59 | 3.0 | 33.0 | -0.02 |
| Symptoms | 7.04 | 3.61 | 0.0 | 18.0 | 0.53 |

## Response quality

`response_quality_summary.csv`

| Unnamed: 0 | value |
| --- | --- |
| n | 314 |
| straight-lining (all ten raw answers identical) | 8 |
| multivariate outliers (p < 0.001) | 2 |
| flagged by either | 9 |
| longstring, median (max) | 3 (10) |
| acquiescence index, mean (SD) | 2.48 (0.46) |
| Spearman rho, raw negative-item mean with raw positive-item mean | -0.058 |

## One-factor loadings from the polychoric matrix

`loadings_python.csv`

| Unnamed: 0 | All ten items | Within distress | Within control |
| --- | --- | --- | --- |
| PSS_1 | 0.564 | 0.563 |  |
| PSS_2 | 0.541 | 0.544 |  |
| PSS_3 | 0.722 | 0.715 |  |
| PSS_4 | -0.024 |  | 0.497 |
| PSS_5 | -0.086 |  | 0.759 |
| PSS_6 | 0.521 | 0.535 |  |
| PSS_7 | 0.095 |  | 0.492 |
| PSS_8 | -0.092 |  | 0.628 |
| PSS_9 | 0.556 | 0.556 |  |
| PSS_10 | 0.698 | 0.691 |  |

## Reliability with 95% bootstrap intervals

`reliability.csv`

| Scale | Coefficient | estimate | lo | hi |
| --- | --- | --- | --- | --- |
| Distress | alpha | 0.737 | 0.676 | 0.783 |
| Distress | ordinal alpha | 0.771 | 0.714 | 0.814 |
| Distress | ordinal omega | 0.774 | 0.719 | 0.817 |
| Control | alpha | 0.639 | 0.557 | 0.706 |
| Control | ordinal alpha | 0.683 | 0.602 | 0.749 |
| Control | ordinal omega | 0.69 | 0.616 | 0.753 |
| Total | alpha | 0.632 | 0.562 | 0.697 |
| Total | ordinal alpha | 0.661 | 0.591 | 0.724 |
| Total | ordinal omega | 0.611 | 0.434 | 0.717 |
| Total | ordinal omega, two-factor | 0.739 | 0.687 | 0.789 |

## Structure summary

`structure_summary.csv`

| Unnamed: 0 | estimate | lo | hi |
| --- | --- | --- | --- |
| mean polychoric within distress | 0.36 | 0.294 | 0.422 |
| mean polychoric within control | 0.35 | 0.275 | 0.427 |
| mean polychoric between subscales | -0.006 | -0.078 | 0.07 |
| Pearson r, distress with control sum scores | -0.008 | -0.149 | 0.145 |

## DIF, all tests

`dif_results.csv`

| Item | Subscale | Grouping | N | N_focal | Focal | Converged | logit_group | p_uniform | p_nonuniform | p_combined | dR2_uniform | dR2_combined | q_combined | Effect | Flag |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| PSS_1 | Distress | Gender | 314 | 108 | Women | True | 0.516874 | 0.030378 | 0.721924 | 0.090067 | 0.013104 | 0.013455 | 0.555233 | negligible | False |
| PSS_1 | Distress | Home language | 298 | 159 | Yoruba | True | -0.037928 | 0.867456 | 0.06006 | 0.168336 | 8.2e-05 | 0.010473 | 0.555233 | negligible | False |
| PSS_1 | Distress | Level | 314 | 178 | 300 level and above | True | 0.109583 | 0.624757 | 0.789337 | 0.85615 | 0.000674 | 0.000874 | 0.937179 | negligible | False |
| PSS_1 | Distress | Age | 313 | 164 | 21 years and over | True | -0.505166 | 0.023256 | 0.188917 | 0.03214 | 0.014421 | 0.019203 | 0.475832 | negligible | False |
| PSS_1 | Distress | Accommodation | 314 | 77 | On-campus hostel | True | 0.478288 | 0.062287 | 0.739017 | 0.166425 | 0.009734 | 0.010043 | 0.555233 | negligible | False |
| PSS_2 | Distress | Gender | 314 | 108 | Women | True | -0.12034 | 0.611643 | 0.843973 | 0.862205 | 0.000702 | 0.000807 | 0.937179 | negligible | False |
| PSS_2 | Distress | Home language | 298 | 159 | Yoruba | True | -0.596123 | 0.006286 | 0.637596 | 0.021405 | 0.021247 | 0.02187 | 0.475832 | negligible | False |
| PSS_2 | Distress | Level | 314 | 178 | 300 level and above | True | -0.268375 | 0.210254 | 0.71149 | 0.426035 | 0.004265 | 0.004636 | 0.665679 | negligible | False |
| PSS_2 | Distress | Age | 313 | 164 | 21 years and over | True | -0.207534 | 0.327833 | 0.137345 | 0.205472 | 0.002611 | 0.008602 | 0.600734 | negligible | False |
| PSS_2 | Distress | Accommodation | 314 | 77 | On-campus hostel | True | 0.206604 | 0.406164 | 0.259659 | 0.375203 | 0.001877 | 0.005324 | 0.612959 | negligible | False |
| PSS_3 | Distress | Gender | 314 | 108 | Women | True | 0.775038 | 0.000879 | 0.005208 | 8e-05 | 0.025948 | 0.043707 | 0.003988 | moderate | True |
| PSS_3 | Distress | Home language | 298 | 159 | Yoruba | True | 0.006713 | 0.975626 | 0.848176 | 0.981383 | 2e-06 | 9.4e-05 | 0.996857 | negligible | False |
| PSS_3 | Distress | Level | 314 | 178 | 300 level and above | True | 0.36968 | 0.087114 | 0.221315 | 0.109551 | 0.006952 | 0.010479 | 0.555233 | negligible | False |
| PSS_3 | Distress | Age | 313 | 164 | 21 years and over | True | 0.330871 | 0.123117 | 0.633777 | 0.271962 | 0.005666 | 0.006205 | 0.612959 | negligible | False |
| PSS_3 | Distress | Accommodation | 314 | 77 | On-campus hostel | True | 0.095431 | 0.704375 | 0.67682 | 0.853129 | 0.000343 | 0.000758 | 0.937179 | negligible | False |
| PSS_4 | Control | Gender | 314 | 108 | Women | True | -0.274862 | 0.215799 | 0.163651 | 0.176202 | 0.004595 | 0.010381 | 0.555233 | negligible | False |
| PSS_4 | Control | Home language | 298 | 159 | Yoruba | True | -0.06456 | 0.767331 | 0.570668 | 0.815012 | 0.000275 | 0.001282 | 0.937179 | negligible | False |
| PSS_4 | Control | Level | 314 | 178 | 300 level and above | True | -0.017169 | 0.936143 | 0.046105 | 0.136411 | 1.9e-05 | 0.011902 | 0.555233 | negligible | False |
| PSS_4 | Control | Age | 313 | 164 | 21 years and over | True | -0.223466 | 0.293891 | 0.019736 | 0.038067 | 0.003324 | 0.019553 | 0.475832 | negligible | False |
| PSS_4 | Control | Accommodation | 314 | 77 | On-campus hostel | True | 0.189293 | 0.441347 | 0.037489 | 0.085398 | 0.00178 | 0.014678 | 0.555233 | negligible | False |
| PSS_5 | Control | Gender | 314 | 108 | Women | True | -0.216309 | 0.341231 | 0.168694 | 0.246558 | 0.002343 | 0.007222 | 0.612959 | negligible | False |
| PSS_5 | Control | Home language | 298 | 159 | Yoruba | True | -0.186211 | 0.40003 | 0.233741 | 0.345386 | 0.001916 | 0.00574 | 0.612959 | negligible | False |
| PSS_5 | Control | Level | 314 | 178 | 300 level and above | True | -0.230217 | 0.292619 | 0.671574 | 0.525371 | 0.002864 | 0.003328 | 0.709961 | negligible | False |
| PSS_5 | Control | Age | 313 | 164 | 21 years and over | True | -0.121704 | 0.574038 | 0.488528 | 0.67175 | 0.000821 | 0.002067 | 0.861217 | negligible | False |
| PSS_5 | Control | Accommodation | 314 | 77 | On-campus hostel | True | 0.19278 | 0.439295 | 0.314892 | 0.447497 | 0.001548 | 0.004155 | 0.678026 | negligible | False |
| PSS_6 | Distress | Gender | 314 | 108 | Women | True | -0.297584 | 0.209676 | 0.35983 | 0.29937 | 0.004337 | 0.006639 | 0.612959 | negligible | False |
| PSS_6 | Distress | Home language | 298 | 159 | Yoruba | True | -0.297687 | 0.179012 | 0.198987 | 0.177675 | 0.005281 | 0.010077 | 0.555233 | negligible | False |
| PSS_6 | Distress | Level | 314 | 178 | 300 level and above | True | -0.340791 | 0.117663 | 0.906775 | 0.29202 | 0.006738 | 0.006775 | 0.612959 | negligible | False |
| PSS_6 | Distress | Age | 313 | 164 | 21 years and over | True | -0.030711 | 0.886662 | 0.873712 | 0.977469 | 5.6e-05 | 0.000126 | 0.996857 | negligible | False |
| PSS_6 | Distress | Accommodation | 314 | 77 | On-campus hostel | True | 0.088037 | 0.721638 | 0.120622 | 0.281372 | 0.000351 | 0.006979 | 0.612959 | negligible | False |
| PSS_7 | Control | Gender | 314 | 108 | Women | True | 0.386148 | 0.083569 | 0.40493 | 0.158205 | 0.008764 | 0.010783 | 0.555233 | negligible | False |
| PSS_7 | Control | Home language | 298 | 159 | Yoruba | True | 0.185605 | 0.388381 | 0.139099 | 0.230859 | 0.002299 | 0.009025 | 0.607523 | negligible | False |
| PSS_7 | Control | Level | 314 | 178 | 300 level and above | True | 0.369393 | 0.080549 | 0.925576 | 0.216264 | 0.008938 | 0.008964 | 0.600734 | negligible | False |
| PSS_7 | Control | Age | 313 | 164 | 21 years and over | True | -0.048973 | 0.815275 | 0.155431 | 0.354746 | 0.000161 | 0.006103 | 0.612959 | negligible | False |
| PSS_7 | Control | Accommodation | 314 | 77 | On-campus hostel | True | 0.017085 | 0.944171 | 0.970243 | 0.996857 | 1.4e-05 | 1.9e-05 | 0.996857 | negligible | False |
| PSS_8 | Control | Gender | 314 | 108 | Women | True | 0.033922 | 0.879091 | 0.248248 | 0.507561 | 6.5e-05 | 0.003798 | 0.704946 | negligible | False |
| PSS_8 | Control | Home language | 298 | 159 | Yoruba | True | 0.157569 | 0.469431 | 0.688136 | 0.710197 | 0.001553 | 0.00203 | 0.866094 | negligible | False |
| PSS_8 | Control | Level | 314 | 178 | 300 level and above | True | 0.086977 | 0.685546 | 0.448058 | 0.690904 | 0.00046 | 0.002073 | 0.86363 | negligible | False |
| PSS_8 | Control | Age | 313 | 164 | 21 years and over | True | 0.020092 | 0.924956 | 0.994436 | 0.99555 | 2.5e-05 | 2.5e-05 | 0.996857 | negligible | False |
| PSS_8 | Control | Accommodation | 314 | 77 | On-campus hostel | True | -0.007866 | 0.974264 | 0.051452 | 0.149977 | 3e-06 | 0.010586 | 0.555233 | negligible | False |
| PSS_9 | Distress | Gender | 314 | 108 | Women | True | 0.270595 | 0.236038 | 0.458969 | 0.37672 | 0.003843 | 0.005339 | 0.612959 | negligible | False |
| PSS_9 | Distress | Home language | 298 | 159 | Yoruba | True | 0.249548 | 0.251527 | 0.380158 | 0.352574 | 0.00384 | 0.006082 | 0.612959 | negligible | False |
| PSS_9 | Distress | Level | 314 | 178 | 300 level and above | True | 0.206212 | 0.334425 | 0.237534 | 0.312413 | 0.002552 | 0.006359 | 0.612959 | negligible | False |
| PSS_9 | Distress | Age | 313 | 164 | 21 years and over | True | 0.139634 | 0.509353 | 0.701346 | 0.747339 | 0.001196 | 0.0016 | 0.88969 | negligible | False |
| PSS_9 | Distress | Accommodation | 314 | 77 | On-campus hostel | True | -0.246373 | 0.326766 | 0.766283 | 0.591548 | 0.002634 | 0.002875 | 0.778353 | negligible | False |
| PSS_10 | Distress | Gender | 314 | 108 | Women | True | 0.420103 | 0.06951 | 0.254249 | 0.100542 | 0.008046 | 0.011197 | 0.555233 | negligible | False |
| PSS_10 | Distress | Home language | 298 | 159 | Yoruba | True | 0.47265 | 0.034583 | 0.706601 | 0.099892 | 0.011373 | 0.011731 | 0.555233 | negligible | False |
| PSS_10 | Distress | Level | 314 | 178 | 300 level and above | True | 0.259366 | 0.236395 | 0.906117 | 0.492659 | 0.003434 | 0.003468 | 0.704946 | negligible | False |
| PSS_10 | Distress | Age | 313 | 164 | 21 years and over | True | 0.282277 | 0.193554 | 0.620885 | 0.380035 | 0.004149 | 0.004747 | 0.612959 | negligible | False |
| PSS_10 | Distress | Accommodation | 314 | 77 | On-campus hostel | True | -0.155819 | 0.535081 | 0.312972 | 0.495884 | 0.000944 | 0.003436 | 0.704946 | negligible | False |

## DIF, optimiser convergence (200 models)

`dif_convergence_diagnostics.csv`

| Item | Grouping | Model | N | converged | method | status | message | iterations | negative_log_likelihood |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| PSS_1 | Gender | M0 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 14 | 389.1477731201727 |
| PSS_1 | Gender | M1 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 16 | 356.09621125924 |
| PSS_1 | Gender | M2 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 19 | 353.75233672986684 |
| PSS_1 | Gender | M3 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 18 | 353.6890081804188 |
| PSS_1 | Home language | M0 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 15 | 370.8343284195751 |
| PSS_1 | Home language | M1 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 15 | 339.05722362077495 |
| PSS_1 | Home language | M2 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 17 | 339.0432972751343 |
| PSS_1 | Home language | M3 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 18 | 337.27543088878946 |
| PSS_1 | Level | M0 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 14 | 389.1477731201727 |
| PSS_1 | Level | M1 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 16 | 356.09621125924 |
| PSS_1 | Level | M2 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 19 | 355.97659239887093 |
| PSS_1 | Level | M3 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 18 | 355.9409019778631 |
| PSS_1 | Age | M0 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 15 | 388.561897557336 |
| PSS_1 | Age | M1 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 15 | 355.5908214540965 |
| PSS_1 | Age | M2 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 17 | 353.016195270259 |
| PSS_1 | Age | M3 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 17 | 352.1531729444642 |
| PSS_1 | Accommodation | M0 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 14 | 389.1477731201727 |
| PSS_1 | Accommodation | M1 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 16 | 356.09621125924 |
| PSS_1 | Accommodation | M2 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 16 | 354.3584985611389 |
| PSS_1 | Accommodation | M3 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 17 | 354.30300233887215 |
| PSS_2 | Gender | M0 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 12 | 424.55100105794384 |
| PSS_2 | Gender | M1 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 16 | 389.1356742458552 |
| PSS_2 | Gender | M2 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 16 | 389.00677940015055 |
| PSS_2 | Gender | M3 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 16 | 388.9874114732538 |
| PSS_2 | Home language | M0 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 12 | 405.9091731417115 |
| PSS_2 | Home language | M1 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 17 | 373.09829796048746 |
| PSS_2 | Home language | M2 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 16 | 369.365112908445 |
| PSS_2 | Home language | M3 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 18 | 369.254163110809 |
| PSS_2 | Level | M0 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 12 | 424.55100105794384 |
| PSS_2 | Level | M1 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 16 | 389.1356742458552 |
| PSS_2 | Level | M2 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 16 | 388.3508357656612 |
| PSS_2 | Level | M3 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 17 | 388.2824393889268 |
| PSS_2 | Age | M0 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 13 | 423.7484074998388 |
| PSS_2 | Age | M1 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 17 | 388.4365204520965 |
| PSS_2 | Age | M2 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 17 | 387.9578011232389 |
| PSS_2 | Age | M3 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 16 | 386.8540735744711 |
| PSS_2 | Accommodation | M0 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 12 | 424.55100105794384 |
| PSS_2 | Accommodation | M1 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 16 | 389.1356742458552 |
| PSS_2 | Accommodation | M2 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 16 | 388.7906738250024 |
| PSS_2 | Accommodation | M3 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 18 | 388.1553873508447 |
| PSS_3 | Gender | M0 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 14 | 426.2180537440529 |
| PSS_3 | Gender | M1 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 16 | 370.13638776090346 |
| PSS_3 | Gender | M2 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 18 | 364.6028306833393 |
| PSS_3 | Gender | M3 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 19 | 360.6998829443237 |
| PSS_3 | Home language | M0 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 13 | 406.6013955039752 |
| PSS_3 | Home language | M1 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 16 | 352.46319975137743 |
| PSS_3 | Home language | M2 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 20 | 352.46273299820825 |
| PSS_3 | Home language | M3 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 19 | 352.4444070747069 |
| PSS_3 | Level | M0 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 14 | 426.2180537440529 |
| PSS_3 | Level | M1 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 16 | 370.13638776090346 |
| PSS_3 | Level | M2 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 19 | 368.67293556379065 |
| PSS_3 | Level | M3 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 20 | 367.9250231805111 |
| PSS_3 | Age | M0 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 14 | 425.00821147805885 |
| PSS_3 | Age | M1 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 15 | 369.0479060263421 |
| PSS_3 | Age | M2 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 19 | 367.8592991886535 |
| PSS_3 | Age | M3 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 19 | 367.7458125439022 |
| PSS_3 | Accommodation | M0 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 14 | 426.2180537440529 |
| PSS_3 | Accommodation | M1 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 16 | 370.13638776090346 |
| PSS_3 | Accommodation | M2 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 18 | 370.0644072900938 |
| PSS_3 | Accommodation | M3 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 18 | 369.9775437676121 |
| PSS_4 | Gender | M0 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 10 | 388.7615592146538 |
| PSS_4 | Gender | M1 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 10 | 365.91863796352425 |
| PSS_4 | Gender | M2 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 12 | 365.15259192922525 |
| PSS_4 | Gender | M3 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 13 | 364.18251221660125 |
| PSS_4 | Home language | M0 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 10 | 368.2996345600299 |
| PSS_4 | Home language | M1 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 10 | 345.0875830254514 |
| PSS_4 | Home language | M2 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 12 | 345.0438142275431 |
| PSS_4 | Home language | M3 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 13 | 344.88303077711146 |
| PSS_4 | Level | M0 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 10 | 388.7615592146538 |
| PSS_4 | Level | M1 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 10 | 365.91863796352425 |
| PSS_4 | Level | M2 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 13 | 365.9154284839278 |
| PSS_4 | Level | M3 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 14 | 363.92655239392286 |
| PSS_4 | Age | M0 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 10 | 387.5300942740084 |
| PSS_4 | Age | M1 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 10 | 365.1126882764829 |
| PSS_4 | Age | M2 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 12 | 364.5618338527249 |
| PSS_4 | Age | M3 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 13 | 361.8442697563101 |
| PSS_4 | Accommodation | M0 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 10 | 388.7615592146538 |
| PSS_4 | Accommodation | M1 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 10 | 365.91863796352425 |
| PSS_4 | Accommodation | M2 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 12 | 365.6222491910903 |
| PSS_4 | Accommodation | M3 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 14 | 363.4582104131025 |
| PSS_5 | Gender | M0 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 12 | 400.0479575109395 |
| PSS_5 | Gender | M1 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 11 | 354.8417841718185 |
| PSS_5 | Gender | M2 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 12 | 354.3888844902244 |
| PSS_5 | Gender | M3 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 14 | 353.44162793043006 |
| PSS_5 | Home language | M0 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 12 | 382.7357933234072 |
| PSS_5 | Home language | M1 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 11 | 338.96815219520795 |
| PSS_5 | Home language | M2 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 13 | 338.6140336992796 |
| PSS_5 | Home language | M3 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 13 | 337.90505880863134 |
| PSS_5 | Level | M0 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 12 | 400.0479575109395 |
| PSS_5 | Level | M1 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 11 | 354.8417841718185 |
| PSS_5 | Level | M2 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 13 | 354.28801746941724 |
| PSS_5 | Level | M3 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 13 | 354.1981343544607 |
| PSS_5 | Age | M0 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 12 | 399.2453639528349 |
| PSS_5 | Age | M1 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 11 | 354.33716600712 |
| PSS_5 | Age | M2 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 13 | 354.17917986605744 |
| PSS_5 | Age | M3 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 14 | 353.9392964082889 |
| PSS_5 | Accommodation | M0 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 12 | 400.0479575109395 |
| PSS_5 | Accommodation | M1 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 11 | 354.8417841718185 |
| PSS_5 | Accommodation | M2 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 12 | 354.5427220428843 |
| PSS_5 | Accommodation | M3 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 12 | 354.0376995963035 |
| PSS_6 | Gender | M0 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 13 | 413.5587748194341 |
| PSS_6 | Gender | M1 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 14 | 379.5550172949068 |
| PSS_6 | Gender | M2 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 16 | 378.7681868564399 |
| PSS_6 | Gender | M3 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 16 | 378.3489436086435 |
| PSS_6 | Home language | M0 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 13 | 392.2222085634168 |
| PSS_6 | Home language | M1 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 13 | 361.0466291944588 |
| PSS_6 | Home language | M2 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 16 | 360.1437252294131 |
| PSS_6 | Home language | M3 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 18 | 359.31882821122474 |
| PSS_6 | Level | M0 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 13 | 413.5587748194341 |
| PSS_6 | Level | M1 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 14 | 379.5550172949068 |
| PSS_6 | Level | M2 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 16 | 378.33094211541146 |
| PSS_6 | Level | M3 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 18 | 378.3240850375781 |
| PSS_6 | Age | M0 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 12 | 412.9016523071656 |
| PSS_6 | Age | M1 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 14 | 379.00663244283817 |
| PSS_6 | Age | M2 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 16 | 378.99647523814383 |
| PSS_6 | Age | M3 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 17 | 378.9838434134907 |
| PSS_6 | Accommodation | M0 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 13 | 413.5587748194341 |
| PSS_6 | Accommodation | M1 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 14 | 379.5550172949068 |
| PSS_6 | Accommodation | M2 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 16 | 379.4915531875735 |
| PSS_6 | Accommodation | M3 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 16 | 378.286940935026 |
| PSS_7 | Gender | M0 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 9 | 415.0582053279112 |
| PSS_7 | Gender | M1 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 13 | 390.9898648930096 |
| PSS_7 | Gender | M2 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 14 | 389.4928223346841 |
| PSS_7 | Gender | M3 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 15 | 389.14600429528406 |
| PSS_7 | Home language | M0 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 8 | 394.3612401521533 |
| PSS_7 | Home language | M1 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 12 | 371.2806604194079 |
| PSS_7 | Home language | M2 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 14 | 370.9086585580338 |
| PSS_7 | Home language | M3 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 16 | 369.814711112581 |
| PSS_7 | Level | M0 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 9 | 415.0582053279112 |
| PSS_7 | Level | M1 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 13 | 390.9898648930096 |
| PSS_7 | Level | M2 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 16 | 389.4629735614994 |
| PSS_7 | Level | M3 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 15 | 389.45861061833466 |
| PSS_7 | Age | M0 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 9 | 414.0853163851111 |
| PSS_7 | Age | M1 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 13 | 390.30195750606765 |
| PSS_7 | Age | M2 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 17 | 390.2746668762328 |
| PSS_7 | Age | M3 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 15 | 389.2656039463487 |
| PSS_7 | Accommodation | M0 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 9 | 415.0582053279112 |
| PSS_7 | Accommodation | M1 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 13 | 390.9898648930096 |
| PSS_7 | Accommodation | M2 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 14 | 390.98741291436 |
| PSS_7 | Accommodation | M3 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 15 | 390.9867171423655 |
| PSS_8 | Gender | M0 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 10 | 414.1289501015439 |
| PSS_8 | Gender | M1 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 12 | 382.6354956330433 |
| PSS_8 | Gender | M2 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 13 | 382.62392519973525 |
| PSS_8 | Gender | M3 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 15 | 381.9573572382985 |
| PSS_8 | Home language | M0 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 11 | 395.70433755582576 |
| PSS_8 | Home language | M1 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 13 | 366.6240142862097 |
| PSS_8 | Home language | M2 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 13 | 366.3623573492085 |
| PSS_8 | Home language | M3 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 15 | 366.28180185923657 |
| PSS_8 | Level | M0 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 10 | 414.1289501015439 |
| PSS_8 | Level | M1 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 12 | 382.6354956330433 |
| PSS_8 | Level | M2 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 13 | 382.5535206775744 |
| PSS_8 | Level | M3 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 15 | 382.26574077224734 |
| PSS_8 | Age | M0 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 10 | 412.1306321723416 |
| PSS_8 | Age | M1 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 12 | 381.1854477142195 |
| PSS_8 | Age | M2 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 13 | 381.1810116246237 |
| PSS_8 | Age | M3 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 14 | 381.18098731190736 |
| PSS_8 | Accommodation | M0 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 10 | 414.1289501015439 |
| PSS_8 | Accommodation | M1 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 12 | 382.6354956330433 |
| PSS_8 | Accommodation | M2 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 12 | 382.634975253647 |
| PSS_8 | Accommodation | M3 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 15 | 380.7382210900549 |
| PSS_9 | Gender | M0 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 14 | 429.998109411492 |
| PSS_9 | Gender | M1 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 17 | 396.0550875938818 |
| PSS_9 | Gender | M2 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 16 | 395.3530367045407 |
| PSS_9 | Gender | M3 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 17 | 395.0788333045317 |
| PSS_9 | Home language | M0 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 15 | 406.8769394669503 |
| PSS_9 | Home language | M1 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 16 | 376.48572740262176 |
| PSS_9 | Home language | M2 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 16 | 375.82832749732097 |
| PSS_9 | Home language | M3 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 17 | 375.4432318964012 |
| PSS_9 | Level | M0 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 14 | 429.998109411492 |
| PSS_9 | Level | M1 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 17 | 396.0550875938818 |
| PSS_9 | Level | M2 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 16 | 395.5892436849493 |
| PSS_9 | Level | M3 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 20 | 394.8916583684938 |
| PSS_9 | Age | M0 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 13 | 428.5475881686445 |
| PSS_9 | Age | M1 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 16 | 394.5486039794287 |
| PSS_9 | Age | M2 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 16 | 394.3309058482074 |
| PSS_9 | Age | M3 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 19 | 394.2573680343355 |
| PSS_9 | Accommodation | M0 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 14 | 429.998109411492 |
| PSS_9 | Accommodation | M1 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 17 | 396.0550875938818 |
| PSS_9 | Accommodation | M2 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 17 | 395.57425121952457 |
| PSS_9 | Accommodation | M3 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 19 | 395.53007511655824 |
| PSS_10 | Gender | M0 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 18 | 413.7418960734915 |
| PSS_10 | Gender | M1 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 18 | 361.2092329284352 |
| PSS_10 | Gender | M2 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 18 | 359.56195294408656 |
| PSS_10 | Gender | M3 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 20 | 358.91205064901027 |
| PSS_10 | Home language | M0 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 15 | 393.2594044122674 |
| PSS_10 | Home language | M1 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 17 | 342.2394656204132 |
| PSS_10 | Home language | M2 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 17 | 340.0066527204363 |
| PSS_10 | Home language | M3 | 298 | True | BFGS | 0 | Optimization terminated successfully. | 20 | 339.9358049342489 |
| PSS_10 | Level | M0 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 18 | 413.7418960734915 |
| PSS_10 | Level | M1 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 18 | 361.2092329284352 |
| PSS_10 | Level | M2 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 18 | 360.50824946550455 |
| PSS_10 | Level | M3 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 19 | 360.50129484681474 |
| PSS_10 | Age | M0 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 15 | 412.9534370851554 |
| PSS_10 | Age | M1 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 18 | 360.5069978794776 |
| PSS_10 | Age | M2 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 19 | 359.6618180371275 |
| PSS_10 | Age | M3 | 313 | True | BFGS | 0 | Optimization terminated successfully. | 18 | 359.5395049339233 |
| PSS_10 | Accommodation | M0 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 18 | 413.7418960734915 |
| PSS_10 | Accommodation | M1 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 18 | 361.2092329284352 |
| PSS_10 | Accommodation | M2 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 19 | 361.0168661888509 |
| PSS_10 | Accommodation | M3 | 314 | True | BFGS | 0 | Optimization terminated successfully. | 20 | 360.5078202180522 |

## DIF, flagged items by rest-score band

`dif_flagged_by_rest_score.csv`

| Item | Grouping | Rest_score_band | Men mean | Women mean | Men size | Women size |
| --- | --- | --- | --- | --- | --- | --- |
| PSS_3 | Gender | (-0.001, 10.0] | 1.93 | 2.76 | 90.0 | 34.0 |
| PSS_3 | Gender | (10.0, 11.0] | 2.39 | 3.23 | 31.0 | 13.0 |
| PSS_3 | Gender | (11.0, 14.0] | 2.89 | 2.97 | 61.0 | 38.0 |
| PSS_3 | Gender | (14.0, 20.0] | 3.42 | 3.39 | 24.0 | 23.0 |

## DIF, impact on group differences

`dif_impact.csv`

| Item | Grouping | Score | d_focal_minus_reference | mean_reference | mean_focal |
| --- | --- | --- | --- | --- | --- |
| PSS_3 | Gender | Distress, all items | 0.574 | 13.38 | 15.5 |
| PSS_3 | Gender | Distress, without PSS_3 | 0.5 | 10.93 | 12.47 |

## Convergent validity

`validity.csv`

| Criterion | Score | N | rho | lo | hi | Expected_for_distress |
| --- | --- | --- | --- | --- | --- | --- |
| Stress symptoms | Distress | 314 | 0.523 | 0.434 | 0.611 | positive |
| Stress symptoms | Control | 314 | 0.142 | 0.041 | 0.252 | positive |
| Stress symptoms | Total | 314 | 0.488 | 0.391 | 0.572 | positive |
| Physical exhaustion | Distress | 264 | 0.353 | 0.252 | 0.459 | positive |
| Physical exhaustion | Control | 264 | -0.017 | -0.136 | 0.119 | positive |
| Physical exhaustion | Total | 264 | 0.271 | 0.167 | 0.387 | positive |
| Sleep quality | Distress | 264 | -0.174 | -0.29 | -0.04 | negative |
| Sleep quality | Control | 264 | 0.059 | -0.056 | 0.185 | negative |
| Sleep quality | Total | 264 | -0.129 | -0.254 | -0.003 | negative |
| Mental wellbeing | Distress | 264 | -0.328 | -0.444 | -0.198 | negative |
| Mental wellbeing | Control | 264 | -0.193 | -0.319 | -0.067 | negative |
| Mental wellbeing | Total | 264 | -0.376 | -0.477 | -0.253 | negative |
| Quality-of-life satisfaction | Distress | 264 | -0.215 | -0.342 | -0.088 | negative |
| Quality-of-life satisfaction | Control | 264 | -0.111 | -0.236 | 0.01 | negative |
| Quality-of-life satisfaction | Total | 264 | -0.249 | -0.37 | -0.13 | negative |
| Social support | Distress | 264 | -0.113 | -0.233 | -0.003 | negative |
| Social support | Control | 264 | -0.099 | -0.223 | 0.025 | negative |
| Social support | Total | 264 | -0.131 | -0.25 | -0.001 | negative |

## Incremental validity of the control score

`incremental_validity.csv`

| Criterion | N | beta_distress_alone | beta_distress_alone_lo | beta_distress_alone_hi | beta_distress | beta_distress_lo | beta_distress_hi | beta_control | beta_control_lo | beta_control_hi | R2_distress | R2_distress_lo | R2_distress_hi | R2_both | R2_both_lo | R2_both_hi | dR2_control | dR2_control_lo | dR2_control_hi | partial_rho_control | partial_rho_control_lo | partial_rho_control_hi | p_beta_control | p_partial_rho_control |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Stress symptoms | 314 | 0.5347 | 0.4397 | 0.6146 | 0.5355 | 0.4356 | 0.6165 | 0.1008 | 0.0063 | 0.1978 | 0.2859 | 0.1934 | 0.3777 | 0.296 | 0.207 | 0.3893 | 0.0102 | 0.0002 | 0.0391 | 0.1311 | 0.0139 | 0.2439 | 0.0349 | 0.0204 |
| Physical exhaustion | 264 | 0.404 | 0.2844 | 0.5044 | 0.4036 | 0.2846 | 0.5043 | -0.0346 | -0.1478 | 0.084 | 0.1632 | 0.0809 | 0.2544 | 0.1644 | 0.0854 | 0.2592 | 0.0012 | 0.0 | 0.0215 | -0.0443 | -0.1654 | 0.0822 | 0.5415 | 0.4745 |
| Sleep quality | 264 | -0.1713 | -0.2964 | -0.0245 | -0.1703 | -0.2919 | -0.0285 | 0.0714 | -0.0502 | 0.1902 | 0.0293 | 0.0009 | 0.0878 | 0.0344 | 0.0048 | 0.0997 | 0.0051 | 0.0 | 0.0358 | 0.0722 | -0.0494 | 0.1898 | 0.2414 | 0.2435 |
| Mental wellbeing | 264 | -0.3712 | -0.4767 | -0.2559 | -0.3732 | -0.4867 | -0.2454 | -0.143 | -0.2509 | -0.0414 | 0.1378 | 0.0655 | 0.2273 | 0.1583 | 0.0889 | 0.2491 | 0.0204 | 0.0017 | 0.0624 | -0.1808 | -0.2938 | -0.0633 | 0.0124 | 0.0033 |
| Quality-of-life satisfaction | 264 | -0.2676 | -0.388 | -0.1286 | -0.2686 | -0.3894 | -0.1207 | -0.0772 | -0.2019 | 0.0349 | 0.0716 | 0.0165 | 0.1506 | 0.0776 | 0.0254 | 0.16 | 0.006 | 0.0 | 0.0406 | -0.0986 | -0.2216 | 0.021 | 0.1953 | 0.1106 |
| Social support | 264 | -0.1212 | -0.2466 | -0.0093 | -0.1225 | -0.2464 | -0.0049 | -0.0947 | -0.2243 | 0.0284 | 0.0147 | 0.0002 | 0.0608 | 0.0237 | 0.0032 | 0.0827 | 0.009 | 0.0 | 0.0503 | -0.0922 | -0.2177 | 0.0264 | 0.1229 | 0.1358 |

## Item 3 against the stress-symptom items

`item3_symptom_overlap.csv`

| Item | Symptom sum | SYM_1 (wind down) | SYM_2 (over-react) | SYM_3 (nervous energy) | SYM_4 (impatient when delayed) | SYM_5 (agitated) | SYM_6 (difficult to relax) | SYM_7 (tolerate disturbance) | item3_minus_mean_other_items |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| PSS_1 | 0.284 | 0.15 | 0.282 | 0.25 | 0.242 | 0.212 | 0.108 | 0.112 |  |
| PSS_2 | 0.23 | 0.159 | 0.187 | 0.164 | 0.207 | 0.166 | 0.204 | 0.067 |  |
| PSS_3 | 0.436 | 0.324 | 0.314 | 0.398 | 0.36 | 0.246 | 0.235 | 0.084 | 0.124 [0.034, 0.214] |
| PSS_6 | 0.304 | 0.185 | 0.226 | 0.202 | 0.252 | 0.224 | 0.236 | 0.095 |  |
| PSS_9 | 0.352 | 0.205 | 0.344 | 0.277 | 0.234 | 0.231 | 0.212 | 0.138 |  |
| PSS_10 | 0.387 | 0.166 | 0.31 | 0.402 | 0.268 | 0.183 | 0.154 | 0.194 |  |

## Group differences

`group_differences.csv`

| Grouping | Score | Reference | n_ref | mean_ref | sd_ref | Focal | n_focal | mean_focal | sd_focal | d | lo | hi |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Gender | Distress | Men | 206 | 13.383 | 3.882 | Women | 108 | 15.5 | 3.283 | 0.574 | 0.354 | 0.822 |
| Gender | Control | Men | 206 | 5.612 | 2.618 | Women | 108 | 5.472 | 2.537 | -0.054 | -0.293 | 0.155 |
| Gender | Total | Men | 206 | 18.995 | 4.633 | Women | 108 | 20.972 | 4.246 | 0.439 | 0.215 | 0.677 |
| Home language | Distress | English | 139 | 14.173 | 3.828 | Yoruba | 159 | 13.805 | 3.811 | -0.096 | -0.324 | 0.132 |
| Home language | Control | English | 139 | 5.511 | 2.454 | Yoruba | 159 | 5.572 | 2.741 | 0.024 | -0.215 | 0.241 |
| Home language | Total | English | 139 | 19.683 | 4.595 | Yoruba | 159 | 19.377 | 4.685 | -0.066 | -0.285 | 0.148 |
| Level | Distress | 100-200 level | 136 | 13.897 | 4.03 | 300 level and above | 178 | 14.275 | 3.648 | 0.099 | -0.121 | 0.323 |
| Level | Control | 100-200 level | 136 | 5.412 | 2.687 | 300 level and above | 178 | 5.68 | 2.51 | 0.104 | -0.125 | 0.322 |
| Level | Total | 100-200 level | 136 | 19.309 | 4.715 | 300 level and above | 178 | 19.955 | 4.493 | 0.141 | -0.068 | 0.372 |
| Age | Distress | 16-20 years | 149 | 14.054 | 4.03 | 21 years and over | 164 | 14.165 | 3.636 | 0.029 | -0.183 | 0.242 |
| Age | Control | 16-20 years | 149 | 5.745 | 2.734 | 21 years and over | 164 | 5.378 | 2.435 | -0.142 | -0.379 | 0.064 |
| Age | Total | 16-20 years | 149 | 19.799 | 4.672 | 21 years and over | 164 | 19.543 | 4.541 | -0.056 | -0.275 | 0.169 |
| Accommodation | Distress | Off campus or with family | 237 | 13.949 | 3.898 | On-campus hostel | 77 | 14.61 | 3.532 | 0.173 | -0.06 | 0.433 |
| Accommodation | Control | Off campus or with family | 237 | 5.451 | 2.609 | On-campus hostel | 77 | 5.909 | 2.504 | 0.177 | -0.075 | 0.426 |
| Accommodation | Total | Off campus or with family | 237 | 19.401 | 4.602 | On-campus hostel | 77 | 20.519 | 4.494 | 0.244 | 0.006 | 0.509 |

## Sensitivity analyses

`sensitivity.csv`

| Unnamed: 0 | Full sample | Without PSS_3 | Without 9 flagged respondents |
| --- | --- | --- | --- |
| n | 314.0 | 314.0 | 305.0 |
| mean polychoric between subscales | -0.006 | -0.006 | 0.042 |
| Pearson r, distress with control | -0.008 | -0.008 | 0.092 |
| Distress: alpha | 0.737 | 0.676 | 0.708 |
| Distress: ordinal omega | 0.774 | 0.716 | 0.748 |
| Distress: rho with Symptoms | 0.523 | 0.486 | 0.509 |
| Distress: rho with Physical exhaustion | 0.353 | 0.316 | 0.342 |
| Distress: rho with Sleep quality | -0.174 | -0.164 | -0.149 |
| Distress: rho with Mental wellbeing | -0.328 | -0.308 | -0.311 |
| Distress: rho with Quality-of-life satisfaction | -0.215 | -0.202 | -0.191 |
| Distress: rho with Social support | -0.113 | -0.122 | -0.095 |
| Control: alpha | 0.639 | 0.639 | 0.608 |
| Control: ordinal omega | 0.69 | 0.69 | 0.66 |
| Control: rho with Symptoms | 0.142 | 0.142 | 0.174 |
| Control: rho with Physical exhaustion | -0.017 | -0.017 | 0.01 |
| Control: rho with Sleep quality | 0.059 | 0.059 | 0.024 |
| Control: rho with Mental wellbeing | -0.193 | -0.193 | -0.237 |
| Control: rho with Quality-of-life satisfaction | -0.111 | -0.111 | -0.152 |
| Control: rho with Social support | -0.099 | -0.099 | -0.125 |
| Total: alpha | 0.632 | 0.573 | 0.648 |
| Total: ordinal omega | 0.611 | 0.492 | 0.661 |
| Total: rho with Symptoms | 0.488 | 0.44 | 0.476 |
| Total: rho with Physical exhaustion | 0.271 | 0.219 | 0.27 |
| Total: rho with Sleep quality | -0.129 | -0.101 | -0.116 |
| Total: rho with Mental wellbeing | -0.376 | -0.359 | -0.367 |
| Total: rho with Quality-of-life satisfaction | -0.249 | -0.225 | -0.236 |
| Total: rho with Social support | -0.131 | -0.135 | -0.12 |
| Total: ordinal omega, two-factor | 0.739 | 0.696 | 0.737 |

## Sensitivity: DIF without flagged respondents

`sensitivity_dif_without_flagged_respondents.csv`

| Item | Grouping | p | dR2 | q | Flag |
| --- | --- | --- | --- | --- | --- |
| PSS_1 | Gender | 0.0783 | 0.0149 | 0.4896 | False |
| PSS_1 | Home language | 0.1774 | 0.0107 | 0.6361 | False |
| PSS_1 | Level | 0.5735 | 0.0033 | 0.7796 | False |
| PSS_1 | Age | 0.0541 | 0.0171 | 0.4523 | False |
| PSS_1 | Accommodation | 0.1266 | 0.0122 | 0.5273 | False |
| PSS_2 | Gender | 0.8478 | 0.001 | 0.9307 | False |
| PSS_2 | Home language | 0.0223 | 0.0233 | 0.4523 | False |
| PSS_2 | Level | 0.4731 | 0.0044 | 0.7333 | False |
| PSS_2 | Age | 0.4136 | 0.0052 | 0.7333 | False |
| PSS_2 | Accommodation | 0.4708 | 0.0044 | 0.7333 | False |
| PSS_3 | Gender | 0.0001 | 0.0457 | 0.0055 | True |
| PSS_3 | Home language | 0.8781 | 0.0007 | 0.9307 | False |
| PSS_3 | Level | 0.0687 | 0.0137 | 0.4896 | False |
| PSS_3 | Age | 0.3579 | 0.0053 | 0.7333 | False |
| PSS_3 | Accommodation | 0.7698 | 0.0013 | 0.8747 | False |
| PSS_4 | Gender | 0.2772 | 0.0081 | 0.6929 | False |
| PSS_4 | Home language | 0.6934 | 0.0024 | 0.8457 | False |
| PSS_4 | Level | 0.0403 | 0.0202 | 0.4523 | False |
| PSS_4 | Age | 0.1232 | 0.0133 | 0.5273 | False |
| PSS_4 | Accommodation | 0.0423 | 0.0199 | 0.4523 | False |
| PSS_5 | Gender | 0.2246 | 0.0082 | 0.6546 | False |
| PSS_5 | Home language | 0.4246 | 0.005 | 0.7333 | False |
| PSS_5 | Level | 0.3388 | 0.006 | 0.7333 | False |
| PSS_5 | Age | 0.7442 | 0.0016 | 0.8653 | False |
| PSS_5 | Accommodation | 0.5769 | 0.003 | 0.7796 | False |
| PSS_6 | Gender | 0.2011 | 0.0094 | 0.6546 | False |
| PSS_6 | Home language | 0.2323 | 0.0092 | 0.6546 | False |
| PSS_6 | Level | 0.3096 | 0.0069 | 0.7333 | False |
| PSS_6 | Age | 0.9314 | 0.0004 | 0.9483 | False |
| PSS_6 | Accommodation | 0.4042 | 0.0053 | 0.7333 | False |
| PSS_7 | Gender | 0.0918 | 0.0148 | 0.5097 | False |
| PSS_7 | Home language | 0.3264 | 0.0073 | 0.7333 | False |
| PSS_7 | Level | 0.1781 | 0.0107 | 0.6361 | False |
| PSS_7 | Age | 0.6519 | 0.0027 | 0.8149 | False |
| PSS_7 | Accommodation | 0.9483 | 0.0003 | 0.9483 | False |
| PSS_8 | Gender | 0.5757 | 0.0033 | 0.7796 | False |
| PSS_8 | Home language | 0.7426 | 0.0019 | 0.8653 | False |
| PSS_8 | Level | 0.8718 | 0.0008 | 0.9307 | False |
| PSS_8 | Age | 0.8935 | 0.0007 | 0.9307 | False |
| PSS_8 | Accommodation | 0.2357 | 0.0086 | 0.6546 | False |
| PSS_9 | Gender | 0.4349 | 0.0049 | 0.7333 | False |
| PSS_9 | Home language | 0.387 | 0.006 | 0.7333 | False |
| PSS_9 | Level | 0.2604 | 0.0079 | 0.6853 | False |
| PSS_9 | Age | 0.452 | 0.0047 | 0.7333 | False |
| PSS_9 | Accommodation | 0.6258 | 0.0028 | 0.8046 | False |
| PSS_10 | Gender | 0.1137 | 0.0115 | 0.5273 | False |
| PSS_10 | Home language | 0.0543 | 0.0161 | 0.4523 | False |
| PSS_10 | Level | 0.4839 | 0.0038 | 0.7333 | False |
| PSS_10 | Age | 0.5168 | 0.0035 | 0.76 | False |
| PSS_10 | Accommodation | 0.6276 | 0.0025 | 0.8046 | False |

## Sensitivity: extended form only

`sensitivity_extended_form.csv`

| Unnamed: 0 | Extended form only |
| --- | --- |
| n | 264.0 |
| mean polychoric between subscales | -0.008 |
| Pearson r, distress with control | -0.013 |
| Distress: alpha | 0.744 |
| Distress: ordinal omega | 0.78 |
| Distress: rho with Symptoms | 0.504 |
| Distress: rho with Physical exhaustion | 0.353 |
| Distress: rho with Sleep quality | -0.174 |
| Distress: rho with Mental wellbeing | -0.328 |
| Distress: rho with Quality-of-life satisfaction | -0.215 |
| Distress: rho with Social support | -0.113 |
| Control: alpha | 0.667 |
| Control: ordinal omega | 0.716 |
| Control: rho with Symptoms | 0.153 |
| Control: rho with Physical exhaustion | -0.017 |
| Control: rho with Sleep quality | 0.059 |
| Control: rho with Mental wellbeing | -0.193 |
| Control: rho with Quality-of-life satisfaction | -0.111 |
| Control: rho with Social support | -0.099 |
| Total: alpha | 0.641 |
| Total: ordinal omega | 0.614 |
| Total: rho with Symptoms | 0.473 |
| Total: rho with Physical exhaustion | 0.271 |
| Total: rho with Sleep quality | -0.129 |
| Total: rho with Mental wellbeing | -0.376 |
| Total: rho with Quality-of-life satisfaction | -0.249 |
| Total: rho with Social support | -0.131 |
| Total: ordinal omega, two-factor | 0.752 |

## Sensitivity: DIF, extended form only

`sensitivity_dif_extended_form.csv`

| Item | Grouping | p | dR2 | q | Flag |
| --- | --- | --- | --- | --- | --- |
| PSS_1 | Gender | 0.132 | 0.0129 | 0.5016 | False |
| PSS_1 | Home language | 0.4959 | 0.0047 | 0.7822 | False |
| PSS_1 | Level | 0.7972 | 0.0015 | 0.9059 | False |
| PSS_1 | Age | 0.0439 | 0.0199 | 0.5016 | False |
| PSS_1 | Accommodation | 0.2664 | 0.0085 | 0.5792 | False |
| PSS_2 | Gender | 0.9778 | 0.0001 | 0.98 | False |
| PSS_2 | Home language | 0.0208 | 0.0261 | 0.5016 | False |
| PSS_2 | Level | 0.3395 | 0.0069 | 0.679 | False |
| PSS_2 | Age | 0.4567 | 0.0051 | 0.7611 | False |
| PSS_2 | Accommodation | 0.1239 | 0.0134 | 0.5016 | False |
| PSS_3 | Gender | 0.0018 | 0.0342 | 0.0892 | False |
| PSS_3 | Home language | 0.889 | 0.0007 | 0.926 | False |
| PSS_3 | Level | 0.204 | 0.0088 | 0.5197 | False |
| PSS_3 | Age | 0.5436 | 0.0034 | 0.7822 | False |
| PSS_3 | Accommodation | 0.6981 | 0.002 | 0.8118 | False |
| PSS_4 | Gender | 0.1215 | 0.0147 | 0.5016 | False |
| PSS_4 | Home language | 0.5911 | 0.0039 | 0.7852 | False |
| PSS_4 | Level | 0.2824 | 0.0089 | 0.5883 | False |
| PSS_4 | Age | 0.0329 | 0.0239 | 0.5016 | False |
| PSS_4 | Accommodation | 0.1449 | 0.0135 | 0.5016 | False |
| PSS_5 | Gender | 0.5206 | 0.0039 | 0.7822 | False |
| PSS_5 | Home language | 0.2438 | 0.0087 | 0.5792 | False |
| PSS_5 | Level | 0.5968 | 0.0031 | 0.7852 | False |
| PSS_5 | Age | 0.8754 | 0.0008 | 0.926 | False |
| PSS_5 | Accommodation | 0.3793 | 0.0057 | 0.7024 | False |
| PSS_6 | Gender | 0.6622 | 0.0027 | 0.7952 | False |
| PSS_6 | Home language | 0.1913 | 0.0117 | 0.5197 | False |
| PSS_6 | Level | 0.2079 | 0.0104 | 0.5197 | False |
| PSS_6 | Age | 0.6658 | 0.0027 | 0.7952 | False |
| PSS_6 | Accommodation | 0.5476 | 0.004 | 0.7822 | False |
| PSS_7 | Gender | 0.0715 | 0.0172 | 0.5016 | False |
| PSS_7 | Home language | 0.1505 | 0.0131 | 0.5016 | False |
| PSS_7 | Level | 0.1258 | 0.0136 | 0.5016 | False |
| PSS_7 | Age | 0.6246 | 0.0031 | 0.7952 | False |
| PSS_7 | Accommodation | 0.8795 | 0.0008 | 0.926 | False |
| PSS_8 | Gender | 0.4104 | 0.0058 | 0.7151 | False |
| PSS_8 | Home language | 0.98 | 0.0001 | 0.98 | False |
| PSS_8 | Level | 0.668 | 0.0027 | 0.7952 | False |
| PSS_8 | Age | 0.8222 | 0.0013 | 0.9135 | False |
| PSS_8 | Accommodation | 0.1178 | 0.014 | 0.5016 | False |
| PSS_9 | Gender | 0.1493 | 0.0123 | 0.5016 | False |
| PSS_9 | Home language | 0.1926 | 0.0115 | 0.5197 | False |
| PSS_9 | Level | 0.3687 | 0.0065 | 0.7024 | False |
| PSS_9 | Age | 0.2596 | 0.0088 | 0.5792 | False |
| PSS_9 | Accommodation | 0.1736 | 0.0114 | 0.5197 | False |
| PSS_10 | Gender | 0.1089 | 0.0123 | 0.5016 | False |
| PSS_10 | Home language | 0.0595 | 0.0164 | 0.5016 | False |
| PSS_10 | Level | 0.5861 | 0.003 | 0.7852 | False |
| PSS_10 | Age | 0.5213 | 0.0036 | 0.7822 | False |
| PSS_10 | Accommodation | 0.4148 | 0.0049 | 0.7151 | False |

## Sensitivity: gender DIF in balanced subsamples

`sensitivity_gender_balanced_subsamples.csv`

| Item | median_dR2 | share_p_below_05 | share_dR2_at_least_035 |
| --- | --- | --- | --- |
| PSS_1 | 0.018 | 0.24 | 0.045 |
| PSS_2 | 0.002 | 0.0 | 0.0 |
| PSS_3 | 0.056 | 1.0 | 0.985 |
| PSS_4 | 0.013 | 0.09 | 0.025 |
| PSS_5 | 0.01 | 0.03 | 0.0 |
| PSS_6 | 0.008 | 0.035 | 0.0 |
| PSS_7 | 0.013 | 0.105 | 0.01 |
| PSS_8 | 0.004 | 0.005 | 0.0 |
| PSS_9 | 0.005 | 0.02 | 0.0 |
| PSS_10 | 0.016 | 0.265 | 0.015 |

## R: CFA fit

`r/cfa_fit.csv`

| Model | chisq.scaled | df.scaled | pvalue.scaled | cfi.scaled | tli.scaled | rmsea.scaled | rmsea.ci.lower.scaled | rmsea.ci.upper.scaled | srmr | cfi.robust | tli.robust | rmsea.robust | converged | Admissible |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| M1_one_factor | 458.5739 | 35 | 0.0 | 0.448 | 0.2902 | 0.1966 | 0.1808 | 0.2129 | 0.1297 | 0.5929 | 0.4765 | 0.1577 | True | True |
| M2_two_factor | 94.2534 | 34 | 0.0 | 0.9215 | 0.8961 | 0.0752 | 0.0574 | 0.0935 | 0.0626 | 0.8788 | 0.8396 | 0.0873 | True | True |
| M3_bifactor |  | 25 |  |  |  |  |  |  | 0.0427 |  |  |  | True | False |
| M4_wording | 81.7459 | 31 | 0.0 | 0.9339 | 0.904 | 0.0723 | 0.0534 | 0.0916 | 0.0535 | 0.891 | 0.8417 | 0.0867 | True | True |
| M5_one_factor_RI | 117.6262 | 34 | 0.0 | 0.891 | 0.8557 | 0.0886 | 0.0715 | 0.1064 | 0.064 | 0.8459 | 0.7961 | 0.0984 | True | True |
| M6_two_factor_RI | 87.42 | 33 | 0.0 | 0.9291 | 0.9033 | 0.0726 | 0.0543 | 0.0913 | 0.0566 | 0.8719 | 0.8254 | 0.0911 | True | False |

## R: CFA model comparisons

`r/cfa_comparisons.csv`

| Comparison | dchisq | ddf | p |
| --- | --- | --- | --- |
| M2_two_factor vs M1_one_factor | 115.072 | 1.0 | 7.588e-27 |
| M4_wording vs M1_one_factor | 252.002 | 4.0 | 2.412e-53 |
| M3_bifactor vs M1_one_factor |  |  |  |
| M5_one_factor_RI vs M1_one_factor | 131.389 | 1.0 | 2.035e-30 |

## R: CFA factor correlations

`r/cfa_factor_correlations.csv`

| Model | lhs | op | rhs | est.std | se | pvalue | ci.lower | ci.upper |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| M2_two_factor | Dis | ~~ | Con | -0.0329865171916071 | 0.0737494071242865 | 0.654674057068942 | -0.17753269903639 | 0.111559664653176 |
| M3_bifactor | G | ~~ | Dis | 0.0 | 0.0 |  | 0.0 | 0.0 |
| M3_bifactor | G | ~~ | Con | 0.0 | 0.0 |  | 0.0 | 0.0 |
| M3_bifactor | Dis | ~~ | Con | 0.0 | 0.0 |  | 0.0 | 0.0 |
| M4_wording | G | ~~ | W | 0.0 | 0.0 |  | 0.0 | 0.0 |
| M5_one_factor_RI | G | ~~ | RI | 0.0 | 0.0 |  | 0.0 | 0.0 |
| M6_two_factor_RI | Dis | ~~ | RI | 0.0 | 0.0 |  | 0.0 | 0.0 |
| M6_two_factor_RI | Con | ~~ | RI | 0.0 | 0.0 |  | 0.0 | 0.0 |
| M6_two_factor_RI | Dis | ~~ | Con | 0.753067376062153 | 0.513590611191636 | 0.142572162468869 | -0.253551724671367 | 1.75968647679567 |

## R: CFA standardised loadings

`r/cfa_loadings.csv`

| Model | lhs | op | rhs | est.std | se | pvalue | ci.lower | ci.upper |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| M1_one_factor | G | =~ | PSS_1 | 0.568036943471189 | 0.0479065802349721 | 0.0 | 0.474141771588166 | 0.661932115354213 |
| M1_one_factor | G | =~ | PSS_2 | 0.553803352713735 | 0.0483419731996821 | 0.0 | 0.459054826300757 | 0.648551879126712 |
| M1_one_factor | G | =~ | PSS_3 | 0.712367337424571 | 0.0401360587411438 | 0.0 | 0.633702107810545 | 0.791032567038597 |
| M1_one_factor | G | =~ | PSS_4 | -0.0260123259322909 | 0.089858344106068 | 0.772212954662741 | -0.202131444090591 | 0.150106792226009 |
| M1_one_factor | G | =~ | PSS_5 | -0.104848725329053 | 0.116946836234724 | 0.369958909187482 | -0.334060312455016 | 0.124362861796909 |
| M1_one_factor | G | =~ | PSS_6 | 0.534254097648073 | 0.0591114453170305 | 0.0 | 0.418397793752585 | 0.650110401543562 |
| M1_one_factor | G | =~ | PSS_7 | 0.0931594118785983 | 0.0880582635868558 | 0.29008770333373 | -0.0794316132927739 | 0.265750437049971 |
| M1_one_factor | G | =~ | PSS_8 | -0.110264622548412 | 0.110702994697923 | 0.319230659088195 | -0.32723850513707 | 0.106709260040246 |
| M1_one_factor | G | =~ | PSS_9 | 0.561642031892692 | 0.0481324018099579 | 0.0 | 0.467304257855764 | 0.65597980592962 |
| M1_one_factor | G | =~ | PSS_10 | 0.697028484969271 | 0.0407480697725501 | 0.0 | 0.617163735775548 | 0.776893234162994 |
| M2_two_factor | Dis | =~ | PSS_1 | 0.569427085534544 | 0.0484126961974993 | 0.0 | 0.474539944592967 | 0.664314226476122 |
| M2_two_factor | Dis | =~ | PSS_2 | 0.558327805648061 | 0.0480728567208646 | 0.0 | 0.464106737841212 | 0.652548873454909 |
| M2_two_factor | Dis | =~ | PSS_3 | 0.704086901184197 | 0.0391227655600113 | 0.0 | 0.62740768971097 | 0.780766112657423 |
| M2_two_factor | Dis | =~ | PSS_6 | 0.546410003579385 | 0.052749033969272 | 0.0 | 0.443023796780332 | 0.649796210378438 |
| M2_two_factor | Dis | =~ | PSS_9 | 0.563432225174314 | 0.0482243459414398 | 0.0 | 0.468914243951092 | 0.657950206397537 |
| M2_two_factor | Dis | =~ | PSS_10 | 0.691776657028645 | 0.0414686184933079 | 0.0 | 0.610499658293129 | 0.77305365576416 |
| M2_two_factor | Con | =~ | PSS_4 | 0.488368022876802 | 0.0575040467900784 | 0.0 | 0.375662162202942 | 0.601073883550661 |
| M2_two_factor | Con | =~ | PSS_5 | 0.778380298090482 | 0.0526442299308974 | 0.0 | 0.675199503432077 | 0.881561092748886 |
| M2_two_factor | Con | =~ | PSS_7 | 0.473168667462616 | 0.066431972082082 | 1.0591527654924e-12 | 0.342964394759765 | 0.603372940165467 |
| M2_two_factor | Con | =~ | PSS_8 | 0.644417278925833 | 0.050707305946258 | 0.0 | 0.545032785518114 | 0.743801772333552 |
| M3_bifactor | G | =~ | PSS_1 | 0.599371509292903 | 0.0475489605418292 | 0.0 | 0.506177259128602 | 0.692565759457204 |
| M3_bifactor | G | =~ | PSS_2 | 0.495324862918892 | 0.0545114897782012 | 0.0 | 0.388484306209994 | 0.602165419627789 |
| M3_bifactor | G | =~ | PSS_3 | 0.722239266631505 | 0.0490861631894034 | 0.0 | 0.626032154641018 | 0.818446378621991 |
| M3_bifactor | G | =~ | PSS_4 | -0.0496230542438313 | 0.0669889319339554 | 0.458835957516982 | -0.180918948197189 | 0.0816728397095265 |
| M3_bifactor | G | =~ | PSS_5 | -0.105450448874086 | 0.0544631127114846 | 0.0528455257939013 | -0.212196188274542 | 0.001295290526369 |
| M3_bifactor | G | =~ | PSS_6 | -0.354116129048637 | 0.562489095425624 | 0.528987743664993 | -1.45657449777937 | 0.748342239682101 |
| M3_bifactor | G | =~ | PSS_7 | 0.104973769542292 | 0.0838077961786594 | 0.210368154829918 | -0.059286492591554 | 0.269234031676138 |
| M3_bifactor | G | =~ | PSS_8 | -0.132329031874162 | 0.0505911075188687 | 0.0089055724580999 | -0.231485780549138 | -0.0331722831991859 |
| M3_bifactor | G | =~ | PSS_9 | 0.565175757862971 | 0.0487931428092853 | 0.0 | 0.469542955264252 | 0.66080856046169 |
| M3_bifactor | G | =~ | PSS_10 | 0.695996187130875 | 0.0416924478338059 | 0.0 | 0.6142804909493 | 0.777711883312449 |
| M3_bifactor | Dis | =~ | PSS_1 | 0.0018616133399303 | 0.0009773970055196 | 0.0568237015969251 | -5.40495894854151e-05 | 0.003777276269346 |
| M3_bifactor | Dis | =~ | PSS_2 | 0.0027240668750609 | 0.000489649255043 | 2.64716579767565e-08 | 0.0017643719701195 | 0.0036837617800022 |
| M3_bifactor | Dis | =~ | PSS_3 | 0.0028553052448564 | 0.0009717457484059 | 0.0032999043845032 | 0.0009507185758508 | 0.004759891913862 |
| M3_bifactor | Dis | =~ | PSS_6 | 218.297670134124 | 63.9027728893589 | 0.0006352707684875 | 93.0505367587378 | 343.54480350951 |
| M3_bifactor | Dis | =~ | PSS_9 | 0.0022487506235072 | 0.0008029263804721 | 0.0050992939850058 | 0.0006750438355448 | 0.0038224574114697 |
| M3_bifactor | Dis | =~ | PSS_10 | 0.002857186825331 | 0.0009440091174449 | 0.0024727868486256 | 0.0010069629540613 | 0.0047074106966006 |
| M3_bifactor | Con | =~ | PSS_4 | 0.490030666237399 | 0.0574349293701878 | 0.0 | 0.377460273217229 | 0.602601059257569 |
| M3_bifactor | Con | =~ | PSS_5 | 0.757652311462707 | 0.048195278956844 | 0.0 | 0.663191300482432 | 0.852113322442983 |
| M3_bifactor | Con | =~ | PSS_7 | 0.507940843706977 | 0.0593703975841522 | 0.0 | 0.391577002694215 | 0.624304684719739 |
| M3_bifactor | Con | =~ | PSS_8 | 0.634461331055605 | 0.0511026861510674 | 0.0 | 0.534301906686259 | 0.734620755424951 |
| M4_wording | G | =~ | PSS_1 | 0.566868775084684 | 0.0476817431054373 | 0.0 | 0.473414275877936 | 0.660323274291432 |
| M4_wording | G | =~ | PSS_2 | 0.552658206035138 | 0.0485705805261747 | 0.0 | 0.457461617495633 | 0.647854794574643 |
| M4_wording | G | =~ | PSS_3 | 0.714477767280008 | 0.0394477541203334 | 0.0 | 0.637161589933163 | 0.791793944626853 |
| M4_wording | G | =~ | PSS_4 | -0.0018235246177531 | 0.0578072578836009 | 0.974834978736096 | -0.11512366811463 | 0.111476618879124 |
| M4_wording | G | =~ | PSS_5 | -0.0783231973624487 | 0.0604054016471131 | 0.194759998647954 | -0.196715609062467 | 0.0400692143375693 |
| M4_wording | G | =~ | PSS_6 | 0.539652138550248 | 0.05262914472854 | 0.0 | 0.436500910345164 | 0.642803366755333 |
| M4_wording | G | =~ | PSS_7 | 0.127155715617326 | 0.0577735755169068 | 0.0277408326157362 | 0.0139215883460836 | 0.240389842888568 |
| M4_wording | G | =~ | PSS_8 | -0.0834291790411595 | 0.0596252534188219 | 0.161745351894538 | -0.200292528311124 | 0.0334341702288051 |
| M4_wording | G | =~ | PSS_9 | 0.5600819773731 | 0.0484039936549229 | 0.0 | 0.465211893101546 | 0.654952061644654 |
| M4_wording | G | =~ | PSS_10 | 0.696080503415193 | 0.0412472860992061 | 0.0 | 0.615237308200729 | 0.776923698629657 |
| M4_wording | W | =~ | PSS_4 | 0.491384845581324 | 0.0571162200394064 | 0.0 | 0.379439111371023 | 0.603330579791625 |
| M4_wording | W | =~ | PSS_5 | 0.766048249751754 | 0.0481643647696779 | 0.0 | 0.671647829464935 | 0.860448670038572 |
| M4_wording | W | =~ | PSS_7 | 0.499072196285159 | 0.0596480862767452 | 0.0 | 0.382164095436 | 0.615980297134317 |
| M4_wording | W | =~ | PSS_8 | 0.639213595702779 | 0.0505056977581254 | 0.0 | 0.540224247082788 | 0.738202944322771 |
| M5_one_factor_RI | G | =~ | PSS_1_raw | 0.369550044831487 | 0.0507181962198483 | 3.18411963462495e-13 | 0.270144206879748 | 0.468955882783225 |
| M5_one_factor_RI | G | =~ | PSS_2_raw | 0.371939609180905 | 0.0506381151683787 | 2.05613304160579e-13 | 0.272690727205891 | 0.471188491155918 |
| M5_one_factor_RI | G | =~ | PSS_3_raw | 0.51790906630243 | 0.0497432116896805 | 0.0 | 0.420414162915304 | 0.615403969689555 |
| M5_one_factor_RI | G | =~ | PSS_4_raw | -0.384028353335725 | 0.0556417214616711 | 5.13455944428642e-12 | -0.49308412343841 | -0.274972583233041 |
| M5_one_factor_RI | G | =~ | PSS_5_raw | -0.399417902039366 | 0.061045695737488 | 6.032374599840301e-11 | -0.519065267096033 | -0.2797705369827 |
| M5_one_factor_RI | G | =~ | PSS_6_raw | 0.478226599650645 | 0.0503653637025646 | 0.0 | 0.379512300725357 | 0.576940898575932 |
| M5_one_factor_RI | G | =~ | PSS_7_raw | -0.536684185552859 | 0.0536990651202676 | 0.0 | -0.641932419192055 | -0.431435951913664 |
| M5_one_factor_RI | G | =~ | PSS_8_raw | -0.368647081170921 | 0.0650099074769427 | 1.42274008130272e-08 | -0.49606415846401 | -0.241230003877832 |
| M5_one_factor_RI | G | =~ | PSS_9_raw | 0.363162459347613 | 0.0565515635443722 | 1.34678046492809e-10 | 0.252323431531215 | 0.474001487164011 |
| M5_one_factor_RI | G | =~ | PSS_10_raw | 0.468191691593523 | 0.0540487410246802 | 0.0 | 0.362258105775418 | 0.574125277411629 |
| M5_one_factor_RI | RI | =~ | PSS_1_raw | 0.431617123845816 | 0.0206764279049885 | 0.0 | 0.391092069823099 | 0.472142177868532 |
| M5_one_factor_RI | RI | =~ | PSS_2_raw | 0.431617123845816 | 0.0206764279049885 | 0.0 | 0.391092069823099 | 0.472142177868532 |
| M5_one_factor_RI | RI | =~ | PSS_3_raw | 0.431617123845816 | 0.0206764279049885 | 0.0 | 0.391092069823099 | 0.472142177868532 |
| M5_one_factor_RI | RI | =~ | PSS_4_raw | 0.431617123845816 | 0.0206764279049885 | 0.0 | 0.391092069823099 | 0.472142177868532 |
| M5_one_factor_RI | RI | =~ | PSS_5_raw | 0.431617123845816 | 0.0206764279049885 | 0.0 | 0.391092069823099 | 0.472142177868532 |
| M5_one_factor_RI | RI | =~ | PSS_6_raw | 0.431617123845816 | 0.0206764279049885 | 0.0 | 0.391092069823099 | 0.472142177868532 |
| M5_one_factor_RI | RI | =~ | PSS_7_raw | 0.431617123845816 | 0.0206764279049885 | 0.0 | 0.391092069823099 | 0.472142177868532 |
| M5_one_factor_RI | RI | =~ | PSS_8_raw | 0.431617123845816 | 0.0206764279049885 | 0.0 | 0.391092069823099 | 0.472142177868532 |
| M5_one_factor_RI | RI | =~ | PSS_9_raw | 0.431617123845816 | 0.0206764279049885 | 0.0 | 0.391092069823099 | 0.472142177868532 |
| M5_one_factor_RI | RI | =~ | PSS_10_raw | 0.431617123845816 | 0.0206764279049885 | 0.0 | 0.391092069823099 | 0.472142177868532 |
| M6_two_factor_RI | Dis | =~ | PSS_1_raw | 1.19831815155625 | 1.27523785023661 | 0.347380661380845 | -1.30110210662979 | 3.69773840974228 |
| M6_two_factor_RI | Dis | =~ | PSS_2_raw | 1.19977500710899 | 1.27581058230031 | 0.347011322810653 | -1.3007677852947 | 3.70031779951267 |
| M6_two_factor_RI | Dis | =~ | PSS_3_raw | 1.22916528960335 | 1.20938686047785 | 0.309460796582819 | -1.14118940030921 | 3.59951997951591 |
| M6_two_factor_RI | Dis | =~ | PSS_6_raw | 1.15306773454401 | 1.30510546114618 | 0.376963261234125 | -1.40489196532904 | 3.71102743441706 |
| M6_two_factor_RI | Dis | =~ | PSS_9_raw | 1.19933438630845 | 1.274808810245 | 0.346809669719032 | -1.2992449689461 | 3.697913741563 |
| M6_two_factor_RI | Dis | =~ | PSS_10_raw | 1.24081230915006 | 1.20673095861437 | 0.303835673229202 | -1.12433690876359 | 3.60596152706371 |
| M6_two_factor_RI | Con | =~ | PSS_4_raw | 1.18147471915244 | 1.30200106321243 | 0.364179493836788 | -1.37040047257678 | 3.73334991088165 |
| M6_two_factor_RI | Con | =~ | PSS_5_raw | 1.25447074554199 | 1.1792731636878 | 0.287434698320647 | -1.0568621832207 | 3.56580367430469 |
| M6_two_factor_RI | Con | =~ | PSS_7_raw | 1.1279654935896 | 1.35658700806771 | 0.40570646481665 | -1.53089618411805 | 3.78682717129725 |
| M6_two_factor_RI | Con | =~ | PSS_8_raw | 1.23407151755074 | 1.21672025132594 | 0.310458377750772 | -1.15065635430864 | 3.61879938941011 |
| M6_two_factor_RI | RI | =~ | PSS_1_raw |  |  |  |  |  |
| M6_two_factor_RI | RI | =~ | PSS_2_raw |  |  |  |  |  |
| M6_two_factor_RI | RI | =~ | PSS_3_raw |  |  |  |  |  |
| M6_two_factor_RI | RI | =~ | PSS_4_raw |  |  |  |  |  |
| M6_two_factor_RI | RI | =~ | PSS_5_raw |  |  |  |  |  |
| M6_two_factor_RI | RI | =~ | PSS_6_raw |  |  |  |  |  |
| M6_two_factor_RI | RI | =~ | PSS_7_raw |  |  |  |  |  |
| M6_two_factor_RI | RI | =~ | PSS_8_raw |  |  |  |  |  |
| M6_two_factor_RI | RI | =~ | PSS_9_raw |  |  |  |  |  |
| M6_two_factor_RI | RI | =~ | PSS_10_raw |  |  |  |  |  |

## R: CFA reliability

`r/cfa_reliability.csv`

| Model | Coefficient | Value |
| --- | --- | --- |
| M2_two_factor | omega Dis | 0.778 |
| M2_two_factor | omega Con | 0.693 |
| M3_bifactor | omega hierarchical | 0.268 |
| M3_bifactor | ECV | 0.0 |

## R: CFA local dependence

`r/cfa_local_dependence.csv`

| Model | Item_a | Item_b | residual_r |
| --- | --- | --- | --- |
| M1_one_factor | PSS_4 | PSS_5 | 0.375 |
| M1_one_factor | PSS_1 | PSS_6 | -0.109 |
| M1_one_factor | PSS_2 | PSS_6 | 0.123 |
| M1_one_factor | PSS_4 | PSS_6 | 0.124 |
| M1_one_factor | PSS_4 | PSS_7 | 0.349 |
| M1_one_factor | PSS_5 | PSS_7 | 0.315 |
| M1_one_factor | PSS_4 | PSS_8 | 0.228 |
| M1_one_factor | PSS_5 | PSS_8 | 0.517 |
| M1_one_factor | PSS_6 | PSS_8 | 0.16 |
| M1_one_factor | PSS_7 | PSS_8 | 0.321 |
| M2_two_factor | PSS_1 | PSS_6 | -0.117 |
| M2_two_factor | PSS_2 | PSS_6 | 0.114 |
| M2_two_factor | PSS_2 | PSS_9 | -0.1 |
| M2_two_factor | PSS_6 | PSS_4 | 0.119 |
| M2_two_factor | PSS_3 | PSS_7 | 0.17 |
| M2_two_factor | PSS_10 | PSS_7 | 0.11 |
| M2_two_factor | PSS_4 | PSS_7 | 0.115 |
| M2_two_factor | PSS_6 | PSS_8 | 0.113 |
| M2_two_factor | PSS_10 | PSS_8 | -0.157 |

## R: CFA modification indices (correlated residuals)

`r/cfa_modification_indices.csv`

| lhs | rhs | mi | epc | sepc.all |
| --- | --- | --- | --- | --- |
| PSS_3 | PSS_7 | 13.0974598309138 | 0.176870443370625 | 0.282725685474953 |
| PSS_2 | PSS_6 | 10.0129097050037 | 0.182324262256007 | 0.262404311344148 |
| PSS_10 | PSS_8 | 9.83930435175769 | -0.166940526646587 | -0.302329942571249 |
| PSS_4 | PSS_7 | 7.79785870459971 | 0.185304486806113 | 0.24104043081732 |
| PSS_4 | PSS_8 | 6.58021478327594 | -0.220845165732853 | -0.330961557222131 |
| PSS_1 | PSS_6 | 5.40512325731203 | -0.158000010419378 | -0.229492835173325 |
| PSS_6 | PSS_4 | 5.36567142877247 | 0.121743376568923 | 0.166577859870839 |
| PSS_5 | PSS_7 | 5.30358506780241 | -0.23187413975583 | -0.419250682863283 |
| PSS_5 | PSS_8 | 4.90850419271291 | 0.317193576184878 | 0.660741432759328 |
| PSS_2 | PSS_9 | 4.45778709942689 | -0.139029826405921 | -0.202844470676692 |

## R: factor scores against sum scores

`r/cfa_factor_scores.csv`

| Score | r_factor_score_with_sum | r_between_factor_scores |
| --- | --- | --- |
| Distress | 0.9935 | -0.0669 |
| Control | 0.9632 | -0.0669 |

## R: CFA warnings

`r/cfa_warnings.csv`

| Model | Warning |
| --- | --- |
| M1_one_factor |  |
| M2_two_factor |  |
| M3_bifactor | lavaan->lav_test_sb():  
   could not invert information matrix needed for robust test statistic | lavaan->lav_object_post_check():  
   some estimated ov variances are negative |
| M4_wording |  |
| M5_one_factor_RI |  |
| M6_two_factor_RI | lavaan->lav_object_post_check():  
   some estimated lv variances are negative |

## R: invariance fit

`r/invariance_fit.csv`

| Grouping | n | Model | chisq.scaled | df.scaled | pvalue.scaled | cfi.scaled | tli.scaled | rmsea.scaled | rmsea.ci.lower.scaled | rmsea.ci.upper.scaled | srmr | cfi.robust | tli.robust | rmsea.robust | converged |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Gender | 314 | configural | 136.3069 | 68 | 0 | 0.9036 | 0.8725 | 0.0802 | 0.0605 | 0.0997 | 0.0798 | 0.8187 | 0.76 | 0.0959 | True |
| Gender | 314 | thresholds | 152.7102 | 84 | 0 | 0.9031 | 0.8962 | 0.0724 | 0.0538 | 0.0905 | 0.0798 |  |  |  | True |
| Gender | 314 | metric | 159.9936 | 92 | 0 | 0.9041 | 0.9062 | 0.0688 | 0.0506 | 0.0864 | 0.0823 |  |  |  | True |
| Gender | 314 | scalar | 170.0231 | 100 | 0 | 0.9012 | 0.9111 | 0.067 | 0.0493 | 0.084 | 0.0827 |  |  |  | True |
| Home language | 298 | configural | 174.2489 | 68 | 0 | 0.8637 | 0.8197 | 0.1027 | 0.084 | 0.1217 | 0.0918 | 0.8002 | 0.7355 | 0.1103 | True |
| Home language | 298 | thresholds | 193.0711 | 86 | 0 | 0.8627 | 0.8563 | 0.0917 | 0.0745 | 0.109 | 0.0918 |  |  |  | True |
| Home language | 298 | metric | 201.3477 | 94 | 0 | 0.8623 | 0.8682 | 0.0878 | 0.0711 | 0.1046 | 0.0941 |  |  |  | True |
| Home language | 298 | scalar | 216.1307 | 102 | 0 | 0.8536 | 0.8709 | 0.087 | 0.0708 | 0.1031 | 0.0942 |  |  |  | True |

## R: invariance tests

`r/invariance_tests.csv`

| Grouping | Comparison | LRT_p | dCFI | dRMSEA | LRT_support | Fit_index_support | Criteria_disagree | Decision |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Gender | configural -> thresholds | 0.75900937204821 | -0.0005689722989772 | -0.0078328360130417 | True | True | False | Supported by both |
| Gender | thresholds -> metric | 0.187213525688077 | 0.0010108337315755 | -0.0035816702652951 | True | True | False | Supported by both |
| Gender | metric -> scalar | 0.114639097567058 | -0.0028628144718961 | -0.00183256904172 | True | True | False | Supported by both |
| Home language | configural -> thresholds | 0.836616234282351 | -0.001054367323396 | -0.0110305252430285 | True | True | False | Supported by both |
| Home language | thresholds -> metric | 0.101147937631899 | -0.0003546654108244 | -0.003876450963365 | True | True | False | Supported by both |
| Home language | metric -> scalar | 0.0223748358311065 | -0.0086983640413058 | -0.0008917186002961 | False | True | True | Mixed evidence |

## R: invariance diagnostics

`r/invariance_diagnostics.csv`

| Grouping | Step | n | converged | admissible | vcov_warning | min_vcov_eigen | min_latent_eigen | min_variance | issue |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Gender | configural | 314 | True | True | False | 0.0016276292018136 | 0.94790720557146 | 1.0 |  |
| Gender | thresholds | 314 | True | True | True | -6.232738590937799e-17 | 0.947906120199832 | 0.384076362096235 |  |
| Gender | metric | 314 | True | True | True | -9.66477399338045e-17 | 0.587765730677857 | 0.504387701611735 |  |
| Gender | scalar | 314 | True | True | True | -6.25311943845101e-17 | 0.582634271686298 | 0.516314457987096 |  |
| Home language | configural | 298 | True | True | True | -1.0950441942117101e-17 | 0.87698096414759 | 1.0 |  |
| Home language | thresholds | 298 | True | True | True | -1.0882806498855799e-16 | 0.876980873917041 | 0.579563571874604 |  |
| Home language | metric | 298 | True | True | True | -2.65047170405884e-16 | 0.64198901593326 | 0.657350549018389 |  |
| Home language | scalar | 298 | True | True | True | -2.25525286611385e-16 | 0.649030379299869 | 0.66499391309045 |  |

## R: invariance, released constraints

`r/invariance_released.csv`

(empty)

## R: invariance, latent means

`r/invariance_latent_means.csv`

| Grouping | Focal_group | lhs | est | se | z | pvalue |
| --- | --- | --- | --- | --- | --- | --- |
| Gender | Women | Dis | 0.651597484654207 | 0.131105110228896 | 4.9700387995295 | 6.69395051167143e-07 |
| Gender | Women | Con | -0.0787470104152528 | 0.14875644804162 | -0.529368719487174 | 0.596549693143379 |

## R: invariance, merged categories

`r/invariance_collapsing.csv`

| Grouping | Item | Merged | Into |
| --- | --- | --- | --- |
| Gender | PSS_3 | 0 | 1 |
| Gender | PSS_4 | 4 | 3 |
| Gender | PSS_5 | 4 | 3 |
| Gender | PSS_10 | 0 | 1 |
| Home language | PSS_4 | 4 | 3 |
| Home language | PSS_7 | 4 | 3 |

## R: invariance warnings

`r/invariance_warnings.csv`

| Model | Warning |
| --- | --- |
| Gender / configural |  |
| Gender / thresholds |  |
| Gender / metric |  |
| Gender / scalar |  |
| Home language / configural | lavaan->lav_model_vcov():  
   The variance-covariance matrix of the estimated parameters (vcov) does not 
   appear to be positive definite! The smallest eigenvalue (= 9.367100e-17) 
   is close to zero. This may be a symptom that the model is not identified. |
| Home language / thresholds |  |
| Home language / metric |  |
| Home language / scalar |  |

## R: home-language sensitivity, model status

`r/home_language_sensitivity/model_status.csv`

| Variant | Step | N | English | Yoruba | ID_fac | Converged | Error | Warnings |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| baseline | configural | 298 | 139 | 159 | std.lv | True |  | lavaan->lav_model_vcov():  
   The variance-covariance matrix of the estimated parameters (vcov) does not 
   appear to be positive definite! The smallest eigenvalue (= 9.367100e-17) 
   is close to zero. This may be a symptom that the model is not identified. |
| baseline | thresholds | 298 | 139 | 159 | std.lv | True |  |  |
| baseline | metric | 298 | 139 | 159 | std.lv | True |  |  |
| baseline | scalar | 298 | 139 | 159 | std.lv | True |  |  |
| alternative_factor_ID | configural | 298 | 139 | 159 | UL | True |  | For factors measured only by categorical indicators, constraints on intercepts are insufficient to identify latent means when the intercepts are already fixed to zero in order to identify latent item scales.  To preventunderidentified models, it is recommended to instead set ID.fac = "std.lv". | lavaan->lav_model_vcov():  
   The variance-covariance matrix of the estimated parameters (vcov) does not 
   appear to be positive definite! The smallest eigenvalue (= -3.447298e+06) 
   is smaller than zero. This may be a symptom that the model is not 
   identified. | lavaan->lav_test_sb():  
   could not invert information matrix needed for robust test statistic |
| alternative_factor_ID | thresholds | 298 | 139 | 159 | UL | True |  | For factors measured only by categorical indicators, constraints on intercepts are insufficient to identify latent means when the intercepts are already fixed to zero in order to identify latent item scales.  To preventunderidentified models, it is recommended to instead set ID.fac = "std.lv". | lavaan->lav_model_vcov():  
   The variance-covariance matrix of the estimated parameters (vcov) does not 
   appear to be positive definite! The smallest eigenvalue (= -1.143351e+03) 
   is smaller than zero. This may be a symptom that the model is not 
   identified. |
| alternative_factor_ID | metric | 298 | 139 | 159 | UL | True |  | For factors measured only by categorical indicators, constraints on intercepts are insufficient to identify latent means when the intercepts are already fixed to zero in order to identify latent item scales.  To preventunderidentified models, it is recommended to instead set ID.fac = "std.lv". | lavaan->lav_model_vcov():  
   The variance-covariance matrix of the estimated parameters (vcov) does not 
   appear to be positive definite! The smallest eigenvalue (= -8.544295e-03) 
   is smaller than zero. This may be a symptom that the model is not 
   identified. |
| alternative_factor_ID | scalar | 298 | 139 | 159 | UL | True |  | For factors measured only by categorical indicators, constraints on intercepts are insufficient to identify latent means when the intercepts are already fixed to zero in order to identify latent item scales.  To preventunderidentified models, it is recommended to instead set ID.fac = "std.lv". |
| collapse_upper_control | configural | 298 | 139 | 159 | std.lv | True |  |  |
| collapse_upper_control | thresholds | 298 | 139 | 159 | std.lv | True |  |  |
| collapse_upper_control | metric | 298 | 139 | 159 | std.lv | True |  |  |
| collapse_upper_control | scalar | 298 | 139 | 159 | std.lv | True |  |  |
| exclude_PSS_7 | configural | 298 | 139 | 159 | std.lv | True |  | lavaan->lav_model_vcov():  
   The variance-covariance matrix of the estimated parameters (vcov) does not 
   appear to be positive definite! The smallest eigenvalue (= -1.829869e+03) 
   is smaller than zero. This may be a symptom that the model is not 
   identified. | lavaan->lav_test_sb():  
   could not invert information matrix needed for robust test statistic |
| exclude_PSS_7 | thresholds | 298 | 139 | 159 | std.lv | False |  | lavaan->lav_step11_estoptim():  
   the optimizer warns that a solution has NOT been found! |
| exclude_PSS_7 | metric | 298 | 139 | 159 | std.lv | True |  |  |
| exclude_PSS_7 | scalar | 298 | 139 | 159 | std.lv | True |  |  |

## R: home-language sensitivity, fit

`r/home_language_sensitivity/fit_comparison.csv`

| Variant | Step | N | CFI_scaled | RMSEA_scaled | SRMR | Chisq_scaled | DF |
| --- | --- | --- | --- | --- | --- | --- | --- |
| baseline | configural | 298 | 0.863749445239966 | 0.102748850451541 | 0.0918273414312032 | 174.248931572354 | 68 |
| baseline | thresholds | 298 | 0.86269507791657 | 0.0917183252085121 | 0.0918273400165586 | 193.071133007004 | 86 |
| baseline | metric | 298 | 0.862340412505746 | 0.0878418742451471 | 0.0941208228381904 | 201.347703043964 | 94 |
| baseline | scalar | 298 | 0.85364204846444 | 0.086950155644851 | 0.0942142217187179 | 216.130735138357 | 102 |
| alternative_factor_ID | configural | 298 |  |  | 0.0918273598370727 |  | 64 |
| alternative_factor_ID | thresholds | 298 | 0.865926220013114 | 0.0928169491240798 | 0.0918273569714563 | 186.551470638504 | 82 |
| alternative_factor_ID | metric | 298 | 0.865301167272708 | 0.0888020414611742 | 0.0941208695765365 | 195.038890201392 | 90 |
| alternative_factor_ID | scalar | 298 | 0.855084001329975 | 0.0873816931347385 | 0.0942142614551816 | 213.006292367385 | 100 |
| collapse_upper_control | configural | 298 | 0.868418195914118 | 0.0985706899692512 | 0.0899466337810457 | 165.783644789087 | 68 |
| collapse_upper_control | thresholds | 298 | 0.86574572673724 | 0.0895836494143748 | 0.0899466222989596 | 183.769662373487 | 84 |
| collapse_upper_control | metric | 298 | 0.866397941100234 | 0.0853919628216936 | 0.0923984003783924 | 191.284976074797 | 92 |
| collapse_upper_control | scalar | 298 | 0.856698550378279 | 0.0848261246597472 | 0.0925154681288402 | 206.492977086906 | 100 |
| exclude_PSS_7 | configural | 298 |  |  | 0.0752620541746556 |  | 52 |
| exclude_PSS_7 | metric | 298 | 0.923283499629241 | 0.070675848339306 | 0.0780799502017198 | 132.18460965683 | 76 |
| exclude_PSS_7 | scalar | 298 | 0.9099109200258 | 0.0732875940309091 | 0.0781468192704629 | 148.978241554702 | 83 |

## R: home-language sensitivity, comparisons

`r/home_language_sensitivity/invariance_comparisons.csv`

| Variant | Comparison | LRT_p | dCFI | dRMSEA | LRT_support | Index_support |
| --- | --- | --- | --- | --- | --- | --- |
| baseline | configural to thresholds | 0.836616234282351 | -0.001054367323396 | -0.0110305252430285 | True | True |
| baseline | thresholds to metric | 0.101147937631899 | -0.0003546654108244 | -0.003876450963365 | True | True |
| baseline | metric to scalar | 0.0223748358311065 | -0.0086983640413058 | -0.0008917186002961 | False | True |
| alternative_factor_ID | configural to thresholds |  |  |  |  |  |
| alternative_factor_ID | thresholds to metric | 0.101147883456164 | -0.0006250527404056 | -0.0040149076629055 | True | True |
| alternative_factor_ID | metric to scalar | 0.0210008937761754 | -0.0102171659427333 | -0.0014203483264356 | False | False |
| collapse_upper_control | configural to thresholds | 0.733768243785724 | -0.0026724691768778 | -0.0089870405548764 | True | True |
| collapse_upper_control | thresholds to metric | 0.12449253629548 | 0.0006522143629938 | -0.0041916865926811 | True | True |
| collapse_upper_control | metric to scalar | 0.0222668818651862 | -0.0096993907219548 | -0.0005658381619464 | False | True |
| exclude_PSS_7 | metric to scalar | 0.0156621984145686 | -0.0133725796034413 | 0.002611745691603 | False | False |

## R: home-language sensitivity, matrix eigenvalues

`r/home_language_sensitivity/matrix_eigenvalues.csv`

| Variant | Step | Matrix | MinEigen | MaxEigen | N_near_zero | N_material_negative |
| --- | --- | --- | --- | --- | --- | --- |
| baseline | configural | vcov | -1.0950441942117101e-17 | 2.44905212265931 | 1 | 0 |
| baseline | configural | information | 0.0009500616090888 | 2.35086155788052 | 0 | 0 |
| baseline | thresholds | vcov | -1.0882806498855799e-16 | 0.801335170336376 | 38 | 0 |
| baseline | thresholds | information | -1.85895281570174e-16 | 2.35086088218026 | 20 | 0 |
| baseline | metric | vcov | -2.65047170405884e-16 | 0.965472208228735 | 48 | 0 |
| baseline | metric | information | -4.00134142704562e-16 | 2.48514675256659 | 22 | 0 |
| baseline | scalar | vcov | -2.25525286611385e-16 | 1.03110043476894 | 48 | 0 |
| baseline | scalar | information | -2.91498763279239e-16 | 2.44711167666612 | 14 | 0 |
| alternative_factor_ID | configural | vcov | -1169.47173113444 | 19262235751.1015 | 0 | 25 |
| alternative_factor_ID | configural | information | -2.28102296084183e-17 | 17.0561435033849 | 4 | 0 |
| alternative_factor_ID | thresholds | vcov | -456.988980376567 | 7507843893.20998 | 0 | 29 |
| alternative_factor_ID | thresholds | information | -4.97548920533683e-16 | 17.0554569793793 | 24 | 0 |
| alternative_factor_ID | metric | vcov | -3111.46339616028 | 47443581975.9149 | 0 | 38 |
| alternative_factor_ID | metric | information | -4.1576225684157297e-16 | 10.8246713968665 | 24 | 0 |
| alternative_factor_ID | scalar | vcov | -3.41835627931338 | 1537120220.5471 | 4 | 25 |
| alternative_factor_ID | scalar | information | -3.29509900108592e-16 | 10.5543304563735 | 14 | 0 |
| collapse_upper_control | configural | vcov | 0.001405426603088 | 1.50507605860809 | 0 | 0 |
| collapse_upper_control | configural | information | 0.0034191454649756 | 1.99132288253529 | 0 | 0 |
| collapse_upper_control | thresholds | vcov | -8.73254728976665e-17 | 0.495439066005502 | 36 | 0 |
| collapse_upper_control | thresholds | information | -2.47095205092433e-16 | 1.99132695035301 | 20 | 0 |
| collapse_upper_control | metric | vcov | -8.98915188741294e-17 | 0.477449006843952 | 46 | 0 |
| collapse_upper_control | metric | information | -4.0703348858103003e-16 | 2.14156560959924 | 22 | 0 |
| collapse_upper_control | scalar | vcov | -9.801286890331781e-17 | 0.516231399304818 | 46 | 0 |
| collapse_upper_control | scalar | information | -2.05192771299339e-16 | 2.10615691112768 | 14 | 0 |
| exclude_PSS_7 | configural | vcov | -1.24244640991753e-17 | 1243943091376.35 | 1 | 0 |
| exclude_PSS_7 | configural | information | 1.01886785470774e-16 | 2.23817031817648 | 1 | 0 |
| exclude_PSS_7 | metric | vcov | -3.21277430667676e-15 | 29.0202825186306 | 44 | 0 |
| exclude_PSS_7 | metric | information | -2.83991201588289e-16 | 2.23862140473788 | 20 | 0 |
| exclude_PSS_7 | scalar | vcov | -5.2444787512139605e-15 | 38.6821970118829 | 44 | 0 |
| exclude_PSS_7 | scalar | information | -1.96019106270203e-16 | 2.22497728543807 | 13 | 0 |

## R: home-language sensitivity, loadings

`r/home_language_sensitivity/factor_loadings.csv`

| lhs | rhs | group | est | se | std.all | Variant | Step |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Dis | PSS_1 | 1 | 0.653120919028312 | 0.125823671242815 | 0.546823936910862 | baseline | configural |
| Dis | PSS_2 | 1 | 0.622986789150195 | 0.106079962986506 | 0.528769624094035 | baseline | configural |
| Dis | PSS_3 | 1 | 0.915497127733952 | 0.126104542025266 | 0.675255740474676 | baseline | configural |
| Dis | PSS_6 | 1 | 0.757661881469652 | 0.135714534566581 | 0.603901301626538 | baseline | configural |
| Dis | PSS_9 | 1 | 0.861035497817424 | 0.13240095282035 | 0.652490232573636 | baseline | configural |
| Dis | PSS_10 | 1 | 0.911434281072577 | 0.148640714814168 | 0.673620494707706 | baseline | configural |
| Con | PSS_4 | 1 | 0.568441808787149 | 0.12392774289781 | 0.494180262953094 | baseline | configural |
| Con | PSS_5 | 1 | 1.26663658076066 | 0.265664780101055 | 0.784875607396863 | baseline | configural |
| Con | PSS_7 | 1 | 0.675786683940966 | 0.133353052345051 | 0.559920556313308 | baseline | configural |
| Con | PSS_8 | 1 | 0.916908561469356 | 0.173323724494374 | 0.675821506028602 | baseline | configural |
| Dis | PSS_1 | 2 | 0.780014003925267 | 0.124447409142356 | 0.61503866391079 | baseline | configural |
| Dis | PSS_2 | 2 | 0.807529919337364 | 0.154450917325713 | 0.628260644872357 | baseline | configural |
| Dis | PSS_3 | 2 | 1.06925474606547 | 0.20545009714773 | 0.730363608948177 | baseline | configural |
| Dis | PSS_6 | 2 | 0.508763740658326 | 0.116544001163134 | 0.453451445677335 | baseline | configural |
| Dis | PSS_9 | 2 | 0.502804874243175 | 0.106990315707986 | 0.449217222509087 | baseline | configural |
| Dis | PSS_10 | 2 | 1.11014716179619 | 0.186564763714255 | 0.743005360233669 | baseline | configural |
| Con | PSS_4 | 2 | 0.538570709809507 | 0.137206792245137 | 0.474174334705716 | baseline | configural |
| Con | PSS_5 | 2 | 1.44009404677154 | 0.579938383227258 | 0.821387417631626 | baseline | configural |
| Con | PSS_7 | 2 | 0.263837796226736 | 0.167301702849936 | 0.25510807506562 | baseline | configural |
| Con | PSS_8 | 2 | 0.741097665621273 | 0.193339663626827 | 0.595412697331748 | baseline | configural |
| Dis | PSS_1 | 1 | 0.653120734350857 | 0.125823582439678 | 0.546823828524234 | baseline | thresholds |
| Dis | PSS_2 | 1 | 0.622985180852913 | 0.106079286781689 | 0.528768640694991 | baseline | thresholds |
| Dis | PSS_3 | 1 | 0.915494846747689 | 0.126103319598708 | 0.67525482518765 | baseline | thresholds |
| Dis | PSS_6 | 1 | 0.757662504324295 | 0.135714887619145 | 0.603901617023927 | baseline | thresholds |
| Dis | PSS_9 | 1 | 0.861028314438714 | 0.132397942568908 | 0.652487106566591 | baseline | thresholds |
| Dis | PSS_10 | 1 | 0.911443571684619 | 0.148645349733814 | 0.673624245397182 | baseline | thresholds |
| Con | PSS_4 | 1 | 0.568439520326594 | 0.123927394004678 | 0.494178759318802 | baseline | thresholds |
| Con | PSS_5 | 1 | 1.26663717098939 | 0.265665905625649 | 0.784875747829023 | baseline | thresholds |
| Con | PSS_7 | 1 | 0.675783845850851 | 0.133351854652261 | 0.559918942038814 | baseline | thresholds |
| Con | PSS_8 | 1 | 0.916914694409731 | 0.173327666019851 | 0.675823961781651 | baseline | thresholds |
| Dis | PSS_1 | 2 | 0.894879344095301 | 0.145262976238551 | 0.615037381126607 | baseline | thresholds |
| Dis | PSS_2 | 2 | 0.720110848395065 | 0.126216673210999 | 0.628262258598289 | baseline | thresholds |
| Dis | PSS_3 | 2 | 0.945619641045422 | 0.146776013223839 | 0.730363878092985 | baseline | thresholds |
| Dis | PSS_6 | 2 | 0.520166762977825 | 0.116616869665465 | 0.453450467346564 | baseline | thresholds |
| Dis | PSS_9 | 2 | 0.697814333982717 | 0.15415503615135 | 0.449216544908816 | baseline | thresholds |
| Dis | PSS_10 | 2 | 0.924556876453513 | 0.143116632072026 | 0.743005678106353 | baseline | thresholds |
| Con | PSS_4 | 2 | 0.558673712530101 | 0.14136818296878 | 0.474176334745044 | baseline | thresholds |
| Con | PSS_5 | 2 | 1.09632258095828 | 0.227707780324142 | 0.821385549700636 | baseline | thresholds |
| Con | PSS_7 | 2 | 0.291694153511373 | 0.180194903462586 | 0.255108035561712 | baseline | thresholds |
| Con | PSS_8 | 2 | 0.783436660846909 | 0.172378083778313 | 0.595411467087315 | baseline | thresholds |
| Dis | PSS_1 | 1 | 0.778910442635774 | 0.11464113691869 | 0.614497230368219 | baseline | metric |
| Dis | PSS_2 | 1 | 0.663613902454362 | 0.0974552023211364 | 0.552937978195779 | baseline | metric |
| Dis | PSS_3 | 1 | 0.930682693089042 | 0.114041086582943 | 0.681280571505619 | baseline | metric |
| Dis | PSS_6 | 1 | 0.63935291599127 | 0.104411399172319 | 0.538666877057883 | baseline | metric |
| Dis | PSS_9 | 1 | 0.794735916554083 | 0.112503796314212 | 0.622178935057063 | baseline | metric |
| Dis | PSS_10 | 1 | 0.921581519200409 | 0.129287398377432 | 0.677686142115422 | baseline | metric |
| Con | PSS_4 | 1 | 0.614967200780009 | 0.113025885210691 | 0.523839505568525 | baseline | metric |
| Con | PSS_5 | 1 | 1.33217920847512 | 0.278763046632522 | 0.799750501745779 | baseline | metric |
| Con | PSS_7 | 1 | 0.567759082580926 | 0.1258959412658 | 0.493731480596331 | baseline | metric |
| Con | PSS_8 | 1 | 0.939855732937365 | 0.164299855785464 | 0.684854196320298 | baseline | metric |
| Dis | PSS_1 | 2 | 0.778910442635774 | 0.11464113691869 | 0.553746032037609 | baseline | metric |
| Dis | PSS_2 | 2 | 0.663613902454362 | 0.0974552023211364 | 0.599261085088097 | baseline | metric |
| Dis | PSS_3 | 2 | 0.930682693089042 | 0.114041086582943 | 0.723445113392991 | baseline | metric |
| Dis | PSS_6 | 2 | 0.63935291599127 | 0.104411399172319 | 0.534215776873701 | baseline | metric |
| Dis | PSS_9 | 2 | 0.794735916554083 | 0.112503796314212 | 0.496884039693147 | baseline | metric |
| Dis | PSS_10 | 2 | 0.921581519200409 | 0.129287398377432 | 0.742873086210552 | baseline | metric |
| Con | PSS_4 | 2 | 0.614967200780009 | 0.113025885210691 | 0.446951292032247 | baseline | metric |
| Con | PSS_5 | 2 | 1.33217920847512 | 0.278763046632522 | 0.791600057700446 | baseline | metric |
| Con | PSS_7 | 2 | 0.567759082580926 | 0.1258959412658 | 0.380000914469513 | baseline | metric |
| Con | PSS_8 | 2 | 0.939855732937365 | 0.164299855785464 | 0.583726733723652 | baseline | metric |
| Dis | PSS_1 | 1 | 0.777827847315792 | 0.114670979628927 | 0.613965238176873 | baseline | scalar |
| Dis | PSS_2 | 1 | 0.66745151991308 | 0.099546684876052 | 0.555152053420488 | baseline | scalar |
| Dis | PSS_3 | 1 | 0.930442916286077 | 0.114335513518483 | 0.681186499984846 | baseline | scalar |
| Dis | PSS_6 | 1 | 0.64219172403076 | 0.105171796346547 | 0.540361352783826 | baseline | scalar |
| Dis | PSS_9 | 1 | 0.792164882754726 | 0.112622122014952 | 0.620942984653219 | baseline | scalar |
| Dis | PSS_10 | 1 | 0.917770879404283 | 0.131734575705232 | 0.676166574722187 | baseline | scalar |
| Con | PSS_4 | 1 | 0.618841436543134 | 0.114079223704765 | 0.52622785671133 | baseline | scalar |
| Con | PSS_5 | 1 | 1.33362080267356 | 0.285676898404298 | 0.800062080527561 | baseline | scalar |
| Con | PSS_7 | 1 | 0.566312028218478 | 0.125287248402932 | 0.492778970340653 | baseline | scalar |
| Con | PSS_8 | 1 | 0.936300418176147 | 0.165350201879908 | 0.683474939717872 | baseline | scalar |
| Dis | PSS_1 | 2 | 0.777827847315793 | 0.114670979628927 | 0.553837411231612 | baseline | scalar |
| Dis | PSS_2 | 2 | 0.66745151991308 | 0.099546684876052 | 0.608294844284762 | baseline | scalar |
| Dis | PSS_3 | 2 | 0.930442916286077 | 0.114335513518483 | 0.721984256118651 | baseline | scalar |
| Dis | PSS_6 | 2 | 0.64219172403076 | 0.105171796346547 | 0.537824440030063 | baseline | scalar |
| Dis | PSS_9 | 2 | 0.792164882754726 | 0.112622122014952 | 0.493693923962526 | baseline | scalar |
| Dis | PSS_10 | 2 | 0.917770879404283 | 0.131734575705232 | 0.735383183914459 | baseline | scalar |
| Con | PSS_4 | 2 | 0.618841436543134 | 0.114079223704765 | 0.442552920034332 | baseline | scalar |
| Con | PSS_5 | 2 | 1.33362080267356 | 0.285676898404298 | 0.790758848034066 | baseline | scalar |
| Con | PSS_7 | 2 | 0.566312028218478 | 0.125287248402932 | 0.380953796520846 | baseline | scalar |
| Con | PSS_8 | 2 | 0.936300418176147 | 0.165350201879908 | 0.586385734157961 | baseline | scalar |
| Dis | PSS_1 | 1 | 1.0 | 0.0 | 0.546825172582373 | alternative_factor_ID | configural |
| Dis | PSS_2 | 1 | 0.953860744054083 | 0.22404054564233 | 0.528770617657067 | alternative_factor_ID | configural |
| Dis | PSS_3 | 1 | 1.40170987623046 | 0.32284293460425 | 0.675252476565794 | alternative_factor_ID | configural |
| Dis | PSS_6 | 1 | 1.16005620646678 | 0.314654108631729 | 0.603900054245205 | alternative_factor_ID | configural |
| Dis | PSS_9 | 1 | 1.31834332514413 | 0.229989982026311 | 0.652492357057728 | alternative_factor_ID | configural |
| Dis | PSS_10 | 1 | 1.39549747038925 | 0.292307459960967 | 0.67361938346033 | alternative_factor_ID | configural |
| Con | PSS_4 | 1 | 1.0 | 0.0 | 0.494173123642508 | alternative_factor_ID | configural |
| Con | PSS_5 | 1 | 2.22827483247587 | 0.492991435979314 | 0.784871749071536 | alternative_factor_ID | configural |
| Con | PSS_7 | 1 | 1.18886001604473 | 0.259220687010115 | 0.559919496236928 | alternative_factor_ID | configural |
| Con | PSS_8 | 1 | 1.61310225368962 | 0.484435824770999 | 0.675832987482245 | alternative_factor_ID | configural |
| Dis | PSS_1 | 2 | 1.0 | 0.0 | 0.615041136684945 | alternative_factor_ID | configural |
| Dis | PSS_2 | 2 | 1.03526610381697 | 0.21089812526998 | 0.628259402330268 | alternative_factor_ID | configural |
| Dis | PSS_3 | 2 | 1.37080224162829 | 0.212454957622195 | 0.730362689041527 | alternative_factor_ID | configural |
| Dis | PSS_6 | 2 | 0.652246302430707 | 0.120845997809884 | 0.45345201156641 | alternative_factor_ID | configural |
| Dis | PSS_9 | 2 | 0.644604901578111 | 0.153913991133239 | 0.449216671581534 | alternative_factor_ID | configural |
| Dis | PSS_10 | 2 | 1.42322497992695 | 0.224407548246637 | 0.743003990797597 | alternative_factor_ID | configural |
| Con | PSS_4 | 2 | 1.0 | 0.0 | 0.474179031252251 | alternative_factor_ID | configural |
| Con | PSS_5 | 2 | 2.67384176560227 | 0.193358170425352 | 0.821383189031075 | alternative_factor_ID | configural |
| Con | PSS_7 | 2 | 0.489879245308107 | 0.265633695204021 | 0.255108244863683 | alternative_factor_ID | configural |
| Con | PSS_8 | 2 | 1.37602670502755 | 0.508177883196227 | 0.595412429218085 | alternative_factor_ID | configural |
| Dis | PSS_1 | 1 | 1.0 | 0.0 | 0.546825926364894 | alternative_factor_ID | thresholds |
| Dis | PSS_2 | 1 | 0.953854328989162 | 0.226123223129857 | 0.528768804860713 | alternative_factor_ID | thresholds |
| Dis | PSS_3 | 1 | 1.40171597028657 | 0.319198721627239 | 0.675254796099359 | alternative_factor_ID | thresholds |
| Dis | PSS_6 | 1 | 1.16006211299941 | 0.320148301009217 | 0.603902762144781 | alternative_factor_ID | thresholds |
| Dis | PSS_9 | 1 | 1.31832294506824 | 0.284104251325709 | 0.652487301464663 | alternative_factor_ID | thresholds |
| Dis | PSS_10 | 1 | 1.39550495264908 | 0.299331437671125 | 0.673622079904847 | alternative_factor_ID | thresholds |
| Con | PSS_4 | 1 | 1.0 | 0.0 | 0.494180060472866 | alternative_factor_ID | thresholds |
| Con | PSS_5 | 1 | 2.22826646452888 | 0.587563931710345 | 0.784876214617854 | alternative_factor_ID | thresholds |
| Con | PSS_7 | 1 | 1.18882833349288 | 0.171570652849075 | 0.559916391587834 | alternative_factor_ID | thresholds |
| Con | PSS_8 | 1 | 1.61303301575437 | 0.433429092041236 | 0.675824047318011 | alternative_factor_ID | thresholds |
| Dis | PSS_1 | 2 | 1.0 | 0.0 | 0.615039392832065 | alternative_factor_ID | thresholds |
| Dis | PSS_2 | 2 | 0.804690681105932 | 0.148326690581887 | 0.628261351742655 | alternative_factor_ID | thresholds |
| Dis | PSS_3 | 2 | 1.05668622493411 | 0.210395730492501 | 0.730364646560746 | alternative_factor_ID | thresholds |
| Dis | PSS_6 | 2 | 0.581264554908603 | 0.155773430132668 | 0.453450923762051 | alternative_factor_ID | thresholds |
| Dis | PSS_9 | 2 | 0.779776828066324 | 0.155159990157003 | 0.449216965147635 | alternative_factor_ID | thresholds |
| Dis | PSS_10 | 2 | 1.03314466241112 | 0.206666646229493 | 0.743004529705518 | alternative_factor_ID | thresholds |
| Con | PSS_4 | 2 | 1.0 | 0.0 | 0.474175548563208 | alternative_factor_ID | thresholds |
| Con | PSS_5 | 2 | 1.96237673492157 | 0.416991037097124 | 0.821384376263462 | alternative_factor_ID | thresholds |
| Con | PSS_7 | 2 | 0.522123461190062 | 0.284585726022441 | 0.255110504204278 | alternative_factor_ID | thresholds |
| Con | PSS_8 | 2 | 1.40233583119734 | 0.46716018105394 | 0.595412405452577 | alternative_factor_ID | thresholds |
| Dis | PSS_1 | 1 | 1.0 | 0.0 | 0.614493342201224 | alternative_factor_ID | metric |
| Dis | PSS_2 | 1 | 0.851985700639762 | 0.167393427176208 | 0.552937926287203 | alternative_factor_ID | metric |
| Dis | PSS_3 | 1 | 1.19486612764957 | 0.18836836922542 | 0.681281179385778 | alternative_factor_ID | metric |
| Dis | PSS_6 | 1 | 0.820840420367257 | 0.172352122241151 | 0.538667929216105 | alternative_factor_ID | metric |
| Dis | PSS_9 | 1 | 1.02033180733077 | 0.164224066308121 | 0.622180424214714 | alternative_factor_ID | metric |
| Dis | PSS_10 | 1 | 1.18318021123773 | 0.229785317825371 | 0.677686354369303 | alternative_factor_ID | metric |
| Con | PSS_4 | 1 | 1.0 | 0.0 | 0.523843910205297 | alternative_factor_ID | metric |
| Con | PSS_5 | 1 | 2.16625428689794 | 1.94647933235493 | 0.79975300375188 | alternative_factor_ID | metric |
| Con | PSS_7 | 1 | 0.923206595085521 | 0.30206603931576 | 0.493724425599581 | alternative_factor_ID | metric |
| Con | PSS_8 | 1 | 1.52830334957434 | 0.439680831517932 | 0.684858681068805 | alternative_factor_ID | metric |
| Dis | PSS_1 | 2 | 1.0 | 0.0 | 0.553746148748448 | alternative_factor_ID | metric |
| Dis | PSS_2 | 2 | 0.851985700639762 | 0.167389582340665 | 0.599261100424186 | alternative_factor_ID | metric |
| Dis | PSS_3 | 2 | 1.19486612764957 | 0.188375281552753 | 0.72344156143502 | alternative_factor_ID | metric |
| Dis | PSS_6 | 2 | 0.820840420367257 | 0.17235422750095 | 0.534216272905937 | alternative_factor_ID | metric |
| Dis | PSS_9 | 2 | 1.02033180733077 | 0.164207050403221 | 0.496882766803006 | alternative_factor_ID | metric |
| Dis | PSS_10 | 2 | 1.18318021123773 | 0.22978702035646 | 0.742876927228914 | alternative_factor_ID | metric |
| Con | PSS_4 | 2 | 1.0 | 0.0 | 0.446952757633205 | alternative_factor_ID | metric |
| Con | PSS_5 | 2 | 2.16625428689794 | 1.9464974674933 | 0.791595180030358 | alternative_factor_ID | metric |
| Con | PSS_7 | 2 | 0.923206595085521 | 0.302070270434031 | 0.380003951024798 | alternative_factor_ID | metric |
| Con | PSS_8 | 2 | 1.52830334957434 | 0.439700395820182 | 0.583724149229318 | alternative_factor_ID | metric |
| Dis | PSS_1 | 1 | 1.0 | 0.0 | 0.6139605105037 | alternative_factor_ID | scalar |
| Dis | PSS_2 | 1 | 0.858108829604767 | 0.16340769561688 | 0.555152729349383 | alternative_factor_ID | scalar |
| Dis | PSS_3 | 1 | 1.19622672801127 | 0.18597388690193 | 0.681188087243811 | alternative_factor_ID | scalar |
| Dis | PSS_6 | 1 | 0.825639950635176 | 0.174227268291814 | 0.540364977546828 | alternative_factor_ID | scalar |
| Dis | PSS_9 | 1 | 1.01844451857692 | 0.18266274786211 | 0.620942904862536 | alternative_factor_ID | scalar |
| Dis | PSS_10 | 1 | 1.17992338909614 | 0.209774433510906 | 0.676164594223044 | alternative_factor_ID | scalar |
| Con | PSS_4 | 1 | 1.0 | 0.0 | 0.526233143698516 | alternative_factor_ID | scalar |
| Con | PSS_5 | 1 | 2.15500969927948 | 0.523075234927979 | 0.800063597388052 | alternative_factor_ID | scalar |
| Con | PSS_7 | 1 | 0.915089661683662 | 0.183265350642755 | 0.492773199451141 | alternative_factor_ID | scalar |
| Con | PSS_8 | 1 | 1.51298884854031 | 0.361483391853433 | 0.683479912294585 | alternative_factor_ID | scalar |
| Dis | PSS_1 | 2 | 1.0 | 0.0 | 0.553836372977516 | alternative_factor_ID | scalar |
| Dis | PSS_2 | 2 | 0.858108829604767 | 0.163407695893496 | 0.608294271725642 | alternative_factor_ID | scalar |
| Dis | PSS_3 | 2 | 1.19622672801127 | 0.185974749114052 | 0.721984661823388 | alternative_factor_ID | scalar |
| Dis | PSS_6 | 2 | 0.825639950635176 | 0.17422727811576 | 0.537824632608027 | alternative_factor_ID | scalar |
| Dis | PSS_9 | 2 | 1.01844451857692 | 0.182662680707776 | 0.493692132446553 | alternative_factor_ID | scalar |
| Dis | PSS_10 | 2 | 1.17992338909614 | 0.209774464664309 | 0.735383885056787 | alternative_factor_ID | scalar |
| Con | PSS_4 | 2 | 1.0 | 0.0 | 0.442554490990853 | alternative_factor_ID | scalar |
| Con | PSS_5 | 2 | 2.15500969927948 | 0.523079788183528 | 0.79075157562792 | alternative_factor_ID | scalar |
| Con | PSS_7 | 2 | 0.915089661683662 | 0.183265377105712 | 0.380957541051579 | alternative_factor_ID | scalar |
| Con | PSS_8 | 2 | 1.51298884854031 | 0.361482267758381 | 0.586386739143489 | alternative_factor_ID | scalar |
| Dis | PSS_1 | 1 | 0.646598738610564 | 0.125103533700948 | 0.542978916685987 | collapse_upper_control | configural |
| Dis | PSS_2 | 1 | 0.62545132614185 | 0.105808203566514 | 0.530274073389104 | collapse_upper_control | configural |
| Dis | PSS_3 | 1 | 0.919533670195487 | 0.127253992256316 | 0.676870598085012 | collapse_upper_control | configural |
| Dis | PSS_6 | 1 | 0.766657960118251 | 0.134658283665075 | 0.60842719190472 | collapse_upper_control | configural |
| Dis | PSS_9 | 1 | 0.859294133570248 | 0.133171384914323 | 0.65173146376104 | collapse_upper_control | configural |
| Dis | PSS_10 | 1 | 0.902639024493069 | 0.149711653008981 | 0.670046342175405 | collapse_upper_control | configural |
| Con | PSS_4 | 1 | 0.551577537343484 | 0.130541983692449 | 0.482978928169745 | collapse_upper_control | configural |
| Con | PSS_5 | 1 | 1.22092439339159 | 0.246765757224755 | 0.773627437159395 | collapse_upper_control | configural |
| Con | PSS_7 | 1 | 0.69711868279152 | 0.139378042861993 | 0.571874918799823 | collapse_upper_control | configural |
| Con | PSS_8 | 1 | 0.906396704717619 | 0.178629342153618 | 0.671579104655376 | collapse_upper_control | configural |
| Dis | PSS_1 | 2 | 0.791473055139245 | 0.123266433841838 | 0.620609615297113 | collapse_upper_control | configural |
| Dis | PSS_2 | 2 | 0.790021663909895 | 0.154644650456616 | 0.619909141785924 | collapse_upper_control | configural |
| Dis | PSS_3 | 2 | 1.06456105155848 | 0.204901178012666 | 0.728862490055346 | collapse_upper_control | configural |
| Dis | PSS_6 | 2 | 0.515841874253429 | 0.117055820645917 | 0.458441386674602 | collapse_upper_control | configural |
| Dis | PSS_9 | 2 | 0.500107112211264 | 0.107221816130768 | 0.447290233833695 | collapse_upper_control | configural |
| Dis | PSS_10 | 2 | 1.11642581723528 | 0.188898123849419 | 0.744878925593311 | collapse_upper_control | configural |
| Con | PSS_4 | 2 | 0.590750078170525 | 0.184106249741923 | 0.508627833272267 | collapse_upper_control | configural |
| Con | PSS_5 | 2 | 1.30744213033909 | 0.684342178579165 | 0.794301746459236 | collapse_upper_control | configural |
| Con | PSS_7 | 2 | 0.319730698340445 | 0.22962630712535 | 0.304543035273 | collapse_upper_control | configural |
| Con | PSS_8 | 2 | 0.719034161187345 | 0.169245538241908 | 0.583788162360267 | collapse_upper_control | configural |
| Dis | PSS_1 | 1 | 0.646589566539555 | 0.12509991063404 | 0.542973485252398 | collapse_upper_control | thresholds |
| Dis | PSS_2 | 1 | 0.625450995724115 | 0.105807870238687 | 0.530273872024063 | collapse_upper_control | thresholds |
| Dis | PSS_3 | 1 | 0.919540947264294 | 0.12725731039097 | 0.676873500557819 | collapse_upper_control | thresholds |
| Dis | PSS_6 | 1 | 0.766662458139902 | 0.134660335566712 | 0.608429440136202 | collapse_upper_control | thresholds |
| Dis | PSS_9 | 1 | 0.859297861717368 | 0.133173865618008 | 0.651733090329568 | collapse_upper_control | thresholds |
| Dis | PSS_10 | 1 | 0.902636488242117 | 0.149710801666194 | 0.670045304730005 | collapse_upper_control | thresholds |
| Con | PSS_4 | 1 | 0.551575945068151 | 0.130540691958602 | 0.482977859155625 | collapse_upper_control | thresholds |
| Con | PSS_5 | 1 | 1.22092314883258 | 0.246766519034459 | 0.773627120534419 | collapse_upper_control | thresholds |
| Con | PSS_7 | 1 | 0.697126141983416 | 0.13938233957462 | 0.571879036668417 | collapse_upper_control | thresholds |
| Con | PSS_8 | 1 | 0.906394281424661 | 0.178626413162679 | 0.671578118958733 | collapse_upper_control | thresholds |
| Dis | PSS_1 | 2 | 0.900292777964293 | 0.143764798203475 | 0.62061080176293 | collapse_upper_control | thresholds |
| Dis | PSS_2 | 2 | 0.711324617310519 | 0.129007499463472 | 0.619909571989048 | collapse_upper_control | thresholds |
| Dis | PSS_3 | 2 | 0.945583204216555 | 0.147480603847678 | 0.728860290387742 | collapse_upper_control | thresholds |
| Dis | PSS_6 | 2 | 0.528181798813094 | 0.117163760201447 | 0.458442187531292 | collapse_upper_control | thresholds |
| Dis | PSS_9 | 2 | 0.694229896622513 | 0.154312350999787 | 0.447289805404174 | collapse_upper_control | thresholds |
| Dis | PSS_10 | 2 | 0.922831415775074 | 0.142384825060344 | 0.744878491015253 | collapse_upper_control | thresholds |
| Con | PSS_4 | 2 | 0.594968430617229 | 0.16700091005367 | 0.50862559673194 | collapse_upper_control | thresholds |
| Con | PSS_5 | 2 | 1.04044510028764 | 0.261273849503977 | 0.794305254668643 | collapse_upper_control | thresholds |
| Con | PSS_7 | 2 | 0.351704263312486 | 0.238222894732492 | 0.304541206269332 | collapse_upper_control | thresholds |
| Con | PSS_8 | 2 | 0.782844925494206 | 0.168080105149986 | 0.583787644947374 | collapse_upper_control | thresholds |
| Dis | PSS_1 | 1 | 0.776216628031497 | 0.114163749491389 | 0.613171925822799 | collapse_upper_control | metric |
| Dis | PSS_2 | 1 | 0.661613885333715 | 0.0972395016229116 | 0.55177942302447 | collapse_upper_control | metric |
| Dis | PSS_3 | 1 | 0.93331550229385 | 0.114741174829823 | 0.682311283564085 | collapse_upper_control | metric |
| Dis | PSS_6 | 1 | 0.647541781086828 | 0.104258648537802 | 0.543536995394423 | collapse_upper_control | metric |
| Dis | PSS_9 | 1 | 0.793016497403651 | 0.112725442861897 | 0.621352888051985 | collapse_upper_control | metric |
| Dis | PSS_10 | 1 | 0.916872359688479 | 0.130260576222036 | 0.675807009646675 | collapse_upper_control | metric |
| Con | PSS_4 | 1 | 0.617480177647533 | 0.119068173825658 | 0.525390094398526 | collapse_upper_control | metric |
| Con | PSS_5 | 1 | 1.23374772684496 | 0.269421242409233 | 0.776859237415616 | collapse_upper_control | metric |
| Con | PSS_7 | 1 | 0.605551977382215 | 0.14012467288741 | 0.517983481436954 | collapse_upper_control | metric |
| Con | PSS_8 | 1 | 0.927730126214224 | 0.16044954440517 | 0.680119838436665 | collapse_upper_control | metric |
| Dis | PSS_1 | 2 | 0.776216628031497 | 0.114163749491389 | 0.554826308296728 | collapse_upper_control | metric |
| Dis | PSS_2 | 2 | 0.661613885333715 | 0.0972395016229115 | 0.594545645710887 | collapse_upper_control | metric |
| Dis | PSS_3 | 2 | 0.93331550229385 | 0.114741174829823 | 0.723146177201991 | collapse_upper_control | metric |
| Dis | PSS_6 | 2 | 0.647541781086828 | 0.104258648537802 | 0.539088061552545 | collapse_upper_control | metric |
| Dis | PSS_9 | 2 | 0.793016497403651 | 0.112725442861897 | 0.495990763729025 | collapse_upper_control | metric |
| Dis | PSS_10 | 2 | 0.916872359688479 | 0.130260576222036 | 0.743057089915147 | collapse_upper_control | metric |
| Con | PSS_4 | 2 | 0.617480177647534 | 0.119068173825658 | 0.462870791635798 | collapse_upper_control | metric |
| Con | PSS_5 | 2 | 1.23374772684496 | 0.269421242409233 | 0.770811015710957 | collapse_upper_control | metric |
| Con | PSS_7 | 2 | 0.605551977382215 | 0.14012467288741 | 0.41406910264709 | collapse_upper_control | metric |
| Con | PSS_8 | 2 | 0.927730126214224 | 0.16044954440517 | 0.576698988979691 | collapse_upper_control | metric |
| Dis | PSS_1 | 1 | 0.775082477140666 | 0.114197056785633 | 0.612612391569994 | collapse_upper_control | scalar |
| Dis | PSS_2 | 1 | 0.665674579497593 | 0.0992527055522136 | 0.554128326860322 | collapse_upper_control | scalar |
| Dis | PSS_3 | 1 | 0.93297573564054 | 0.115024301087906 | 0.682178497229171 | collapse_upper_control | scalar |
| Dis | PSS_6 | 1 | 0.650420904388489 | 0.104963051377165 | 0.545236366621874 | collapse_upper_control | scalar |
| Dis | PSS_9 | 1 | 0.790411580166321 | 0.112847677999208 | 0.620097469791938 | collapse_upper_control | scalar |
| Dis | PSS_10 | 1 | 0.91291474119163 | 0.132485760589186 | 0.674217511332163 | collapse_upper_control | scalar |
| Con | PSS_4 | 1 | 0.621624626301712 | 0.120019142733921 | 0.527935961720553 | collapse_upper_control | scalar |
| Con | PSS_5 | 1 | 1.22618416552889 | 0.269884822971294 | 0.774960400247733 | collapse_upper_control | scalar |
| Con | PSS_7 | 1 | 0.603313849743183 | 0.139253054945461 | 0.516580589871941 | collapse_upper_control | scalar |
| Con | PSS_8 | 1 | 0.930554776381948 | 0.162099833017507 | 0.681230390203306 | collapse_upper_control | scalar |
| Dis | PSS_1 | 2 | 0.775082477140666 | 0.114197056785633 | 0.554956565107095 | collapse_upper_control | scalar |
| Dis | PSS_2 | 2 | 0.665674579497593 | 0.0992527055522136 | 0.603423153035624 | collapse_upper_control | scalar |
| Dis | PSS_3 | 2 | 0.93297573564054 | 0.115024301087906 | 0.721748686302424 | collapse_upper_control | scalar |
| Dis | PSS_6 | 2 | 0.650420904388489 | 0.104963051377165 | 0.542792733224174 | collapse_upper_control | scalar |
| Dis | PSS_9 | 2 | 0.790411580166321 | 0.112847677999208 | 0.492847075831018 | collapse_upper_control | scalar |
| Dis | PSS_10 | 2 | 0.91291474119163 | 0.132485760589186 | 0.735553307768086 | collapse_upper_control | scalar |
| Con | PSS_4 | 2 | 0.621624626301712 | 0.120019142733921 | 0.458173230748709 | collapse_upper_control | scalar |
| Con | PSS_5 | 2 | 1.22618416552889 | 0.269884822971294 | 0.775588501411375 | collapse_upper_control | scalar |
| Con | PSS_7 | 2 | 0.603313849743183 | 0.139253054945461 | 0.414782721100016 | collapse_upper_control | scalar |
| Con | PSS_8 | 2 | 0.930554776381948 | 0.162099833017507 | 0.574478010639751 | collapse_upper_control | scalar |
| Dis | PSS_1 | 1 | 0.659177298864768 | 0.124484416359634 | 0.550363646234558 | exclude_PSS_7 | configural |
| Dis | PSS_2 | 1 | 0.6199652206454 | 0.105780044020275 | 0.526918316826348 | exclude_PSS_7 | configural |
| Dis | PSS_3 | 1 | 0.916126928721872 | 0.124820723787573 | 0.675508340217152 | exclude_PSS_7 | configural |
| Dis | PSS_6 | 1 | 0.749061397956533 | 0.132120877836795 | 0.59951911088322 | exclude_PSS_7 | configural |
| Dis | PSS_9 | 1 | 0.861689192528735 | 0.131406712599255 | 0.652774562973018 | exclude_PSS_7 | configural |
| Dis | PSS_10 | 1 | 0.917489206557609 | 0.144265989218299 | 0.676053908256852 | exclude_PSS_7 | configural |
| Con | PSS_4 | 1 | 0.401909941766275 | 0.0963611551970908 | 0.372917903655482 | exclude_PSS_7 | configural |
| Con | PSS_5 | 1 | 1024.28817486683 | 405546.347378733 | 0.999999523431453 | exclude_PSS_7 | configural |
| Con | PSS_8 | 1 | 0.694485870992069 | 0.104685776625131 | 0.570418764773167 | exclude_PSS_7 | configural |
| Dis | PSS_1 | 2 | 0.766321991354058 | 0.121960049699731 | 0.608259224319059 | exclude_PSS_7 | configural |
| Dis | PSS_2 | 2 | 0.817982552911607 | 0.151085334362046 | 0.633145395732944 | exclude_PSS_7 | configural |
| Dis | PSS_3 | 2 | 1.07829475457892 | 0.20811175494735 | 0.733225206841162 | exclude_PSS_7 | configural |
| Dis | PSS_6 | 2 | 0.502025848660953 | 0.116105942571638 | 0.448661412828602 | exclude_PSS_7 | configural |
| Dis | PSS_9 | 2 | 0.508199336160079 | 0.10821432286259 | 0.453051700753909 | exclude_PSS_7 | configural |
| Dis | PSS_10 | 2 | 1.10951663383726 | 0.185252136574829 | 0.742816237903277 | exclude_PSS_7 | configural |
| Con | PSS_4 | 2 | 0.480952771564611 | 0.113809009491524 | 0.433428781026531 | exclude_PSS_7 | configural |
| Con | PSS_5 | 2 | 1.42603105767019 | 0.813644169325719 | 0.818751977467885 | exclude_PSS_7 | configural |
| Con | PSS_8 | 2 | 0.739318286450829 | 0.230267731501513 | 0.594488742087675 | exclude_PSS_7 | configural |
| Dis | PSS_1 | 1 | 0.775785832856551 | 0.113471268143543 | 0.612959501263145 | exclude_PSS_7 | metric |
| Dis | PSS_2 | 1 | 0.666557695711225 | 0.097170564247335 | 0.55463742042494 | exclude_PSS_7 | metric |
| Dis | PSS_3 | 1 | 0.934184691784734 | 0.113844110810326 | 0.682650669837177 | exclude_PSS_7 | metric |
| Dis | PSS_6 | 1 | 0.631627818644276 | 0.102543040620609 | 0.534022528160541 | exclude_PSS_7 | metric |
| Dis | PSS_9 | 1 | 0.797959570505042 | 0.112865108691268 | 0.623722066775429 | exclude_PSS_7 | metric |
| Dis | PSS_10 | 1 | 0.923070572563899 | 0.127630596626021 | 0.678277583174699 | exclude_PSS_7 | metric |
| Con | PSS_4 | 1 | 0.472104148691476 | 0.0930846796359731 | 0.42691899905405 | exclude_PSS_7 | metric |
| Con | PSS_5 | 1 | 2.08154936062261 | 1.49413087162085 | 0.90137834832538 | exclude_PSS_7 | metric |
| Con | PSS_8 | 1 | 0.785637338016665 | 0.186728879193952 | 0.617784139564096 | exclude_PSS_7 | metric |
| Dis | PSS_1 | 2 | 0.775785832856552 | 0.113471268143543 | 0.548759631705903 | exclude_PSS_7 | metric |
| Dis | PSS_2 | 2 | 0.666557695711225 | 0.097170564247335 | 0.605080330306758 | exclude_PSS_7 | metric |
| Dis | PSS_3 | 2 | 0.934184691784734 | 0.113844110810326 | 0.726587640986417 | exclude_PSS_7 | metric |
| Dis | PSS_6 | 2 | 0.631627818644277 | 0.102543040620609 | 0.528456607752326 | exclude_PSS_7 | metric |
| Dis | PSS_9 | 2 | 0.797959570505042 | 0.112865108691268 | 0.499446322800444 | exclude_PSS_7 | metric |
| Dis | PSS_10 | 2 | 0.923070572563899 | 0.127630596626021 | 0.741667736116192 | exclude_PSS_7 | metric |
| Con | PSS_4 | 2 | 0.472104148691476 | 0.0930846796359731 | 0.381350759235115 | exclude_PSS_7 | metric |
| Con | PSS_5 | 2 | 2.08154936062261 | 1.49413087162084 | 0.918279740092132 | exclude_PSS_7 | metric |
| Con | PSS_8 | 2 | 0.785637338016665 | 0.186728879193951 | 0.548872041568256 | exclude_PSS_7 | metric |
| Dis | PSS_1 | 1 | 0.774769107088552 | 0.113512251113078 | 0.612457627582211 | exclude_PSS_7 | scalar |
| Dis | PSS_2 | 1 | 0.670048781346304 | 0.0992712650642974 | 0.556643854532262 | exclude_PSS_7 | scalar |
| Dis | PSS_3 | 1 | 0.934070566073641 | 0.114193815991309 | 0.682606133150216 | exclude_PSS_7 | scalar |
| Dis | PSS_6 | 1 | 0.634491671330751 | 0.103288512736944 | 0.535749968494962 | exclude_PSS_7 | scalar |
| Dis | PSS_9 | 1 | 0.795421044484931 | 0.112972496333186 | 0.622507507901351 | exclude_PSS_7 | scalar |
| Dis | PSS_10 | 1 | 0.919441295503324 | 0.130125980500327 | 0.676833751518311 | exclude_PSS_7 | scalar |
| Con | PSS_4 | 1 | 0.473443002362042 | 0.0949767033222157 | 0.427908279073009 | exclude_PSS_7 | scalar |
| Con | PSS_5 | 1 | 2.14984830988446 | 1.71746822265002 | 0.906709732972963 | exclude_PSS_7 | scalar |
| Con | PSS_8 | 1 | 0.775956687507658 | 0.191343824975819 | 0.613043765387539 | exclude_PSS_7 | scalar |
| Dis | PSS_1 | 2 | 0.774769107088552 | 0.113512251113078 | 0.548805986094586 | exclude_PSS_7 | scalar |
| Dis | PSS_2 | 2 | 0.670048781346304 | 0.0992712650642974 | 0.61419569383698 | exclude_PSS_7 | scalar |
| Dis | PSS_3 | 2 | 0.934070566073641 | 0.114193815991309 | 0.725041879142314 | exclude_PSS_7 | scalar |
| Dis | PSS_6 | 2 | 0.634491671330751 | 0.103288512736944 | 0.532019919560764 | exclude_PSS_7 | scalar |
| Dis | PSS_9 | 2 | 0.795421044484931 | 0.112972496333186 | 0.496232100661201 | exclude_PSS_7 | scalar |
| Dis | PSS_10 | 2 | 0.919441295503324 | 0.130125980500327 | 0.734216306834024 | exclude_PSS_7 | scalar |
| Con | PSS_4 | 2 | 0.473443002362042 | 0.0949767033222158 | 0.378565434176694 | exclude_PSS_7 | scalar |
| Con | PSS_5 | 2 | 2.14984830988446 | 1.71746822265001 | 0.922691415801466 | exclude_PSS_7 | scalar |
| Con | PSS_8 | 2 | 0.775956687507659 | 0.191343824975818 | 0.547165466818526 | exclude_PSS_7 | scalar |

## R: graded response models, fit

`r/irt_fit.csv`

| Model | logLik | AIC | BIC | M2 | df | p | RMSEA | RMSEA_5 | RMSEA_95 | SRMSR | TLI | CFI | converged |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| GRM one factor | -3949.89 | 7999.79 | 8187.26 | 251.343 | 35 | 0.0 | 0.1405 | 0.1243 | 0.1569 | 0.1276 | 0.5924 | 0.6829 | True |
| GRM two factors | -3876.08 | 7854.17 | 8045.38 | 75.712 | 34 | 5.186e-05 | 0.0626 | 0.0436 | 0.0815 | 0.0626 | 0.9191 | 0.9389 | True |
| GRM bifactor | -3863.77 | 7847.54 | 8072.5 | 52.447 | 25 | 0.001052 | 0.0592 | 0.0364 | 0.0816 | 0.0527 | 0.9276 | 0.9598 | False |

## R: graded response model, item parameters

`r/irt_item_parameters.csv`

| Item | a1 | a2 | d1 | d2 | d3 | d4 | loading_Dis | loading_Con | h2 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| PSS_1 | 1.27 | 0.0 | 3.682 | 2.421 | -0.965 | -2.61 | 0.598 | 0.0 | 0.358 |
| PSS_2 | 1.164 | 0.0 | 3.852 | 1.869 | -0.653 | -2.542 | 0.564 | 0.0 | 0.319 |
| PSS_3 | 1.807 | 0.0 | 5.498 | 3.08 | 0.203 | -1.723 | 0.728 | 0.0 | 0.53 |
| PSS_4 | 0.0 | 0.923 | 0.638 | -0.795 | -3.389 | -6.151 | 0.0 | 0.477 | 0.227 |
| PSS_5 | 0.0 | 2.303 | 2.775 | 0.253 | -3.798 | -6.6 | 0.0 | 0.804 | 0.647 |
| PSS_6 | 1.179 | 0.0 | 3.294 | 1.89 | -1.027 | -2.653 | 0.569 | 0.0 | 0.324 |
| PSS_7 | 0.0 | 0.93 | 1.605 | -0.046 | -2.359 | -5.476 | 0.0 | 0.479 | 0.23 |
| PSS_8 | 0.0 | 1.594 | 2.418 | 0.722 | -2.333 | -5.016 | 0.0 | 0.684 | 0.467 |
| PSS_9 | 1.262 | 0.0 | 4.273 | 1.944 | -0.579 | -2.177 | 0.596 | 0.0 | 0.355 |
| PSS_10 | 1.815 | 0.0 | 5.502 | 2.874 | -0.497 | -2.291 | 0.729 | 0.0 | 0.532 |

## R: graded response model, factor correlation

`r/irt_factor_correlation.csv`

| Model | Correlation |
| --- | --- |
| GRM two factors | -0.0689 |

## R: lordif DIF check

`r/lordif_results.csv`

| Grouping | Subscale | Item | p_combined | p_uniform | p_nonuniform | dR2_McFadden | dR2_Nagelkerke | flagged |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Gender | Distress | PSS_1 | 0.6317 | 0.5858 | 0.4304 | 0.0018 | 0.0025 | False |
| Gender | Distress | PSS_2 | 0.3069 | 0.1978 | 0.4013 | 0.0028 | 0.0051 | False |
| Gender | Distress | PSS_3 | 0.0412 | 0.0318 | 0.1831 | 0.0096 | 0.0125 | False |
| Gender | Distress | PSS_6 | 0.0001 | 0.0063 | 0.0011 | 0.0239 | 0.0339 | True |
| Gender | Distress | PSS_9 | 0.6566 | 0.6388 | 0.4307 | 0.001 | 0.0019 | False |
| Gender | Distress | PSS_10 | 0.9159 | 0.6975 | 0.8753 | 0.0003 | 0.0003 | False |
| Gender | Control | PSS_4 | 0.215 | 0.3328 | 0.1439 | 0.0045 | 0.0083 | False |
| Gender | Control | PSS_5 | 0.3874 | 0.3507 | 0.3112 | 0.0024 | 0.0015 | False |
| Gender | Control | PSS_7 | 0.1589 | 0.0885 | 0.3777 | 0.0045 | 0.0091 | False |
| Gender | Control | PSS_8 | 0.4154 | 0.6797 | 0.2078 | 0.0022 | 0.0027 | False |
| Home language | Distress | PSS_1 | 0.1998 | 0.4818 | 0.0987 | 0.0043 | 0.0073 | False |
| Home language | Distress | PSS_2 | 0.0057 | 0.0018 | 0.4542 | 0.0137 | 0.0245 | True |
| Home language | Distress | PSS_3 | 0.8717 | 0.6274 | 0.8435 | 0.0004 | 0.0004 | False |
| Home language | Distress | PSS_6 | 0.0694 | 0.0712 | 0.1493 | 0.0068 | 0.0126 | False |
| Home language | Distress | PSS_9 | 0.8083 | 0.5463 | 0.8042 | 0.0006 | 0.001 | False |
| Home language | Distress | PSS_10 | 0.2327 | 0.088 | 0.9376 | 0.0039 | 0.0044 | False |
| Home language | Control | PSS_4 | 0.2838 | 0.9281 | 0.113 | 0.0035 | 0.0066 | False |
| Home language | Control | PSS_5 | 0.1946 | 0.2022 | 0.1993 | 0.0044 | 0.0027 | False |
| Home language | Control | PSS_7 | 0.5394 | 0.3503 | 0.5474 | 0.0016 | 0.0032 | False |
| Home language | Control | PSS_8 | 0.7132 | 0.4359 | 0.7928 | 0.0009 | 0.0012 | False |

## R: latent correlations with the criteria

`r/latent_validity.csv`

| Criterion | N | Factor | r | se | lo | hi | p | converged |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Stress symptoms | 314 | Distress | 0.739 | 0.043 | 0.654 | 0.825 | 0.0 | True |
| Stress symptoms | 314 | Control | 0.156 | 0.083 | -0.006 | 0.319 | 0.0595 | True |
| Physical exhaustion | 264 | Distress | 0.508 | 0.051 | 0.408 | 0.607 | 0.0 | True |
| Physical exhaustion | 264 | Control | -0.048 | 0.065 | -0.175 | 0.079 | 0.461 | True |
| Sleep quality | 264 | Distress | -0.209 | 0.069 | -0.344 | -0.074 | 0.00247 | True |
| Sleep quality | 264 | Control | 0.101 | 0.073 | -0.042 | 0.244 | 0.166 | True |
| Mental wellbeing | 264 | Distress | -0.458 | 0.058 | -0.571 | -0.344 | 2.89e-15 | True |
| Mental wellbeing | 264 | Control | -0.19 | 0.066 | -0.319 | -0.062 | 0.00372 | True |
| Quality-of-life satisfaction | 264 | Distress | -0.32 | 0.065 | -0.448 | -0.192 | 1.02e-06 | True |
| Quality-of-life satisfaction | 264 | Control | -0.092 | 0.069 | -0.227 | 0.043 | 0.182 | True |
| Social support | 264 | Distress | -0.155 | 0.075 | -0.302 | -0.007 | 0.0394 | True |
| Social support | 264 | Control | -0.132 | 0.073 | -0.275 | 0.011 | 0.0704 | True |

## R: latent correlations, model fit

`r/latent_validity_fit.csv`

| Model | chisq.scaled | df.scaled | pvalue.scaled | cfi.scaled | tli.scaled | rmsea.scaled | rmsea.ci.lower.scaled | rmsea.ci.upper.scaled | srmr | cfi.robust | tli.robust | rmsea.robust | converged |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Stress symptoms | 240.6658 | 116 | 0 | 0.9291 | 0.9168 | 0.0586 | 0.0481 | 0.069 | 0.0636 | 0.8823 | 0.862 | 0.0686 | True |
| Physical exhaustion | 119.2968 | 42 | 0 | 0.9011 | 0.8705 | 0.0837 | 0.0662 | 0.1015 | 0.068 | 0.8658 | 0.8243 | 0.0915 | True |
| Sleep quality | 111.4799 | 42 | 0 | 0.9015 | 0.871 | 0.0793 | 0.0616 | 0.0973 | 0.0652 | 0.8715 | 0.8318 | 0.0852 | True |
| Mental wellbeing | 113.1485 | 42 | 0 | 0.9055 | 0.8763 | 0.0803 | 0.0626 | 0.0983 | 0.0657 | 0.8675 | 0.8265 | 0.0905 | True |
| Quality-of-life satisfaction | 121.0192 | 42 | 0 | 0.891 | 0.8573 | 0.0846 | 0.0672 | 0.1024 | 0.0685 | 0.8559 | 0.8113 | 0.0922 | True |
| Social support | 113.4855 | 42 | 0 | 0.8998 | 0.8688 | 0.0804 | 0.0628 | 0.0984 | 0.0665 | 0.8689 | 0.8284 | 0.086 | True |

## R: latent correlations, warnings

`r/latent_validity_warnings.csv`

| Model | Warning |
| --- | --- |
| Stress symptoms |  |
| Physical exhaustion | lavaan->lav_model_vcov():  
   The variance-covariance matrix of the estimated parameters (vcov) does not 
   appear to be positive definite! The smallest eigenvalue (= 2.008942e-17) 
   is close to zero. This may be a symptom that the model is not identified. |
| Sleep quality | lavaan->lav_model_vcov():  
   The variance-covariance matrix of the estimated parameters (vcov) does not 
   appear to be positive definite! The smallest eigenvalue (= 2.988733e-17) 
   is close to zero. This may be a symptom that the model is not identified. |
| Mental wellbeing | lavaan->lav_model_vcov():  
   The variance-covariance matrix of the estimated parameters (vcov) does not 
   appear to be positive definite! The smallest eigenvalue (= 2.441197e-17) 
   is close to zero. This may be a symptom that the model is not identified. |
| Quality-of-life satisfaction | lavaan->lav_model_vcov():  
   The variance-covariance matrix of the estimated parameters (vcov) does not 
   appear to be positive definite! The smallest eigenvalue (= 3.088788e-17) 
   is close to zero. This may be a symptom that the model is not identified. |
| Social support | lavaan->lav_model_vcov():  
   The variance-covariance matrix of the estimated parameters (vcov) does not 
   appear to be positive definite! The smallest eigenvalue (= 2.129960e-17) 
   is close to zero. This may be a symptom that the model is not identified. |

## R: robust fit indices, CFA models

`r/robust_fit_cfa.csv`

| Model | chisq.scaled | df.scaled | pvalue.scaled | cfi.scaled | rmsea.scaled | cfi.robust | tli.robust | rmsea.robust | rmsea.ci.lower.robust | rmsea.ci.upper.robust | srmr |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| M1_one_factor | 458.5739 | 35 | 0.0 | 0.448 | 0.1966 | 0.5929 | 0.4765 | 0.1577 | 0.1421 | 0.1736 | 0.1297 |
| M2_two_factor | 94.2534 | 34 | 0.0 | 0.9215 | 0.0752 | 0.8788 | 0.8396 | 0.0873 | 0.07 | 0.1051 | 0.0626 |
| M3_bifactor |  | 25 |  |  |  |  |  |  |  |  | 0.0427 |
| M4_wording | 81.7459 | 31 | 0.0 | 0.9339 | 0.0723 | 0.891 | 0.8417 | 0.0867 | 0.0684 | 0.1056 | 0.0535 |
| M5_one_factor_RI | 117.6262 | 34 | 0.0 | 0.891 | 0.0886 | 0.8459 | 0.7961 | 0.0984 | 0.0808 | 0.1166 | 0.064 |
| M6_two_factor_RI | 87.42 | 33 | 0.0 | 0.9291 | 0.0726 | 0.8719 | 0.8254 | 0.0911 | 0.073 | 0.1097 | 0.0566 |

## R: robust fit indices, invariance models

`r/robust_invariance_fit.csv`

| Grouping | Model | chisq.scaled | df.scaled | pvalue.scaled | cfi.scaled | rmsea.scaled | cfi.robust | tli.robust | rmsea.robust | rmsea.ci.lower.robust | rmsea.ci.upper.robust | srmr | same_scaled_chisq_as_R02 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Gender | configural | 136.3069 | 68 | 0 | 0.9036 | 0.0802 | 0.8187 | 0.76 | 0.0959 | 0.0761 | 0.1159 | 0.0798 | True |
| Gender | thresholds | 152.7102 | 84 | 0 | 0.9031 | 0.0724 | 0.8818 | 0.8733 | 0.1039 | 0.0806 | 0.1273 | 0.0798 | True |
| Gender | metric | 159.9936 | 92 | 0 | 0.9041 | 0.0688 | 0.867 | 0.8699 | 0.1003 | 0.0791 | 0.1215 | 0.0823 | True |
| Gender | scalar | 170.0231 | 100 | 0 | 0.9012 | 0.067 | 0.8842 | 0.8958 | 0.1006 | 0.0794 | 0.1219 | 0.0827 | True |
| Home language | configural | 174.2489 | 68 | 0 | 0.8637 | 0.1027 | 0.8002 | 0.7355 | 0.1103 | 0.091 | 0.1298 | 0.0918 | True |
| Home language | thresholds | 193.0711 | 86 | 0 | 0.8627 | 0.0917 | 0.8579 | 0.8512 | 0.1194 | 0.0968 | 0.1423 | 0.0918 | True |
| Home language | metric | 201.3477 | 94 | 0 | 0.8623 | 0.0878 | 0.8518 | 0.8581 | 0.1125 | 0.092 | 0.1334 | 0.0941 | True |
| Home language | scalar | 216.1308 | 102 | 0 | 0.8536 | 0.087 | 0.8666 | 0.8823 | 0.1127 | 0.0922 | 0.1336 | 0.0942 | True |

## R: invariance steps judged by robust indices

`r/robust_invariance_tests.csv`

| Grouping | Comparison | dchisq | ddf | LRT_p | dCFI_robust | dRMSEA_robust | Decision |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Gender | configural -> thresholds | 11.78 | 16 | 0.759 | 0.0631 | 0.0079 | Supported by both |
| Gender | thresholds -> metric | 11.263 | 8 | 0.1872 | -0.0148 | -0.0036 | Mixed evidence |
| Gender | metric -> scalar | 12.92 | 8 | 0.1146 | 0.0172 | 0.0004 | Supported by both |
| Home language | configural -> thresholds | 12.202 | 18 | 0.8366 | 0.0577 | 0.0091 | Supported by both |
| Home language | thresholds -> metric | 13.325 | 8 | 0.1011 | -0.006 | -0.0068 | Supported by both |
| Home language | metric -> scalar | 17.851 | 8 | 0.02237 | 0.0147 | 0.0002 | Mixed evidence |

## R: gender invariance with item 3 not assumed invariant, fit

`r/gender_partial_fit.csv`

| Model | chisq.scaled | df.scaled | pvalue.scaled | cfi.scaled | rmsea.scaled | cfi.robust | tli.robust | rmsea.robust | rmsea.ci.lower.robust | rmsea.ci.upper.robust | srmr | dchisq_vs_full_scalar | ddf_vs_full_scalar | p_vs_full_scalar | min_variance |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Full scalar invariance (as in R/02) | 170.0231 | 100 | 0 | 0.9012 | 0.067 | 0.8842 | 0.8958 | 0.1006 | 0.0794 | 0.1219 | 0.0827 |  |  |  | 0.51631072972167 |
| Item 3 thresholds free | 167.3255 | 98 | 0 | 0.9022 | 0.0673 | 0.8762 | 0.8863 | 0.1001 | 0.0791 | 0.1211 | 0.0829 | 3.2 | 2.0 | 0.2019 | 0.53846875337114 |
| Item 3 thresholds and loading free | 165.3686 | 97 | 0 | 0.9036 | 0.0672 | 0.8782 | 0.887 | 0.1003 | 0.0792 | 0.1215 | 0.0821 | 5.606 | 3.0 | 0.1324 | 0.531863902894893 |
| Item 3 left out (five distress items) | 140.3687 | 81 | 0 | 0.8883 | 0.0685 | 0.8636 | 0.8787 | 0.111 | 0.0874 | 0.1349 | 0.0822 |  |  |  | 0.622123172287232 |

## R: gender latent means with item 3 not assumed invariant

`r/gender_partial_latent_means.csv`

| Model | Focal_group | lhs | est | se | z | pvalue | ci.lower | ci.upper |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Full scalar invariance (as in R/02) | Women | Dis | 0.652 | 0.131 | 4.97 | 6.694e-07 | 0.395 | 0.909 |
| Full scalar invariance (as in R/02) | Women | Con | -0.079 | 0.149 | -0.529 | 0.5965 | -0.37 | 0.213 |
| Item 3 thresholds free | Women | Dis | 0.595 | 0.136 | 4.358 | 1.312e-05 | 0.327 | 0.862 |
| Item 3 thresholds free | Women | Con | -0.079 | 0.149 | -0.53 | 0.5964 | -0.37 | 0.213 |
| Item 3 thresholds and loading free | Women | Dis | 0.603 | 0.141 | 4.282 | 1.852e-05 | 0.327 | 0.879 |
| Item 3 thresholds and loading free | Women | Con | -0.079 | 0.149 | -0.533 | 0.5941 | -0.37 | 0.212 |
| Item 3 left out (five distress items) | Women | Dis | 0.599 | 0.143 | 4.202 | 2.646e-05 | 0.32 | 0.878 |
| Item 3 left out (five distress items) | Women | Con | -0.08 | 0.148 | -0.541 | 0.5882 | -0.37 | 0.21 |

## R: robustness checks, warnings

`r/robustness_warnings.csv`

| Model | Warning |
| --- | --- |
| CFA M1_one_factor |  |
| CFA M2_two_factor |  |
| CFA M3_bifactor | lavaan->lav_test_sb():  
   could not invert information matrix needed for robust test statistic | lavaan->lav_object_post_check():  
   some estimated ov variances are negative |
| CFA M4_wording |  |
| CFA M5_one_factor_RI |  |
| CFA M6_two_factor_RI | lavaan->lav_object_post_check():  
   some estimated lv variances are negative |
| Gender / configural |  |
| Gender / thresholds |  |
| Gender / metric |  |
| Gender / scalar |  |
| Home language / configural | lavaan->lav_model_vcov():  
   The variance-covariance matrix of the estimated parameters (vcov) does not 
   appear to be positive definite! The smallest eigenvalue (= 9.367100e-17) 
   is close to zero. This may be a symptom that the model is not identified. |
| Home language / thresholds |  |
| Home language / metric |  |
| Home language / scalar |  |
| Gender / item 3 thresholds free |  |
| Gender / item 3 thresholds and loading free |  |
| Gender / item 3 left out |  |

## R session

```
R version 4.6.1 (2026-06-24 ucrt)
Platform: x86_64-w64-mingw32/x64
Running under: Windows 11 x64 (build 26100)

Matrix products: default
  LAPACK version 3.12.1

locale:
[1] LC_COLLATE=English_Nigeria.utf8  LC_CTYPE=English_Nigeria.utf8   
[3] LC_MONETARY=English_Nigeria.utf8 LC_NUMERIC=C                    
[5] LC_TIME=English_Nigeria.utf8    

time zone: Europe/Paris
tzcode source: internal

attached base packages:
[1] stats4    stats     graphics  grDevices utils     datasets  methods  
[8] base     

other attached packages:
 [1] lordif_0.4.2     doSNOW_1.0.20    snow_0.4-4       iterators_1.0.14
 [5] foreach_1.5.2    rms_8.2-1        Hmisc_5.3-0      mirt_1.48       
 [9] lattice_0.22-9   semTools_0.5-10  lavaan_0.7-3    

loaded via a namespace (and not attached):
 [1] mnormt_2.1.2         pbapply_1.7-5        gridExtra_2.3.1     
 [4] permute_0.9-10       testthat_3.3.2       sandwich_3.1-3      
 [7] rlang_1.3.0          magrittr_2.0.5       multcomp_1.4-32     
[10] otel_0.2.0           e1071_1.7-17         polspline_1.1.25    
[13] compiler_4.6.1       mgcv_1.9-4           vctrs_0.7.3         
[16] quantreg_6.1         quadprog_1.5-8       stringr_1.6.0       
[19] pkgconfig_2.0.3      fastmap_1.2.0        backports_1.5.1     
[22] pbivnorm_0.6.0       rmarkdown_2.32       sessioninfo_1.2.4   
[25] MatrixModels_0.5-4   xfun_0.62            splines2_0.5.4      
[28] tinytable_0.19.0     Deriv_4.3.5          parallel_4.6.1      
[31] cluster_2.1.8.2      R6_2.6.1             stringi_1.8.9       
[34] RColorBrewer_1.1-3   parallelly_1.48.0    rpart_4.1.27        
[37] brio_1.1.5           Rcpp_1.1.2           knitr_1.52          
[40] future.apply_1.20.2  zoo_1.9-1            audio_0.1-12        
[43] base64enc_0.1-6      R.utils_2.13.0       Matrix_1.7-5        
[46] splines_4.6.1        nnet_7.3-20          tidyselect_1.2.1    
[49] rstudioapi_0.19.0    vegan_2.7-6          stringfish_0.19.2   
[52] codetools_0.2-20     dcurver_0.9.3        listenv_1.1.0       
[55] tibble_3.3.1         S7_0.2.2             evaluate_1.0.5      
[58] foreign_0.8-91       future_1.76.0        survival_3.8-6      
[61] proxy_0.4-29         RcppParallel_6.2.1   pillar_1.11.1       
[64] checkmate_2.3.4      generics_0.1.4       ggplot2_4.0.3       
[67] scales_1.4.0         globals_0.20.0       qs2_0.3.1           
[70] class_7.3-23         glue_1.8.1           clipr_0.8.1         
[73] tools_4.6.1          data.table_1.18.6.1  SparseM_1.84-2      
[76] beepr_2.0            SimDesign_2.28       mvtnorm_1.4-2       
[79] grid_4.6.1           colorspace_2.1-4     nlme_3.1-169        
[82] htmlTable_2.5.0      Formula_1.2-6        cli_3.6.6           
[85] dplyr_1.2.1          gtable_0.3.6         R.methodsS3_1.8.2   
[88] digest_0.6.39        progressr_1.0.0      GPArotation_2026.8-2
[91] TH.data_1.1-5        htmlwidgets_1.6.4    farver_2.1.2        
[94] htmltools_0.5.9      R.oo_1.27.1          lifecycle_1.0.5     
[97] MASS_7.3-65         

```
