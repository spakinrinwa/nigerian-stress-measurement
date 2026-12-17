# Step R8. Expected item score curves by gender from the lordif (IRT-matched) DIF analysis of R/03_irt.R.
#
# 1. Reruns lordif exactly as in R/03_irt.R (same items and subscales, lordif's own category merging with
#    minCell = 5, criterion "Chisqr", alpha = .01, GRM, seed 42, both groupings) and stops unless the results
#    reproduce outputs/r/lordif_results.csv and the manuscript's Table 7.
# 2. For every item, refits lordif's full DIF model (Model 3: ordinal logistic regression of the item on the IRT
#    trait, group and their interaction, which yields the reported chi-square and change in R2) on lordif's final
#    trait estimates and merged categories, checks that it reproduces lordif's statistics, and plots the expected
#    item score against the trait for men and women. lordif's own GRM true-score functions are not used because
#    lordif gives group-specific parameters only to items it flags at alpha = .01; item 3 (p = .041) is not
#    flagged, so its GRM curves would coincide for men and women by construction.
# 3. Expected scores are on the 0-4 response scale: each merged category is scored as the mean original response of
#    the respondents in it (e.g. item 3 merges responses 0-2 into one category).
# 4. Perceived-control items were fitted reverse-scored (higher = less control). They are plotted in their original
#    direction by flipping both axes only (trait -> -trait, score -> 4 - score); no model is refitted.
#
# Outputs (outputs/figures/): fig_dif_item3_gender.png/.pdf (main text), figS_dif_all_items_gender.png/.pdf
#   (supplement), dif_curves_gender.csv (plotted values), dif_curves_check.csv (reproduction checks),
#   dif_curves_session_info.txt (R and package versions)
if (!exists("ROOT")) {
  .f <- sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE))
  ROOT <- if (length(.f)) normalizePath(file.path(dirname(.f), "..")) else getwd()
}
if (!file.exists(file.path(ROOT, "R", "common.R")))
  stop("Cannot find the repository root. Run: Rscript <path to repository>/R/run_all.R")
setwd(ROOT)
source("R/common.R")
suppressPackageStartupMessages({ library(lordif); library(rms) })
dir.create("outputs/figures", showWarnings = FALSE, recursive = TRUE)

SHORT <- c(PSS_1 = "Upset by something unexpected", PSS_2 = "Unable to control important things",
           PSS_3 = "Nervous and stressed", PSS_4 = "Confident handling personal problems",
           PSS_5 = "Things going your way", PSS_6 = "Could not cope with all to do",
           PSS_7 = "Able to control irritations", PSS_8 = "On top of things",
           PSS_9 = "Angered by things outside control", PSS_10 = "Overwhelmed")
COL <- c(Men = "#2a78d6", Women = "#eb6834")        # categorical slots 1 and 2
LTY <- c(Men = 1, Women = 2)                         # line type as a second cue (print, colour vision)

# ------------------------------------------------------------------------------- 1. rerun lordif as in R/03_irt.R
X <- data.frame(lapply(d[ITEMS], function(v) as.integer(as.character(v))))
set.seed(42)
runs <- list(); rerun <- data.frame()
for (grouping in GROUPS) {
  keep <- !is.na(d[[grouping]])
  for (name in c("Distress", "Control")) {
    sub <- if (name == "Distress") DISTRESS else CONTROL
    res <- lordif(X[keep, sub], d[[grouping]][keep], criterion = "Chisqr", alpha = 0.01, minCell = 5, model = "GRM")
    runs[[paste(grouping, name)]] <- list(res = res, keep = keep, items = sub)
    st <- res$stats
    rerun <- rbind(rerun, data.frame(Grouping = grouping, Subscale = name, Item = sub[st$item],
                                     p_combined = signif(st$chi13, 4), dR2_Nagelkerke = round(st$pseudo13.Nagelkerke, 4),
                                     flagged = res$flag))
  }
}
saved <- read.csv("outputs/r/lordif_results.csv", check.names = FALSE)
m <- merge(rerun, saved, by = c("Grouping", "Subscale", "Item"), suffixes = c("", "_saved"))
same_as_saved <- nrow(m) == 20 && all(abs(m$p_combined - m$p_combined_saved) < 1e-4) &&
  all(abs(m$dR2_Nagelkerke - m$dR2_Nagelkerke_saved) < 1e-4) && all(m$flagged == m$flagged_saved)
