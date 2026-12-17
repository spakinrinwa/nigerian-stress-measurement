# Install the R packages used by the confirmatory and item response models (run once).
pkgs <- c("lavaan", "semTools", "mirt", "lordif")
missing <- pkgs[!vapply(pkgs, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing)) install.packages(missing, repos = "https://cloud.r-project.org")
for (p in pkgs) cat(sprintf("%-9s %s\n", p, as.character(packageVersion(p))))
