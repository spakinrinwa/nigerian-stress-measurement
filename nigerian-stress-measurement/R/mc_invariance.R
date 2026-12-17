# Monte Carlo power and Type I error of the Paper 2 measurement-invariance tests.
#
#   Rscript R/mc_invariance.R               # 1,000 replications per condition (the reported run)
#   MC_REPS=20 Rscript R/mc_invariance.R    # quick test run, written to outputs/r/mc_invariance_test/
#
# Population model: the correlated two-factor model (distress: items 1, 2, 3, 6, 9, 10; perceived control:
# items 4, 5, 7, 8) fitted with WLSMV to the observed data of each comparison sample, after the sparse categories
# were merged by the rule of R/02_invariance.R. Its standardised loadings, thresholds and factor correlation are the
# population values. Data are generated with simsem, one call per group (latent-response formulation: latent
# variances 1, latent means 0 in both groups, residual variances 1 - loading^2, so every latent response has
# variance 1 and threshold shifts are in SD units of the latent response).
#
# Conditions, per comparison (men 206 vs women 108; English 139 vs Yoruba 159), with the non-invariant item in the
# smaller group (women; English speakers):
#   fully invariant (Type I error);
#   item 3 (distress) or item 7 (perceived control): standardised loading lower by 0.2 or 0.3
#     (the latent-response variance is kept at 1, so the thresholds keep their SD-unit meaning);
#   item 3 or item 7: one threshold (the one closest to 0, i.e. the most central) higher by 0.25 or 0.5 SD.
# Effect sizes are fixed design values; no power is computed from the observed effect sizes.
#
# Each replication is analysed exactly as the observed data were in R/02_invariance.R: empty categories in either
# group are merged with the adjacent category, then configural, thresholds, metric and scalar models are fitted
# (semTools::measEq.syntax, WLSMV, theta parameterisation, ID.fac = "std.lv", ID.cat = "Wu.Estabrook.2016"), and each
# model is checked with the same convergence and admissibility screen. The manuscript's sequence has four models;
# the thresholds model is kept so that the steps are the ones reported in Table 6.
#
# A step detects non-invariance if: scaled chi-square difference p < .05 (lavTestLRT, as in the manuscript);
# CFI change <= -0.010; RMSEA change >= 0.015 (scaled indices). Each is reported separately, together with
# "CFI or RMSEA" and "any of the three" (the last is the complement of the manuscript's "supported by both").
# Rates are computed over replications in which both models of the step converged to admissible solutions and all
# three statistics were available; rates over all replications (failures counted as non-detections) are also given.

t_start <- Sys.time()
args <- commandArgs(FALSE)
f <- sub("^--file=", "", grep("^--file=", args, value = TRUE))
ROOT <- if (length(f)) normalizePath(file.path(dirname(f[1]), ".."), mustWork = TRUE) else getwd()
setwd(ROOT)
WORKBOOK <- file.path("data", "restricted", "questionnaire_responses.xlsx")
if (!file.exists(WORKBOOK)) stop("Workbook not found at ", WORKBOOK, " (see data/README.md).")

pkgs <- c("lavaan", "semTools", "simsem", "readxl")
missing <- pkgs[!vapply(pkgs, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing)) install.packages(missing, repos = "https://cloud.r-project.org")
suppressPackageStartupMessages({
  library(lavaan); library(semTools); library(simsem); library(readxl); library(parallel)
})

set.seed(2026)
REPS <- as.integer(Sys.getenv("MC_REPS", "1000"))
OUT <- file.path("outputs", "r", if (REPS == 1000L) "mc_invariance" else "mc_invariance_test")
CKPT <- file.path(OUT, "checkpoints")
dir.create(CKPT, recursive = TRUE, showWarnings = FALSE)
N_CORES <- max(1L, min(as.integer(Sys.getenv("MC_CORES", detectCores() - 1L)), detectCores()))

ITEMS    <- paste0("PSS_", 1:10)
DISTRESS <- paste0("PSS_", c(1, 2, 3, 6, 9, 10))
CONTROL  <- paste0("PSS_", c(4, 5, 7, 8))
MODEL <- paste0("Dis =~ ", paste(DISTRESS, collapse = " + "), "\nCon =~ ", paste(CONTROL, collapse = " + "))
STEPS <- list(configural = character(), thresholds = "thresholds",
              metric = c("thresholds", "loadings"), scalar = c("thresholds", "loadings", "intercepts"))