table7 <- data.frame(Grouping = c("Gender", "Gender", "Home language"), Item = c("PSS_3", "PSS_6", "PSS_2"),
                     dR2_table7 = c(0.013, 0.034, 0.025), p_table7 = c(".041", "< .001", ".006"))
t7 <- merge(table7, rerun, by = c("Grouping", "Item"))
p_fmt <- ifelse(t7$p_combined < .001, "< .001", sub("^0", "", sprintf("%.3f", t7$p_combined)))
# lordif stores R2 changes to 4 decimals; Table 7 rounds them to 3 (0.0245 -> 0.025), so allow half a unit.
t7$matches <- abs(t7$dR2_Nagelkerke - t7$dR2_table7) <= 0.0005 + 1e-9 & p_fmt == t7$p_table7
print(t7)
if (!same_as_saved || !all(t7$matches)) stop("lordif rerun does not reproduce Table 7 / lordif_results.csv: stopping.")
cat("lordif rerun reproduces lordif_results.csv (all 20 rows) and Table 7.\n")

# ------------------------------------------------------------------------- 2. curves from lordif's Model 3, gender
curves <- data.frame(); checks <- data.frame()
for (name in c("Distress", "Control")) {
  r <- runs[[paste("Gender", name)]]
  res <- r$res
  # Final trait estimate: the multi-group calibration if any item was flagged, else the single-group calibration.
  theta <- if (!is.null(res$calib.sparse$theta)) res$calib.sparse$theta else res$calib$theta
  g <- d$Gender[r$keep]
  grid <- seq(min(theta), max(theta), length.out = 201)
  for (k in seq_along(r$items)) {
    it <- r$items[k]
    y <- res$recoded[[k]]
    orig <- X[r$keep, it]
    score <- tapply(orig, y, mean)                       # mean original response in each merged category
    dat <- data.frame(y = y, theta = theta, group = g)
    f1 <- lrm(y ~ theta, data = dat)
    f3 <- lrm(y ~ theta * group, data = dat)
    chi13 <- f3$stats["Model L.R."] - f1$stats["Model L.R."]
    p13 <- pchisq(chi13, 2, lower.tail = FALSE)
    dR2 <- f3$stats["R2"] - f1$stats["R2"]
    st <- res$stats[k, ]
    checks <- rbind(checks, data.frame(Subscale = name, Item = it, merged_categories = length(score),
                    p_refit = signif(p13, 4), p_lordif = signif(st$chi13, 4),
                    dR2_refit = round(dR2, 4), dR2_lordif = round(st$pseudo13.Nagelkerke, 4),
                    flagged_by_lordif = res$flag[k]))
    for (gr in 0:1) {
      P <- predict(f3, newdata = data.frame(theta = grid, group = gr), type = "fitted.ind")
      e <- as.vector(P %*% score)
      curves <- rbind(curves, data.frame(Subscale = name, Item = it, Group = GROUP_LABELS$Gender[gr + 1],
                      theta_fitted = grid, expected_fitted = e,
                      trait = if (name == "Control") -grid else grid,          # original direction for plotting
                      expected = if (name == "Control") 4 - e else e))
    }
  }
}
print(checks)
if (any(abs(checks$p_refit - checks$p_lordif) > 1e-3 | abs(checks$dR2_refit - checks$dR2_lordif) > 1e-3))
  stop("Refitted Model 3 does not reproduce lordif's statistics: stopping.")
write.csv(checks, "outputs/figures/dif_curves_check.csv", row.names = FALSE)
write.csv(curves, "outputs/figures/dif_curves_gender.csv", row.names = FALSE)

