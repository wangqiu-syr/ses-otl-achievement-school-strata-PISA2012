# Supplement to "Schools and Demographic Strata in the Association of Socioeconomic Status, Opportunity to Learn, and Achievement: A Cross-Classified Analysis of US PISA 2012"

Qiu Wang (Syracuse University) · Version 1.0.0 · December 2026 · Code and results: https://doi.org/10.5281/zenodo.25778868

Symbols and abbreviations are those of the report. SES = socioeconomic status. OTL = opportunity to learn. Achievement is in PISA points divided by 10.

## S1 Strata and Schools

Table S1 gives the number of students in each stratum. The 136 schools and 10 strata form 1,360 possible combinations, of which 724 contain students and 255 contain a single student. Each school has students from 2 to 10 strata. The two groupings are therefore crossed, and many combinations hold too few students for a separate school-by-stratum effect. The model in the report has no such effect.

**Table S1**

*Students by Gender and Race/Ethnicity*

|Race/ethnicity|Female|Male|Total|
|:---|---:|---:|---:|
|White|777|730|1,507|
|Black|171|165|336|
|Hispanic|325|325|650|
|Asian|66|70|136|
|Multiracial or other|104|97|201|
|Total|1,443|1,387|2,830|

*Note.* *N* = 2,830 students in 136 schools. Each cell of gender by race/ethnicity is one stratum.


## S2 Contextual and Between-School Slopes

Let *X*<sub>igs</sub> be SES centered at the grand mean, with school mean *X̄*<sub>g</sub> and stratum mean *X̄*<sub>s</sub>. Define the deviation *d*<sub>igs</sub> = *X*<sub>igs</sub> − *X̄*<sub>g</sub> − *X̄*<sub>s</sub>, so that *X*<sub>igs</sub> = *d*<sub>igs</sub> + *X̄*<sub>g</sub> + *X̄*<sub>s</sub>. The systematic part of OTL in Equations 2, 3.1 and 3.2 of the report is then

```math
a_W X_{igs} + \gamma^{M}_{sch}\bar{X}_g + \gamma^{M}_{str}\bar{X}_s = a_W d_{igs} + (a_W + \gamma^{M}_{sch})\bar{X}_g + (a_W + \gamma^{M}_{str})\bar{X}_s. \tag{S1}
```

The slope of OTL on the school mean is *a*<sub>W</sub> + γ<sup>M</sup><sub>sch</sub>, which is the between-school slope with strata held constant. The coefficient γ<sup>M</sup><sub>sch</sub> is the difference between the between-school and the within-school slope, which is the contextual effect. The same holds for strata.

Two indirect effects follow at the school level. The contextual indirect effect is γ<sup>M</sup><sub>sch</sub> *b*<sub>sch</sub>. The between-school indirect effect is defined as the product of the between-school slope of OTL and *b*<sub>sch</sub>, which is (*a*<sub>W</sub> + γ<sup>M</sup><sub>sch</sub>) *b*<sub>sch</sub>. Table S2 gives both for the two runs with stored posterior draws. The difference between them is *a*<sub>W</sub> *b*<sub>sch</sub>. Another definition follows the student-level part of OTL through *b*<sub>W</sub> and gives *a*<sub>W</sub> *b*<sub>W</sub> + γ<sup>M</sup><sub>sch</sub> *b*<sub>sch</sub>. The total between-school slope of achievement is the same under both definitions, and only its division into direct and indirect parts differs. The contextual indirect effect is the same under both.

**Table S2**

*Contextual and Between-School Indirect Effects in Two Runs*

|Outcome (plausible value)|γ<sup>M</sup><sub>sch</sub>|*a*<sub>W</sub> + γ<sup>M</sup><sub>sch</sub>|*b*<sub>sch</sub>|Contextual|Between schools|
|:---|---:|---:|---:|---:|---:|
|Reading (first)|0.24 [0.14, 0.35]|0.40 [0.30, 0.50]|7.68 [5.22, 10.59]|1.84 [0.93, 3.02]|3.03 [1.88, 4.52]|
|Problem solving (third)|0.24 [0.14, 0.35]|0.40 [0.30, 0.50]|3.60 [−0.26, 7.55]|0.84 [−0.06, 2.04]|1.42 [−0.10, 3.13]|

