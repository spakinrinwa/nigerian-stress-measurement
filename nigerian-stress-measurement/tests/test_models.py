"""Checks that the hand-written estimators recover known values on simulated data.
Run from the repository root:  python tests/test_models.py"""
import sys
from pathlib import Path

import numpy as np

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'python'))
from common import fit_po, polychoric  # noqa: E402

rng = np.random.default_rng(1)

# 1. Proportional-odds model: true slope 1.2 for the matching score and 0.5 for the group (uniform DIF).
n = 4000
s, G = rng.normal(size=n), rng.integers(0, 2, n)
tau = np.array([-1.5, -0.3, 0.8, 2.0])
y = (rng.logistic(size=n)[:, None] > tau[None, :] - (1.2 * s + 0.5 * G)[:, None]).sum(1)
_, b = fit_po(y, np.c_[s, G])
print('proportional odds, true [1.20, 0.50], estimated', b.round(2))
assert np.allclose(b, [1.2, 0.5], atol=0.1)

# 2. Polychoric correlation: latent r = 0.5 and r = 0.0, cut into five categories.
for r in (0.5, 0.0):
    z = rng.multivariate_normal([0, 0], [[1, r], [r, 1]], size=3000)
    cuts = [-1.2, -0.4, 0.4, 1.2]
    x, w = np.digitize(z[:, 0], cuts), np.digitize(z[:, 1], cuts)
    est = polychoric(x, w)
    print(f'polychoric, true {r:.2f}, estimated {est:.3f}')
    assert abs(est - r) < 0.05

# 3. False-positive rate of the combined DIF test when there is no DIF (should be close to .05).
from scipy.stats import chi2  # noqa: E402
hits = 0
reps = 200
for _ in range(reps):
    n = 300
    s, G = rng.normal(size=n), rng.integers(0, 2, n)
    y = (rng.logistic(size=n)[:, None] > tau[None, :] - (1.2 * s)[:, None]).sum(1)
    ll1, _ = fit_po(y, s)
    ll3, _ = fit_po(y, np.c_[s, G, s * G])
    hits += chi2.sf(2 * (ll3 - ll1), 2) < 0.05
print(f'false-positive rate at alpha .05 with no DIF: {hits / reps:.3f} ({reps} replications)')
assert 0.01 < hits / reps < 0.10

# 4. Two correlated factors (unweighted least squares) on an exactly implied correlation matrix: recovers the
#    loadings and factor correlation, and the composite omega matches its closed form.
from common import ordinal_omega_two_factor, two_factor_loadings  # noqa: E402
la_true, lb_true, phi_true = np.array([0.6, 0.5, 0.7, 0.55]), np.array([0.65, 0.45, 0.7]), 0.3
L = np.zeros((7, 2)); L[:4, 0], L[4:, 1] = la_true, lb_true
Rt = L @ np.array([[1, phi_true], [phi_true, 1]]) @ L.T
np.fill_diagonal(Rt, 1)
la, lb, phi = two_factor_loadings(Rt, range(4), range(4, 7))
print('two-factor loadings, max error', np.abs(np.r_[la - la_true, lb - lb_true]).max().round(4),
      f'factor correlation, true {phi_true:.2f}, estimated {phi:.3f}')
assert np.allclose(np.r_[la, lb], np.r_[la_true, lb_true], atol=0.01) and abs(phi - phi_true) < 0.01
true_var = la_true.sum() ** 2 + lb_true.sum() ** 2 + 2 * phi_true * la_true.sum() * lb_true.sum()
omega_true = true_var / (true_var + (1 - la_true ** 2).sum() + (1 - lb_true ** 2).sum())
assert abs(ordinal_omega_two_factor(Rt, range(4), range(4, 7)) - omega_true) < 0.005
print('all checks passed')
