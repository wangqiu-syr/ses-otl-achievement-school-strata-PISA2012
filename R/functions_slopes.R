# Variance shares and slopes within and between schools, in closed form from matrices of sums of squares and cross-products.
# Labels: W = within schools, B = between schools, E = within schools with strata constant, Badj = between schools with strata constant,
# SW = within strata (schools omitted). a = OTL on SES, b = achievement on OTL, cp = direct slope, c = total slope, ab = indirect effect.
slope_setup <- function(d, pv = pv_names) {
  J <- max(d$str); dummies <- sapply(2:J, function(j) as.numeric(d$str == j))
  Z <- cbind(x = d$ses, m = d$otl, dummies, as.matrix(d[, pv])); colnames(Z) <- c("x", "m", paste0("d", 2:J), pv)
  list(Z = Z, sch = as.integer(factor(d$sch)), str = d$str, J = J, i_dummy = 3:(J + 1), i_out = setNames(J + 1 + seq_along(pv), pv))
}
center_within <- function(M, g) { s <- rowsum(M, g); n <- as.vector(table(g)); M - (s / n)[g, , drop = FALSE] }
between_sscp <- function(M, g) { s <- rowsum(M, g); n <- as.vector(table(g)); crossprod(sweep(s / n, 2, colMeans(M)) * sqrt(n)) }
slope_matrices <- function(Z, sch, str, setup) {
  Zs <- Z[, c(1, 2, setup$i_out)]
  list(Wf = crossprod(center_within(Z, sch)), Bf = between_sscp(Z, sch), Ws = crossprod(center_within(Zs, str)), Bs = between_sscp(Zs, str), N = nrow(Z), G = max(sch))
}
paths <- function(S) {   # S: SSCP matrix of SES, OTL, achievement
  a <- S[1, 2] / S[1, 1]; b <- solve(S[1:2, 1:2], S[1:2, 3])
  c(a = a, b = b[[2]], cp = b[[1]], c = S[1, 3] / S[1, 1], ab = a * b[[2]])
}
slope_quantities <- function(M, k, setup) {   # k: column of the outcome in Z
  D <- setup$i_dummy; J <- setup$J; N <- M$N; G <- M$G; ix <- c(1, 2, k); jx <- c(1, 2, match(k, c(1, 2, setup$i_out)))
  hold <- function(S) S[ix, ix] - S[ix, D] %*% solve(S[D, D], S[D, ix])   # strata held constant
  W <- M$Wf[ix, ix]; B <- M$Bf[ix, ix]; Tot <- W + B; Ws <- M$Ws[jx, jx]; Bs <- M$Bs[jx, jx]
  adj <- function(r2, p) 1 - (1 - r2) * (N - 1) / (N - p - 1)
  share <- function(v) {
    kk <- match(v, ix); tv <- Tot[kk, kk]; sch <- B[kk, kk] / tv; str <- Bs[kk, kk] / (Ws[kk, kk] + Bs[kk, kk])
    wd <- M$Wf[v, D, drop = FALSE]; both <- (B[kk, kk] + as.numeric(wd %*% solve(M$Wf[D, D], t(wd)))) / tv
    s <- adj(sch, G - 1); t <- adj(str, J - 1); u <- adj(both, G - 1 + J - 1)
    c(r2sch = sch, r2str = str, r2both = both, adjsch = s, adjstr = t, adjboth = u, uniqsch = u - t, uniqstr = u - s, kappa = s + t - u, kapstr = (s + t - u) / t)
  }
  pre <- function(v, p) setNames(v, paste0(p, names(v)))
  w <- paths(W); b <- paths(B); e <- paths(hold(M$Wf)); a <- paths(hold(M$Bf)); s <- paths(Ws); x <- share(1); o <- share(2); y <- share(k)
  c(pre(w, "W_"), pre(b, "B_"), pre(e, "E_"), pre(a, "Badj_"), pre(s, "SW_"), pre(x, "ses_"), pre(o, "otl_"), pre(y, "y_"),
    d_aEW = e[["a"]] - w[["a"]], d_aBW = b[["a"]] - w[["a"]], d_bBW = b[["b"]] - w[["b"]], d_aBadjW = a[["a"]] - w[["a"]],
    ratio_aB = (b[["a"]] - a[["a"]]) / b[["a"]], d_uniq_otl = o[["uniqsch"]] - o[["uniqstr"]])
}
# Bootstrap of schools: the same resamples serve all outcomes
slope_bootstrap <- function(setup, B = 1999, seed = 20261209) {
  set.seed(seed); G <- max(setup$sch); rows <- split(seq_len(nrow(setup$Z)), setup$sch); out <- list()
  for (i in seq_len(B)) {
    s <- sample(G, G, TRUE); idx <- unlist(rows[s]); str <- setup$str[idx]
    if (any(tabulate(str, setup$J) < 4)) next
    M <- slope_matrices(setup$Z[idx, , drop = FALSE], rep(seq_along(s), lengths(rows[s])), str, setup)
    out[[length(out) + 1]] <- sapply(setup$i_out, function(k) slope_quantities(M, k, setup))
  }
  simplify2array(out)   # quantity x plausible value x resample
}
# Rubin's rules over the five plausible values with bootstrap variances
pool_slopes <- function(est, boot, outs) do.call(rbind, lapply(outs, function(o) {
  k <- paste0(o, 1:5); U <- rowMeans(apply(boot[, k, ], c(1, 2), var)); B <- apply(est[, k], 1, var); V <- U + 1.2 * B
  nu <- pmax(ifelse(B > 0, 4 * (1 + U / (1.2 * B))^2, Inf), 3); m <- rowMeans(est[, k]); q <- qt(.975, nu)
  data.frame(outcome = o, quantity = rownames(est), est = m, lo = m - q * sqrt(V), hi = m + q * sqrt(V), row.names = NULL)
}))