# Step R3. Graded response models (mirt) and an independent DIF check (lordif).
#
# Graded response models: one factor, two correlated factors (distress, control) and a bifactor model, estimated by
# marginal maximum likelihood, with limited-information fit (M2*, Maydeu-Olivares & Joe, 2006), AIC/BIC, item
# parameters and the factor correlation. The DIF check repeats the ordinal logistic regression with an IRT-based
# matching score (lordif; Choi, Gibbons & Crane, 2011), separately within each subscale, with the same effect-size
# criterion (the change in Nagelkerke pseudo-R2, read against .035, is reported alongside lordif's chi-square flags). It is a cross-check of
# python/06_dif.py, which uses the observed rest score.
#
# Outputs (outputs/r/): irt_fit.csv, irt_item_parameters.csv, irt_factor_correlation.csv, lordif_results.csv
# Locate the repository root from this script's path, so the script runs from any working directory.
if (!exists("ROOT")) {
  .f <- sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE))
  ROOT <- if (length(.f)) normalizePath(file.path(dirname(.f), "..")) else getwd()
}
if (!file.exists(file.path(ROOT, "R", "common.R")))
  stop("Cannot find the repository root. Run: Rscript <path to repository>/R/run_all.R")
setwd(ROOT)
source("R/common.R")
suppressPackageStartupMessages(library(mirt))

X <- data.frame(lapply(d[ITEMS], function(v) as.integer(as.character(v))))
set.seed(42)
m1 <- mirt(X, 1, itemtype = "graded", verbose = FALSE)
spec2 <- mirt.model(sprintf("Dis = %s\nCon = %s\nCOV = Dis*Con",
                            paste(match(DISTRESS, ITEMS), collapse = ","), paste(match(CONTROL, ITEMS), collapse = ",")))
m2 <- mirt(X, spec2, itemtype = "graded", verbose = FALSE)
m3 <- bfactor(X, ifelse(ITEMS %in% DISTRESS, 1, 2), itemtype = "graded", verbose = FALSE)

fitrow <- function(m, name) {
  f <- tryCatch(M2(m, type = "C2", calcNull = TRUE), error = function(e) NULL)
  data.frame(Model = name, logLik = round(extract.mirt(m, "logLik"), 2), AIC = round(extract.mirt(m, "AIC"), 2),
             BIC = round(extract.mirt(m, "BIC"), 2),
             M2 = if (is.null(f)) NA else round(f$M2, 3), df = if (is.null(f)) NA else f$df,
             p = if (is.null(f)) NA else signif(f$p, 4), RMSEA = if (is.null(f)) NA else round(f$RMSEA, 4),
             RMSEA_5 = if (is.null(f)) NA else round(f$RMSEA_5, 4), RMSEA_95 = if (is.null(f)) NA else round(f$RMSEA_95, 4),
             SRMSR = if (is.null(f)) NA else round(f$SRMSR, 4), TLI = if (is.null(f)) NA else round(f$TLI, 4),
             CFI = if (is.null(f)) NA else round(f$CFI, 4), converged = extract.mirt(m, "converged"))
}
fit <- rbind(fitrow(m1, "GRM one factor"), fitrow(m2, "GRM two factors"), fitrow(m3, "GRM bifactor"))
write.csv(fit, "outputs/r/irt_fit.csv", row.names = FALSE)
print(fit)

par2 <- coef(m2, simplify = TRUE)            # slope-intercept parameters (a1, a2, d1-d4)
sm <- summary(m2, verbose = FALSE)            # standardised loadings, communalities and factor correlation
items <- data.frame(Item = rownames(par2$items), round(par2$items, 3),
                    round(sm$rotF, 3), h2 = round(sm$h2, 3), row.names = NULL)
names(items)[names(items) %in% colnames(sm$rotF)] <- paste0("loading_", colnames(sm$rotF))
write.csv(items, "outputs/r/irt_item_parameters.csv", row.names = FALSE)
print(items)
write.csv(data.frame(Model = "GRM two factors", Correlation = round(sm$fcor[2, 1], 4)),
          "outputs/r/irt_factor_correlation.csv", row.names = FALSE)
print(sm$fcor)

if (requireNamespace("lordif", quietly = TRUE)) {
  out <- data.frame()
  for (grouping in GROUPS) {
    keep <- !is.na(d[[grouping]])
    for (sub in list(Distress = DISTRESS, Control = CONTROL)) {
      name <- if (identical(sub, DISTRESS)) "Distress" else "Control"
      resp <- X[keep, sub]
      res <- tryCatch(lordif::lordif(resp, d[[grouping]][keep], criterion = "Chisqr", alpha = 0.01,
                                     minCell = 5, model = "GRM"), error = function(e) NULL)
      if (is.null(res)) next
      st <- res$stats
      out <- rbind(out, data.frame(Grouping = grouping, Subscale = name, Item = sub[st$item],
                                   p_combined = signif(st$chi13, 4), p_uniform = signif(st$chi12, 4),
                                   p_nonuniform = signif(st$chi23, 4), dR2_McFadden = round(st$pseudo13.McFadden, 4),
                                   dR2_Nagelkerke = round(st$pseudo13.Nagelkerke, 4), flagged = res$flag))
    }
  }
  write.csv(out, "outputs/r/lordif_results.csv", row.names = FALSE)
  print(out)
} else {
  message("lordif not installed: the IRT-matched DIF check was skipped (run R/00_install.R).")
}
