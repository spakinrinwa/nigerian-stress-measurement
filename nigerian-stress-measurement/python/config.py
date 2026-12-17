"""Shared settings: file locations, item keys, response codes, group definitions and criterion measures.

Every script imports this module, so a change here (for example the location of the workbook) applies everywhere.
Columns are found by the start of their header text, not by position, and the scripts stop with an error if a
header is missing or a response falls outside the expected codes.
"""
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
WORKBOOK = ROOT / 'data' / 'restricted' / 'questionnaire_responses.xlsx'
OUT = ROOT / 'outputs'
SEED = 42
N_BOOT = 1000          # bootstrap replicates for intervals

# ---------------------------------------------------------------- perceived-stress items (adapted from the PSS-10)
PSS_HEADERS = [
    '1. How often do you get upset because of something unexpected happened?',
    '2. How often have you felt unable to control the important things in your life?',
    '3. How often have you felt nervous and stressed?',
    '4. How often have you felt confident about your ability to handle your personal problems?',
    '5. How often have you felt that things were going your way?',
    '6. How often have you found that you could not cope with all the things you had to do?',
    '7. How often have you been able to control irritations in your life?',
    '8. How often have you felt that you were on top of things?',
    '9. How often have you been angered because of things that happened outside of your control?',
    '10. How often do you feel overwhelmed?',
]
# Published PSS-10 wording (Cohen & Williamson, 1988), each item preceded by the stem "In the last month, how often
# have you ...". Used only by 00_audit.py to list the adaptations. [CHECK against the official form before citing.]
PSS10_ORIGINAL = [
    'been upset because of something that happened unexpectedly?',
    'felt that you were unable to control the important things in your life?',
    'felt nervous and "stressed"?',
    'felt confident about your ability to handle your personal problems?',
    'felt that things were going your way?',
    'found that you could not cope with all the things that you had to do?',
    'been able to control irritations in your life?',
    'felt that you were on top of things?',
    'been angered because of things that were outside of your control?',
    'felt difficulties were piling up so high that you could not overcome them?',
]
PSS_CODES = {'never': 0, 'almost never': 1, 'sometimes': 2, 'fairly often': 3, 'very often': 4}
ITEMS = [f'PSS_{k}' for k in range(1, 11)]
POSITIVE = ['PSS_4', 'PSS_5', 'PSS_7', 'PSS_8']           # positively worded, reverse-scored (4 - raw)
DISTRESS = ['PSS_1', 'PSS_2', 'PSS_3', 'PSS_6', 'PSS_9', 'PSS_10']
CONTROL = POSITIVE                                         # higher control score = less sense of control
SCALES = {'Distress': DISTRESS, 'Control': CONTROL, 'Total': ITEMS}

# ---------------------------------------------------------------- stress-symptom items (criterion, all respondents)
SYM_HEADERS = [
    '1. I find it hard to wind down after activities.',
    '2. I often over-react to situations.',
    '3. I think that I am using a lot of nervous energy.',
    '4. I often impatient when delayed',
    '5. I am often agitated.',
    '6. I find it difficult to relax.',
    '7. I can',                                            # "I can't tolerate any disturbance" (curly apostrophe)
]
SYM_CODES = {'not at all': 0, 'sometimes': 1, 'often': 2, 'most of the time': 3}
SYM_START = 17                                             # the symptom block follows the ten stress items

# ---------------------------------------------------------------- single-item criteria (extended sections)
CRITERIA = {
    'Physical exhaustion': ('3. During the past month, how often have you felt physically exhausted?',
                            {'never': 0, 'rarely': 1, 'sometimes': 2, 'often': 3, 'always': 4}, 'positive'),
    'Sleep quality': ('2. How would you rate the quality of your sleep?',
                      {'very poor': 0, 'poor': 1, 'fair': 2, 'good': 3, 'very good': 4}, 'negative'),
    'Mental wellbeing': ('1. Overall, how would you rate your current mental wellbeing?',
                         {'poor': 0, 'fair': 1, 'good': 2, 'very good': 3, 'excellent': 4}, 'negative'),
    'Quality-of-life satisfaction': ('2. Overall, how satisfied are you with your quality of life?',
                                     {'very dissatisfied': 0, 'dissatisfied': 1, 'neutral': 2, 'satisfied': 3,
                                      'very satisfied': 4}, 'negative'),
    'Social support': ('3. How supported do you feel by people around you?',
                       {'very unsupported': 0, 'unsupported': 1, 'neutral': 2, 'supported': 3,
                        'very supported': 4}, 'negative'),
}
# Expected direction of the correlation with distress, stated before analysis (used in the Method section).
SYMPTOMS_EXPECTED = 'positive'

# ---------------------------------------------------------------- demographic groupings (reference = 0, focal = 1)
DEMOGRAPHICS = {
    'Age': 'SECTION A: SOCIO-DEMOGRAPHIC INFORMATION',
    'Gender': '2. GENDER',
    'Level': '3. CURRENT LEVEL OF STUDY',
    'Accommodation': '4. ACCOMODATION TYPE',
    'Home language': '5. PRIMARY LANGUAGE SPOKEN AT HOME',
}
GROUPS = {
    'Gender': ({'male': 0, 'female': 1}, ('Men', 'Women')),
    'Home language': ({'english': 0, 'yoruba': 1}, ('English', 'Yoruba')),
    'Level': ({'100 lvl': 0, '200 lvl': 0, '300 lvl': 1, '400 lvl': 1, '500 lvl': 1, 'postgraduate': 1},
              ('100-200 level', '300 level and above')),
    'Age': ({'16-20': 0, '21-25': 1, '26-30': 1, '21-25, 26-30': 1}, ('16-20 years', '21 years and over')),
    'Accommodation': ({'on-campus hostel': 1, 'off-campus hostel': 0, 'with family': 0, 'off-campus apartment': 0,
                       'my house': 0}, ('Off campus or with family', 'On-campus hostel')),
}
# Groupings also tested by multi-group CFA in R (the others are tested by item-level DIF only).
INVARIANCE_GROUPS = ['Gender', 'Home language']

# ---------------------------------------------------------------- DIF decision rules
DIF_THRESHOLDS = (0.035, 0.07)    # Jodoin & Gierl (2001): negligible / moderate / large, Nagelkerke delta R2
FDR_Q = 0.05                      # Benjamini-Hochberg across all item-by-grouping tests

# ---------------------------------------------------------------- response-quality screening
LONGSTRING_MAX = 10               # identical answers to all ten stress items (raw coding) counts as straight-lining
MAHAL_ALPHA = 0.001               # multivariate outliers on the ten items: chi-square(10) at p < .001