STEP_LABELS <- c("configural -> thresholds", "thresholds -> metric", "metric -> scalar")
CRITERIA <- c("Scaled delta chi-square p < .05", "Delta CFI <= -0.010", "Delta RMSEA >= 0.015",
              "Delta CFI or delta RMSEA", "Any of the three")

# ------------------------------------------------------------------------------------------------ observed data
# Columns are located by their header text, as in python/01_score.py. In the workbook the ten items are columns
# 8-17 and gender is column 4 (column 3 is age, column 7 is home language); the positions are checked below.
v <- as.data.frame(read_excel(WORKBOOK))
find_col <- function(start) {
  hit <- which(startsWith(trimws(names(v)), start))
  if (length(hit) != 1) stop("Expected one column starting with '", start, "', found ", length(hit))
  hit
}
PSS_HEADERS <- c("1. How often do you get upset", "2. How often have you felt unable", "3. How often have you felt nervous",
                 "4. How often have you felt confident", "5. How often have you felt that things",
                 "6. How often have you found", "7. How often have you been able", "8. How often have you felt that you were on top",
                 "9. How often have you been angered", "10. How often do you feel overwhelmed")
item_cols <- vapply(PSS_HEADERS, find_col, integer(1))
gender_col <- find_col("2. GENDER")
lang_col <- find_col("5. PRIMARY LANGUAGE SPOKEN AT HOME")
cat(sprintf("Workbook: %d rows x %d columns; PSS items in columns %s; gender column %d; home language column %d\n",
            nrow(v), ncol(v), paste(range(item_cols), collapse = "-"), gender_col, lang_col))

CODES <- c("never" = 0, "almost never" = 1, "sometimes" = 2, "fairly often" = 3, "very often" = 4)
code <- function(x, map, label) {
  y <- unname(map[tolower(trimws(as.character(x)))])
  bad <- unique(x[is.na(y) & !is.na(x)])
  if (length(bad) && label != "Home language") stop("Unexpected answers in ", label, ": ", paste(bad, collapse = ", "))
  y
}
d <- data.frame(row.names = seq_len(nrow(v)))
for (k in 1:10) d[[ITEMS[k]]] <- code(v[[item_cols[k]]], CODES, ITEMS[k])
if (anyNA(d[ITEMS])) stop("Missing answers in the stress items.")
for (k in c(4, 5, 7, 8)) d[[ITEMS[k]]] <- 4 - d[[ITEMS[k]]]          # reverse-score the positively worded items
d$Gender <- code(v[[gender_col]], c(male = 0, female = 1), "Gender")
d$Language <- code(v[[lang_col]], c(english = 0, yoruba = 1), "Home language")   # other languages -> excluded

if (file.exists("outputs/scored.csv")) {                            # cross-check against the main pipeline
  s <- read.csv("outputs/scored.csv", check.names = FALSE)
  ok <- all(as.matrix(d[ITEMS]) == as.matrix(s[ITEMS])) && identical(d$Gender, as.numeric(s$Gender)) &&
    identical(is.na(d$Language), is.na(s$`Home language`)) && all(d$Language == s$`Home language`, na.rm = TRUE)
  if (!ok) stop("Scoring differs from outputs/scored.csv")
  cat("Scoring matches outputs/scored.csv\n")
}

# ------------------------------------------------------------------------------------------------ helpers
# The category-merging rule of R/02_invariance.R (collapse_item), unchanged except that it returns the merges.
collapse_item <- function(x, g) {
  x <- as.integer(as.character(x)); merges <- character(0)
  repeat {
    lv <- sort(unique(x))
    if (length(lv) < 2) stop("Fewer than two categories")
    tab <- table(factor(x, levels = lv), g)
    empty <- which(rowSums(tab == 0) > 0)
    if (!length(empty)) break
    k <- empty[1]
    target <- if (k == 1) lv[2] else if (k == length(lv)) lv[k - 1] else
      if (sum(tab[k - 1, ]) >= sum(tab[k + 1, ])) lv[k - 1] else lv[k + 1]
    merges <- c(merges, paste0(lv[k], "->", target))
    x[x == lv[k]] <- target
  }
  list(x = ordered(x, levels = sort(unique(x))), merges = merges)
}
collapse_all <- function(dd) {
  merges <- character(0)
  for (it in ITEMS) {
    r <- collapse_item(dd[[it]], dd$grp)
    dd[[it]] <- r$x
    if (length(r$merges)) merges <- c(merges, paste0(it, ":", r$merges))
  }
  list(data = dd, merges = merges)
}

