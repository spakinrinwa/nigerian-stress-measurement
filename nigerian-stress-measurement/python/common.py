"""Functions shared by the analysis scripts: reading the scored file, polychoric correlations, reliability
coefficients, the proportional-odds model used for DIF, and the Benjamini-Hochberg correction."""
import numpy as np
import pandas as pd
from scipy.optimize import minimize, minimize_scalar
from scipy.special import expit
from scipy.stats import multivariate_normal, norm

import config as C


def out(*parts):
    """Path inside outputs/, creating the folder if needed."""
    p = C.OUT.joinpath(*parts)
    p.parent.mkdir(parents=True, exist_ok=True)
    return p


def load_scored():
    f = out('scored.csv')
    if not f.exists():
        raise SystemExit('outputs/scored.csv not found: run python/01_score.py first.')
    return pd.read_csv(f)


# ------------------------------------------------------------------------------------------- polychoric correlations
def _thresholds(x, k):
    cum = np.cumsum(np.bincount(x, minlength=k))[:-1] / len(x)
    return np.concatenate([[-10.0], norm.ppf(np.clip(cum, 1e-6, 1 - 1e-6)), [10.0]])


def polychoric(x, y, k=5):
    """Two-step maximum-likelihood polychoric correlation (thresholds from the margins, then r)."""
    x, y = np.asarray(x, int), np.asarray(y, int)
    tx, ty = _thresholds(x, k), _thresholds(y, k)
    n = np.zeros((k, k))
    np.add.at(n, (x, y), 1)
    u, v = np.meshgrid(tx, ty, indexing='ij')
    pts = np.c_[u.ravel(), v.ravel()]

    def nll(r):
        F = multivariate_normal.cdf(pts, mean=[0, 0], cov=[[1, r], [r, 1]]).reshape(k + 1, k + 1)
        P = F[1:, 1:] - F[:-1, 1:] - F[1:, :-1] + F[:-1, :-1]
        return -(n * np.log(np.clip(P, 1e-12, None))).sum()

    return minimize_scalar(nll, bounds=(-0.995, 0.995), method='bounded', options={'xatol': 1e-4}).x


def polychoric_matrix(X, names, k=5):
    X = np.asarray(X, int)
    m = X.shape[1]
    R = np.eye(m)
    for a in range(m):
        for b in range(a + 1, m):
            R[a, b] = R[b, a] = polychoric(X[:, a], X[:, b], k)
    return pd.DataFrame(R, index=names, columns=names)


# ------------------------------------------------------------------------------------------- reliability
def cronbach_alpha(M):
    M = np.asarray(M, float)
    k = M.shape[1]
    return k / (k - 1) * (1 - M.var(0, ddof=1).sum() / M.sum(axis=1).var(ddof=1))


def ordinal_alpha(R):
    R = np.asarray(R)
    k = len(R)
    return k / (k - 1) * (1 - k / R.sum())


def one_factor_loadings(R):
    """Unweighted least-squares (minres) one-factor solution of a correlation matrix."""
    R = np.asarray(R)
    k = len(R)

    def f(l):
        E = R - np.outer(l, l)
        np.fill_diagonal(E, 0)
        return (E ** 2).sum()

    l = minimize(f, np.full(k, 0.5), method='L-BFGS-B', bounds=[(-0.999, 0.999)] * k).x
    return l * np.sign(l.sum())


def ordinal_omega(R):
    l = one_factor_loadings(R)
    return l.sum() ** 2 / (l.sum() ** 2 + (1 - l ** 2).sum())


def two_factor_loadings(R, idx_a, idx_b):
    """Unweighted least-squares fit of two correlated factors with independent clusters (each item loads on one
    factor only) to a correlation matrix. Returns the loadings of the items in idx_a and idx_b and the factor
    correlation."""
    R = np.asarray(R)
    ia, ib = list(idx_a), list(idx_b)
    order = ia + ib
    S = R[np.ix_(order, order)]
    na = len(ia)

    def implied(p):
        la, lb, phi = p[:na], p[na:-1], p[-1]
        L = np.zeros((len(order), 2))
        L[:na, 0], L[na:, 1] = la, lb
        return L @ np.array([[1, phi], [phi, 1]]) @ L.T

    def f(p):
        E = S - implied(p)
        np.fill_diagonal(E, 0)
        return (E ** 2).sum()

    p = minimize(f, np.r_[np.full(len(order), 0.5), 0.0], method='L-BFGS-B',
                 bounds=[(-0.999, 0.999)] * len(order) + [(-0.999, 0.999)]).x
    la, lb, phi = p[:na], p[na:-1], p[-1]
    sa, sb = np.sign(la.sum()), np.sign(lb.sum())   # orient each factor so that its loadings sum positive
    return la * sa, lb * sb, phi * sa * sb


