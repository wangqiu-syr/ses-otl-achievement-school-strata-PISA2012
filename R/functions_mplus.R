# Mplus data files, input files and output reader.
# Models: S1 = strata only (schools omitted). X1 = cross-classified, random intercepts only. X2 = X1 with school-mean SES.
# X3 = X2 with stratum-mean SES (the model of the report). Suffix p = informative prior, suffix _L = 400,000 iterations.
model_labels <- c(S1 = "Strata only", X1 = "Random intercepts only", X2 = "With school-mean SES", X3 = "With school-mean and stratum-mean SES")
mplus_columns <- c("STR", "SCH", "SESw", "OTLw", "SESg", "OTLg", "SES", "OTL", "Y", "SESstr", "OTLstr", "SESsch", "OTLsch", "SESschc", "OTLschc", "SESstrc", "OTLstrc")

# d: str, sch, ses, otl, y. Suffixes: w = deviation from the stratum mean, g = centered at the grand mean, str and sch = group means, c = centered group means
mplus_data <- function(d) {
  D <- data.frame(STR = d$str, SCH = d$sch, SES = d$ses, OTL = d$otl, Y = d$y); gs <- mean(D$SES); go <- mean(D$OTL)
  D$SESstr <- ave(D$SES, D$STR); D$OTLstr <- ave(D$OTL, D$STR); D$SESsch <- ave(D$SES, D$SCH); D$OTLsch <- ave(D$OTL, D$SCH)
  D$SESw <- D$SES - D$SESstr; D$OTLw <- D$OTL - D$OTLstr; D$SESg <- D$SES - gs; D$OTLg <- D$OTL - go
  D$SESschc <- D$SESsch - gs; D$SESstrc <- D$SESstr - gs; D$OTLschc <- D$OTLsch - go; D$OTLstrc <- D$OTLstr - go
  D[order(D$STR, D$SCH), mplus_columns]
}
write_mplus_data <- function(D, file) write.table(D, file, row.names = FALSE, col.names = FALSE, na = "-999", quote = FALSE)

# prior: NULL, or c(OTL = , Y = ) with the scale 0.15 v of the inverse gamma prior IG(2, 0.15 v)
mplus_input <- function(model, datafile, seed, title, prior = NULL, iterations = 100000, draws = NULL) {
  names17 <- paste(strwrap(paste(mplus_columns, collapse = " "), 70), collapse = "\n    "); lev <- as.integer(substr(model, 2, 2)); strata_only <- model == "S1"
  use <- if (strata_only) "SESw OTLw SESstr OTLstr Y" else paste("SESg OTLg Y", if (lev >= 2) "SESschc", if (lev >= 3) "SESstrc")
  between <- if (strata_only) "SESstr OTLstr" else if (lev == 2) "(SCH) SESschc" else if (lev == 3) "(SCH) SESschc (STR) SESstrc"
  head <- paste0("TITLE: ", title, "\nDATA:\n  FILE = \"", datafile, "\";\nVARIABLE:\n  NAMES ARE ", names17, ";\n  MISSING ARE ALL (-999);\n  USEVARIABLES = ", use, ";\n",
    "  WITHIN = ", if (strata_only) "SESw OTLw" else "SESg", ";\n", if (!is.null(between)) paste0("  BETWEEN = ", between, ";\n"), "  CLUSTER = ", if (strata_only) "STR" else "SCH STR", ";\n",
    "ANALYSIS:\n  TYPE = ", if (strata_only) "TWOLEVEL" else "CROSSCLASSIFIED", ";\n  ESTIMATOR = BAYES;\n  CHAINS = 2;\n  PROCESSORS = 2;\n  FBITERATIONS = ", format(iterations, scientific = FALSE), ";\n  BSEED = ", seed, ";\n")
  if (strata_only) body <- paste0("MODEL:\n  %WITHIN%\n  OTLw ON SESw (aw);\n  Y ON OTLw (bw);\n  Y ON SESw (cw);\n  %BETWEEN%\n  OTLstr ON SESstr (ab);\n  Y ON OTLstr (bb);\n  Y ON SESstr (cb);\n",
    "MODEL CONSTRAINT:\n  NEW(ind_w ind_b tot_w tot_b pm_w pm_b dind);\n  ind_w = aw * bw;\n  ind_b = ab * bb;\n  tot_w = aw * bw + cw;\n  tot_b = ab * bb + cb;\n  pm_w = aw * bw / (aw * bw + cw);\n  pm_b = ab * bb / (ab * bb + cb);\n  dind = ab * bb - aw * bw;\n")
  else {
    level <- function(x, s) if (is.null(x)) "  OTLg WITH Y;\n" else paste0("  OTLg ON ", x, " (ab_", s, ");\n  Y ON OTLg (bb_", s, ");\n  Y ON ", x, " (cb_", s, ");\n")
    body <- paste0("MODEL:\n  %WITHIN%\n  OTLg ON SESg (aw);\n  Y ON OTLg (bw);\n  Y ON SESg (cw);\n  %BETWEEN SCH%\n", level(if (lev >= 2) "SESschc", "s"),
      "  %BETWEEN STR%\n", if (!is.null(prior)) "  OTLg (vot);\n  Y (vyt);\n", level(if (lev >= 3) "SESstrc", "t"),
      if (lev >= 2) paste0("MODEL CONSTRAINT:\n  NEW(ind_w ind_s", if (lev >= 3) " ind_t", ");\n  ind_w = aw * bw;\n  ind_s = ab_s * bb_s;\n", if (lev >= 3) "  ind_t = ab_t * bb_t;\n"),
      if (!is.null(prior)) paste0("MODEL PRIORS:\n  vot ~ IG(2, ", format(prior[["OTL"]], digits = 6), ");\n  vyt ~ IG(2, ", format(prior[["Y"]], digits = 6), ");\n"))
  }
  paste0(head, body, "OUTPUT: TECH1 TECH8;\n", if (!is.null(draws)) paste0("\nSAVEDATA:\n  BPARAMETERS = ", draws, ";\n"))
}

