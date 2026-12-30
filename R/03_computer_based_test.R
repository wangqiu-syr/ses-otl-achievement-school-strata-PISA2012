# Slopes for the students who took a computer-based test (Table S6).
# Input: data_dir/students.csv. Output: results/paths_computer_based_test.csv
source("R/functions.R"); source("R/functions_slopes.R")
outs <- c("CRE", "CMA", "CPR"); d <- read_students(); d <- d[!is.na(d$form), ]
cat("students", nrow(d), "schools", length(unique(d$sch)), "strata", length(unique(d$str)), "\n")
S <- slope_setup(d, unlist(lapply(outs, paste0, 1:5))); M <- slope_matrices(S$Z, S$sch, S$str, S)
est <- sapply(S$i_out, function(k) slope_quantities(M, k, S))
write.csv(pool_slopes(est, slope_bootstrap(S), outs), "results/paths_computer_based_test.csv", row.names = FALSE)