# Variance shares (Table 3), slopes within and between schools (Tables 4 and 5) and the intervals behind H1 to H5.
# Input: data_dir/students.csv. Output: results/shares_and_paths_mathematics.csv (first plausible value, percentile intervals),
# results/paths_by_outcome.csv (five plausible values, Rubin's rules), results/hypotheses.csv
source("R/functions.R"); source("R/functions_slopes.R")
S <- slope_setup(read_students()); M <- slope_matrices(S$Z, S$sch, S$str, S)
est <- sapply(S$i_out, function(k) slope_quantities(M, k, S)); boot <- slope_bootstrap(S)
cat("bootstrap samples:", dim(boot)[3], "\n")
ci <- t(apply(boot[, "MAT1", ], 1, quantile, c(.025, .975)))
math <- data.frame(quantity = rownames(est), est = est[, "MAT1"], lo = ci[, 1], hi = ci[, 2], row.names = NULL)
write.csv(math, "results/shares_and_paths_mathematics.csv", row.names = FALSE)
pooled <- pool_slopes(est, boot, names(outcomes)); write.csv(pooled, "results/paths_by_outcome.csv", row.names = FALSE)

# The slope of achievement on OTL in H3 combines the five plausible values of mathematics. The other quantities involve only SES and OTL.
q <- function(n) math[math$quantity == n, ]; q5 <- function(n) pooled[pooled$outcome == "MAT" & pooled$quantity == n, -1]
H <- rbind(cbind(hypothesis = "H1", q("ses_kappa")), cbind(hypothesis = "H2", q("d_uniq_otl")), cbind(hypothesis = "H3", q("d_aBW")), cbind(hypothesis = "H3", q5("d_bBW")),
           cbind(hypothesis = "H4", q("ratio_aB")), cbind(hypothesis = "H4", q("d_aBadjW")), cbind(hypothesis = "H5", q("d_aEW")), cbind(hypothesis = "H5", q("d_aEW")))
H$criterion <- c("lower limit above 0", "lower limit above 0", "lower limit above 0", "lower limit above 0", "upper limit below .5", "lower limit above 0",
                 "interval includes 0", "whole interval within -.02 and .02 (stricter criterion of the analysis plan, Supplement S3)")
H$met <- c(H$lo[1:4] > 0, H$hi[5] < .5, H$lo[6] > 0, H$lo[7] < 0 & H$hi[7] > 0, H$lo[8] >= -.02 & H$hi[8] <= .02)
H$status <- c(rep("Supported", 6), "No detectable change", ""); stopifnot(H$met[1:7])
write.csv(H, "results/hypotheses.csv", row.names = FALSE); print(H, digits = 3)