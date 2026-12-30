# Part 1, figure of the report. Anatomy of the hypotheses: how three approaches group the same students (A to C, schematic) and what each hypothesis compares
# (D to G, drawn to scale from the saved results). No student data are read.
# Input: results/shares_and_paths_mathematics.csv, results/tables/table6_school_level.csv, table7_stratum_level.csv
# Part 2, figure of the README: sorting, slopes and indirect effects with intervals, all six outcomes.
# Output: results/figures/figure_anatomy.png, results/figures/figure_anatomy_readme.png
blue <- "#2f5d9e"; green <- "#2a7a5b"; gray <- "#555555"; gold <- "#b8860b"; pale <- c(school = "#e8eef7", stratum = "#e8f3ee")
m <- read.csv("results/shares_and_paths_mathematics.csv"); v <- setNames(m$est, m$quantity); ci <- function(n) { r <- m[m$quantity == n, ]; sprintf("%s [%s, %s]", num(r$est), num(r$lo), num(r$hi)) }; num <- function(x) sub("^(-?)0\\.", "\\1.", sprintf("%.3f", x))
png("results/figures/figure_anatomy.png", width = 6.5, height = 8.9, units = "in", res = 300, pointsize = 9)
layout(matrix(c(1, 1, 2, 2, 3, 3, 4, 4, 4, 5, 5, 5, 6, 6, 6, 7, 7, 7), 3, byrow = TRUE), heights = c(2.6, 3.5, 2.8)); par(family = "sans", cex = 1, mgp = c(1.9, .6, 0), tcl = -.3)
title_left <- function(s, x = par("usr")[1]) mtext(s, 3, .5, at = x, adj = 0, font = 2, cex = 1)

# A to C: 40 students, four schools (columns), three strata (rows). Darker = higher SES
count <- rbind(c(1, 2, 5, 6), c(3, 4, 3, 2), c(6, 5, 3, 0)); shade <- c("#ffffff", "#c9c9c9", "#7a7a7a", "#1a1a1a")
grid_panel <- function(title, columns, rows, foot, foot_col, key) {
  par(mar = c(4.6, .4, 1.8, .4)); plot(NA, xlim = c(-.75, 4.05), ylim = c(-.45, 3.05), axes = FALSE, xlab = "", ylab = "", xaxs = "i", yaxs = "i"); title_left(title)
  if (rows) for (r in 1:3) rect(.02, 3 - r + .05, 3.98, 4 - r - .05, col = if (columns) adjustcolor(green, .13) else pale[["stratum"]], border = green, lwd = 1.4)
  if (columns) for (g in 1:4) rect(g - 1 + .06, .0, g - .06, 3, col = if (rows) adjustcolor(blue, .10) else pale[["school"]], border = blue, lwd = 1.4)
  for (r in 1:3) for (g in 1:4) if (count[r, g] > 0) { k <- seq_len(count[r, g]) - 1; level <- g + (3 - r) + rep_len(c(0, 1, -1, 0), length(k)); points(g - 1 + .25 + .25 * (k %% 3), 4 - r - .33 - .34 * (k %/% 3), pch = 21, cex = 1.05, col = gray, bg = shade[cut(level, c(-Inf, 1.5, 3.5, 5.5, Inf), labels = FALSE)]) }
  text(1:4 - .5, -.2, paste0("Sch. ", 1:4), cex = .9, col = if (columns) blue else "gray60"); text(-.36, 3:1 - .5, paste0("Str. ", 1:3), cex = .9, col = if (rows) green else "gray60"); mtext(key, 1, .3, cex = .92, col = "gray40"); mtext(foot, 1, c(1.6, 2.6), cex = 1, col = foot_col)
}
grid_panel("A. School only", TRUE, FALSE, c("Strata are left out:", "schools take the shared part"), blue, "One dot = one student")
grid_panel("B. Strata only", FALSE, TRUE, c("Schools are left out:", "strata take the shared part"), green, "Darker dot = higher SES")
grid_panel("C. Cross-classified", TRUE, TRUE, c("Both are kept: neither takes", "the other\u2019s part"), "black", "Empty cell = no such student")

