# Reads the outputs of the second simulation. Output: results/simulation2_settings.csv (Table S7), results/simulation2_default_prior.csv,
# results/simulation2_intervals.csv (median, limits and convergence of the 80 data sets with a stratum path, for Figure S2)
source("R/functions.R"); source("R/functions_mplus.R"); source("R/functions_simulation2.R")
read_folder <- function(folder) { dir <- file.path(work_dir, folder); q <- read.csv(file.path(dir, "queue.csv"), stringsAsFactors = FALSE)
  do.call(rbind, lapply(seq_len(nrow(q)), function(i) { r <- read_mplus(find_output(dir, q$name[i])); g <- function(p) unlist(r$rows[r$rows$level == "New" & r$rows$param == p, c("est", "lo", "hi")])
    s <- g("IND_S"); t <- g("IND_T"); data.frame(q[i, c("name", "variant", "kr", "path")], converged = r$converged, sch = s[[1]], sch_lo = s[[2]], sch_hi = s[[3]], str = t[[1]], str_lo = t[[2]], str_hi = t[[3]]) })) }
true_sch <- truth$g_o_sch * truth$b_sch; true_str <- truth$g_o_str * truth$b_str
summarize <- function(x) { t <- true_str * x$path[1]
  data.frame(variant = x$variant[1], kr = x$kr[1], true_str = t, n = nrow(x), converged = sum(x$converged == "yes"), str_median = median(x$str), str_mean = mean(x$str), str_excludes_zero = mean(x$str_lo > 0 | x$str_hi < 0),
    str_contains_true = mean(x$str_lo <= t & x$str_hi >= t), str_width = median(x$str_hi - x$str_lo), true_sch = true_sch, sch_mean = mean(x$sch), sch_excludes_zero = mean(x$sch_lo > 0 | x$sch_hi < 0),
    sch_contains_true = mean(x$sch_lo <= true_sch & x$sch_hi >= true_sch), sch_width = median(x$sch_hi - x$sch_lo)) }
by_setting <- function(d) { r <- do.call(rbind, lapply(split(d, paste(d$variant, d$kr, d$path)), summarize)); rownames(r) <- NULL; r }
d <- read_folder("mplus_simulation2"); s <- by_setting(d); write.csv(s, "results/simulation2_settings.csv", row.names = FALSE); print(s, digits = 3)
write.csv(by_setting(read_folder("mplus_simulation2_default")), "results/simulation2_default_prior.csv", row.names = FALSE)
p <- d[d$path == 1, ]; write.csv(p[, c("variant", "kr", "converged", "sch", "sch_lo", "sch_hi", "str", "str_lo", "str_hi")], "results/simulation2_intervals.csv", row.names = FALSE)
cat("80 data sets with a stratum path: school interval excludes zero", sum(p$sch_lo > 0), ", median width", median(p$sch_hi - p$sch_lo), "; stratum interval excludes zero", sum(p$str_lo > 0 | p$str_hi < 0), ", median width", median(p$str_hi - p$str_lo), "\n")