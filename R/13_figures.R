# Figure 1 (model), Figure S1 (stratum variance under two priors), Figure S2 (intervals of 80 simulated datasets) and Figure S3 (what each program estimates). Output: results/figures/*.png
source("R/functions.R"); dir.create("results/figures", showWarnings = FALSE)
blue <- "#2f5d9e"; green <- "#2a7a5b"; gray <- "#555555"; gold <- "#b8860b"
open_png <- function(f, h) { png(file.path("results/figures", paste0(f, ".png")), width = 6.5, height = h, units = "in", res = 300, pointsize = 9); par(family = "sans") }

open_png("figure1_model", 5.6); par(mar = rep(0.2, 4)); plot(NA, xlim = c(0, 100), ylim = c(0, 90), axes = FALSE, xlab = "", ylab = "", xaxs = "i", yaxs = "i")
panel <- function(y0, title, col, bg, nodes, labs, latent) {
  rect(0, y0, 100, y0 + 27, col = bg, border = NA); text(1.5, y0 + 23.8, title, font = 2, col = col, adj = 0); y <- y0 + 14.5; x <- c(14, 50, 86); w <- 10.5; e <- if (latent) 12 else w; h <- if (latent) 4.25 else 3.5
  for (i in 1:3) { if (latent && i > 1) { t <- seq(0, 2 * pi, length.out = 200); polygon(x[i] + e * cos(t), y + h * sin(t), col = "white", border = col, lwd = 1.3) } else rect(x[i] - w, y - 3.5, x[i] + w, y + 3.5, col = "white", border = col, lwd = 1.3); text(x[i], y, nodes[i]) }
  a <- function(...) arrows(..., length = .08, col = col, lwd = 1.4); a(14 + w, y, 50 - e, y); a(50 + e, y, 86 - e, y); yb <- y0 + 3.2
  segments(c(14, 14), c(y - 3.5, yb), c(14, 86), c(yb, yb), col = col, lwd = 1.4); a(86, yb, 86, y - h)
  text((64 + w - e) / 2, y + 2.4, labs[1]); text(68, y + 2.4, labs[2]); text(50, yb + 2.2, labs[3])
}
panel(61, "Student level (within schools and strata)", gray, "#f3f3f3", c("SES", "OTL", "Achievement"), expression(a[W], b[W], paste(c, "'")[W]), FALSE)
panel(31, "School level (136 schools)", blue, "#e8eef7", c("School-mean SES", "OTL intercept", "Achievement\nintercept"), expression(gamma[sch]^M, b[sch], gamma[sch]^Y), TRUE)
panel(1, "Stratum level (10 strata, gender by race/ethnicity)", green, "#e8f3ee", c("Stratum-mean SES", "OTL intercept", "Achievement\nintercept"), expression(gamma[str]^M, b[str], gamma[str]^Y), TRUE)
invisible(dev.off())

v <- read.csv("results/tables/table7_stratum_level.csv"); g <- function(s) t(sapply(regmatches(s, gregexpr("[0-9]+\\.[0-9]+", s)), as.numeric)); d <- g(v$variance_default_prior); i <- g(v$variance_informative_prior)
open_png("figureS1_prior", 3.4); par(mar = c(3.6, 13.5, 2, .6), mgp = c(2.2, .7, 0)); y <- 6:1; plot(NA, xlim = c(1, 100), ylim = c(.5, 6.5), log = "x", axes = FALSE, xlab = "Stratum variance of achievement (log scale)", ylab = "")
axis(1, c(1, 2, 5, 10, 20, 50, 100)); axis(2, y, v$outcome, las = 1, tick = FALSE); box()
segments(d[, 2], y + .15, d[, 3], y + .15, col = gold, lwd = 2, lty = 2); points(d[, 1], y + .15, pch = 15, col = gold); segments(i[, 2], y - .15, i[, 3], y - .15, col = green, lwd = 2); points(i[, 1], y - .15, pch = 16, col = green)
legend("top", c("Software default prior  ", "Informative prior"), col = c(gold, green), pch = c(15, 16), lty = c(2, 1), lwd = 2, horiz = TRUE, bty = "n", inset = c(0, -.13), xpd = TRUE); invisible(dev.off())

