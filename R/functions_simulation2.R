# Data-generating model of the second simulation (Supplement S6). Only the school sizes and stratum shares of the real file are used.
# Parameter values: posterior medians of the cross-classified model for the first plausible value of mathematics, default prior.
truth <- list(a_w = .155, b_w = 3.491, c_w = 1.766, g_o_sch = .245, b_sch = 6.488, g_y_sch = 1.687, g_o_str = .273, b_str = 5.508, g_y_str = 2.933,
  v_eo = .835, v_ey = 42.913, v_zo_sch = .049, v_zy_sch = 2.591, v_xo_str = .069, v_xy_str = 12.993, mu_y = 48.251, mu_o = .075, v_ex = 0.70)
real <- read_students(); school_sizes <- as.integer(table(real$sch)); stratum_shares <- sort(as.numeric(table(real$str)) / nrow(real))
# SES and sorting. vw, vt: variances of SES between schools and strata; lam: strength of sorting of strata into schools
generate_ses <- function(vw, vt, lam) {
  K <- length(school_sizes); J <- length(stratum_shares); w <- rnorm(K, 0, sqrt(vw)); t <- rnorm(J, 0, sqrt(vt))
  P <- exp(lam * outer(w / sqrt(vw), t / sqrt(vt))) * rep(stratum_shares, each = K); P <- P / rowSums(P)
  cnt <- t(sapply(seq_len(K), function(k) rmultinom(1, school_sizes[k], P[k, ])[, 1])); sch <- rep(seq_len(K), school_sizes)
  str <- unlist(lapply(seq_len(K), function(k) rep(seq_len(J), cnt[k, ])))
  list(sch = sch, str = str, x = w[sch] + t[str] + rnorm(length(sch), 0, sqrt(truth$v_ex)))
}
# OTL and achievement from Equations 2, 3.1 and 3.2. path = 1: fitted stratum path; path = 0: no stratum path
generate_data <- function(vw, vt, lam, path = 1, tr = truth) {
  s <- generate_ses(vw, vt, lam); K <- length(school_sizes); J <- length(stratum_shares); n <- length(s$x); gm <- mean(s$x)
  xg <- s$x - gm; xk <- tapply(ave(s$x, s$sch) - gm, s$sch, `[`, 1); xj <- tapply(ave(s$x, s$str) - gm, s$str, `[`, 1); g_o_str <- tr$g_o_str * path
  Uo <- tr$g_o_sch * xk + rnorm(K, 0, sqrt(tr$v_zo_sch)); Uy <- tr$mu_y + tr$b_sch * Uo + tr$g_y_sch * xk + rnorm(K, 0, sqrt(tr$v_zy_sch))
  Vo <- g_o_str * xj + rnorm(J, 0, sqrt(tr$v_xo_str)); Vy <- tr$b_str * Vo + tr$g_y_str * xj + rnorm(J, 0, sqrt(tr$v_xy_str))
  ow <- tr$a_w * xg + rnorm(n, 0, sqrt(tr$v_eo)); yw <- tr$b_w * ow + tr$c_w * xg + rnorm(n, 0, sqrt(tr$v_ey))
  data.frame(str = s$str, sch = s$sch, ses = s$x, otl = tr$mu_o + Uo[s$sch] + Vo[s$str] + ow, y = Uy[s$sch] + Vy[s$str] + yw)
}
# Adjusted R-squared of schools, strata and both, and the common part (Equation 1)
adjusted_shares <- function(y, sch, str) {
  N <- length(y); tot <- sum((y - mean(y))^2); G <- length(unique(sch)); J <- length(unique(str))
  between <- function(g) { n <- as.vector(table(g)); sum(n * (as.vector(rowsum(y, g)) / n - mean(y))^2) }
  D <- cbind(y, sapply(sort(unique(str))[-1], function(k) as.numeric(str == k))); k <- as.integer(factor(sch))
  S <- crossprod(D - (rowsum(D, k) / as.vector(table(k)))[k, ])   # within-school sums of squares and cross-products
  both <- (between(sch) + drop(S[1, -1] %*% solve(S[-1, -1], S[-1, 1]))) / tot
  adj <- function(r2, p) 1 - (1 - r2) * (N - 1) / (N - p - 1)
  s <- adj(between(sch) / tot, G - 1); t <- adj(between(str) / tot, J - 1); b <- adj(both, G + J - 2)
  c(R2_sch = s, R2_str = t, R2_both = b, kappa = s + t - b, kappa_ratio = (s + t - b) / t)
}