getfit <- function(f, name) {
  if (is.null(f)) return(NA_real_)
  x <- tryCatch(fitMeasures(f, name), error = function(e) NA_real_)
  if (!length(x) || !is.finite(x[1])) NA_real_ else unname(x[1])
}

# The admissibility screen of R/02_invariance.R (assess), unchanged.
assess <- function(f) {
  if (is.null(f)) return(list(converged = FALSE, admissible = FALSE, issue = "Fit failed"))
  cv <- tryCatch(isTRUE(lavInspect(f, "converged")), error = function(e) FALSE)
  pe <- tryCatch(parameterEstimates(f), error = function(e) NULL)
  variances <- if (is.null(pe)) numeric() else pe$est[pe$op == "~~" & pe$lhs == pe$rhs]
  minvar <- if (length(variances)) min(variances, na.rm = TRUE) else NA_real_
  vc <- tryCatch(vcov(f), error = function(e) NULL)
  ev <- if (!is.null(vc) && nrow(vc) > 0 && all(is.finite(vc)))
    tryCatch(min(eigen((vc + t(vc)) / 2, symmetric = TRUE, only.values = TRUE)$values), error = function(e) NA_real_) else NA_real_
  lv <- tryCatch(lavInspect(f, "cov.lv"), error = function(e) NULL)
  if (!is.list(lv) && !is.null(lv)) lv <- list(lv)
  le <- if (!is.null(lv) && length(lv)) {
    z <- unlist(lapply(lv, function(x) tryCatch(min(eigen((x + t(x)) / 2, symmetric = TRUE, only.values = TRUE)$values),
                                                 error = function(e) NA_real_)))
    if (all(is.na(z))) NA_real_ else min(z, na.rm = TRUE)
  } else NA_real_
  issues <- character()
  if (!cv) issues <- c(issues, "Nonconvergence")
  if (!is.finite(minvar) || minvar < -1e-6) issues <- c(issues, "Negative or unavailable variance")
  if (!is.finite(le) || le <= 1e-6) issues <- c(issues, "Latent covariance non-positive definite or near singular")
  vc_scale <- if (!is.null(vc) && length(vc) && all(is.finite(vc))) max(1, max(abs(diag(vc)))) else NA_real_
  if (is.finite(ev) && is.finite(vc_scale) && ev < -1e-6 * vc_scale)
    issues <- c(issues, "Materially negative parameter covariance eigenvalue")
  list(converged = cv, admissible = !length(issues), issue = paste(issues, collapse = "; "))
}

# measEq.syntax(return.fit = TRUE) builds the syntax and then calls lavaan::cfa(syntax, ..., std.lv = TRUE).
# The syntax depends only on the number of categories per item, so it is built once per category pattern and
# reused; the fit is identical (checked on the observed data below).
syntax_cache <- new.env()
fit_step <- function(dd, step) {
  key <- paste(step, paste(vapply(ITEMS, function(i) nlevels(dd[[i]]), integer(1)), collapse = ""))
  syn <- syntax_cache[[key]]
  if (is.null(syn)) {
    syn <- as.character(measEq.syntax(configural.model = MODEL, data = dd, ordered = ITEMS,
      parameterization = "theta", ID.fac = "std.lv", ID.cat = "Wu.Estabrook.2016",
      group = "grp", group.equal = STEPS[[step]], estimator = "WLSMV"))
    assign(key, syn, envir = syntax_cache)
  }
  nwarn <- 0L
  fit <- tryCatch(withCallingHandlers(
    lavaan::cfa(model = syn, data = dd, ordered = ITEMS, parameterization = "theta", group = "grp",
                estimator = "WLSMV", std.lv = TRUE),
    warning = function(w) { nwarn <<- nwarn + 1L; invokeRestart("muffleWarning") }),
    error = function(e) NULL)
  list(fit = fit, nwarn = nwarn)
}

