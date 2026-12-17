# Shared settings and helpers for the R scripts. Run every script from the repository root, for example
#   Rscript R/run_all.R
if (!file.exists("outputs/scored.csv"))
  stop("outputs/scored.csv not found: run the Python steps first (python run_all.py) from the repository root.")
dir.create("outputs/r", showWarnings = FALSE, recursive = TRUE)

d <- read.csv("outputs/scored.csv", check.names = FALSE)
ITEMS    <- paste0("PSS_", 1:10)
DISTRESS <- paste0("PSS_", c(1, 2, 3, 6, 9, 10))
CONTROL  <- paste0("PSS_", c(4, 5, 7, 8))          # reverse-scored: higher = less sense of control
RAW      <- paste0(ITEMS, "_raw")
GROUPS   <- c("Gender", "Home language")
GROUP_LABELS <- list(Gender = c("Men", "Women"), "Home language" = c("English", "Yoruba"))

for (v in c(ITEMS, RAW)) d[[v]] <- droplevels(ordered(d[[v]], levels = 0:4))

FIT_NAMES <- c("chisq.scaled", "df.scaled", "pvalue.scaled", "cfi.scaled", "tli.scaled",
               "rmsea.scaled", "rmsea.ci.lower.scaled", "rmsea.ci.upper.scaled", "srmr",
               "cfi.robust", "tli.robust", "rmsea.robust")

fit_row <- function(fit, model) {
  fm <- tryCatch(lavaan::fitMeasures(fit), error = function(e) NULL)
  vals <- if (is.null(fm)) rep(NA, length(FIT_NAMES)) else
    vapply(FIT_NAMES, function(n) if (n %in% names(fm)) unname(fm[[n]]) else NA_real_, numeric(1))
  data.frame(Model = model, t(round(vals, 4)), converged = lavaan::lavInspect(fit, "converged"),
             check.names = FALSE)
}

# Fit a lavaan model and keep any warnings, so that improper solutions are reported rather than hidden.
fit_logged <- function(expr, label, log_env) {
  warns <- character(0)
  fit <- withCallingHandlers(expr, warning = function(w) {
    warns <<- c(warns, conditionMessage(w)); invokeRestart("muffleWarning")
  })
  log_env$log <- rbind(log_env$log, data.frame(Model = label,
                       Warning = if (length(warns)) paste(unique(warns), collapse = " | ") else ""))
  fit
}
