# Diagnostic-first ordinal measurement invariance analysis (Paper 2).
# Uses existing R/common.R, lavaan, semTools; preserves original output filenames.
# No automatic partial-invariance search: release candidates require substantive review.
args <- commandArgs(FALSE)
f <- sub('^--file=', '', grep('^--file=', args, value = TRUE))
if (!exists('ROOT')) {
  ROOT <- if (length(f)) normalizePath(file.path(dirname(f[1]), '..'), mustWork = TRUE) else getwd()
}
if (!file.exists(file.path(ROOT, 'R', 'common.R'))) stop('Run from repository root: Rscript R/02_invariance.R')
setwd(ROOT)
source('R/common.R')
suppressPackageStartupMessages({library(lavaan); library(semTools)})

model <- paste0('Dis =~ ', paste(DISTRESS, collapse=' + '), '\nCon =~ ', paste(CONTROL, collapse=' + '))
STEPS <- list(configural=character(), thresholds='thresholds',
              metric=c('thresholds','loadings'), scalar=c('thresholds','loadings','intercepts'))

safe_fit <- function(dd, eq, label, log_env) {
  tryCatch(fit_logged(
    measEq.syntax(configural.model=model, data=dd, ordered=ITEMS,
      parameterization='theta', ID.fac='std.lv', ID.cat='Wu.Estabrook.2016',
      group='grp', group.equal=eq, return.fit=TRUE, estimator='WLSMV'),
    label, log_env), error=function(e) {
      log_env$log <- rbind(log_env$log, data.frame(Model=label, Warning=paste('ERROR:',conditionMessage(e))))
      NULL
    })
}

getfit <- function(f, name) {
  if (is.null(f)) return(NA_real_)
  x <- tryCatch(fitMeasures(f, name), error=function(e) NA_real_)
  if (!length(x) || !is.finite(x[1])) NA_real_ else unname(x[1])
}

assess <- function(f) {
  if (is.null(f)) return(data.frame(converged=FALSE, admissible=FALSE, min_vcov_eigen=NA_real_,
                                  min_latent_eigen=NA_real_, min_variance=NA_real_, issue='Fit failed'))
  cv <- tryCatch(isTRUE(lavInspect(f,'converged')),error=function(e) FALSE)
  pe <- tryCatch(parameterEstimates(f),error=function(e) NULL)
  variances <- if (is.null(pe)) numeric() else pe$est[pe$op=='~~' & pe$lhs==pe$rhs]
  minvar <- if (length(variances)) min(variances, na.rm=TRUE) else NA_real_
  vc <- tryCatch(vcov(f), error=function(e) NULL)
  ev <- if (!is.null(vc) && nrow(vc)>0 && all(is.finite(vc)))
    tryCatch(min(eigen((vc+t(vc))/2, symmetric=TRUE, only.values=TRUE)$values),error=function(e) NA_real_) else NA_real_
  lv <- tryCatch(lavInspect(f,'cov.lv'),error=function(e) NULL)
  if (!is.list(lv) && !is.null(lv)) lv <- list(lv)
  le <- if (!is.null(lv) && length(lv)) {
    z <- unlist(lapply(lv, function(x) tryCatch(min(eigen((x+t(x))/2,symmetric=TRUE,only.values=TRUE)$values),error=function(e) NA_real_)))
    if (all(is.na(z))) NA_real_ else min(z,na.rm=TRUE)
  } else NA_real_
  issues <- character()
  if (!cv) issues <- c(issues,'Nonconvergence')
  if (!is.finite(minvar) || minvar < -1e-6) issues <- c(issues,'Negative or unavailable variance')
  if (!is.finite(le) || le <= 1e-6) issues <- c(issues,'Latent covariance non-positive definite or near singular')
  # A near-zero vcov eigenvalue is a diagnostic warning, NOT automatically an improper solution.
  # Equality constraints can yield redundant representations and eigenvalues at machine precision.
  # A materially negative eigenvalue relative to matrix scale is more concerning; still flag for review.
  vc_scale <- if (!is.null(vc) && length(vc) && all(is.finite(vc))) max(1, max(abs(diag(vc)))) else NA_real_
  vc_warning <- !is.finite(ev) || (is.finite(vc_scale) && ev <= 1e-8 * vc_scale)
  vc_material_negative <- is.finite(ev) && is.finite(vc_scale) && ev < -1e-6 * vc_scale
  if (vc_material_negative) issues <- c(issues,'Materially negative parameter covariance eigenvalue')
  data.frame(converged=cv,admissible=!length(issues),vcov_warning=vc_warning,min_vcov_eigen=ev,
             min_latent_eigen=le,min_variance=minvar,
             issue=if(length(issues)) paste(issues,collapse='; ') else '')
}

compare <- function(a,b) {
  lrt <- tryCatch(lavTestLRT(a,b),error=function(e) {
    warning('Scaled LRT unavailable: ',conditionMessage(e)); NULL
  })
  p <- if (!is.null(lrt) && nrow(lrt)>=2) as.numeric(lrt[2,'Pr(>Chisq)']) else NA_real_
  dc <- getfit(b,'cfi.scaled')-getfit(a,'cfi.scaled')
  dr <- getfit(b,'rmsea.scaled')-getfit(a,'rmsea.scaled')
  lrt_ok <- if (is.finite(p)) p >= .05 else NA
  fit_ok <- if (is.finite(dc) && is.finite(dr)) dc >= -.010 && dr <= .015 else NA
  data.frame(LRT_p=p,dCFI=dc,dRMSEA=dr,LRT_support=lrt_ok,Fit_index_support=fit_ok,
    Criteria_disagree=if(!is.na(lrt_ok) && !is.na(fit_ok)) lrt_ok != fit_ok else NA,
    Decision=if(is.na(lrt_ok) || is.na(fit_ok)) 'Indeterminate' else if(lrt_ok && fit_ok) 'Supported by both' else if(!lrt_ok && !fit_ok) 'Not supported by either' else 'Mixed evidence')
}