*Note.* Posterior medians with 95% credible intervals from 400,000 iterations. Cross-classified model with the informative prior.


## S3 Student-Level Paths in Two Models

Table S3 compares the student-level paths of the strata-only model with those of the cross-classified model. In every outcome, each path is larger when schools are omitted.

**Table S3**

*Student-Level Paths in the Strata-Only and Cross-Classified Models*

|Outcome|Path|Strata-only model|Cross-classified model|
|:---|:---|---:|---:|
|Mathematics|*a*<sub>W</sub>|0.21 [0.18, 0.25]|0.15 [0.11, 0.20]|
||*b*<sub>W</sub>|3.71 [3.43, 3.99]|3.41 [3.11, 3.71]|
||*c*′<sub>W</sub>|2.36 [2.05, 2.67]|1.85 [1.51, 2.20]|
|Reading|*a*<sub>W</sub>|0.21 [0.18, 0.25]|0.15 [0.11, 0.20]|
||*b*<sub>W</sub>|3.79 [3.51, 4.08]|3.42 [3.13, 3.71]|
||*c*′<sub>W</sub>|2.20 [1.89, 2.51]|1.63 [1.25, 2.00]|
|Science|*a*<sub>W</sub>|0.21 [0.18, 0.25]|0.16 [0.11, 0.20]|
||*b*<sub>W</sub>|3.71 [3.43, 4.00]|3.44 [3.15, 3.73]|
||*c*′<sub>W</sub>|2.18 [1.87, 2.48]|1.76 [1.41, 2.11]|
|Digital reading|*a*<sub>W</sub>|0.21 [0.18, 0.25]|0.16 [0.11, 0.20]|
||*b*<sub>W</sub>|2.96 [2.67, 3.25]|2.66 [2.39, 2.92]|
||*c*′<sub>W</sub>|2.26 [1.95, 2.58]|1.49 [1.17, 1.82]|
|Computer-based mathematics|*a*<sub>W</sub>|0.21 [0.18, 0.25]|0.15 [0.11, 0.20]|
||*b*<sub>W</sub>|3.42 [3.13, 3.71]|2.99 [2.71, 3.26]|
||*c*′<sub>W</sub>|2.00 [1.67, 2.33]|1.34 [1.00, 1.69]|
|Problem solving|*a*<sub>W</sub>|0.21 [0.18, 0.25]|0.15 [0.11, 0.20]|
||*b*<sub>W</sub>|2.91 [2.61, 3.21]|2.74 [2.45, 3.03]|
||*c*′<sub>W</sub>|1.94 [1.61, 2.27]|1.43 [1.07, 1.80]|

*Note.* Posterior medians with 95% credible intervals, combined over five plausible values. The cross-classified model has the informative prior. *a*<sub>W</sub> = SES → OTL. *b*<sub>W</sub> = OTL → achievement. *c*′<sub>W</sub> = SES → achievement.


The difference has an algebraic explanation, shown for the slope of OTL on SES in regressions with indicator variables. Let *a*<sub>str</sub> be the slope with strata held constant and schools omitted, and let *a*<sub>both</sub> be the slope with schools and strata held constant. Then

```math
a_{str} = (1-\rho)\, a_{both} + \rho\, a_{rest}, \qquad \rho = \frac{R^2_{both} - R^2_{str}}{1 - R^2_{str}}, \tag{S2}
```

where ρ is the proportion of the within-stratum variance of SES that lies between schools, *a*<sub>rest</sub> is the slope of OTL on SES for that part, and *R*² is unadjusted. The data give *R*²<sub>both</sub> = .337 and *R*²<sub>str</sub> = .162, so ρ = .21. With *a*<sub>both</sub> = .152 and *a*<sub>str</sub> = .214, Equation S2 implies *a*<sub>rest</sub> = .45, which is close to the between-school slope of .433. The strata-only slope is thus the within-school slope pulled toward the between-school slope (Figure 2, Panel F, of the report). The student-level indirect effects in these regressions were 0.62 to 0.81 with schools omitted and 0.40 to 0.52 with schools held constant across the six outcomes.

