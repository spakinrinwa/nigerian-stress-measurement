# Step R1. Confirmatory factor analysis of the ten adapted stress items (lavaan, WLSMV, items as ordinal).
#
# Models
#   M1  one factor
#   M2  two correlated factors: distress and control
#   M3  bifactor: a general factor plus orthogonal distress and control factors
#   M4  one substantive factor plus an orthogonal wording factor on the four positively worded items
#   M5  one substantive factor plus a random intercept (acquiescence) on the raw, unreversed items
#   M6  two correlated factors plus a random intercept on the raw items
# M4 asks whether the control items share only wording variance; M5 and M6 ask whether acquiescence explains the
# split or masks a correlation between the factors (Maydeu-Olivares & Coffman, 2006). In M5 and M6 the items keep their
# raw coding, so the expected correlation between distress and (raw) control is negative.
#
# Outputs (outputs/r/): cfa_fit.csv, cfa_loadings.csv, cfa_factor_correlations.csv, cfa_comparisons.csv,
#   cfa_reliability.csv, cfa_local_dependence.csv, cfa_modification_indices.csv, cfa_factor_scores.csv,
#   cfa_warnings.csv
# Locate the repository root from this script's path, so the script runs from any working directory.
if (!exists("ROOT")) {
  .f <- sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE))
  ROOT <- if (length(.f)) normalizePath(file.path(dirname(.f), "..")) else getwd()
}
if (!file.exists(file.path(ROOT, "R", "common.R")))
  stop("Cannot find the repository root. Run: Rscript <path to repository>/R/run_all.R")
setwd(ROOT)
source("R/common.R")
suppressPackageStartupMessages({ library(lavaan); library(semTools) })

j <- function(x) paste(x, collapse = " + ")
models <- list(
  M1_one_factor = paste("G =~", j(ITEMS)),
  M2_two_factor = paste0("Dis =~ ", j(DISTRESS), "\nCon =~ ", j(CONTROL)),
  M3_bifactor   = paste0("G =~ ", j(ITEMS), "\nDis =~ ", j(DISTRESS), "\nCon =~ ", j(CONTROL),
                         "\nG ~~ 0*Dis\nG ~~ 0*Con\nDis ~~ 0*Con"),
  M4_wording    = paste0("G =~ ", j(ITEMS), "\nW =~ ", j(CONTROL), "\nG ~~ 0*W"),
  M5_one_factor_RI = paste0("G =~ ", j(RAW), "\nRI =~ ", j(paste0("1*", RAW)),
                            "\nRI ~~ NA*RI\nG ~~ 0*RI"),
  M6_two_factor_RI = paste0("Dis =~ ", j(paste0(DISTRESS, "_raw")), "\nCon =~ ", j(paste0(CONTROL, "_raw")),
                            "\nRI =~ ", j(paste0("1*", RAW)), "\nRI ~~ NA*RI\nDis ~~ 0*RI\nCon ~~ 0*RI")
)

log_env <- new.env(); log_env$log <- data.frame()
fits <- list()
for (m in names(models)) {
  ord <- if (grepl("_RI$", m)) RAW else ITEMS
  fits[[m]] <- fit_logged(cfa(models[[m]], data = d, ordered = ord, estimator = "WLSMV", std.lv = TRUE),
                          m, log_env)
}

fit_tab <- do.call(rbind, Map(fit_row, fits, names(fits)))
# A solution with negative variance estimates (Heywood case) is inadmissible and must not be interpreted.
fit_tab$Admissible <- !grepl("negative", log_env$log$Warning[match(fit_tab$Model, log_env$log$Model)])
write.csv(fit_tab, "outputs/r/cfa_fit.csv", row.names = FALSE)
print(fit_tab)

std <- do.call(rbind, lapply(names(fits), function(m) {
  s <- standardizedSolution(fits[[m]])
  s$Model <- m
  s[s$op %in% c("=~", "~~") , c("Model", "lhs", "op", "rhs", "est.std", "se", "pvalue", "ci.lower", "ci.upper")]
}))
write.csv(std[std$op == "=~", ], "outputs/r/cfa_loadings.csv", row.names = FALSE)
fc <- std[std$op == "~~" & std$lhs != std$rhs & !(std$lhs %in% c(ITEMS, RAW)), ]
write.csv(fc, "outputs/r/cfa_factor_correlations.csv", row.names = FALSE)
print(fc)