# Estimates and largest potential scale reduction (PSR) of one Mplus output
read_mplus <- function(file) {
  o <- readLines(file, warn = FALSE); i <- grep("^MODEL RESULTS", o)[1]; j <- grep("^TECHNICAL 1 OUTPUT", o)[1]; nr <- "(-?[0-9]+\\.?[0-9]*)"
  psr <- o[grepl("^\\s+[0-9]+\\s+[0-9.]+\\s+[0-9]+\\s*$", o)]; psr <- if (length(psr)) as.numeric(strsplit(trimws(tail(psr, 1)), "\\s+")[[1]][2]) else NA
  rows <- list(); level <- block <- ""; line <- paste0("^\\s+(\\S+)\\s+", paste(rep(nr, 5), collapse = "\\s+"))
  if (!is.na(i) && !is.na(j)) for (s in o[(i + 1):(j - 1)]) {
    t <- trimws(s)
    if (grepl("^(Within|Between)( [A-Za-z]+)? Level$", t)) { level <- t; block <- ""; next }
    if (grepl("^New/Additional Parameters", t)) { level <- "New"; block <- ""; next }
    if (grepl("^\\S+\\s+(ON|WITH|BY)$", t)) { block <- gsub("\\s+", " ", t); next }
    if (grepl("^(Intercepts|Means|Residual Variances|Variances|Thresholds)$", t)) { block <- t; next }
    m <- regmatches(s, regexec(line, s))[[1]]
    if (length(m)) rows[[length(rows) + 1]] <- data.frame(level = level, block = block, param = m[2], est = as.numeric(m[3]), sd = as.numeric(m[4]), lo = as.numeric(m[6]), hi = as.numeric(m[7]))
  }
  error <- any(grepl("*** ERROR", o, fixed = TRUE))
  list(rows = do.call(rbind, rows), psr = psr, converged = if (error || is.na(psr) || !length(rows)) "error" else if (psr < 1.01) "yes" else "no")
}
find_output <- function(dir, name) { f <- list.files(dir, "\\.out$", full.names = TRUE); f[match(tolower(paste0(name, ".out")), tolower(basename(f)))] }