The analysis plan evaluated the hypotheses with the first plausible value of mathematics. The report combines all five plausible values. This choice affects only the slope of achievement on OTL in H3. The difference between schools and within schools was 1.55 [0.06, 3.12] with the first plausible value and 1.80 [0.07, 3.53] with all five. For mathematics, H3 is supported in both cases.

The analysis plan had a stricter criterion for H5 than the one in Table 1 of the report. The whole interval of the change in the within-school slope of OTL on SES had to lie within ±.02. This value has no source in the literature. The interval was [−.021, .003], so the criterion was missed by .001 at the lower limit. Under that criterion, H5 would not be supported. The report therefore describes the result as no detectable change.

## S4 Convergence and Prior Sensitivity

The model of the report is the largest of three cross-classified models. The first has random intercepts of schools and strata only. The second adds the school mean of SES, and the third, reported in the text, also adds the stratum mean. Each was fitted to 30 combinations of outcome and plausible value. Table S4 gives the number of runs that converged. The runs that did not converge at 100,000 iterations had their largest potential scale reduction (1.010 to 1.013) in the school-level intercepts, not in a path or a stratum variance. At 400,000 iterations with new seeds, the student-level and school-level paths changed by at most .004, the stratum-level paths by at most .060 (0.014 posterior standard deviations), and the stratum variances by at most 0.03 posterior standard deviations.

**Table S4**

*Converged Runs by Model and Prior*

|Cross-classified model|Default prior|Informative prior, 100,000 iterations|Informative prior, after reruns|
|:---|---:|---:|---:|
|Random intercepts only|24 of 30|28 of 30|30 of 30|
|With school-mean SES|22 of 30|30 of 30|30 of 30|
|With school-mean and stratum-mean SES|26 of 30|28 of 30|30 of 30|
|Total|72 of 90|86 of 90|90 of 90|

*Note.* Converged = largest potential scale reduction below 1.01. The four runs that did not converge with the informative prior were rerun with 400,000 iterations. All 30 runs of the strata-only model converged.


Figure S1 and Table S5 show the stratum variance of achievement under the two priors. The informative prior shortened the intervals in all outcomes. The narrowing does not come from the plausible values. In the first two models, the share of the total variance that lies between plausible values was between 0.0% and 1.6% in every outcome with either prior.

**Figure S1**

*Stratum Variance of Achievement With Two Priors*

<p align="center"><img src="../results/figures/figureS1_prior.png" width="715" alt="Stratum variance of achievement for six outcomes under two priors"></p>

*Note.* Points are posterior medians and lines are 95% posterior limits, averaged over the plausible values whose runs converged. Squares with dashed lines = software default prior. Circles with solid lines = informative prior. The axis is logarithmic. Variances are in squared units of PISA points divided by 10.

**Table S5**

*Stratum Variance of Achievement in the Two Smaller Models*

|Outcome|Intercepts only, default prior|Intercepts only, informative prior|With school-mean SES, default prior|With school-mean SES, informative prior|
|:---|---:|---:|---:|---:|
|Mathematics|22.88 [7.27, 126.56] (4)|11.06 [5.09, 28.97]|21.71 [7.00, 110.07] (1)|10.35 [4.75, 27.51]|
|Reading|17.49 [5.56, 91.79] (4)|8.83 [4.18, 21.67]|15.94 [5.07, 84.44] (5)|8.31 [3.89, 20.58]|
|Science|16.58 [5.21, 89.36] (4)|8.65 [3.98, 22.53]|14.51 [4.54, 75.39] (3)|7.92 [3.62, 20.93]|
|Digital reading|18.92 [6.14, 95.34] (4)|9.09 [4.26, 22.39]|17.52 [5.65, 95.63] (3)|8.68 [4.10, 21.66]|
|Computer-based mathematics|19.81 [6.32, 106.45] (5)|9.63 [4.49, 24.98]|18.50 [5.90, 97.00] (5)|9.24 [4.23, 24.27]|
|Problem solving|26.23 [8.44, 140.93] (3)|12.51 [5.82, 32.47]|24.87 [8.14, 124.72] (5)|11.97 [5.53, 31.42]|

