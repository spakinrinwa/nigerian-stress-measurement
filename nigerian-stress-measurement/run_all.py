"""Run the Python steps in order, then print the commands for the R steps.

    python run_all.py            # tests, then steps 01-09; about 10 minutes on a laptop CPU (bootstrap intervals take most of it)
    Rscript R/run_all.R          # confirmatory, invariance and IRT models
    python python/09_report.py   # writes outputs/results_summary.md
"""
import subprocess
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parent
STEPS = ['01_score.py', '02_audit.py', '03_descriptives.py', '04_response_quality.py', '05_reliability.py',
         '06_dif.py', '07_validity.py', '07b_incremental_validity.py', '08_sensitivity.py', '09_report.py']

subprocess.run([sys.executable, str(ROOT / 'tests' / 'test_models.py')], check=True)
for s in STEPS:
    t = time.time()
    print(f'\n========== {s} ==========', flush=True)
    subprocess.run([sys.executable, str(ROOT / 'python' / s)], check=True, cwd=ROOT / 'python')
    print(f'({time.time() - t:.0f} s)')
print('\nPython steps done. Next, from the repository root:\n  Rscript R/00_install.R   (once)\n'
      '  Rscript R/run_all.R\n  python python/09_report.py')
