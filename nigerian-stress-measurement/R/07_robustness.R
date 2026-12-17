# Step R7. Robust fit indices and a partial-invariance check of the gender latent-mean difference.
#
# 1. Robust (Savalei, 2021) CFI, TLI and RMSEA with its 90% interval for the six confirmatory models of R/01_cfa.R.
# 2. The invariance sequences of R/02_invariance.R refitted with simple equality constraints (ceq.simple = TRUE).
#    The models and the scaled chi-square are identical (checked below), but lavaan computes robust indices only
#    when equality constraints are implemented this way. Each step is judged by the same rule as in R/02 (scaled
#    chi-square difference p >= .05; decrease in CFI <= .010 and increase in RMSEA <= .015) using the ROBUST indices.
# 3. Gender latent means when item 3, flagged for gender DIF by rest-score matching (python/06_dif.py), is not
#    assumed invariant: (a) its thresholds free across gender (uniform DIF); (b) thresholds and loading free
#    (uniform and non-uniform DIF); (c) item 3 left out. Latent means are in units of the men's latent SD.
#
# Outputs (outputs/r/): robust_fit_cfa.csv, robust_invariance_fit.csv, robust_invariance_tests.csv,
#   gender_partial_fit.csv, gender_partial_latent_means.csv, robustness_warnings.csv
if (!exists("ROOT")) {
  .f <- sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE))
  ROOT <- if (length(.f)) normalizePath(file.path(dirname(.f), "..")) else getwd()
}
if (!file.exists(file.path(ROOT, "R", "common.R")))
  stop("Cannot find the repository root. Run: Rscript <path to repository>/R/run_all.R")
setwd(ROOT)
source("R/common.R")
suppressPackageStartupMessages({ library(lavaan); library(semTools) })

log_env <- new.env(); log_env$log <- data.frame()
ROBUST <- c("chisq.scaled", "df.scaled", "pvalue.scaled", "cfi.scaled", "rmsea.scaled", "cfi.robust", "tli.robust",
            "rmsea.robust", "rmsea.ci.lower.robust", "rmsea.ci.upper.robust", "srmr")
robust_row <- function(fit) {
  fm <- tryCatch(fitMeasures(fit, ROBUST), error = function(e) setNames(rep(NA_real_, length(ROBUST)), ROBUST))
  as.data.frame(t(round(unclass(fm), 4)))
}

# ---------------------------------------------------------------------------------------------- 1. CFA models
j <- function(x) paste(x, collapse = " + ")
models <- list(
  M1_one_factor = paste("G =~", j(ITEMS)),
  M2_two_factor = paste0("Dis =~ ", j(DISTRESS), "\nCon =~ ", j(CONTROL)),
  M3_bifactor   = paste0("G =~ ", j(ITEMS), "\nDis =~ ", j(DISTRESS), "\nCon =~ ", j(CONTROL),
                         "\nG ~~ 0*Dis\nG ~~ 0*Con\nDis ~~ 0*Con"),
  M4_wording    = paste0("G =~ ", j(ITEMS), "\nW =~ ", j(CONTROL), "\nG ~~ 0*W"),
  M5_one_factor_RI = paste0("G =~ ", j(RAW), "\nRI =~ ", j(paste0("1*", RAW)), "\nRI ~~ NA*RI\nG ~~ 0*RI"),
  M6_two_factor_RI = paste0("Dis =~ ", j(paste0(DISTRESS, "_raw")), "\nCon =~ ", j(paste0(CONTROL, "_raw")),
                            "\nRI =~ ", j(paste0("1*", RAW)), "\nRI ~~ NA*RI\nDis ~~ 0*RI\nCon ~~ 0*RI")
)
cfa_tab <- do.call(rbind, lapply(names(models), function(m) {
  ord <- if (grepl("_RI$", m)) RAW else ITEMS
  f <- fit_logged(cfa(models[[m]], data = d, ordered = ord, estimator = "WLSMV", std.lv = TRUE), paste("CFA", m), log_env)
  cbind(Model = m, robust_row(f))
}))
write.csv(cfa_tab, "outputs/r/robust_fit_cfa.csv", row.names = FALSE)
print(cfa_tab)