*Note.* Posterior medians with 95% posterior limits, averaged over plausible values. The number in parentheses is the number of plausible values (of five) whose run converged with the default prior. All five entered with the informative prior. The values of the largest model are in Table 7 of the report.


## S5 Students Who Took the Computer-Based Tests

Digital reading, computer-based mathematics and problem solving were given to part of the PISA sample, and the plausible values of other students are imputed. Of the 2,830 students in the analysis, 1,436 have a form of the computer-based tests, in all 136 schools and all 10 strata. Table S6 repeats the slopes of achievement on SES for these students. The between-school total slope was 0.5 to 0.7 smaller than in the full analysis sample, and it remained 2.6 to 3.3 times the within-school slope. The between-school slope with strata held constant remained below the unadjusted slope in all three outcomes.

**Table S6**

*Slope of Achievement on SES for All Students and for Students With a Computer-Based Test*

|Outcome|*N*|Within schools|Between schools|Ratio|Between schools, strata constant|
|:---|---:|---:|---:|---:|---:|
|Digital reading|2,830|1.95 [1.58, 2.32]|6.84 [5.66, 8.03]|3.5|6.26 [4.75, 7.77]|
||1,436|1.90 [1.44, 2.37]|6.18 [4.89, 7.46]|3.3|5.09 [3.47, 6.72]|
|Computer-based mathematics|2,830|1.94 [1.55, 2.32]|6.57 [5.16, 7.98]|3.4|5.83 [4.20, 7.45]|
||1,436|2.10 [1.58, 2.62]|6.04 [4.59, 7.50]|2.9|5.41 [3.76, 7.07]|
|Problem solving|2,830|2.00 [1.63, 2.37]|5.83 [4.32, 7.34]|2.9|5.33 [3.29, 7.36]|
||1,436|2.04 [1.50, 2.57]|5.27 [3.73, 6.81]|2.6|4.87 [2.94, 6.79]|

*Note.* Estimates with 95% confidence intervals, combined over five plausible values. Ordinary least squares, unweighted. The unit is 10 PISA points per unit of SES.


## S6 Simulations for the Number of Strata

### First Simulation: Range of the Number of Strata

This simulation concerned the size of *J* for a file with a fixed number of students. It assigned 2,750 students to 10, 14, 20, 30, 48 or 96 strata of at least 20 students and fitted strata-only models in which the paths vary over strata, with 300 datasets per setting. No number of strata gave stable estimates of this variation. In every setting, a variance was estimated at zero or a correlation at its limit in at least 21% of the datasets. The simulation therefore gives no best number of strata, and it argues against paths that vary over strata in a file of this size.

### Second Simulation: The Cross-Classified Model With 10 Strata

*Aim.* The simulation determines whether the cross-classified model recovers the school-level and stratum-level contextual indirect effects with 10 strata when students are sorted into schools.