compare_steps <- function(a, b) {
  p <- tryCatch(suppressWarnings(as.numeric(lavTestLRT(a, b)[2, "Pr(>Chisq)"])), error = function(e) NA_real_)
  c(p = p, dCFI = getfit(b, "cfi.scaled") - getfit(a, "cfi.scaled"),
    dRMSEA = getfit(b, "rmsea.scaled") - getfit(a, "rmsea.scaled"))
}

# Analyse one data set: merge, fit four models, screen, compare adjacent steps.
analyse <- function(dd) {
  cl <- collapse_all(dd); dd <- cl$data
  fits <- list(); res <- list(n_merges = length(cl$merges), merges = paste(cl$merges, collapse = " "))
  for (s in names(STEPS)) {
    r <- fit_step(dd, s); a <- assess(r$fit)
    fits[[s]] <- r$fit
    res[[paste0(s, "_converged")]] <- a$converged
    res[[paste0(s, "_admissible")]] <- a$admissible
    res[[paste0(s, "_warnings")]] <- r$nwarn
    res[[paste0(s, "_issue")]] <- a$issue
  }
  nm <- names(STEPS)
  for (i in 2:4) {
    pre <- paste0("s", i - 1, "_")
    ok <- isTRUE(res[[paste0(nm[i - 1], "_admissible")]]) && isTRUE(res[[paste0(nm[i], "_admissible")]])
    cmp <- if (ok) compare_steps(fits[[nm[i - 1]]], fits[[nm[i]]]) else c(p = NA, dCFI = NA, dRMSEA = NA)
    res[[paste0(pre, "valid")]] <- ok && all(is.finite(cmp))
    res[[paste0(pre, "p")]] <- cmp[["p"]]
    res[[paste0(pre, "dCFI")]] <- cmp[["dCFI"]]
    res[[paste0(pre, "dRMSEA")]] <- cmp[["dRMSEA"]]
  }
  res
}

# ------------------------------------------------------------------------------------------------ comparisons
COMPARISONS <- list(
  Gender = list(var = "Gender", labels = c("Men", "Women")),
  "Home language" = list(var = "Language", labels = c("English", "Yoruba")))