# Nested comparisons (scaled difference tests). M1 is nested in M2 (factor correlation fixed at 1), in M3, M4 and M5.
cmp <- function(a, b) {
  t <- tryCatch(lavTestLRT(fits[[a]], fits[[b]]), error = function(e) NULL)
  if (is.null(t)) return(data.frame(Comparison = paste(a, "vs", b), dchisq = NA, ddf = NA, p = NA))
  data.frame(Comparison = paste(a, "vs", b), dchisq = round(t[2, "Chisq diff"], 3), ddf = t[2, "Df diff"],
             p = signif(t[2, "Pr(>Chisq)"], 4))
}
cmps <- rbind(cmp("M2_two_factor", "M1_one_factor"), cmp("M4_wording", "M1_one_factor"),
              cmp("M3_bifactor", "M1_one_factor"), cmp("M5_one_factor_RI", "M1_one_factor"))
write.csv(cmps, "outputs/r/cfa_comparisons.csv", row.names = FALSE)
print(cmps)

# Reliability: omega for the two-factor model; omega-hierarchical and explained common variance for the bifactor
# model (only meaningful if the bifactor solution is admissible; see the Admissible column of cfa_fit.csv).
# Omega for each factor of the two-factor model from its standardised loadings (latent-response scale).
L2 <- std[std$Model == "M2_two_factor" & std$op == "=~", ]
rel <- do.call(rbind, lapply(c("Dis", "Con"), function(f) {
  l <- L2$est.std[L2$lhs == f]
  data.frame(Model = "M2_two_factor", Coefficient = paste("omega", f), Value = round(sum(l)^2 / (sum(l)^2 + sum(1 - l^2)), 3))
}))
L <- std[std$Model == "M3_bifactor" & std$op == "=~", ]
g <- L$est.std[L$lhs == "G"]; s1 <- L$est.std[L$lhs == "Dis"]; s2 <- L$est.std[L$lhs == "Con"]
uniq <- 1 - tapply(L$est.std^2, L$rhs, sum)
omegaH <- sum(g)^2 / (sum(g)^2 + sum(s1)^2 + sum(s2)^2 + sum(uniq))
ecv <- sum(g^2) / (sum(g^2) + sum(s1^2) + sum(s2^2))
rel <- rbind(rel, data.frame(Model = "M3_bifactor", Coefficient = c("omega hierarchical", "ECV"),
                             Value = round(c(omegaH, ecv), 3)))
write.csv(rel, "outputs/r/cfa_reliability.csv", row.names = FALSE)
print(rel)

# Local dependence: residual polychoric correlations of the one- and two-factor models (|r| >= .10 listed) and the
# largest modification indices for correlated residuals in the two-factor model.
tryCatch({
  ld <- do.call(rbind, lapply(c("M1_one_factor", "M2_two_factor"), function(m) {
    r <- lavResiduals(fits[[m]], type = "cor")$cov
    idx <- which(abs(r) >= 0.10 & upper.tri(r), arr.ind = TRUE)
    if (!nrow(idx)) return(NULL)
    data.frame(Model = m, Item_a = rownames(r)[idx[, 1]], Item_b = colnames(r)[idx[, 2]],
               residual_r = round(r[idx], 3))
  }))
  write.csv(if (is.null(ld)) data.frame(Note = "no residual correlation >= .10") else ld,
            "outputs/r/cfa_local_dependence.csv", row.names = FALSE)
  mi <- modindices(fits$M2_two_factor, sort. = TRUE)
  mi <- mi[mi$op == "~~" & mi$lhs != mi$rhs & mi$lhs %in% ITEMS, c("lhs", "rhs", "mi", "epc", "sepc.all")]
  write.csv(head(mi, 10), "outputs/r/cfa_modification_indices.csv", row.names = FALSE)
  print(ld); print(head(mi, 10))

  # Scoring specifications: correlation of two-factor model factor scores with the unit-weighted sum scores.
  fs <- as.data.frame(lavPredict(fits$M2_two_factor))
  num <- function(v) rowSums(sapply(d[v], function(x) as.integer(as.character(x))))
  sc <- data.frame(Score = c("Distress", "Control"),
                   r_factor_score_with_sum = round(c(cor(fs$Dis, num(DISTRESS)), cor(fs$Con, num(CONTROL))), 4),
                   r_between_factor_scores = round(cor(fs$Dis, fs$Con), 4))
  write.csv(sc, "outputs/r/cfa_factor_scores.csv", row.names = FALSE)
  print(sc)
}, error = function(e) message("Local-dependence or factor-score step failed: ", conditionMessage(e)))

write.csv(log_env$log, "outputs/r/cfa_warnings.csv", row.names = FALSE)
if (any(nzchar(log_env$log$Warning))) { cat("\nWarnings (also in cfa_warnings.csv):\n"); print(log_env$log) }
