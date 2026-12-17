# Paper 2: prespecified exploratory home-language sensitivity analyses.
# Run with Rscript from any working directory. Does not overwrite prior results.
args <- grep('^--file=', commandArgs(FALSE), value=TRUE)
if (!length(args)) stop('Run with Rscript, not source().')
script <- normalizePath(sub('^--file=', '', args[1]), winslash='/', mustWork=TRUE)
ROOT <- normalizePath(file.path(dirname(script), '..'), winslash='/', mustWork=TRUE)
setwd(ROOT)
source('R/common.R')
suppressPackageStartupMessages({library(lavaan); library(semTools)})
DEST <- file.path(ROOT, 'outputs', 'r', 'home_language_sensitivity')
dir.create(DEST, recursive=TRUE, showWarnings=FALSE)

items0 <- ITEMS
model_for <- function(items) paste0('Dis =~ ', paste(intersect(DISTRESS, items), collapse=' + '),
                                    '\nCon =~ ', paste(intersect(CONTROL, items), collapse=' + '))
# Common response coding, matching the earlier analysis: merge categories absent in either group.
merge_empty <- function(x, grp, item, variant, log) {
  x <- as.integer(as.character(x))
  repeat {
    lv <- sort(unique(x[!is.na(x)]))
    if (length(lv) < 2) stop('Fewer than two categories for ', item)
    tab <- table(factor(x, levels=lv), grp)
    bad <- which(apply(tab, 1, function(z) any(z == 0)))
    if (!length(bad)) break
    j <- bad[1]
    target <- if (j == 1) lv[2] else if (j == length(lv)) lv[length(lv)-1] else
      if (sum(tab[j-1,]) <= sum(tab[j+1,])) lv[j-1] else lv[j+1]
    log[[length(log)+1]] <- data.frame(Variant=variant, Item=item, From=lv[j], To=target,
                                       Reason='Category absent in at least one group')
    x[x == lv[j]] <- target
  }
  list(x=ordered(x), log=log)
}

make_data <- function(variant, items) {
  dd <- d[!is.na(d[['Home language']]), , drop=FALSE]
  dd$grp <- factor(dd[['Home language']], levels=0:1, labels=GROUP_LABELS[['Home language']])
  if (anyNA(dd$grp)) stop('Unexpected home-language group codes')
  logs <- list()
  for (it in items) {
    x <- as.integer(as.character(dd[[it]]))
    # Prespecified shared recoding of upper sparse categories in positive/reverse-scored items.
    if (variant == 'collapse_upper_control' && it %in% CONTROL) {
      x[x == 4] <- 3L
      logs[[length(logs)+1]] <- data.frame(Variant=variant, Item=it, From=4L, To=3L,
                                            Reason='Common upper-category sensitivity recode')
    }
    res <- merge_empty(x, dd$grp, it, variant, logs)
    dd[[it]] <- res$x
    logs <- res$log
  }
  list(data=dd, log=logs)
}

variants <- data.frame(Variant=c('baseline', 'alternative_factor_ID', 'collapse_upper_control', 'exclude_PSS_7'),
                       ID.fac=c('std.lv', 'UL', 'std.lv', 'std.lv'), stringsAsFactors=FALSE)
steps <- list(configural=character(0), thresholds='thresholds',
              metric=c('thresholds','loadings'), scalar=c('thresholds','loadings','intercepts'))
