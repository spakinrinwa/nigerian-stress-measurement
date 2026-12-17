# Run all R steps from the repository root:  Rscript R/run_all.R
# Requires outputs/scored.csv from the Python steps. Writes outputs/r/ and outputs/r/session_info.txt.
# Each step runs in its own Rscript process, exactly as when it is run on its own, so that steps cannot
# share variables and every script locates the repository root from its own path.
.f <- sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE))
ROOT <- if (length(.f)) normalizePath(file.path(dirname(.f), "..")) else getwd()
if (!file.exists(file.path(ROOT, "R", "common.R")))
  stop("Cannot find the repository root. Run: Rscript <path to repository>/R/run_all.R")
setwd(ROOT)
RSCRIPT <- file.path(R.home("bin"), if (.Platform$OS.type == "windows") "Rscript.exe" else "Rscript")
STEPS <- c("R/01_cfa.R", "R/02_invariance.R", "R/03_irt.R", "R/04_home_language_diagnostics.R",
           "R/05_home_language_sensitivity.R", "R/06_latent_validity.R", "R/07_robustness.R", "R/08_dif_curves.R")
for (s in STEPS) {
  cat("\n==========", s, "==========\n")
  t0 <- Sys.time()
  status <- system2(RSCRIPT, shQuote(file.path(ROOT, s)))
  if (status != 0) stop(s, " failed (exit status ", status, ")")
  cat(sprintf("(%.0f s)\n", as.numeric(difftime(Sys.time(), t0, units = "secs"))))
}
# Load the packages the steps used, so that the session record lists their versions.
for (p in c("lavaan", "semTools", "mirt", "lordif"))
  if (requireNamespace(p, quietly = TRUE)) suppressPackageStartupMessages(library(p, character.only = TRUE))
writeLines(capture.output(sessionInfo()), "outputs/r/session_info.txt")
cat("\nDone. Results are in outputs/r/. Now run: python python/09_report.py\n")