pop_rows <- list(); obs_rows <- list()
for (cn in names(COMPARISONS)) {
  cmp <- COMPARISONS[[cn]]
  dd <- d[!is.na(d[[cmp$var]]), c(ITEMS, cmp$var)]
  dd$grp <- factor(dd[[cmp$var]], levels = 0:1, labels = cmp$labels)
  cl <- collapse_all(dd)
  dd <- cl$data
  cmp$n <- as.vector(table(dd$grp))
  cmp$focal <- which.min(cmp$n)                                  # the smaller group carries the non-invariance
  cmp$merges_observed <- cl$merges
  cmp$categories <- lapply(dd[ITEMS], function(x) as.integer(levels(x)))
  cat(sprintf("\n%s: %s = %d, %s = %d; merges in observed data: %s\n", cn, cmp$labels[1], cmp$n[1],
              cmp$labels[2], cmp$n[2], paste(cl$merges, collapse = ", ")))

  # Population model: single-group WLSMV fit of the two-factor model (delta parameterisation, std.lv).
  pfit <- cfa(MODEL, data = dd, ordered = ITEMS, estimator = "WLSMV", std.lv = TRUE)
  if (!lavInspect(pfit, "converged")) stop("Population model did not converge for ", cn)
  est <- lavInspect(pfit, "est")
  lam <- setNames(rowSums(est$lambda), rownames(est$lambda))[ITEMS]
  tau <- est$tau[, 1]
  cmp$lambda <- lam
  cmp$tau <- lapply(ITEMS, function(i) unname(tau[startsWith(names(tau), paste0(i, "|"))]))
  names(cmp$tau) <- ITEMS
  cmp$phi <- est$psi["Dis", "Con"]
  if (any(lam <= 0 | lam >= 1)) stop("Population loadings outside (0, 1) for ", cn)
  pop_rows[[cn]] <- rbind(
    data.frame(Comparison = cn, Parameter = "loading", Item = ITEMS, Index = NA, Value = unname(lam)),
    do.call(rbind, lapply(ITEMS, function(i) data.frame(Comparison = cn, Parameter = "threshold", Item = i,
                                                        Index = seq_along(cmp$tau[[i]]), Value = cmp$tau[[i]]))),
    data.frame(Comparison = cn, Parameter = "factor correlation", Item = "Dis~~Con", Index = NA, Value = cmp$phi))
  cat(sprintf("  population loadings: %s\n  factor correlation: %.3f\n",
              paste(sprintf("%s=%.2f", sub("PSS_", "", ITEMS), lam), collapse = " "), cmp$phi))

  # Check that the cached-syntax fit reproduces measEq.syntax(return.fit = TRUE) and the manuscript (Table 6).
  for (s in names(STEPS)) {
    a <- fit_step(dd, s)$fit
    b <- suppressWarnings(measEq.syntax(configural.model = MODEL, data = dd, ordered = ITEMS,
      parameterization = "theta", ID.fac = "std.lv", ID.cat = "Wu.Estabrook.2016", group = "grp",
      group.equal = STEPS[[s]], return.fit = TRUE, estimator = "WLSMV"))
    if (abs(getfit(a, "chisq.scaled") - getfit(b, "chisq.scaled")) > 1e-6) stop("Cached fit differs from measEq fit")
    obs_rows[[length(obs_rows) + 1]] <- data.frame(Comparison = cn, Model = s, chisq.scaled = getfit(a, "chisq.scaled"),
      df = getfit(a, "df.scaled"), cfi.scaled = getfit(a, "cfi.scaled"), rmsea.scaled = getfit(a, "rmsea.scaled"))
  }
  COMPARISONS[[cn]] <- cmp
}
obs <- do.call(rbind, obs_rows)
if (file.exists("outputs/r/invariance_fit.csv")) {
  ref <- read.csv("outputs/r/invariance_fit.csv")
  m <- merge(obs, ref, by.x = c("Comparison", "Model"), by.y = c("Grouping", "Model"))
  cat(sprintf("\nObserved-data fits reproduce outputs/r/invariance_fit.csv: max |diff chi-square| = %.4f, CFI = %.4f\n",
              max(abs(m$chisq.scaled.x - m$chisq.scaled.y)), max(abs(m$cfi.scaled.x - m$cfi.scaled.y))))
}
write.csv(do.call(rbind, pop_rows), file.path(OUT, "mc_population_values.csv"), row.names = FALSE)

# ------------------------------------------------------------------------------------------------ conditions
conds <- list()
for (cn in names(COMPARISONS)) {
  conds[[length(conds) + 1]] <- list(comparison = cn, item = "none", type = "invariant", size = 0)
  for (it in c("PSS_3", "PSS_7")) {
    for (dl in c(0.2, 0.3)) conds[[length(conds) + 1]] <- list(comparison = cn, item = it, type = "loading", size = dl)
    for (dt in c(0.25, 0.5)) conds[[length(conds) + 1]] <- list(comparison = cn, item = it, type = "threshold", size = dt)
  }
}
cond_label <- function(cd) switch(cd$type, invariant = "Fully invariant",
  loading = sprintf("Item %s loading -%.1f", sub("PSS_", "", cd$item), cd$size),
  threshold = sprintf("Item %s threshold +%.2f SD", sub("PSS_", "", cd$item), cd$size))

# Population syntax for one group (simsem generates each group separately).
pop_syntax <- function(lam, tau, phi) {
  paste(c(paste0("Dis =~ ", paste(sprintf("%.6f*%s", lam[DISTRESS], DISTRESS), collapse = " + ")),
          paste0("Con =~ ", paste(sprintf("%.6f*%s", lam[CONTROL], CONTROL), collapse = " + ")),
          "Dis ~~ 1*Dis", "Con ~~ 1*Con", sprintf("Dis ~~ %.6f*Con", phi),
          sprintf("%s ~~ %.6f*%s", ITEMS, 1 - lam[ITEMS]^2, ITEMS),
          vapply(ITEMS, function(i) paste0(i, " | ", paste(sprintf("%.6f*t%d", tau[[i]], seq_along(tau[[i]])),
                                                           collapse = " + ")), "")), collapse = "\n")
}