# --------------------------------------------------------------------------- 2. invariance with robust indices
# Category merging copied from R/02_invariance.R (merge a category empty in either group into its larger neighbour).
collapse_item <- function(x, g) {
  x <- as.integer(as.character(x))
  repeat {
    lv <- sort(unique(x))
    tab <- table(factor(x, levels = lv), g)
    empty <- which(rowSums(tab == 0) > 0)
    if (!length(empty)) break
    k <- empty[1]
    target <- if (k == 1) lv[2] else if (k == length(lv)) lv[k - 1] else
      if (sum(tab[k - 1, ]) >= sum(tab[k + 1, ])) lv[k - 1] else lv[k + 1]
    x[x == lv[k]] <- target
  }
  ordered(x, levels = sort(unique(x)))
}
group_data <- function(grouping) {
  dd <- d[!is.na(d[[grouping]]), , drop = FALSE]
  dd$grp <- factor(dd[[grouping]], levels = 0:1, labels = GROUP_LABELS[[grouping]])
  for (it in ITEMS) dd[[it]] <- collapse_item(dd[[it]], dd$grp)
  dd
}
fit_meq <- function(dd, items_dis, eq, partial = "", label) {
  model <- paste0("Dis =~ ", j(items_dis), "\nCon =~ ", j(CONTROL))
  tryCatch(fit_logged(
    measEq.syntax(configural.model = model, data = dd, ordered = c(items_dis, CONTROL), parameterization = "theta",
                  ID.fac = "std.lv", ID.cat = "Wu.Estabrook.2016", group = "grp", group.equal = eq,
                  group.partial = partial, return.fit = TRUE, estimator = "WLSMV", ceq.simple = TRUE),
    label, log_env), error = function(e) {
      log_env$log <- rbind(log_env$log, data.frame(Model = label, Warning = paste("ERROR:", conditionMessage(e))))
      NULL
    })
}
STEPS <- list(configural = character(), thresholds = "thresholds", metric = c("thresholds", "loadings"),
              scalar = c("thresholds", "loadings", "intercepts"))
orig_fit <- read.csv("outputs/r/invariance_fit.csv", check.names = FALSE)
inv_fit <- list(); inv_tests <- list(); scalar_fits <- list(); gdata <- list()
for (grouping in GROUPS) {
  dd <- group_data(grouping); gdata[[grouping]] <- dd
  fits <- lapply(names(STEPS), function(s) fit_meq(dd, DISTRESS, STEPS[[s]], label = paste(grouping, "/", s)))
  names(fits) <- names(STEPS)
  scalar_fits[[grouping]] <- fits$scalar
  for (s in names(STEPS)) {
    r <- robust_row(fits[[s]])
    o <- orig_fit$chisq.scaled[orig_fit$Grouping == grouping & orig_fit$Model == s]
    inv_fit[[length(inv_fit) + 1]] <- cbind(Grouping = grouping, Model = s, r,
                                            same_scaled_chisq_as_R02 = isTRUE(abs(r$chisq.scaled - o) < 0.01))
  }
  for (i in 2:length(STEPS)) {
    a <- fits[[i - 1]]; b <- fits[[i]]
    lrt <- tryCatch(lavTestLRT(a, b), error = function(e) NULL)
    p <- if (is.null(lrt)) NA_real_ else lrt[2, "Pr(>Chisq)"]
    dchi <- if (is.null(lrt)) NA_real_ else lrt[2, "Chisq diff"]
    ddf <- if (is.null(lrt)) NA_real_ else lrt[2, "Df diff"]
    dc <- fitMeasures(b, "cfi.robust") - fitMeasures(a, "cfi.robust")
    dr <- fitMeasures(b, "rmsea.robust") - fitMeasures(a, "rmsea.robust")
    lrt_ok <- is.finite(p) && p >= .05
    fit_ok <- is.finite(dc) && is.finite(dr) && dc >= -.010 && dr <= .015
    inv_tests[[length(inv_tests) + 1]] <- data.frame(
      Grouping = grouping, Comparison = paste(names(STEPS)[i - 1], "->", names(STEPS)[i]),
      dchisq = round(dchi, 3), ddf = ddf, LRT_p = signif(p, 4), dCFI_robust = round(unname(dc), 4),
      dRMSEA_robust = round(unname(dr), 4),
      Decision = if (lrt_ok && fit_ok) "Supported by both" else if (!lrt_ok && !fit_ok) "Not supported by either"
                 else "Mixed evidence")
  }
}
write.csv(do.call(rbind, inv_fit), "outputs/r/robust_invariance_fit.csv", row.names = FALSE)
write.csv(do.call(rbind, inv_tests), "outputs/r/robust_invariance_tests.csv", row.names = FALSE)
print(do.call(rbind, inv_fit)); print(do.call(rbind, inv_tests))

