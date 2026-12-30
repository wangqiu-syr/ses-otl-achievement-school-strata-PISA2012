# Builds the student-level analysis file from the public US file of PISA 2012 and writes counts of strata and schools.
# Measures and school sample follow R/b_measures.R and R/b_01_prepare_pisa2012.R of
# https://github.com/wangqiu-syr/ses-x-ict-otl-achievement-multilevel-PISA2012 (file b_res_cc).
# Input:  data_sav.  Output: data_dir/students.csv (never in the repository), results/strata_sizes.csv, results/crossing.csv
source("R/functions.R"); suppressMessages(library(haven))
num <- function(x) suppressWarnings(as.numeric(as.character(zap_labels(x))))
wmean <- function(x, w) { ok <- !is.na(x) & !is.na(w); if (!any(ok)) NA_real_ else sum(x[ok] * w[ok]) / sum(w[ok]) }
wsd <- function(x, w) { ok <- !is.na(x); m <- wmean(x, w); sqrt(sum(w[ok] * (x[ok] - m)^2) / sum(w[ok])) }
wz <- function(x, w) (x - wmean(x, w)) / wsd(x, w)

d <- read_sav(data_sav); stopifnot(nrow(d) == 4978)
w <- num(d$W_FSTUWT); school <- suppressWarnings(as.integer(as.character(d$SCHOOLID)))
if (anyNA(school)) school <- match(as.character(d$SCHOOLID), unique(as.character(d$SCHOOLID)))

# SES: weighted z scores of books at home, highest parental education and home possessions; mean of at least two of the three; standardized again
z <- cbind(wz(num(d$ST28Q01), w), wz(num(d$HISCED), w), wz(num(d$HOMEPOS), w))
ses <- wz(ifelse(rowSums(!is.na(z)) >= 2, rowMeans(z, na.rm = TRUE), NA_real_), w)
otl <- num(d$FAMCONC)   # familiarity with mathematical concepts, corrected for overclaiming

# School sample: at least 10 students with OTL, complete school means, and complete school variables of the earlier analysis
by_school <- split(seq_along(school), school)
smean <- function(x) vapply(by_school, function(i) wmean(x[i], w[i]), numeric(1))
first <- function(x) vapply(by_school, function(i) x[i[1]], numeric(1))
S <- data.frame(id = as.integer(names(by_school)), ses = smean(ses), otl = smean(otl), escs = smean(num(d$ESCS)),
                disc = smean(num(d$DISCLIMA)), coga = smean(num(d$COGACT)), w = first(num(d$W_FSCHWT)),
                type = first(num(d$SCHLTYPE)), short = first(num(d$TCSHORT)), ratio = first(num(d$RATCMP15)),
                ict1 = first(num(d$SC14Q07)), ict2 = first(num(d$SC14Q08)), ict3 = first(num(d$SC14Q09)))
S <- S[vapply(by_school, function(i) sum(!is.na(otl[i])), 1) >= 10 & complete.cases(S), ]
keep <- school %in% S$id & !is.na(ses) & !is.na(otl); m <- match(school, S$id)
A <- data.frame(SCHID = school, STID = seq_along(school), ses_within = ses - S$ses[m], ses_between = S$ses[m] - wmean(S$ses, S$w),
                otl = otl, form = num(d$FORMID), gender = num(d$ST04Q01), race = num(d$RACETHC))
A$ses <- A$ses_within + A$ses_between   # SES composite minus a constant
dom <- c(MAT = "MATH", REA = "READ", SCI = "SCIE", CRE = "CREA", CMA = "CMAT", CPR = "CPRO")
for (o in names(dom)) for (k in 1:5) A[[paste0(o, k)]] <- num(d[[paste0("PV", k, dom[[o]])]]) / 100 * 10
A <- A[keep, ]; A <- A[order(A$SCHID, A$STID), ]
cat("complete cases:", nrow(A), "students,", length(unique(A$SCHID)), "schools\n")

# Strata: gender (female, male) by White, Black, Hispanic, Asian, multiracial or other
A$race5 <- ifelse(A$race %in% 5:6, 5, A$race); A <- A[!is.na(A$gender) & !is.na(A$race5), ]
A$str <- as.integer((A$race5 - 1) * 2 + A$gender); A$sch <- as.integer(factor(A$SCHID))
cat("analysis file:", nrow(A), "students,", max(A$sch), "schools,", length(unique(A$str)), "strata\n")
dir.create(data_dir, showWarnings = FALSE, recursive = TRUE); dir.create("results", showWarnings = FALSE)
write.csv(A[, c("SCHID", "STID", "sch", "str", "gender", "race5", "form", "ses_within", "ses_between", "ses", "otl", pv_names)],
          file.path(data_dir, "students.csv"), row.names = FALSE)

n <- table(factor(A$race5, 1:5, c("White", "Black", "Hispanic", "Asian", "Multiracial or other")), factor(A$gender, 1:2, c("Female", "Male")))
write.csv(data.frame(race_ethnicity = rownames(n), female = n[, 1], male = n[, 2], total = rowSums(n)), "results/strata_sizes.csv", row.names = FALSE)
x <- table(A$sch, A$str); k <- rowSums(x > 0)
write.csv(data.frame(quantity = c("students", "schools", "strata", "possible combinations", "combinations with students", "combinations with one student",
                                  "fewest strata in a school", "most strata in a school", "students with a computer-based form", "schools with a computer-based form"),
                     value = c(sum(x), nrow(x), ncol(x), length(x), sum(x > 0), sum(x == 1), min(k), max(k), sum(!is.na(A$form)), length(unique(A$sch[!is.na(A$form)])))),
          "results/crossing.csv", row.names = FALSE)