r <- read.csv("results/simulation2_intervals.csv"); open_png("figureS2_simulation", 3.5); par(mfrow = c(1, 2), mar = c(3, 3.6, 2, .5), mgp = c(2.2, .7, 0))
for (k in 1:2) { p <- c("sch", "str")[k]; col <- c(blue, green)[k]; o <- r[order(r[[p]]), ]; x <- seq_len(nrow(o))
  plot(NA, xlim = c(0, 81), ylim = list(c(-1, 5), c(-15, 55))[[k]], xaxt = "n", xlab = "", ylab = if (k == 1) "Contextual indirect effect" else "", las = 1); title(c("A. School level", "B. Stratum level")[k], adj = 0, font.main = 1, cex.main = 1.1); mtext("Dataset (ranked by estimate)", 1, 1)
  abline(h = 0, col = "gray60"); segments(x, o[[paste0(p, "_lo")]], x, o[[paste0(p, "_hi")]], col = adjustcolor(col, .6)); points(x, o[[p]], pch = 21, cex = .6, col = col, bg = ifelse(o$converged == "yes", col, "white")); abline(h = c(1.59, 1.50)[k], lty = 2) }
invisible(dev.off())

open_png("figureS3_programs", 4.3); par(mfrow = c(1, 3), mar = c(0, .3, 0, .3), cex = 1)
node <- function(x, y, s, col, w = 25, h = 8, ell = FALSE, lty = 1) { if (ell) { t <- seq(0, 2 * pi, length.out = 200); polygon(x + (w + 5) / 2 * cos(t), y + (h + 2.5) / 2 * sin(t), col = "white", border = col, lwd = 1.2, lty = lty) } else rect(x - w / 2, y - h / 2, x + w / 2, y + h / 2, col = "white", border = col, lwd = 1.2); text(x, y, s, cex = .9) }
arrow <- function(x0, y0, x1, y1, col, lty = 1) { segments(x0, y0, x1, y1, col = col, lwd = 1.2, lty = lty); a <- atan2((y1 - y0) * 1.52, x1 - x0); arrows(x1 - .5 * cos(a), y1 - .5 * sin(a) / 1.52, x1, y1, length = .06, col = col, lwd = 1.2) }
band <- function(y0, h, s, col, bg) { rect(0, y0, 100, y0 + h, col = bg, border = NA); text(3, y0 + h - 2.5, s, col = col, font = 2, cex = .9, adj = c(0, 1)) }
start <- function(title, foot) { plot(NA, xlim = c(0, 100), ylim = c(0, 128), axes = FALSE, xlab = "", ylab = "", xaxs = "i", yaxs = "i"); text(1, 123, title, font = 2, adj = 0); text(50, 10, foot, cex = .95) }
start("A. WeMix", "One equation at a time,\nnested groups only")
band(74, 44, "Equation for OTL", blue, "#e8eef7"); node(19, 86, "SES", blue); node(77, 86, "OTL", blue); node(77, 104, "Group", blue, 22, ell = TRUE); arrow(31.5, 86, 64.5, 86, blue); arrow(77, 98.7, 77, 90, blue)
band(22, 48, "Equation for\nachievement", blue, "#e8eef7"); node(19, 45, "SES", blue); node(19, 30, "OTL", blue); node(77, 37.5, "Achieve-\nment", blue, 30, 13); node(77, 59, "Group", blue, 22, ell = TRUE)
arrow(31.5, 45, 62, 40, blue); arrow(31.5, 30, 62, 35, blue); arrow(77, 53.7, 77, 44, blue)
start("B. MAIHDA", "One outcome,\ncrossed groups possible")
band(22, 96, "One outcome", green, "#e8f3ee"); node(50, 58, "Achievement", green, 46); node(27, 92, "Stratum", green, 30, ell = TRUE); node(74, 92, "School", green, 30, ell = TRUE, lty = 2); node(50, 34, "Characteristics\nof the strata", green, 56, 13)
arrow(30, 86.5, 43, 62, green); arrow(71, 86.5, 57, 62, green, 2); arrow(50, 40.5, 50, 54, green)
start("C. Mplus", "All equations together,\ncrossed groups")
for (i in 1:3) { y0 <- c(86.7, 54.3, 22)[i]; col <- c(gray, blue, green)[i]; e <- i > 1; k <- if (e) 12.5 else 10; yb <- y0 + 7; yt <- y0 + 23
  band(y0, 31.3, c("Student", "School", "Stratum")[i], col, c("#f3f3f3", "#e8eef7", "#e8f3ee")[i]); node(15, yb, "SES", col, 22); node(54, yt, "OTL", col, 20, 7, ell = e); node(85, yb, "Ach.", col, 20, 7, ell = e)
  arrow(20, yb + 4, 54 - k, yt - 1, col); arrow(54 + k - e, yt - 2, 81, yb + if (e) 4.9 else 3.6, col); arrow(26, yb, 85 - k, yb, col) }
invisible(dev.off()); cat("figures written\n")