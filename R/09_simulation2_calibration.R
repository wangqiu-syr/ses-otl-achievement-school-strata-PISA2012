# Settings of the second simulation: SES variances and sorting strength for kappa / R2_str = 0, .71 and .90, and the matched stratum residual variances.
# Output: results/simulation2_sorting.csv, results/simulation2_matched_variances.csv
source("R/functions.R"); source("R/functions_simulation2.R")
target <- c(R2_sch = .257, R2_str = .159)
mean_shares <- function(vw, vt, lam, R, seed) { set.seed(seed); rowMeans(sapply(seq_len(R), function(i) { s <- generate_ses(vw, vt, lam); adjusted_shares(s$x, s$sch, s$str) })) }
o <- optim(log(c(.2, .05, .45)), function(p) { m <- mean_shares(exp(p[1]), exp(p[2]), exp(p[3]), 12, 1)
  (m["R2_sch"] - target["R2_sch"])^2 + (m["R2_str"] - target["R2_str"])^2 + (m["kappa_ratio"] - .71)^2 }, control = list(maxit = 90, reltol = 1e-6)); v <- exp(o$par)
real_level <- round(v, 4); res <- data.frame(kappa_ratio_target = .71, vw = real_level[1], vt = real_level[2], lam = real_level[3], t(round(mean_shares(v[1], v[2], v[3], 100, 99), 3)))
for (kr in c(0, .90)) {
  f <- function(p) { m <- mean_shares(exp(p[1]), exp(p[2]), if (kr == 0) 0 else exp(p[3]), 40, 11)
    s <- ((m["R2_sch"] - target["R2_sch"]) / .01)^2 + ((m["R2_str"] - target["R2_str"]) / .01)^2; if (kr > 0) s + ((m["kappa_ratio"] - kr) / .02)^2 else s }
  o <- optim(log(c(real_level[1], real_level[2], if (kr == 0) .1 else real_level[3] * 1.6)), f, control = list(maxit = 150, reltol = 1e-8)); v <- exp(o$par); if (kr == 0) v[3] <- 0
  res <- rbind(res, data.frame(kappa_ratio_target = kr, vw = round(v[1], 4), vt = round(v[2], 4), lam = round(v[3], 4), t(round(mean_shares(v[1], v[2], v[3], 200, 321), 3))))
}
write.csv(res, "results/simulation2_sorting.csv", row.names = FALSE); print(res)
# Matched variant: stratum residual variances that give the stratum shares of the real file (OTL .046, mathematics .153) with the stratum path
shares <- function(vo, vy, R, seed, path = 1) { set.seed(seed); tr <- truth; tr$v_xo_str <- vo; tr$v_xy_str <- vy
  rowMeans(sapply(seq_len(R), function(k) { D <- generate_data(res$vw[1], res$vt[1], res$lam[1], path, tr); c(adjusted_shares(D$otl, D$sch, D$str)[1:2], adjusted_shares(D$y, D$sch, D$str)[1:2]) })) }
o <- optim(log(c(.02, 4)), function(p) { m <- shares(exp(p[1]), exp(p[2]), 30, 77); ((m[2] - .046) / .01)^2 + ((m[4] - .153) / .015)^2 }, control = list(maxit = 80, reltol = 1e-6)); v <- exp(o$par)
M <- do.call(rbind, lapply(c(1, 0), function(p) { m <- round(shares(v[1], v[2], 100, 901, p), 3); data.frame(path = p, v_xo_str = round(v[1], 4), v_xy_str = round(v[2], 3), otl_sch = m[1], otl_str = m[2], y_sch = m[3], y_str = m[4]) }))
write.csv(M, "results/simulation2_matched_variances.csv", row.names = FALSE); print(M)