# D: who explains the variance
par(mar = c(7.2, 3.2, 1.8, .6)); plot(NA, xlim = c(0, .345), ylim = c(.3, 3.05), axes = FALSE, xlab = "Share of variance (adjusted R\u00b2)", ylab = "", xaxs = "i"); axis(1, seq(0, .3, .1), c("0", ".1", ".2", ".3")); title_left("D. Overlap of schools and strata (H1, H2)", -.05)
for (i in 1:2) { p <- c("ses_", "otl_")[i]; y <- c(2.15, .75)[i]; u <- v[[paste0(p, "uniqsch")]]; k <- v[[paste0(p, "kappa")]]; s <- v[[paste0(p, "uniqstr")]]; e <- c(0, u, u + k, u + k + s)
  rect(e[1:3], y - .2, e[2:4], y + .2, col = c(blue, gold, green), border = "white"); mtext(c("SES", "OTL")[i], 2, .5, at = y, las = 1)
  mid <- (e[1:3] + e[2:4]) / 2; if (i == 1) text(mid, y, num(c(u, k, s)), col = "white", cex = .95) else { text(mid[1], y, num(u), col = "white", cex = .95); text(mid[2:3] + c(-.003, .009), y - .33, num(c(k, s)), col = c(gold, green), cex = .95) }
  br <- function(a, b, h, lab, col, pos, adj = .5) { segments(c(a, a, b), c(h, h, h), c(b, a, b), c(h, h - .06, h - .06), col = col, lwd = 1.3); text(pos, h + .13, lab, col = col, cex = .92, adj = adj, xpd = NA) }
  br(0, u + k, y + .3, paste("School-only model", num(u + k)), blue, .002, 0); br(u, u + k + s, y + .6, paste("Strata-only model", num(k + s)), green, u + c((k + s) / 2, .06)[i]) }
legend(.185, 1.25, c("Unique to schools", "Common to both", "Unique to strata"), fill = c(blue, gold, green), border = NA, bty = "n", cex = .92, y.intersp = .95)
mtext(c(paste("H1: common part of SES", ci("ses_kappa")), paste("H2: OTL, unique to schools minus unique to"), paste("strata", ci("d_uniq_otl"))), 1, c(3.5, 4.6, 5.6), at = c(-.045, -.045, -.013), adj = 0, cex = .92)

# E: slopes of OTL on SES within and between schools
par(mar = c(7.2, 3.4, 1.8, .6)); plot(NA, xlim = c(-1.05, 1.45), ylim = c(-.46, .62), axes = FALSE, xlab = "SES (0 = mean)", ylab = "Expected OTL"); axis(1, -1:1); axis(2, c(-.4, 0, .4), c("-.4", "0", ".4"), las = 1); box(bty = "l"); title_left("E. Within and between schools (H3 to H5)", -1.62)
b <- v[["B_a"]]; bs <- v[["Badj_a"]]; w <- v[["W_a"]]; segments(-1, -b, 1, b, col = blue, lwd = 2.2); segments(-1, -bs, 1, bs, col = blue, lwd = 1.6, lty = 2)
for (g in c(-.66, -.22, .22, .66)) { segments(g - .26, g * b - .26 * w, g + .26, g * b + .26 * w, col = gray, lwd = 2.2); points(g, g * b, pch = 21, bg = "white", col = blue, cex = 1.1) }
text(1.03, b + .035, num(b), col = blue, adj = 0, cex = .95); text(1.03, bs - .035, num(bs), col = blue, adj = 0, cex = .95)
legend("topleft", c("Between schools", "Between, strata constant", "Within one school"), col = c(blue, blue, gray), lty = c(1, 2, 1), lwd = c(2.2, 1.6, 2.2), bty = "n", cex = .92, inset = c(0, -.03), seg.len = 1.8, y.intersp = .95)
text(.72, .19, num(w), col = gray, adj = 0, cex = .95)
mtext(c(sprintf("H3: %s \u2212 %s = %s", num(b), num(w), ci("d_aBW")), sprintf("H4: %s \u2212 %s = %s;", num(bs), num(w), ci("d_aBadjW")), paste("share of strata", ci("ratio_aB")), sprintf("H5: change from %s to %s: %s", num(w), num(v[["E_a"]]), ci("d_aEW"))), 1, c(3.3, 4.2, 5.1, 6), at = c(-1.45, -1.45, -1.21, -1.45), adj = 0, cex = .92)