# ------------------------------------------------------------------------------------------------- 3. plotting
fmt_p <- function(p) if (p < .001) "p < .001" else paste("p =", sub("^0", "", sprintf("%.3f", p)))
fmt_r2 <- function(x) sub("^0", "", sprintf("%.3f", floor(x * 1000 + 0.5 + 1e-9) / 1000))   # half up, as Table 7
panel <- function(it, legend = FALSE, cex_title = 1, long_xlab = TRUE) {
  cc <- curves[curves$Item == it, ]; ck <- checks[checks$Item == it, ]
  ctrl <- ck$Subscale == "Control"
  par(mgp = c(2.1, 0.6, 0), las = 1, tcl = -0.3)
  plot(NA, xlim = range(cc$trait), ylim = c(0, 4), xlab = "", ylab = "", axes = FALSE)
  abline(h = 0:4, col = "#e6e5e0", lwd = 0.8)
  axis(1, col = "#8a8984", col.axis = "#3d3d3a", cex.axis = 0.85)
  axis(2, at = 0:4, col = "#8a8984", col.axis = "#3d3d3a", cex.axis = 0.85)
  for (gr in names(COL)) {
    s <- cc[cc$Group == gr, ]; s <- s[order(s$trait), ]
    lines(s$trait, s$expected, col = COL[gr], lty = LTY[gr], lwd = 2)
  }
  title(main = sprintf("Item %s: %s", sub("PSS_", "", it), SHORT[it]), font.main = 2, cex.main = cex_title,
        col.main = "#1f1f1d", adj = 0, line = 0.6)
  mtext(sprintf("ΔR² = %s, %s%s", fmt_r2(ck$dR2_lordif), fmt_p(ck$p_lordif),
                if (ck$flagged_by_lordif) " (flagged)" else ""),
        side = 3, line = -1.3, adj = 0.03, cex = 0.7, col = "#5f5e5a")
  mtext(if (!ctrl) "Latent distress (θ)" else if (long_xlab) "Perceived control (θ, higher = more control)"
        else "Perceived control (θ)",
        side = 1, line = 2.1, cex = 0.75, col = "#3d3d3a")
  mtext("Expected item score (0–4)", side = 2, line = 2.1, cex = 0.75, col = "#3d3d3a", las = 0)
  if (legend) legend("bottomright", legend = names(COL), col = COL, lty = LTY, lwd = 2, bty = "n", cex = 0.85)
}
save_both <- function(stem, w, h, draw) {
  png(file.path("outputs/figures", paste0(stem, ".png")), width = w, height = h, units = "in", res = 300, type = "cairo")
  draw(); dev.off()
  cairo_pdf(file.path("outputs/figures", paste0(stem, ".pdf")), width = w, height = h)
  draw(); dev.off()
}

save_both("fig_dif_item3_gender", 5.5, 4.2, function() {
  par(mar = c(3.6, 3.6, 2.4, 1), family = "sans"); panel("PSS_3", legend = TRUE, cex_title = 1.05)
})

save_both("figS_dif_all_items_gender", 8.5, 11, function() {
  layout(matrix(c(11, 11, 11, 1, 2, 3, 4, 5, 6, 12, 12, 12, 7, 8, 9, 10, 13, 13), ncol = 3, byrow = TRUE),
         heights = c(0.3, 1, 1, 0.3, 1, 1))
  par(mar = c(3.6, 3.6, 2.4, 1), family = "sans")
  for (it in c(DISTRESS, CONTROL)) panel(it, cex_title = 0.85, long_xlab = FALSE)
  header <- function(txt) { par(mar = c(0, 0, 0, 0)); plot.new()
    text(0, 0.35, txt, adj = 0, font = 2, cex = 1.15, col = "#1f1f1d") }
  header("Distress items")
  header("Perceived-control items (original direction)")
  par(mar = c(0, 0, 0, 0)); plot.new()
  legend("left", legend = names(COL), col = COL, lty = LTY, lwd = 2, bty = "n", cex = 1, title = "Gender")
  text(0.02, 0.18, paste("Curves from lordif's ordinal logistic DIF model on its IRT trait estimate.",
                         "Control items were fitted reverse-scored; both axes are flipped",
                         "so that higher = more perceived control. Merged categories are",
                         "scored as their mean original response (hence the lower floors).",
                         sep = "\n"), adj = c(0, 1), cex = 0.7, col = "#5f5e5a")
})

info <- c(R.version.string, paste("lordif", packageVersion("lordif")), paste("mirt", packageVersion("mirt")),
          paste("rms", packageVersion("rms")), "", capture.output(sessionInfo()))
writeLines(info, "outputs/figures/dif_curves_session_info.txt")
cat("Figures written to outputs/figures/.\n")
