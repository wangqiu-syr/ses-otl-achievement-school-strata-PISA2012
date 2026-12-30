# First simulation (Supplement S6): can paths that vary over strata be recovered when 2,750 students are divided into J = 10 to 96 strata?
# Model: M = a_j X + u_Mj + e_M,  Y = c' X + b_j M + u_Yj + e_Y, with X and M centered within strata. The equations are fitted jointly (glmmTMB).
# No student data are read. Output: results/simulation1.csv, one row per setting. Settings already in the file are skipped.
# SIM1_SETTINGS=1 runs the first setting only; SIM1_OUT gives another output file.
suppressPackageStartupMessages({ library(glmmTMB); library(lme4); library(MASS); library(parallel) })
P <- list(N = 2750, J = c(10, 14, 20, 30, 48, 96), min_n = 20, cv = 1.2, a = 0.30, b = 0.30, cp = 0.10, sd_int = 0.20, sig_m = 0.90, sig_y = 0.90, nrep = 300, seed = 20261204)
out <- Sys.getenv("SIM1_OUT", "results/simulation1.csv")
sim_data <- function(J, sd_ab, rho, conc, P) {
  p <- rgamma(J, shape = 1 / P$cv^2, rate = 1 / P$cv^2); n <- pmax(P$min_n, as.integer(round(p / sum(p) * P$N)))
  for (it in 1:20) { ex <- sum(n) - P$N; if (ex <= 0) break; big <- n > P$min_n; if (!any(big)) break
    n[big] <- pmax(P$min_n, as.integer(floor(n[big] - ex * n[big] / sum(n[big])))) }
  id <- rep(seq_len(J), n); k <- length(id); dev <- mvrnorm(J, c(0, 0), matrix(c(sd_ab^2, rho * sd_ab^2, rho * sd_ab^2, sd_ab^2), 2))
  if (conc < 1) { kk <- max(1L, round(conc * J)); act <- sample.int(J, kk); w <- numeric(J); w[act] <- sqrt(J / kk); dev <- dev * w }
  ab <- sweep(dev, 2, c(P$a, P$b), "+"); X <- rnorm(k)
  M <- ab[id, 1] * X + rnorm(J, 0, P$sd_int)[id] + rnorm(k, 0, P$sig_m); Y <- P$cp * X + ab[id, 2] * M + rnorm(J, 0, P$sd_int)[id] + rnorm(k, 0, P$sig_y)
  data.frame(id = factor(id), X, M, Y, Xc = X - ave(X, id), Mc = M - ave(M, id))
}
one_rep <- function(g) {
  set.seed(g$seed); res <- c(va = NA, vb = NA, cab = NA, singular = NA, p_va = NA)
  try({
    d <- sim_data(g$J, g$sd_ab, g$rho, g$conc, g$P)
    s <- rbind(data.frame(id = d$id, Z = d$M, Sm = 1, Sy = 0, Xc = d$Xc, Mc = 0), data.frame(id = d$id, Z = d$Y, Sm = 0, Sy = 1, Xc = d$Xc, Mc = d$Mc))
    s$Sm_X <- s$Sm * s$Xc; s$Sy_M <- s$Sy * s$Mc; s$Sy_X <- s$Sy * s$Xc; s$grp <- factor(s$Sy); ctl <- glmmTMBControl(optCtrl = list(iter.max = 500, eval.max = 500))
    m <- glmmTMB(Z ~ 0 + Sm + Sy + Sm_X + Sy_M + Sy_X + (0 + Sm + Sy + Sm_X + Sy_M | id), dispformula = ~ 0 + grp, data = s, REML = TRUE, control = ctl)
    vc <- VarCorr(m)$cond$id; r <- cov2cor(vc); off <- abs(r[upper.tri(r)])
    red <- try(glmmTMB(Z ~ 0 + Sm + Sy + Sm_X + Sy_M + Sy_X + (0 + Sm + Sy + Sy_M | id), dispformula = ~ 0 + grp, data = s, REML = TRUE, control = ctl), silent = TRUE)
    lrt <- if (inherits(red, "try-error")) NA else max(0, 2 * (as.numeric(logLik(m)) - as.numeric(logLik(red))))
    res[] <- c(vc["Sm_X", "Sm_X"], vc["Sy_M", "Sy_M"], vc["Sm_X", "Sy_M"], !isTRUE(m$sdr$pdHess) || any(diag(vc) < 1e-6) || any(off > 0.99),
               if (is.na(lrt)) NA else 0.5 * pchisq(lrt, 3, lower.tail = FALSE) + 0.5 * pchisq(lrt, 4, lower.tail = FALSE))
  }, silent = TRUE)
  res
}
# sd_ab: SD of a_j and b_j. rho: their correlation. conc: share of strata that carry the variation
grid <- expand.grid(J = P$J, sd_ab = c(0, 0.05, 0.10), rho = c(0, 0.5), conc = c(1, 0.2)); grid <- grid[!(grid$sd_ab == 0 & (grid$rho > 0 | grid$conc < 1)), ]
key <- function(d) paste(d$J, d$sd_ab, d$rho, d$conc); done <- if (file.exists(out)) key(read.csv(out)) else character()
sel <- as.integer(Sys.getenv("SIM1_SETTINGS", nrow(grid))); cl <- makeCluster(max(1, detectCores() - 2))
invisible(clusterEvalQ(cl, suppressPackageStartupMessages({ library(glmmTMB); library(lme4); library(MASS) }))); clusterExport(cl, "sim_data")
for (g in seq_len(sel)) if (!key(grid[g, ]) %in% done) {
  G <- grid[g, ]; R <- do.call(rbind, parLapply(cl, lapply(seq_len(P$nrep), function(r) c(as.list(G), list(seed = P$seed + g * 100000L + r, P = P))), one_rep)); ok <- !is.na(R[, "va"])
  row <- data.frame(J = G$J, mean_n = round(P$N / G$J), N = P$N, sd_ab = G$sd_ab, rho = G$rho, conc = G$conc, nrep = P$nrep, n_ok = sum(ok), singular = mean(R[ok, "singular"]),
    bias_va = if (G$sd_ab > 0) mean(R[ok, "va"]) / G$sd_ab^2 - 1 else NA, bias_vb = if (G$sd_ab > 0) mean(R[ok, "vb"]) / G$sd_ab^2 - 1 else NA, reject_va = mean(R[ok, "p_va"] < 0.05, na.rm = TRUE))
  write.table(row, out, sep = ",", row.names = FALSE, col.names = !file.exists(out), append = file.exists(out)); print(row, digits = 3)
}
stopCluster(cl)