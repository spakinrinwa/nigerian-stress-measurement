# Data

The scripts expect the questionnaire workbook at

    data/restricted/questionnaire_responses.xlsx

This is the full Google Forms export (314 rows, 83 columns). It is not part of the repository: it contains free-text
answers and submission times and is available from the author on reasonable request, subject to the ethical approval.
`.gitignore` keeps everything in `data/restricted/` out of version control.

To use a different location, change `WORKBOOK` in `python/config.py`.