# ------------------------------------------------------------- 3. gender latent means without assuming item 3
dd <- gdata[["Gender"]]
thr3 <- paste0("PSS_3|t", seq_len(nlevels(dd$PSS_3) - 1))
full_eq <- STEPS$scalar
gender_models <- list(
  "Full scalar invariance (as in R/02)"           = scalar_fits[["Gender"]],
  "Item 3 thresholds free"                        = fit_meq(dd, DISTRESS, full_eq, thr3, "Gender / item 3 thresholds free"),
  "Item 3 thresholds and loading free"            = fit_meq(dd, DISTRESS, full_eq, c(thr3, "Dis=~PSS_3"),
                                                            "Gender / item 3 thresholds and loading free"),
  "Item 3 left out (five distress items)"         = fit_meq(dd, setdiff(DISTRESS, "PSS_3"), full_eq,
                                                            label = "Gender / item 3 left out")
)
pfit <- do.call(rbind, lapply(names(gender_models), function(m) {
  f <- gender_models[[m]]
  lrt <- if (m %in% names(gender_models)[2:3]) tryCatch(lavTestLRT(f, gender_models[[1]]), error = function(e) NULL) else NULL
  cbind(Model = m, robust_row(f),
        dchisq_vs_full_scalar = if (is.null(lrt)) NA else round(lrt[2, "Chisq diff"], 3),
        ddf_vs_full_scalar = if (is.null(lrt)) NA else lrt[2, "Df diff"],
        p_vs_full_scalar = if (is.null(lrt)) NA else signif(lrt[2, "Pr(>Chisq)"], 4),
        min_variance = min(parameterEstimates(f)$est[parameterEstimates(f)$op == "~~" &
                             parameterEstimates(f)$lhs == parameterEstimates(f)$rhs]))
}))
pmeans <- do.call(rbind, lapply(names(gender_models), function(m) {
  pe <- parameterEstimates(gender_models[[m]])
  lm <- pe[pe$op == "~1" & pe$lhs %in% c("Dis", "Con") & pe$group == 2, c("lhs", "est", "se", "z", "pvalue", "ci.lower", "ci.upper")]
  cbind(Model = m, Focal_group = "Women", lm)
}))
pmeans[, c("est", "se", "z", "ci.lower", "ci.upper")] <- round(pmeans[, c("est", "se", "z", "ci.lower", "ci.upper")], 3)
pmeans$pvalue <- signif(pmeans$pvalue, 4)
write.csv(pfit, "outputs/r/gender_partial_fit.csv", row.names = FALSE)
write.csv(pmeans, "outputs/r/gender_partial_latent_means.csv", row.names = FALSE)
print(pfit); print(pmeans)

write.csv(log_env$log, "outputs/r/robustness_warnings.csv", row.names = FALSE)
if (any(nzchar(log_env$log$Warning))) { cat("\nWarnings (also in robustness_warnings.csv):\n"); print(log_env$log) }