collapse_item <- function(x,g,item,grouping,env) {
  x <- as.integer(as.character(x))
  if (anyNA(x)) stop('Missing response for ',item,' in ',grouping,': handle missingness explicitly before fitting')
  repeat {
    lv <- sort(unique(x))
    if (length(lv)<2) stop('Fewer than two categories for ',item,' in ',grouping)
    tab <- table(factor(x,levels=lv),g)
    empty <- which(rowSums(tab==0)>0)
    if (!length(empty)) break
    k <- empty[1]
    target <- if(k==1) lv[2] else if(k==length(lv)) lv[k-1] else
      if(sum(tab[k-1,]) >= sum(tab[k+1,])) lv[k-1] else lv[k+1]
    env$collapse <- rbind(env$collapse,data.frame(Grouping=grouping,Item=item,Merged=lv[k],Into=target))
    x[x==lv[k]] <- target
  }
  env$categories <- rbind(env$categories,data.frame(Grouping=grouping,Item=item,
    Category=sort(unique(x)),Reference=as.integer(table(factor(x[g==levels(g)[1]],levels=sort(unique(x))))),
    Focal=as.integer(table(factor(x[g==levels(g)[2]],levels=sort(unique(x)))))))
  ordered(x,levels=sort(unique(x)))
}

log_env <- new.env(parent=emptyenv())
log_env$log <- data.frame(Model=character(),Warning=character())
log_env$collapse <- data.frame(Grouping=character(),Item=character(),Merged=integer(),Into=integer())
log_env$categories <- data.frame(Grouping=character(),Item=character(),Category=integer(),Reference=integer(),Focal=integer())
fits_out <- list(); tests <- list(); diagnostics <- list(); means <- list()
for(grouping in GROUPS) {
  dd <- d[!is.na(d[[grouping]]),,drop=FALSE]
  dd$grp <- factor(dd[[grouping]],levels=0:1,labels=GROUP_LABELS[[grouping]])
  if(any(table(dd$grp)<10)) stop('Insufficient group size for ',grouping)
  for(it in ITEMS) dd[[it]] <- collapse_item(dd[[it]],dd$grp,it,grouping,log_env)
  fits <- list(); checks <- list()
  for(s in names(STEPS)) {
    label <- paste(grouping,s,sep=' / ')
    f <- safe_fit(dd,STEPS[[s]],label,log_env)
    fits[[s]] <- f
    checks[[s]] <- assess(f)
    diagnostics[[length(diagnostics)+1]] <- cbind(Grouping=grouping,Step=s,n=nrow(dd),checks[[s]])
    fits_out[[length(fits_out)+1]] <- if(is.null(f)) data.frame(Grouping=grouping,n=nrow(dd),Model=s,converged=FALSE) else
      cbind(Grouping=grouping,n=nrow(dd),fit_row(f,s))
  }
  seqs <- names(STEPS)
  accepted <- TRUE
  group_warning <- any(grepl('not identified|not positive definite|singular',
    log_env$log$Warning[grepl(paste0('^',grouping,' / '),log_env$log$Model)],ignore.case=TRUE))
  for(i in 2:length(seqs)) {
    prev <- seqs[i-1]; current <- seqs[i]
    valid <- checks[[prev]]$admissible && checks[[current]]$admissible
    comparison <- if(valid) compare(fits[[prev]],fits[[current]]) else
      data.frame(LRT_p=NA_real_,dCFI=NA_real_,dRMSEA=NA_real_,LRT_support=NA,
        Fit_index_support=NA,Criteria_disagree=NA,Decision='Not interpretable: inadmissible model')
    tests[[length(tests)+1]] <- cbind(Grouping=grouping,Comparison=paste(prev,'->',current),comparison)
    accepted <- accepted && valid && identical(comparison$Decision,'Supported by both')
  }
  # Withhold latent means when lavaan explicitly warns of possible non-identification.
  if(accepted && !group_warning && !is.null(fits$scalar)) {
    pe <- parameterEstimates(fits$scalar)
    lm <- pe[pe$op=='~1' & pe$lhs %in% c('Dis','Con') & pe$group==2,c('lhs','est','se','z','pvalue')]
    if(nrow(lm)) means[[length(means)+1]] <- cbind(Grouping=grouping,Focal_group=GROUP_LABELS[[grouping]][2],lm)
  }
}
write_output <- function(x,file) write.csv(if(length(x)) do.call(rbind,x) else data.frame(),
                                            file.path('outputs','r',file),row.names=FALSE)
write_output(fits_out,'invariance_fit.csv')
write_output(tests,'invariance_tests.csv')
write_output(diagnostics,'invariance_diagnostics.csv')
write_output(means,'invariance_latent_means.csv')
write.csv(log_env$collapse,'outputs/r/invariance_collapsing.csv',row.names=FALSE)
write.csv(log_env$categories,'outputs/r/invariance_categories.csv',row.names=FALSE)
write.csv(log_env$log,'outputs/r/invariance_warnings.csv',row.names=FALSE)
# Automatic partial invariance is deliberately disabled pending diagnostic and substantive review.
write.csv(data.frame(Grouping=character(),Step=character(),Released=character()),
          'outputs/r/invariance_released.csv',row.names=FALSE)
print(do.call(rbind,tests))
cat('Diagnostics saved to outputs/r/invariance_diagnostics.csv\n')
cat('Latent means require admissible models, agreement of both criteria, and no identification warning.\n')
cat('Small vcov eigenvalues are now warnings, not automatic model failures.\n')
