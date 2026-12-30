# Contextual and between-school indirect effects from the stored posterior draws of two runs (Table S2). The first half of each chain is discarded.
# Input: work_dir/mplus_long/*_draws.dat. Output: results/between_school_effect.csv
source("R/functions.R"); suppressMessages(library(data.table))
q <- function(v) setNames(quantile(v, c(.5, .025, .975), names = FALSE), c("est", "lo", "hi"))
out <- do.call(rbind, lapply(c("REA1_X3p_L", "CPR3_X3p_L"), function(run) {
  d <- as.data.frame(fread(file.path(work_dir, "mplus_long", paste0(run, "_draws.dat")), header = FALSE))
  d <- d[ave(d[[2]], d[[1]], FUN = function(i) i > max(i) / 2) == 1, ]
  a_w <- d[[3]]; g <- d[[15]]; b <- d[[16]]   # columns as listed in TECH1
  v <- list(gamma_sch = g, between_slope = a_w + g, b_sch = b, contextual = g * b, between_schools = (a_w + g) * b)
  data.frame(outcome = substr(run, 1, 3), pv = as.integer(substr(run, 4, 4)), quantity = names(v), t(sapply(v, q)), row.names = NULL)
}))
write.csv(out, "results/between_school_effect.csv", row.names = FALSE); print(out, digits = 3)