status <- list(); fit_rows <- list(); eig_rows <- list(); freq_rows <- list(); load_rows <- list(); merge_rows <- list(); comp_rows <- list()
fits_by_variant <- list()
for (v in seq_len(nrow(variants))) {
  variant <- variants$Variant[v]; idfac <- variants$ID.fac[v]
  its <- if (variant == 'exclude_PSS_7') setdiff(items0, 'PSS_7') else items0
  prep <- make_data(variant, its); dd <- prep$data
  merge_rows <- c(merge_rows, prep$log)
  for (it in its) {
    tab <- as.data.frame(table(Group=dd$grp, Category=dd[[it]]), stringsAsFactors=FALSE)
    tab$Variant <- variant; tab$Item <- it
    freq_rows[[length(freq_rows)+1]] <- tab
  }
  fits <- list()
  for (step in names(steps)) {
    warns <- character(0); error <- NA_character_
    fit <- tryCatch(withCallingHandlers(
      semTools::measEq.syntax(configural.model=model_for(its), data=dd, ordered=its,
         parameterization='theta', ID.fac=idfac, ID.cat='Wu.Estabrook.2016',
         group='grp', group.equal=steps[[step]], return.fit=TRUE, estimator='WLSMV'),
      warning=function(w) {warns <<- c(warns, conditionMessage(w)); invokeRestart('muffleWarning')}),
      error=function(e) {error <<- conditionMessage(e); NULL})
    key <- paste(variant, step, sep='__')
    converged <- if (is.null(fit)) FALSE else isTRUE(tryCatch(lavInspect(fit,'converged'), error=function(e) FALSE))
    status[[length(status)+1]] <- data.frame(Variant=variant, Step=step, N=nrow(dd),
       English=sum(dd$grp=='English'), Yoruba=sum(dd$grp=='Yoruba'),
       ID_fac=idfac, Converged=converged, Error=error,
       Warnings=paste(unique(warns), collapse=' | '), stringsAsFactors=FALSE)
    if (is.null(fit) || !converged) next
    fits[[step]] <- fit
    fm <- tryCatch(fitMeasures(fit), error=function(e) numeric(0))
    getfm <- function(name) if (name %in% names(fm)) unname(fm[name]) else NA_real_
    fit_rows[[length(fit_rows)+1]] <- data.frame(Variant=variant, Step=step, N=nrow(dd),
      CFI_scaled=getfm('cfi.scaled'), RMSEA_scaled=getfm('rmsea.scaled'),
      SRMR=getfm('srmr'), Chisq_scaled=getfm('chisq.scaled'), DF=getfm('df.scaled'))
    for (kind in c('vcov','information')) {
      mat <- tryCatch(if (kind=='vcov') vcov(fit) else lavInspect(fit, 'information'), error=function(e) NULL)
      if (!is.null(mat) && is.matrix(mat) && nrow(mat)>0 && all(is.finite(mat))) {
        ev <- eigen((mat+t(mat))/2, symmetric=TRUE, only.values=TRUE)$values
        eig_rows[[length(eig_rows)+1]] <- data.frame(Variant=variant, Step=step, Matrix=kind,
          MinEigen=min(ev), MaxEigen=max(ev), N_near_zero=sum(abs(ev)<1e-8),
          N_material_negative=sum(ev < -1e-8))
      }
    }
    pe <- tryCatch(parameterEstimates(fit, standardized=TRUE), error=function(e) NULL)
    if (!is.null(pe)) {
      pe <- pe[pe$op=='=~', c('lhs','rhs','group','est','se','std.all'), drop=FALSE]
      pe$Variant <- variant; pe$Step <- step
      load_rows[[length(load_rows)+1]] <- pe
    }
  }
  fits_by_variant[[variant]] <- fits
  for (i in 2:length(steps)) {
    s0 <- names(steps)[i-1]; s1 <- names(steps)[i]
    if (is.null(fits[[s0]]) || is.null(fits[[s1]])) next
    a <- fitMeasures(fits[[s0]]); b <- fitMeasures(fits[[s1]])
    lrt <- tryCatch(lavTestLRT(fits[[s0]], fits[[s1]]), error=function(e) NULL)
    p <- if (is.null(lrt)) NA_real_ else as.numeric(lrt[2, 'Pr(>Chisq)'])
    dc <- unname(b['cfi.scaled'] - a['cfi.scaled']); dr <- unname(b['rmsea.scaled'] - a['rmsea.scaled'])
    comp_rows[[length(comp_rows)+1]] <- data.frame(Variant=variant, Comparison=paste(s0,'to',s1),
      LRT_p=p, dCFI=dc, dRMSEA=dr,
      LRT_support=if (is.na(p)) NA else p>=0.05,
      Index_support=if (is.na(dc)||is.na(dr)) NA else dc>=-0.010 && dr<=0.015)
  }
}
write_table <- function(x, name) {
  z <- if (length(x)) do.call(rbind, x) else data.frame()
  write.csv(z, file.path(DEST, name), row.names=FALSE, na='')
}
write_table(status,'model_status.csv')
write_table(fit_rows,'fit_comparison.csv')
write_table(eig_rows,'matrix_eigenvalues.csv')
write_table(freq_rows,'response_frequencies.csv')
write_table(load_rows,'factor_loadings.csv')
write_table(merge_rows,'category_merges.csv')
write_table(comp_rows,'invariance_comparisons.csv')
cat('Sensitivity results saved to:', DEST, '\n')
cat('Review model_status.csv for warnings/errors before interpreting comparisons.\n')
cat('These are exploratory sensitivity models; do not infer home-language latent mean differences.\n')
