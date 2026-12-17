# Paper 2: targeted home-language configural CFA identification diagnostics.
# Diagnostic-only: does not modify the original data or invariance decisions.
args <- commandArgs(trailingOnly = FALSE)
f <- sub('^--file=', '', grep('^--file=', args, value = TRUE))
if (!length(f)) stop('Run this file with Rscript, not by pasting its contents into the console.')
ROOT <- normalizePath(file.path(dirname(normalizePath(f[1])), '..'), mustWork = TRUE)
if (!file.exists(file.path(ROOT, 'R', 'common.R'))) stop('Put this script in the project R folder beside common.R.')
setwd(ROOT)
source('R/common.R')
suppressPackageStartupMessages({library(lavaan); library(semTools)})
DEST <- file.path('outputs', 'r', 'home_language_diagnostics')
dir.create(DEST, recursive = TRUE, showWarnings = FALSE)
write_table <- function(x, name) write.csv(x, file.path(DEST, name), row.names = FALSE, na = '')
warns <- character(0)
log_warning <- function(expr) withCallingHandlers(expr, warning = function(w) {
  warns <<- c(warns, conditionMessage(w)); invokeRestart('muffleWarning')
})
# Match original 02_invariance.R category collapsing exactly, without overwriting data.
keep <- !is.na(d[['Home language']])
dd <- d[keep, , drop = FALSE]
dd$grp <- factor(dd[['Home language']], levels = 0:1, labels = GROUP_LABELS[['Home language']])
if (anyNA(dd$grp)) stop('Unexpected home-language group coding: expected 0/1.')
if (anyNA(dd[, ITEMS])) stop('Missing item responses detected. Review missing-data handling before fitting.')
raw_freq <- do.call(rbind, lapply(ITEMS, function(it) {
  t <- as.data.frame(table(Group = dd$grp, Category = dd[[it]]))
  data.frame(Item = it, t)
}))
write_table(raw_freq, 'response_frequencies_original.csv')
merges <- data.frame(Item = character(), Merged = integer(), Into = integer())
for (it in ITEMS) {
  x <- as.integer(as.character(dd[[it]]))
  repeat {
    lv <- sort(unique(x))
    if (length(lv) < 2) stop(paste('Too few categories for', it))
    tab <- table(factor(x, levels = lv), dd$grp)
    empty <- which(apply(tab, 1, function(z) any(z == 0)))
    if (!length(empty)) break
    k <- empty[1]
    target <- if (k == 1) lv[2] else if (k == length(lv)) lv[length(lv)-1] else
      if (sum(tab[k-1, ]) <= sum(tab[k+1, ])) lv[k-1] else lv[k+1]
    merges <- rbind(merges, data.frame(Item = it, Merged = lv[k], Into = target))
    x[x == lv[k]] <- target
  }
  dd[[it]] <- ordered(x)
}
write_table(merges, 'category_merges.csv')
collapsed_freq <- do.call(rbind, lapply(ITEMS, function(it) {
  t <- as.data.frame(table(Group = dd$grp, Category = dd[[it]]))
  data.frame(Item = it, t)
}))
write_table(collapsed_freq, 'response_frequencies_modelled.csv')
model <- paste0('Dis =~ ', paste(DISTRESS, collapse=' + '), '\nCon =~ ', paste(CONTROL, collapse=' + '))
fit <- log_warning(semTools::measEq.syntax(
  configural.model = model, data = dd, ordered = ITEMS,
  parameterization = 'theta', ID.fac = 'std.lv',
  ID.cat = 'Wu.Estabrook.2016', group = 'grp', group.equal = '',
  return.fit = TRUE, estimator = 'WLSMV'))
converged <- isTRUE(lavInspect(fit, 'converged'))
write_table(data.frame(Converged = converged, N = nrow(dd),
                       English = sum(dd$grp == 'English'), Yoruba = sum(dd$grp == 'Yoruba')),
            'model_status.csv')
write_table(data.frame(Warning = if (length(warns)) unique(warns) else ''), 'model_warnings.csv')
fm <- tryCatch(fitMeasures(fit), error = function(e) NULL)
if (!is.null(fm)) write_table(data.frame(Measure = names(fm), Value = as.numeric(fm)), 'fit_measures.csv')
pe <- parameterEstimates(fit, standardized = TRUE)
write_table(pe, 'parameter_estimates.csv')
write_table(subset(pe, op %in% c('=~', '|', '~~', '~1')),
            'loadings_thresholds_variances.csv')
# Investigate parameter covariance eigenvectors: a small eigenvalue may arise from
# redundancy in the *reported* parameter covariance, not necessarily non-identification.
V <- tryCatch(vcov(fit), error = function(e) {warns <<- c(warns, paste('vcov:', conditionMessage(e))); NULL})
if (!is.null(V) && nrow(V)) {
  V <- (V + t(V))/2
  eg <- eigen(V, symmetric = TRUE)
  write_table(data.frame(Index = seq_along(eg$values), Eigenvalue = eg$values), 'vcov_eigenvalues.csv')
  nsmall <- min(5L, length(eg$values))
  ranked <- order(eg$values)[seq_len(nsmall)]
  components <- do.call(rbind, lapply(ranked, function(k) {
    ix <- order(abs(eg$vectors[,k]), decreasing = TRUE)[seq_len(min(12L, nrow(V)))]
    data.frame(Eigen_index = k, Eigenvalue = eg$values[k],
               Parameter = rownames(V)[ix], Loading = eg$vectors[ix,k],
               Absolute_loading = abs(eg$vectors[ix,k]))
  }))
  write_table(components, 'small_eigenvector_components.csv')
  se <- sqrt(pmax(diag(V), 0))
  write_table(data.frame(Parameter = rownames(V), SE_from_vcov = se), 'vcov_standard_errors.csv')
}
# Rank diagnostics are descriptive, not an automatic pass/fail decision.
info <- tryCatch(lavInspect(fit, 'information'), error = function(e) NULL)
if (!is.null(info) && is.matrix(info) && nrow(info)) {
  ie <- eigen((info + t(info))/2, symmetric = TRUE, only.values = TRUE)$values
  write_table(data.frame(Index = seq_along(ie), Eigenvalue = ie), 'information_eigenvalues.csv')
}
write_table(data.frame(Warning = if (length(warns)) unique(warns) else ''), 'model_warnings.csv')
cat('\nHome-language configural diagnostics saved to:', normalizePath(DEST), '\n')
cat('Converged:', converged, '\n')
cat('Warnings:', length(unique(warns)), '\n')
cat('Do not infer scalar invariance or compare latent means from this diagnostic run.\n')