# F: Equation S2. The strata-only slope is a weighted mean of the within-school slope and the slope of the between-school part
N <- 2830; r2 <- v[["ses_r2both"]]; rho <- (r2 - v[["ses_r2str"]]) / (1 - v[["ses_r2str"]]); a0 <- v[["E_a"]]; a1 <- (v[["SW_a"]] - (1 - rho) * a0) / rho; stopifnot(abs((1 - rho) * a0 + rho * a1 - v[["SW_a"]]) < 1e-12)
par(mar = c(4, 3.2, 1.8, .6), mgp = c(2.7, .6, 0)); plot(NA, xlim = c(0, 1), ylim = c(0, .5), axes = FALSE, xlab = "Share of within-stratum SES variance\nthat lies between schools", ylab = ""); mtext("Strata-only slope, OTL on SES", 2, 1.9); axis(1, c(0, .5, 1), c("0", ".5", "1")); axis(2, seq(0, .5, .1), c("0", ".1", ".2", ".3", ".4", ".5"), las = 1); box(bty = "l"); title_left("F. Strata only mixes two slopes", -.17)
segments(0, a0, 1, a1, col = green, lwd = 2.2); segments(rho, 0, rho, v[["SW_a"]], lty = 3, col = "gray50"); segments(0, a0, rho + .04, a0 - .03, col = gray); points(c(0, 1), c(a0, a1), pch = 21, bg = "white", col = c(gray, blue), cex = 1.3, lwd = 1.6, xpd = NA); points(rho, v[["SW_a"]], pch = 16, col = green, cex = 1.4)
text(rho + .05, a0 - .03, paste("Within schools", num(a0)), col = gray, adj = 0, cex = .92); text(.95, a1 + .01, paste("Between-school part", sub("^0", "", sprintf("%.2f", a1))), col = blue, adj = 1, cex = .92); text(rho + .05, v[["SW_a"]] - .012, paste("Strata-only model", num(v[["SW_a"]])), col = green, adj = 0, cex = .92); text(rho + .03, .02, paste("US PISA 2012:", sub("^0", "", sprintf("%.2f", rho))), adj = 0, cex = .92, col = gray)

# G: contextual indirect effect at two levels
g <- function(f) as.numeric(regmatches(s <- read.csv(f)$contextual_indirect_effect[1], gregexpr("-?[0-9]+\\.[0-9]+", s))[[1]]); I <- rbind(g("results/tables/table6_school_level.csv"), g("results/tables/table7_stratum_level.csv"))
par(mar = c(4, .6, 1.8, .6), mgp = c(1.9, .6, 0)); plot(NA, xlim = c(-4.2, 6.4), ylim = c(.3, 3.45), axes = FALSE, xlab = "Contextual indirect effect (10 PISA points)", ylab = ""); axis(1, seq(-4, 6, 2)); title_left("G. Mathematics: path through OTL (H6)", -4.4)
for (i in 1:2) { y <- c(2.05, .6)[i]; col <- c(blue, green)[i]; yb <- y + .62; x <- c(-3.05, 1.2, 5.2); hw <- c(1.15, .8, 1.15)
  rect(x[1] - hw[1], yb - .17, x[1] + hw[1], yb + .17, col = "white", border = col, lwd = 1.2); for (j in 2:3) { a <- seq(0, 2 * pi, length.out = 200); polygon(x[j] + hw[j] * cos(a), yb + .21 * sin(a), col = "white", border = col, lwd = 1.2) }; text(x, yb, c("Mean SES", "OTL", "Achieve."), cex = .92); arrows(x[1:2] + hw[1:2], yb, x[2:3] - hw[2:3], yb, length = .06, col = col, lwd = 1.3)
  text((x[1] + hw[1] + x[2] - hw[2]) / 2, yb + .24, if (i == 1) expression(gamma[sch]^M) else expression(gamma[str]^M), cex = .92); text((x[2] + hw[2] + x[3] - hw[3]) / 2, yb + .2, if (i == 1) expression(b[sch]) else expression(b[str]), cex = .92)
  segments(0, y - .16, 0, y + .16, col = "gray40", lwd = 1.2); text(c(2.95, 1.9)[i], y + c(0, .17)[i], c("above zero", "zero not ruled out")[i], cex = .92, col = col, adj = 0); segments(I[i, 2], y, I[i, 3], y, col = col, lwd = 2.4); points(I[i, 1], y, pch = 16, col = col, cex = 1.3); text(-4.1, y + 1.05, c("136 schools", "10 strata")[i], col = col, font = 2, adj = 0, cex = .95) }
invisible(dev.off()); cat("figure_anatomy.png written; rho", round(rho, 4), "slopes", round(c(a0, v[["SW_a"]], a1), 4), "\n")

# Part 2: figure of the README
png("results/figures/figure_anatomy_readme.png", width = 6.5, height = 8.4, units = "in", res = 300, pointsize = 9)
par(mfrow = c(3, 2), family = "sans", cex = 1, mgp = c(1.9, .6, 0), tcl = -.3)
q <- function(n) unlist(m[m$quantity == n, c("est", "lo", "hi")])

