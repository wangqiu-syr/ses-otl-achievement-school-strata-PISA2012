# Generates the 160 data sets of the second simulation and their Mplus inputs (work_dir/mplus_simulation2, informative prior),
# and the inputs with the default prior for the 40 matched data sets (work_dir/mplus_simulation2_default).
# Input: results/simulation2_sorting.csv, results/simulation2_matched_variances.csv
source("R/functions.R"); source("R/functions_mplus.R"); source("R/functions_simulation2.R")
sorting <- read.csv("results/simulation2_sorting.csv"); mv <- read.csv("results/simulation2_matched_variances.csv")
matched <- truth; matched$v_xo_str <- mv$v_xo_str[1]; matched$v_xy_str <- mv$v_xy_str[1]
prior <- 0.15 * c(OTL = var(real$otl), Y = var(real$MAT1))
dirs <- file.path(work_dir, c("mplus_simulation2", "mplus_simulation2_default")); for (p in dirs) dir.create(p, showWarnings = FALSE, recursive = TRUE)
settings <- rbind(data.frame(variant = "main", kr = c(0, .71, .90), path = 1), data.frame(variant = "matched", kr = .71, path = 1),
                  data.frame(variant = "main", kr = c(0, .71, .90), path = 0), data.frame(variant = "matched", kr = .71, path = 0))
queue <- NULL; id <- 1L
for (i in seq_len(nrow(settings))) for (rep in 1:20) {
  s <- settings[i, ]; q <- sorting[sorting$kappa_ratio_target == s$kr, ]; set.seed(20262100L + id); name <- sprintf("p%03d", id); dat <- paste0(name, ".dat")
  D <- mplus_data(generate_data(q$vw, q$vt, q$lam, s$path, if (s$variant == "matched") matched else truth))
  D$OTLg <- D$OTL; D$OTLschc <- D$OTLsch; D$OTLstrc <- D$OTLstr   # simulated OTL is not centered again
  write_mplus_data(D, file.path(dirs[1], dat)); writeLines(mplus_input("X3", dat, 20263100L + id, paste("Simulated data set", id), prior), file.path(dirs[1], paste0(name, ".inp")))
  if (s$variant == "matched") { write_mplus_data(D, file.path(dirs[2], dat)); writeLines(mplus_input("X3", dat, 20263100L + id, paste("Simulated data set", id, "default prior")), file.path(dirs[2], paste0(name, ".inp"))) }
  queue <- rbind(queue, data.frame(name, variant = s$variant, kr = s$kr, path = s$path, rep, data_seed = 20262100L + id, seed = 20263100L + id)); id <- id + 1L
}
write.csv(queue, file.path(dirs[1], "queue.csv"), row.names = FALSE); write.csv(queue[queue$variant == "matched", ], file.path(dirs[2], "queue.csv"), row.names = FALSE); cat(nrow(queue), "data sets\n")