def ordinal_omega_two_factor(R, idx_a, idx_b):
    """Omega of the unit-weighted total of two subscales under the two correlated factors model: the share of the
    total's latent-response variance due to the two common factors (a composite reliability, not a measure of
    unidimensionality)."""
    la, lb, phi = two_factor_loadings(R, idx_a, idx_b)
    true = la.sum() ** 2 + lb.sum() ** 2 + 2 * phi * la.sum() * lb.sum()
    return true / (true + (1 - la ** 2).sum() + (1 - lb ** 2).sum())


# ------------------------------------------------------------------------------------------- proportional-odds model
def fit_po(y, X, return_diagnostics=False):
    """Fit cumulative-logit model; optionally return convergence diagnostics.

    Original two-value return is preserved for other project scripts.
    Failed optimisation raises RuntimeError rather than silently returning estimates.
    """
    y = np.asarray(y)
    X = np.asarray(X, float).reshape(len(y), -1)
    if len(y) == 0 or not np.isfinite(X).all():
        raise ValueError('Empty sample or non-finite predictors')
    cats = np.unique(y)
    yy = np.searchsorted(cats, y)
    K, (n, p) = len(cats), X.shape
    if K < 2:
        raise ValueError('Item has fewer than two observed response categories')

    def nll(th):
        # Protect the threshold spacing exponential against numerical overflow.
        with np.errstate(over='ignore', invalid='ignore'):
            tau = np.cumsum(np.concatenate([[th[0]], np.exp(th[1:K - 1])]))
            b = th[K - 1:]
            cdf = expit(tau[None, :] - (X @ b)[:, None])
            cdf = np.hstack([np.zeros((n, 1)), cdf, np.ones((n, 1))])
            prob = cdf[np.arange(n), yy + 1] - cdf[np.arange(n), yy]
        if not np.isfinite(prob).all():
            return 1e20
        return -np.log(np.clip(prob, 1e-12, None)).sum()

    th0 = np.concatenate([[-1.0], np.zeros(K - 2), np.zeros(p)])
    attempts = []
    for method, start in [('BFGS', th0), ('L-BFGS-B', th0)]:
        result = minimize(nll, start, method=method,
                          options={'maxiter': 2000, 'ftol': 1e-11} if method == 'L-BFGS-B'
                          else {'maxiter': 2000, 'gtol': 1e-5})
        attempts.append((method, result))
        if result.success and np.isfinite(result.fun) and np.isfinite(result.x).all():
            diagnostics = dict(converged=True, method=method, status=int(result.status),
                               message=str(result.message), iterations=int(getattr(result, 'nit', -1)),
                               negative_log_likelihood=float(result.fun))
            answer = (-float(result.fun), result.x[K - 1:])
            return (*answer, diagnostics) if return_diagnostics else answer
    detail = '; '.join(f'{method}: {r.message}' for method, r in attempts)
    raise RuntimeError('Proportional-odds optimisation did not converge: ' + detail)


def nagelkerke(ll, ll0, n):
    cs = 1 - np.exp(2 * (ll0 - ll) / n)
    return cs / (1 - np.exp(2 * ll0 / n))


def bh_qvalues(p):
    p = np.asarray(p, float)
    o = np.argsort(p)
    m = len(p)
    q = np.empty(m)
    q[o] = np.minimum.accumulate((p[o] * m / np.arange(1, m + 1))[::-1])[::-1]
    return np.minimum(q, 1)


def cohen_d(a, b):
    a, b = np.asarray(a, float), np.asarray(b, float)
    sp = np.sqrt(((len(a) - 1) * a.var(ddof=1) + (len(b) - 1) * b.var(ddof=1)) / (len(a) + len(b) - 2))
    return (a.mean() - b.mean()) / sp