# A: sorting of three strata over four schools (schematic)
par(mar = c(3.2, 3.4, 1.8, .6)); plot(NA, xlim = c(0, 4), ylim = c(-.75, 3.3), axes = FALSE, xlab = "", ylab = "", xaxs = "i", yaxs = "i"); title_left("A. Sorting of strata over schools (H1)", -.55)
school <- function(g, y, s) { rect(g - .95, y, g - .05, y + .85, border = blue, col = "white", lwd = 1.5); points(g - .95 + .9 * rep(1:3, 2) / 4, y + rep(c(.6, .25), each = 3), pch = c(21, 22, 24)[s], bg = c(green, "white", "#a9cdbd")[s], col = green, cex = 1.35, lwd = 1.2) }
for (g in 1:4) { school(g, 1.98, c(1, 1, 2, 2, 3, 3)); school(g, .55, rep(c(1, 2, 2, 3)[g], 6)) }
text(.05, 3.06, expression("No sorting: " * kappa / R[str]^2 * " near 0"), adj = 0, cex = .95); text(.05, 1.64, expression("Full sorting: " * kappa / R[str]^2 * " near 1"), adj = 0, cex = .95)
arrows(.1, .3, 3.9, .3, length = .07, col = blue, lwd = 1.4); text(2, .1, "Schools, low to high mean SES", col = blue, cex = .95)
points(c(.1, 1.45, 2.8), rep(-.22, 3), pch = c(21, 22, 24), bg = c(green, "white", "#a9cdbd"), col = green, cex = 1.35, lwd = 1.2); text(c(.22, 1.57, 2.92), -.22, paste("Stratum", 1:3), adj = 0, cex = .95)
text(.05, -.57, bquote(bold("US PISA 2012: ") * kappa / R[str]^2 == .(sub("^0", "", sprintf("%.2f", v[["ses_kapstr"]])))), adj = 0, cex = .95)

# B: explained variance
par(mar = c(3.2, 3.4, 1.8, .6)); plot(NA, xlim = c(0, .335), ylim = c(.4, 3.5), axes = FALSE, xlab = "Share of variance explained (adjusted R\u00b2)", ylab = "", xaxs = "i"); axis(1, seq(0, .3, .1), c("0", ".1", ".2", ".3")); title_left("B. Variance explained (H1, H2)", -.05)
for (i in 1:2) { y <- c(1.95, .85)[i]; x <- cumsum(c(0, sapply(c("uniqsch", "kappa", "uniqstr"), function(s) v[[paste0(c("ses_", "otl_")[i], s)]]))); rect(x[1:3], y - .24, x[2:4], y + .24, col = c(blue, gold, green), border = "white"); mtext(c("SES", "OTL")[i], 2, .5, at = y, las = 1)
  k <- if (i == 1) 1:3 else 1; z <- num(diff(x)); text(((x[1:3] + x[2:4]) / 2)[k], y, z[k], col = "white", cex = .95); if (i == 2) text((x[2:3] + x[3:4]) / 2 + c(-.004, .008), y - .4, z[2:3], col = c(gold, green), cex = .95) }
legend("topleft", c("Unique to schools", "Common to both", "Unique to strata"), fill = c(blue, gold, green), border = NA, bty = "n", cex = .95)

# C: slopes within and between schools
slope_panel <- function(title) { par(mar = c(3.2, 3.4, 1.8, .6)); plot(NA, xlim = c(-2, 2), ylim = c(-1.15, 1.15), axes = FALSE, xlab = "SES", ylab = "OTL"); axis(1, -2:2); axis(2, c(-1, -.5, 0, .5, 1), c("-1", "-.5", "0", ".5", "1"), las = 1); box(bty = "l"); title_left(title, -2.85) }
slope_panel("C. School approach (H3, slope of OTL on SES)"); segments(-1.7, -1.7 * v[["B_a"]], 1.7, 1.7 * v[["B_a"]], col = blue, lwd = 2.2, lty = 2)
for (g in seq(-1.1, 1.1, .55)) { segments(g - .8, g * v[["B_a"]] - .8 * v[["W_a"]], g + .8, g * v[["B_a"]] + .8 * v[["W_a"]], col = gray, lwd = 1.6); points(g, g * v[["B_a"]], pch = 16, col = blue, cex = 1.3) }
text(-1.95, 1.05, paste("Between schools", num(v[["B_a"]])), col = blue, adj = 0, cex = .95); text(2, -.85, paste("Within schools", num(v[["W_a"]])), col = gray, adj = 1, cex = .95); text(2, -1.05, paste("Difference", ci("d_aBW")), adj = 1, cex = .95)