seeds <- sample.int(.Machine$integer.max, 2 * length(conds))   # drawn after set.seed(2026), before simsem runs
design <- list()
for (k in seq_along(conds)) {
  cd <- conds[[k]]; cmp <- COMPARISONS[[cd$comparison]]
  lam_f <- cmp$lambda; tau_f <- cmp$tau; shifted <- NA
  if (cd$type == "loading") lam_f[cd$item] <- lam_f[cd$item] - cd$size
  if (cd$type == "threshold") {
    tt <- tau_f[[cd$item]]; j <- which.min(abs(tt)); shifted <- j
    tt[j] <- tt[j] + cd$size
    if (is.unsorted(tt, strictly = TRUE)) stop("Threshold shift breaks the threshold order for ", cond_label(cd))
    tau_f[[cd$item]] <- tt
  }
  pops <- list(pop_syntax(cmp$lambda, cmp$tau, cmp$phi), pop_syntax(cmp$lambda, cmp$tau, cmp$phi))
  pops[[cmp$focal]] <- pop_syntax(lam_f, tau_f, cmp$phi)
  design[[k]] <- c(cd, list(id = sprintf("c%02d", k), label = cond_label(cd), focal_group = cmp$labels[cmp$focal],
    n = cmp$n, labels = cmp$labels, pops = pops, seeds = seeds[c(2 * k - 1, 2 * k)], shifted_threshold = shifted,
    pop_value = switch(cd$type, invariant = NA, loading = cmp$lambda[[cd$item]], threshold = cmp$tau[[cd$item]][shifted]),
    focal_value = switch(cd$type, invariant = NA, loading = lam_f[[cd$item]], threshold = tau_f[[cd$item]][shifted])))
}
design_tab <- do.call(rbind, lapply(design, function(x) data.frame(Condition_id = x$id, Comparison = x$comparison,
  Condition = x$label, Item = x$item, Type = x$type, Size = x$size, Modified_group = x$focal_group,
  Threshold_shifted = x$shifted_threshold, Population_value = x$pop_value, Modified_value = x$focal_value,
  Seed_group1 = x$seeds[1], Seed_group2 = x$seeds[2])))
write.csv(design_tab, file.path(OUT, "mc_design.csv"), row.names = FALSE)
cat("\nDesign:\n"); print(design_tab[, 1:10], row.names = FALSE)

# Generate the replications of one condition with simsem (dataOnly), mapping simsem's codes (1 + number of
# thresholds exceeded) back to the merged observed categories.
generate <- function(x) {
  cats <- COMPARISONS[[x$comparison]]$categories
  per_group <- lapply(1:2, function(g) sim(nRep = REPS, model = MODEL, n = x$n[g], generate = x$pops[[g]],
                                           dataOnly = TRUE, seed = x$seeds[g], silent = TRUE))
  lapply(seq_len(REPS), function(r) {
    out <- rbind(per_group[[1]][[r]], per_group[[2]][[r]])[ITEMS]
    for (i in ITEMS) out[[i]] <- cats[[i]][out[[i]]]
    out$grp <- factor(rep(x$labels, x$n), levels = x$labels)
    out
  })
}

# ------------------------------------------------------------------------------------------------ run
cat(sprintf("\n%d conditions x %d replications, %d parallel workers\n", length(design), REPS, N_CORES))
cl <- if (N_CORES > 1) makeCluster(N_CORES) else NULL
if (!is.null(cl)) {
  on.exit(stopCluster(cl), add = TRUE)
  invisible(clusterEvalQ(cl, suppressPackageStartupMessages({library(lavaan); library(semTools)})))
  clusterExport(cl, c("ITEMS", "MODEL", "STEPS", "collapse_item", "collapse_all", "getfit", "assess",
                      "syntax_cache", "fit_step", "compare_steps", "analyse"))
  invisible(clusterEvalQ(cl, { syntax_cache <- new.env(); NULL }))
}
run_batch <- function(batch) if (is.null(cl)) lapply(batch, analyse) else parLapplyLB(cl, batch, analyse)

