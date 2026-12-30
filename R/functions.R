# Shared settings and helpers. Sourced by every script; run scripts from the repository root.
config <- Sys.getenv("STRATA_CONFIG", "config.R"); if (file.exists(config)) source(config)   # local paths, see config.example.R (not needed for scripts 08, 12, 13 and 14)

outcomes <- c(MAT = "Mathematics", REA = "Reading", SCI = "Science", CRE = "Digital reading",
              CMA = "Computer-based mathematics", CPR = "Problem solving")
pv_names <- unlist(lapply(names(outcomes), function(o) paste0(o, 1:5)))

# Student-level analysis file written by 01_prepare_data.R. ses = SES composite, otl = FAMCONC,
# sch = school 1-136, str = stratum 1-10 (gender by race/ethnicity). Plausible values are PISA points / 10.
read_students <- function() {
  d <- read.csv(file.path(data_dir, "students.csv"), stringsAsFactors = FALSE)
  stopifnot(nrow(d) == 2830, max(d$sch) == 136, max(d$str) == 10)
  d
}

# Rubin's rules for M plausible values: posterior medians (est) and posterior SDs (sd). One value is returned with its own limits.
pool_rubin <- function(est, sd, lo, hi) {
  M <- length(est)
  if (M == 0) return(c(M = 0, est = NA, se = NA, lo = NA, hi = NA))
  if (M == 1) return(c(M = 1, est = est, se = sd, lo = lo, hi = hi))
  U <- mean(sd^2); B <- var(est); V <- U + (1 + 1 / M) * B
  nu <- if (B == 0) Inf else max(3, (M - 1) * (1 + U / ((1 + 1 / M) * B))^2)
  q <- if (is.finite(nu)) qt(.975, nu) else qnorm(.975)
  c(M = M, est = mean(est), se = sqrt(V), lo = mean(est) - q * sqrt(V), hi = mean(est) + q * sqrt(V))
}