*Data-generating mechanism.* Data are generated from Equations 2 to 4 of the report with 2,830 students, the 136 real school sizes and the real stratum shares. The parameter values are those fitted to the first plausible value of mathematics. Students are sorted into schools so that κ/*R*²<sub>str</sub> is 0, .71 (the value of the real file) or .90. The stratum path γ<sup>M</sup><sub>str</sub> is 0 or .273. In the main variant, the stratum residual variances equal the fitted values. In the matched variant, used at κ/*R*²<sub>str</sub> = .71, they are reduced so that, with the stratum path, the stratum shares of variance are close to those of the real file. These choices give eight settings with 20 datasets each.

*Estimands.* IND<sub>sch</sub> = 1.59 in all settings. IND<sub>str</sub> = 1.50 with the stratum path and 0 without it.

*Methods.* Each dataset is analyzed with the cross-classified model and the informative prior, with two chains of 100,000 iterations. The matched datasets are also analyzed with the default prior.

*Performance measures.* These are the proportion of intervals that exclude zero, the proportion that contain the true value, the median interval width and convergence. With 20 datasets, the Monte Carlo standard error is .049 for a proportion of .05 and .11 for a proportion of .40. The results show direction and order of magnitude and not exact rates. This section follows the ADEMP structure of aims, data-generating mechanisms, estimands, methods, and performance measures (Morris et al., 2019; Siepe et al., 2024).

*Results.* Of the 160 runs, 136 converged, and all runs are included. At the school level, the interval contained the true value in all 160 datasets, which is more than the nominal 95%, so the intervals were conservative in these settings. In the 80 datasets with the stratum path, it excluded zero in 79 and had a median width of 1.85 (Figure S2, Panel A). At the stratum level, the interval excluded zero in 4 of these 80 datasets, and in at most 2 of 20 in any setting (Table S7). It contained the true value in 78, because its median width was 11.7, about eight times the true effect (Figure S2, Panel B). The informative prior was not the cause of the low detection rate. In the 20 matched datasets with the stratum path, the mean estimate was 0.66 with the informative prior and 0.50 with the default prior, against the true value of 1.50. The simulation used 10 strata only and does not show how many strata would be sufficient at the stratum level.

**Table S7**

*Stratum-Level Contextual Indirect Effect in the Eight Settings*

|Variant|κ/*R*²<sub>str</sub>|True effect|Converged|Median estimate|Interval excludes zero|Interval contains true value|
|:---|---:|---:|---:|---:|---:|---:|
|Main|0|0|16|−0.04|.00|1.00|
|Main|0|1.50|16|0.24|.10|.95|
|Main|.71|0|16|0.02|.00|1.00|
|Main|.71|1.50|18|1.07|.05|1.00|
|Main|.90|0|16|0.03|.00|1.00|
|Main|.90|1.50|18|0.70|.05|.95|
|Matched|.71|0|18|0.00|.00|1.00|
|Matched|.71|1.50|18|0.62|.00|1.00|

*Note.* Each row has 20 datasets, and all 20 are included. Converged = number of runs with the largest potential scale reduction below 1.01. The last two columns are proportions.


**Figure S2**

*Estimates of the Contextual Indirect Effects in 80 Simulated Datasets*

<p align="center"><img src="../results/figures/figureS2_simulation.png" width="715" alt="Credible intervals of the contextual indirect effects in 80 simulated datasets at the school and stratum levels"></p>

*Note.* Each vertical line is the 95% credible interval of one dataset, and the point is the posterior median. Datasets are ranked by the estimate within each panel. Open points mark runs that did not converge. The dashed line is the true value (1.59 in Panel A, 1.50 in Panel B), and the gray line is zero. The vertical scales of the panels differ.

## S7 What Each Program Estimates

Figure S3 accompanies Table 2 of the report. It shows how the relations of SES, OTL and achievement enter each program. WeMix fits the equation for OTL and the equation for achievement separately, with students nested in one kind of group (Panel A). An indirect effect is then a product formed after estimation. MAIHDA describes how one outcome differs between strata, and a crossed school effect can be added (Panel B). It has no equation for a mediator. Mplus estimates all equations of the report in one model, at the student, school and stratum levels (Panel C).

**Figure S3**

*Three Programs and the Relations of SES, OTL and Achievement*

<p align="center"><img src="../results/figures/figureS3_programs.png" width="715" alt="Relations of SES, OTL and achievement in WeMix, MAIHDA and Mplus"></p>

*Note.* Rectangles are observed variables and ellipses are random intercepts. The dashed ellipse is optional. In Panel C, SES at the school and stratum levels is the observed mean, and OTL and Ach. are intercepts. Group = one kind of group, such as schools. Ach. = achievement. SES = socioeconomic status. OTL = opportunity to learn. Panel A shows the use of WeMix for this triangle, and Panel B shows achievement as the outcome.

## References

Morris, T. P., White, I. R., & Crowther, M. J. (2019). Using simulation studies to evaluate statistical methods. *Statistics in Medicine, 38*(11), 2074–2102. https://doi.org/10.1002/sim.8086

Siepe, B. S., Bartoš, F., Morris, T. P., Boulesteix, A.-L., Heck, D. W., & Pawel, S. (2024). Simulation studies for methodological research in psychology: A standardized template for planning, preregistration, and reporting. *Psychological Methods*. Advance online publication. https://doi.org/10.1037/met0000695