# D: schools omitted
slope_panel("D. Strata-only approach"); for (i in 1:3) { b <- c(a1, a0, v[["SW_a"]])[i]; segments(-1.7, -1.7 * b, 1.7, 1.7 * b, col = c(blue, gray, green)[i], lwd = c(2.2, 1.6, 3)[i], lty = c(2, 1, 1)[i]) }
text(-1.95, c(1.05, .85), c("Between-school part,", paste("within strata", num(a1))), col = blue, adj = 0, cex = .95); text(-1.95, .63, paste("Schools omitted", num(v[["SW_a"]])), col = green, font = 2, adj = 0, cex = .95); text(2, -.72, paste("Within schools", num(a0)), col = gray, adj = 1, cex = .95)
stopifnot(round(round(1 - rho, 3) * round(a0, 3) + round(rho, 3) * round(a1, 3), 3) == round(v[["SW_a"]], 3)); text(2, -1.05, sprintf("%s \u00d7 %s + %s \u00d7 %s = %s", num(1 - rho), num(a0), num(rho), num(a1), num(v[["SW_a"]])), adj = 1, cex = .95)

# E: strata held constant
par(mar = c(3.2, 3.4, 1.8, .6)); plot(NA, xlim = c(0, .66), ylim = c(.1, 6.2), axes = FALSE, xlab = "Slope of OTL on SES", ylab = "", xaxs = "i"); mtext("Strata held constant?", 2, 2.4); axis(1, seq(0, .6, .2), c("0", ".2", ".4", ".6")); title_left("E. Strata held constant (H4, H5)", -.1)
y <- c(5.25, 4.65, 1.9, 1.3); s <- rbind(q("B_a"), q("Badj_a"), q("W_a"), q("E_a")); col <- c(blue, blue, gray, gray); axis(2, y, c("no", "yes", "no", "yes"), las = 1); box(bty = "l")
segments(s[, 2], y, s[, 3], y, col = col, lwd = 2.2); points(s[, 1], y, pch = 21, bg = c(blue, "white", gray, "white"), col = col, cex = 1.4, lwd = 1.6); text(s[, 3] + .015, y, num(s[, 1]), adj = 0, cex = .95)
text(.01, 5.85, "Between schools (H4)", col = blue, adj = 0, cex = .95); text(.01, c(4.05, 3.55), c(paste("Minus within-school slope", ci("d_aBadjW")), paste("Share attributable to strata", ci("ratio_aB"))), adj = 0, cex = .95); text(.01, 2.5, "Within schools (H5)", col = gray, adj = 0, cex = .95); text(.01, .65, paste("Change", ci("d_aEW")), adj = 0, cex = .95)

# F: contextual indirect effects, six outcomes
rows <- function(f) { d <- read.csv(f); list(o = d$outcome, x = t(sapply(regmatches(d$contextual_indirect_effect, gregexpr("-?[0-9]+\\.[0-9]+", d$contextual_indirect_effect)), as.numeric))) }; S <- rows("results/tables/table6_school_level.csv"); T <- rows("results/tables/table7_stratum_level.csv"); stopifnot(S$o == T$o)
par(mar = c(3.2, 6.9, 1.8, .6)); plot(NA, xlim = c(-4.2, 8.2), ylim = c(.4, 7.1), axes = FALSE, xlab = "", ylab = ""); axis(1, c(-4, 0, 4, 8)); mtext("Contextual indirect effect (10 PISA points)", 1, 1.9, at = 0); mtext("F. Cross-classified approach (H6)", 3, .5, at = par("usr")[1] - 8.6, adj = 0, font = 2); segments(0, .3, 0, 6.5, col = "gray60"); box(bty = "l")
y <- 6:1; axis(2, y, sub("Computer-based mathematics", "Computer-based\nmathematics", S$o), las = 1, tick = FALSE, line = -.4, cex.axis = .95); segments(S$x[, 2], y + .16, S$x[, 3], y + .16, col = blue, lwd = 2.2); points(S$x[, 1], y + .16, pch = 16, col = blue, cex = 1.2); segments(T$x[, 2], y - .16, T$x[, 3], y - .16, col = green, lwd = 2.2); points(T$x[, 1], y - .16, pch = 15, col = green, cex = 1.2)
legend("top", c("School", "Stratum"), col = c(blue, green), pch = c(16, 15), lwd = 2, horiz = TRUE, bty = "n", cex = .95, inset = c(0, -.03)); invisible(dev.off()); cat("figure_anatomy_readme.png written\n")
