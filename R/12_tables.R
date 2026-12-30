# Tables 3 to 7 of the report and Tables S1 to S7 of the supplement, from the saved summaries in results/. Output: results/tables/*.csv
source("R/functions.R"); source("R/functions_mplus.R"); dir.create("results/tables", showWarnings = FALSE)
rd <- function(f) read.csv(file.path("results", f), stringsAsFactors = FALSE); save_table <- function(d, f) write.csv(d, file.path("results/tables", paste0(f, ".csv")), row.names = FALSE)
f2 <- function(v) sub("^-(0\\.00)$", "\\1", sprintf("%.2f", v)); f3 <- function(v) sub("^(-?)0\\.", "\\1.", sprintf("%.3f", v)); ci <- function(r, f = f2) sprintf("%s [%s, %s]", f(r[["est"]]), f(r[["lo"]]), f(r[["hi"]]))

# SES and OTL quantities have percentile intervals. Quantities with achievement are combined over five plausible values.
m <- rd("shares_and_paths_mathematics.csv"); p <- rd("paths_by_outcome.csv"); q <- function(n) { d <- if (grepl("^(ses|otl)_|_a$", n)) m else p[p$outcome == "MAT", ]; d[d$quantity == n, ] }
shares <- c("Schools (R2_sch)" = "adjsch", "Strata (R2_str)" = "adjstr", "Schools and strata (R2_both)" = "adjboth", "Unique to schools (U_sch)" = "uniqsch", "Unique to strata (U_str)" = "uniqstr", "Common (kappa)" = "kappa", "kappa/R2_str" = "kapstr")
t3 <- data.frame(share = names(shares), sapply(c(SES = "ses_", OTL = "otl_", Mathematics = "y_"), function(p) sapply(shares, function(s) { x <- q(paste0(p, s))$est; if (s == "kapstr") sub("^0", "", f2(x)) else f3(x) })), row.names = NULL); save_table(t3, "table3_variance_shares")
slopes <- function(p, o) { g <- function(n) p[p$outcome == o & p$quantity == n, ]; w <- g("W_c"); b <- g("B_c"); data.frame(within = ci(w), between = ci(b), ratio = sprintf("%.1f", b$est / w$est), between_strata_constant = ci(g("Badj_c"))) }
save_table(do.call(rbind, lapply(names(outcomes), function(o) cbind(outcome = outcomes[[o]], slopes(p, o)))), "table4_total_slopes")
lab <- c(a = "a, SES -> OTL", b = "b, OTL -> achievement", cp = "c', direct", ab = "ab, indirect", c = "c, total")
save_table(do.call(rbind, lapply(names(lab), function(k) { g <- function(s) ci(q(paste0(s, k)), if (k == "a") f3 else f2); data.frame(path = lab[[k]], within = g("W_"), within_strata_constant = g("E_"), between = g("B_"), between_strata_constant = g("Badj_")) })), "table5_mathematics_paths")

# Runs with 400,000 iterations replace the runs that did not converge at 100,000
E <- rd("mplus_estimates.csv"); long <- unique(sub("_L$", "", E$name[E$iterations == 400000])); E <- E[!E$name %in% long, ]; E$key <- paste(E$level, E$block, E$param, sep = "|")
pooled <- function(model, prior, o, key) { x <- E[E$model == model & E$prior == prior & E$outcome == o & E$key == key & E$converged == "yes", ]
  if (grepl("Variances", key)) list(est = mean(x$est), lo = mean(x$lo), hi = mean(x$hi), n = nrow(x)) else { r <- pool_rubin(x$est, x$sd, x$lo, x$hi); list(est = r[["est"]], lo = r[["lo"]], hi = r[["hi"]], n = nrow(x)) } }
all_outcomes <- function(f) do.call(rbind, lapply(names(outcomes), function(o) cbind(outcome = outcomes[[o]], f(o))))
save_table(all_outcomes(function(o) data.frame(contextual_slope = ci(pooled("X3", "informative", o, "Between SCH Level|OTLG ON|SESSCHC")), school_slope_otl = ci(pooled("X3", "informative", o, "Between SCH Level|Y ON|OTLG")), contextual_indirect_effect = ci(pooled("X3", "informative", o, "New||IND_S")))), "table6_school_level")
vy <- c(X1 = "Between STR Level|Variances|Y", X2 = "Between STR Level|Variances|Y", X3 = "Between STR Level|Residual Variances|Y")
save_table(all_outcomes(function(o) { d <- pooled("X3", "default", o, vy[["X3"]]); data.frame(variance_default_prior = ci(d), plausible_values = d$n, variance_informative_prior = ci(pooled("X3", "informative", o, vy[["X3"]])), contextual_indirect_effect = ci(pooled("X3", "informative", o, "New||IND_T"))) }), "table7_stratum_level")

s <- rd("strata_sizes.csv"); save_table(rbind(s, data.frame(race_ethnicity = "Total", t(colSums(s[, -1])))), "tableS1_strata")
b <- rd("between_school_effect.csv"); save_table(do.call(rbind, lapply(unique(b$outcome), function(o) { x <- b[b$outcome == o, ]; data.frame(outcome = outcomes[[o]], plausible_value = x$pv[1], as.list(setNames(sapply(seq_len(nrow(x)), function(i) ci(x[i, ])), x$quantity))) })), "tableS2_between_schools")
kS <- c(a_w = "OTLW ON|SESW", b_w = "Y ON|OTLW", c_w = "Y ON|SESW"); kX <- c(a_w = "OTLG ON|SESG", b_w = "Y ON|OTLG", c_w = "Y ON|SESG")
save_table(all_outcomes(function(o) do.call(rbind, lapply(names(kS), function(k) data.frame(path = k, strata_only = ci(pooled("S1", "default", o, paste0("Within Level|", kS[[k]]))), cross_classified = ci(pooled("X3", "informative", o, paste0("Within Level|", kX[[k]]))))))), "tableS3_student_level")
R <- rd("mplus_runs.csv"); count <- function(m, prior, it) sum(R$converged[R$model == m & R$prior == prior & R$iterations %in% it] == "yes")
s4 <- do.call(rbind, lapply(c("X1", "X2", "X3"), function(m) data.frame(model = model_labels[[m]], runs = 30, default_prior = count(m, "default", 1e5), informative_prior = count(m, "informative", 1e5), informative_prior_after_reruns = count(m, "informative", c(1e5, 4e5)))))
save_table(rbind(s4, data.frame(model = "Total", t(colSums(s4[, -1])))), "tableS4_convergence")
save_table(all_outcomes(function(o) do.call(cbind, lapply(c("X1", "X2"), function(m) { d <- pooled(m, "default", o, vy[[m]]); setNames(data.frame(ci(d), d$n, ci(pooled(m, "informative", o, vy[[m]]))), paste0(m, c("_default_prior", "_plausible_values", "_informative_prior"))) }))), "tableS5_stratum_variance")
k <- rd("paths_computer_based_test.csv"); save_table(do.call(rbind, lapply(unique(k$outcome), function(o) rbind(cbind(outcome = outcomes[[o]], N = 2830, slopes(p, o)), cbind(outcome = outcomes[[o]], N = 1436, slopes(k, o))))), "tableS6_computer_based_test")
z <- rd("simulation2_settings.csv"); save_table(data.frame(variant = z$variant, kappa_ratio = z$kr, true_effect = f2(z$true_str), converged = z$converged, median_estimate = f2(z$str_median), excludes_zero = f2(z$str_excludes_zero), contains_true = f2(z$str_contains_true)), "tableS7_simulation2")
cat(length(list.files("results/tables")), "tables written\n")