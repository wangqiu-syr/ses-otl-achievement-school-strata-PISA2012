# Writes data and input files for the 210 runs of the strata-only model and the cross-classified models (work_dir/mplus_main),
# the four longer runs (work_dir/mplus_long), and one example input per model (mplus/).
# Input: data_dir/students.csv
source("R/functions.R"); source("R/functions_mplus.R")
d <- read_students(); main <- file.path(work_dir, "mplus_main"); long <- file.path(work_dir, "mplus_long")
for (p in c(main, long, "mplus")) dir.create(p, showWarnings = FALSE, recursive = TRUE)
queue <- NULL; block <- 0L
for (pv in 1:5) for (o in names(outcomes)) {
  y <- paste0(o, pv); D <- mplus_data(transform(d, y = d[[y]])); write_mplus_data(D, file.path(main, paste0(y, ".dat")))
  prior <- 0.15 * c(OTL = var(D$OTL), Y = var(D$Y))
  id <- c(S1 = 100, X1 = 105, X2 = 106, X3 = 107) + 8 * block; idp <- c(X1p = 400, X2p = 401, X3p = 402) + 3 * block
  for (m in names(c(id, idp))) {
    name <- paste0(y, "_", m); seed <- 20261300 + c(id, idp)[[m]]; base <- sub("p$", "", m); pr <- if (m == base) NULL else prior
    title <- paste0(model_labels[[base]], if (!is.null(pr)) ", informative prior", " (", outcomes[[o]], ", plausible value ", pv, ")")
    txt <- mplus_input(base, paste0(y, ".dat"), seed, title, pr); writeLines(txt, file.path(main, paste0(name, ".inp")))
    if (y == "MAT1") writeLines(txt, file.path("mplus", paste0(c(S1 = "strata_only", X1 = "cross_classified_1_intercepts", X2 = "cross_classified_2_school_mean", X3 = "cross_classified_3_full")[[base]], if (!is.null(pr)) "_informative_prior", ".inp")))
    queue <- rbind(queue, data.frame(name, model = base, prior = if (is.null(pr)) "default" else "informative", outcome = o, pv, iterations = 100000, seed))
  }
  block <- block + 1L
}
write.csv(queue, file.path(main, "queue.csv"), row.names = FALSE)

# The four runs with the informative prior that did not converge at 100,000 iterations, with new seeds and saved draws
runs <- data.frame(y = c("REA1", "MAT2", "CRE3", "CPR3"), model = c("X3", "X1", "X1", "X3"), seed = 20262000:20262003); queue <- NULL
for (i in 1:4) {
  r <- runs[i, ]; o <- substr(r$y, 1, 3); pv <- as.integer(substr(r$y, 4, 4)); name <- paste0(r$y, "_", r$model, "p_L"); D <- mplus_data(transform(d, y = d[[r$y]]))
  write_mplus_data(D, file.path(long, paste0(r$y, ".dat")))
  title <- paste0(model_labels[[r$model]], ", informative prior, 400,000 iterations (", outcomes[[o]], ", plausible value ", pv, ")")
  writeLines(mplus_input(r$model, paste0(r$y, ".dat"), r$seed, title, 0.15 * c(OTL = var(D$OTL), Y = var(D$Y)), 400000, paste0(name, "_draws.dat")), file.path(long, paste0(name, ".inp")))
  queue <- rbind(queue, data.frame(name, model = r$model, prior = "informative", outcome = o, pv, iterations = 400000, seed = r$seed))
}
write.csv(queue, file.path(long, "queue.csv"), row.names = FALSE); cat("inputs written to", work_dir, "\n")