all_reps <- list()
for (k in seq_along(design)) {
  x <- design[[k]]
  ck <- file.path(CKPT, paste0(x$id, ".rds"))
  if (file.exists(ck)) {
    saved <- readRDS(ck)
    if (identical(saved$pops, x$pops) && identical(saved$seeds, x$seeds) && nrow(saved$reps) == REPS) {
      cat(sprintf("[%2d/%d] %-14s %-28s loaded from checkpoint\n", k, length(design), x$comparison, x$label))
      all_reps[[k]] <- saved$reps; next
    }
  }
  t0 <- Sys.time()
  datasets <- generate(x)
  batches <- split(seq_len(REPS), ceiling(seq_len(REPS) / max(N_CORES * 10, 1)))
  res <- vector("list", REPS); done <- 0
  for (b in batches) {
    res[b] <- run_batch(datasets[b]); done <- done + length(b)
    el <- as.numeric(difftime(Sys.time(), t0, units = "mins"))
    cat(sprintf("\r[%2d/%d] %-14s %-28s %4d/%d reps  %5.1f min  (ETA %4.1f min)   ", k, length(design),
                x$comparison, x$label, done, REPS, el, el / done * (REPS - done)))
    flush.console()
  }
  reps <- do.call(rbind, lapply(seq_along(res), function(r) data.frame(rep = r, res[[r]], stringsAsFactors = FALSE)))
  reps <- cbind(Condition_id = x$id, reps)
  saveRDS(list(pops = x$pops, seeds = x$seeds, reps = reps), ck)
  all_reps[[k]] <- reps
  cat(sprintf("\n         all four models admissible in %d/%d; mean merges per data set %.2f\n",
              sum(reps$configural_admissible & reps$thresholds_admissible & reps$metric_admissible &
                    reps$scalar_admissible), REPS, mean(reps$n_merges)))
}
reps <- do.call(rbind, all_reps)
write.csv(reps, file.path(OUT, "mc_invariance_replications.csv"), row.names = FALSE)

# ------------------------------------------------------------------------------------------------ summarise
detect <- function(p, dc, dr) cbind(p < .05, dc <= -0.010, dr >= 0.015, dc <= -0.010 | dr >= 0.015,
                                     p < .05 | dc <= -0.010 | dr >= 0.015)
summ <- list()
for (k in seq_along(design)) {
  x <- design[[k]]; r <- reps[reps$Condition_id == x$id, ]
  conv_all <- r$configural_converged & r$thresholds_converged & r$metric_converged & r$scalar_converged
  adm_all <- r$configural_admissible & r$thresholds_admissible & r$metric_admissible & r$scalar_admissible
  D <- list(); V <- list()
  for (i in 1:3) {
    pre <- paste0("s", i, "_")
    V[[i]] <- r[[paste0(pre, "valid")]]
    D[[i]] <- detect(r[[paste0(pre, "p")]], r[[paste0(pre, "dCFI")]], r[[paste0(pre, "dRMSEA")]])
    D[[i]][!V[[i]], ] <- NA
  }
  V[[4]] <- V[[1]] & V[[2]] & V[[3]]                                 # any step: whole sequence available
  D[[4]] <- (D[[1]] | D[[2]] | D[[3]]); D[[4]][!V[[4]], ] <- NA
  for (i in 1:4) for (j in seq_along(CRITERIA)) {
    nv <- sum(V[[i]]); hits <- sum(D[[i]][, j], na.rm = TRUE); rate <- if (nv) hits / nv else NA
    summ[[length(summ) + 1]] <- data.frame(
      Condition_id = x$id, Comparison = x$comparison,
      Groups = sprintf("%s %d vs %s %d", x$labels[1], x$n[1], x$labels[2], x$n[2]),
      Modified_group = if (x$type == "invariant") NA else x$focal_group,
      Item = x$item, Type = x$type, Size = x$size, Condition = x$label,
      Step = c(STEP_LABELS, "any step")[i], Criterion = CRITERIA[j],
      Reps = REPS, N_valid = nv, Detections = hits, Rate = rate,
      MCSE = if (nv) sqrt(rate * (1 - rate) / nv) else NA,
      Rate_all_reps = hits / REPS,
      Convergence_rate = mean(conv_all), Admissible_rate = mean(adm_all), Step_valid_rate = nv / REPS,
      Extra_merge_rate = mean(r$n_merges > length(COMPARISONS[[x$comparison]]$merges_observed)),
      stringsAsFactors = FALSE)
  }
}
summ <- do.call(rbind, summ)
summ$Rate_type <- ifelse(summ$Type == "invariant", "Type I error", "Power")
write.csv(summ, file.path(OUT, "mc_invariance_results.csv"), row.names = FALSE)

