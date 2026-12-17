# Step R6. Latent correlations of the distress and control factors with the criteria (exploratory).
#
# The two-factor model (M2 of R/01_cfa.R; WLSMV, items ordinal, std.lv) is extended with one criterion at a time:
#   - stress symptoms: a factor measured by the seven ordinal symptom items (SYM_1 to SYM_7), all respondents;
#   - each single-item criterion: a single-indicator factor fixed to equal the item's latent response
#     (loading 1, variance 1; with the delta parameterisation its residual variance is then zero), so the
#     correlation is corrected for measurement error in the stress items only. Extended-form respondents (n = 264).
# The correlations of Dis and Con with the criterion factor are compared with the Spearman correlations of the sum
# scores in outputs/validity.csv. Higher control scores indicate less perceived control.
#
# Outputs (outputs/r/): latent_validity.csv (correlations with 95% CIs), latent_validity_fit.csv,
#   latent_validity_warnings.csv
if (!exists("ROOT")) {
  .f <- sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE))
  ROOT <- if (length(.f)) normalizePath(file.path(dirname(.f), "..")) else getwd()
}
if (!file.exists(file.path(ROOT, "R", "common.R")))
  stop("Cannot find the repository root. Run: Rscript <path to repository>/R/run_all.R")
setwd(ROOT)
source("R/common.R")
suppressPackageStartupMessages(library(lavaan))

SYM <- paste0("SYM_", 1:7)
for (v in SYM) d[[v]] <- droplevels(ordered(d[[v]], levels = 0:3))
CRIT <- c("Physical exhaustion", "Sleep quality", "Mental wellbeing", "Quality-of-life satisfaction",
          "Social support")
# lavaan needs syntactic names for the single-item criteria.
CRIT_VAR <- setNames(paste0("crit_", seq_along(CRIT)), CRIT)
for (k in CRIT) d[[CRIT_VAR[[k]]]] <- droplevels(ordered(d[[k]], levels = 0:4))

j <- function(x) paste(x, collapse = " + ")
M2 <- paste0("Dis =~ ", j(DISTRESS), "\nCon =~ ", j(CONTROL))

specs <- list(list(label = "Stress symptoms", model = paste0(M2, "\nCrit =~ ", j(SYM)), ord = c(ITEMS, SYM),
                   data = d))
ext <- d[!is.na(d[[CRIT[1]]]), ]
for (k in CRIT) {
  v <- CRIT_VAR[[k]]
  specs[[length(specs) + 1]] <- list(label = k, model = paste0(M2, "\nCrit =~ 1*", v, "\nCrit ~~ 1*Crit"),
                                     ord = c(ITEMS, v), data = ext)
}

log_env <- new.env(); log_env$log <- data.frame()
rows <- list(); fits <- list()
for (s in specs) {
  fit <- fit_logged(cfa(s$model, data = s$data, ordered = s$ord, estimator = "WLSMV", std.lv = TRUE),
                    s$label, log_env)
  fits[[s$label]] <- fit_row(fit, s$label)
  st <- standardizedSolution(fit)
  for (f in c("Dis", "Con")) {
    r <- st[st$op == "~~" & ((st$lhs == f & st$rhs == "Crit") | (st$lhs == "Crit" & st$rhs == f)), ]
    rows[[length(rows) + 1]] <- data.frame(Criterion = s$label, N = lavInspect(fit, "nobs"),
                                           Factor = ifelse(f == "Dis", "Distress", "Control"),
                                           r = r$est.std, se = r$se, lo = r$ci.lower, hi = r$ci.upper,
                                           p = r$pvalue, converged = lavInspect(fit, "converged"))
  }
}
res <- do.call(rbind, rows)
res[, c("r", "se", "lo", "hi")] <- round(res[, c("r", "se", "lo", "hi")], 3)
res$p <- signif(res$p, 3)
write.csv(res, "outputs/r/latent_validity.csv", row.names = FALSE)
write.csv(do.call(rbind, fits), "outputs/r/latent_validity_fit.csv", row.names = FALSE)
write.csv(log_env$log, "outputs/r/latent_validity_warnings.csv", row.names = FALSE)
print(res)
