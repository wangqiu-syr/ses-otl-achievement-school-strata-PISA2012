# Reads the Mplus outputs of work_dir/mplus_main and work_dir/mplus_long.
# Output: results/mplus_runs.csv (convergence of each run), results/mplus_estimates.csv (posterior median, SD and 95% limits of each parameter)
source("R/functions.R"); source("R/functions_mplus.R")
runs <- est <- list()
for (folder in c("mplus_main", "mplus_long")) {
  dir <- file.path(work_dir, folder); q <- read.csv(file.path(dir, "queue.csv"), stringsAsFactors = FALSE)
  for (i in seq_len(nrow(q))) {
    r <- read_mplus(find_output(dir, q$name[i])); runs[[length(runs) + 1]] <- cbind(q[i, ], max_psr = r$psr, converged = r$converged)
    est[[length(est) + 1]] <- cbind(q[i, c("name", "model", "prior", "outcome", "pv", "iterations")], converged = r$converged, r$rows)
  }
}
runs <- do.call(rbind, runs); write.csv(runs, "results/mplus_runs.csv", row.names = FALSE); write.csv(do.call(rbind, est), "results/mplus_estimates.csv", row.names = FALSE)
print(table(paste(runs$model, runs$prior, runs$iterations), runs$converged))