# Supplementary table: one row per condition and step; columns are detection rates (%) by criterion.
pct <- function(z) ifelse(is.na(z), "-", sprintf("%.1f", 100 * z))
sup <- reshape(summ[, c("Comparison", "Condition_id", "Condition", "Step", "Criterion", "Rate")],
               idvar = c("Comparison", "Condition_id", "Condition", "Step"), timevar = "Criterion", direction = "wide")
names(sup) <- sub("^Rate\\.", "", names(sup))
adm <- unique(summ[, c("Condition_id", "Admissible_rate")])
sup <- merge(sup, adm, by = "Condition_id")
sup$Step <- factor(sup$Step, levels = c(STEP_LABELS, "any step"))
sup <- sup[order(sup$Condition_id, sup$Step), ]
sup_out <- data.frame(Comparison = sup$Comparison, Condition = sup$Condition, Step = as.character(sup$Step),
  `Delta chi-square` = pct(sup[[CRITERIA[1]]]), `Delta CFI` = pct(sup[[CRITERIA[2]]]),
  `Delta RMSEA` = pct(sup[[CRITERIA[3]]]), `Any criterion` = pct(sup[[CRITERIA[5]]]),
  `Admissible` = pct(sup$Admissible_rate), check.names = FALSE)
write.csv(sup_out, file.path(OUT, "mc_invariance_supplementary_table.csv"), row.names = FALSE)

md <- c(sprintf("Table S%s. Monte Carlo detection rates (%%) of the invariance tests (%d replications per condition).", "X", REPS), "",
        "| Comparison | Condition | Step | Δχ² p < .05 | ΔCFI ≤ −0.010 | ΔRMSEA ≥ 0.015 | Any | Admissible |",
        "|---|---|---|---:|---:|---:|---:|---:|")
prev <- ""
for (i in seq_len(nrow(sup_out))) {
  key <- paste(sup_out$Comparison[i], sup_out$Condition[i]); first <- key != prev; prev <- key
  md <- c(md, sprintf("| %s | %s | %s | %s | %s | %s | %s | %s |", if (first) sup_out$Comparison[i] else "",
    if (first) sup_out$Condition[i] else "", sup_out$Step[i], sup_out[i, 4], sup_out[i, 5], sup_out[i, 6], sup_out[i, 7],
    if (first) sup_out$Admissible[i] else ""))
}
md <- c(md, "", paste0(
  "Note. Data were generated from the two-factor model fitted to the observed data of each comparison sample ",
  "(WLSMV), with latent means and variances equal across groups. Non-invariance was introduced in the smaller group ",
  "(women; English home language): the standardised loading of item 3 or item 7 lowered by 0.2 or 0.3, or its most ",
  "central threshold raised by 0.25 or 0.5 SD of the latent response. Each replication was analysed as the observed ",
  "data: empty categories merged with the adjacent category, configural, thresholds, metric and scalar models fitted ",
  "with WLSMV and the theta parameterisation under the Wu and Estabrook (2016) identification. Rates are percentages of ",
  "replications in which both models of the step gave admissible solutions. Fully invariant rows are Type I error ",
  "rates; other rows are power. Any = at least one criterion met (the complement of support by both criteria). ",
  "Any step = non-invariance detected at one or more of the three steps. Admissible = all four models converged ",
  "to admissible solutions."))
writeLines(md, file.path(OUT, "mc_invariance_supplementary_table.md"), useBytes = TRUE)

writeLines(c(capture.output(sessionInfo()), "", sprintf("Run time: %.1f min, %d workers, %d replications per condition",
             as.numeric(difftime(Sys.time(), t_start, units = "mins")), N_CORES, REPS)),
           file.path(OUT, "mc_invariance_session_info.txt"))
cat(sprintf("\nDone in %.1f min. Results in %s/\n", as.numeric(difftime(Sys.time(), t_start, units = "mins")), OUT))
