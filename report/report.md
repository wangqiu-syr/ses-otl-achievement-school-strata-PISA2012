# Schools and Demographic Strata in the Association of Socioeconomic Status, Opportunity to Learn, and Achievement: A Cross-Classified Analysis of US PISA 2012

[Qiu Wang](https://orcid.org/0000-0003-1635-8050) (Syracuse University) · Version 1.0.1 · December 2026 · Code and results: https://doi.org/10.5281/zenodo.25778867

Text and figures: [CC BY 4.0](../LICENSE-report). Code: [MIT](../LICENSE). How to reproduce every number: the [README](../README.md). PDF: [report.pdf](report.pdf). Supplement: [supplement.md](supplement.md).

## Abstract

Students simultaneously belong to schools and demographic strata, but these overlapping groupings are often modeled separately. This study examined whether the associations among socioeconomic status (SES), opportunity to learn (OTL), and achievement differ across school and stratum levels. We analyzed 2,830 complete-case students from 136 US schools in the 2012 Programme for International Student Assessment (PISA), cross-classifying students by school and 10 gender-by-race/ethnicity strata. Variance decomposition showed that schools and strata shared part of their explanation of SES: adjusted *R*² was .255 for schools, .159 for strata, and .113 common to both. Across six achievement outcomes, the total achievement slope on SES was 2.7 to 3.5 times as large between schools as within schools. In cross-classified Bayesian mediation models, the school-level contextual indirect effect through OTL was positive in five outcomes; the stratum-level indirect effect had a credible interval that included zero in all six. A simulation with the same 10 strata detected an effect of the fitted stratum-level size in 4 of 80 datasets. Thus, the SES–OTL–achievement association was more clearly located at the school level, whereas 10 strata provided limited information for inference at the stratum level. Estimates are unweighted, associational, and exploratory.

*Keywords:* socioeconomic status, opportunity to learn, achievement, multilevel mediation, cross-classified models, multilevel analysis of individual heterogeneity and discriminatory accuracy (MAIHDA), intersectional strata, PISA 2012

## 1 Introduction

Educational research often examines groups, and students belong to more than one. A student is embedded in a school and also has a demographic identity, such as gender or race/ethnicity. When demographic membership is unevenly distributed across schools, differences between schools partly reflect demographic composition, and differences between demographic groups partly reflect school sorting. A model that includes only one grouping can absorb variance shared by both, so conclusions about where an association resides depend on the grouping that is selected.

The relevance of distinguishing these groupings is especially clear for the socioeconomic status (SES), opportunity to learn (OTL), and achievement triangle. SES is associated with OTL, OTL is associated with achievement, and SES may also have a direct association with achievement. Schmidt et al. (2015) estimated this triangle across countries using the Programme for International Student Assessment (PISA) 2012, and Zhang and Wang (2020) examined it with Trends in International Mathematics and Science Study data. In the US PISA 2012 sample, Wang and Zhang (2026b) used school-level means, whereas Wang and Zhang (2026a, 2026c) used students nested within schools. Their two-level analysis found a larger indirect association through OTL between schools than within schools (Wang & Zhang, 2026c). That result could reflect differences in opportunities that schools provide or differences in the students who attend them. Cross-classifying schools and demographic strata makes it possible to examine the demographic part of this question by estimating the contextual indirect association at both levels.

Demographic groups also have a distinct multilevel framework. Multilevel analysis of individual heterogeneity and discriminatory accuracy (MAIHDA) defines intersectional strata by crossing social characteristics and treats the resulting strata as a second level (Evans et al., 2018; Merlo, 2018). It partitions variance into between-stratum and within-stratum components and examines how much of the between-stratum variance is explained by the strata's social characteristics (Leckie et al., 2025). Keller et al. (2023) introduced MAIHDA to educational psychology using PISA data. MAIHDA is descriptive, and its coefficients do not support a causal interpretation (Bennett et al., 2026). The strata in this study are constructed by the analyst and should not be confused with PISA's sampling strata.

Schools and demographic strata are not nested: each school includes students from several strata, and each stratum contains students from many schools. Crossed-random-effects models represent this structure (Fielding & Goldstein, 2006; Raudenbush, 1993). Recent MAIHDA studies have crossed intersectional strata with schools to examine General Certificate of Secondary Education (GCSE) grades in England (Prior & Leckie, 2025) and mathematics scores in Italy (Contin & Grilli, 2025). These studies partition the variance of a single outcome between strata and schools. Because they do not include a mediator, they do not show whether an SES–achievement association passes through OTL at the school or stratum level. This study fills that gap by extending the crossed structure to the SES–OTL–achievement triangle. It answers three research questions.

- **RQ1.** How much of the variance in SES, OTL, and achievement is explained by schools and strata, separately and jointly?
- **RQ2.** How do the paths in the SES–OTL–achievement triangle differ within and between schools, and how do they change after strata are held constant?
- **RQ3.** In a model that includes both schools and strata, is there an indirect association through OTL at the school level and at the stratum level?

## 2 Method

### 2.1 Hypotheses

Table 1 lists the hypotheses and expected results that support each one. The hypotheses were written after the analyses of Wang and Zhang (2026a, 2026b, 2026c) and a preliminary strata-only analysis of the same data, and they were not preregistered; consequently, all tests reported here are exploratory.

**Table 1**

*Hypotheses and the Results That Count as Support*

|Hypothesis|Statement|Result that counts as support|
|:---|:---|:---|
|H1 (RQ1)|Schools and strata share part of the explained variance of SES (κ > 0)|Lower limit of κ above 0|
|H2 (RQ1)|For OTL, the variance unique to schools exceeds the variance unique to strata|Lower limit of the difference above 0|
|H3 (RQ2)|The slopes of OTL on SES and of achievement on OTL are larger between schools than within schools|Lower limits of both differences above 0, with mathematics as the achievement outcome|
|H4 (RQ2)|The between-school slope of OTL on SES is not mostly due to strata|Upper limit of the share attributable to strata below .5, and lower limit of the adjusted between-school minus within-school slope above 0|
|H5 (RQ2)|Holding strata constant leaves the within-school slope of OTL on SES unchanged|Interval of the change includes zero|
|H6 (RQ3)|The contextual indirect effect is positive at the school level and smaller or negative at the stratum level|No single criterion. The credible intervals of the two effects are described|

*Note.* Intervals are 95% confidence intervals for H1 to H5 and 95% credible intervals for H6. An indirect effect is called positive when its whole credible interval is above zero. SES = socioeconomic status. OTL = opportunity to learn. RQ = research question. κ is defined in Equation 1.


### 2.2 Data and Measures

The public US data file of PISA 2012 includes 4,978 students in 162 schools (Organisation for Economic Co-operation and Development [OECD], 2014). This study uses the complete-case analytic file prepared by Wang and Zhang (2026a), which originally contained 2,841 students in 136 schools. That file keeps the schools with at least 10 students who have an OTL value and with complete data on the school variables of the earlier analysis. Eleven of these students lacked a gender or race/ethnicity code and were excluded, leaving 2,830 students in 136 schools, or 20.8 students per school on average.

*SES* combines books at home, highest parental education, and home possessions. It is calculated as the mean of the available standardized components, at least two of the three, and standardized with student weights to a mean of 0 and a standard deviation of 1 in the full US sample. *OTL* is the PISA index of familiarity with mathematical concepts (variable FAMCONC), adjusted for overclaiming with fictitious concepts. Among the four mathematics OTL measures in PISA 2012, this index has the strongest association with achievement. Across 139 US schools, its school mean correlated .71 with mean mathematics achievement, compared with .53 for experience with pure mathematics tasks, .31 for applied mathematics tasks, and .24 for exposure to problem types (Wang & Zhang, 2026b, results files of the repository). PISA 2012 provides no reading- or science-specific OTL measure. Consistent with earlier analyses of the triangle, the mathematics index therefore serves as the mediator for all outcomes (Wang & Zhang, 2026b, 2026c). For outcomes outside mathematics, it represents the mathematical emphasis of a student's schooling rather than subject-specific opportunity. *Achievement* is measured in six domains: mathematics, reading, science, digital reading, computer-based mathematics, and problem solving. Each domain has five plausible values, which are draws from the posterior distribution of a student's proficiency (OECD, 2014). Plausible values are divided by 10, so a slope of 1 represents 10 PISA points.

*Strata* are the 10 intersectional groups formed by crossing gender with five race/ethnicity groups: White, Black, Hispanic, Asian, and multiracial or other. The multiracial and other codes were combined because the groups were small. Stratum size ranged from 66 to 777 students (Supplement S1).

### 2.3 Variance Shares and Overlap

For each variable, we estimated adjusted *R*² from three regressions on indicator variables: *R*²<sub>sch</sub> for schools, *R*²<sub>str</sub> for demographic strata, and *R*²<sub>both</sub> for both groupings. Commonality analysis then partitioned the explained variance into parts unique to schools or strata and a part shared by both (Nimon & Oswald, 2013, Equations 7–9):

```math
U_{sch} = R^2_{both} - R^2_{str}, \qquad U_{str} = R^2_{both} - R^2_{sch}, \qquad \kappa = R^2_{sch} + R^2_{str} - R^2_{both}. \tag{1}
```

The common part κ represents the explained variance shared by schools and strata. The ratio κ/*R*²<sub>str</sub> indicates how much of the stratum-level explained variance is also shared with schools. It approaches 0 when members of each stratum are similarly distributed across schools regardless of school SES, and it approaches 1 when schools account for nearly all of the stratum-level explained variance. This ratio summarizes the degree of demographic sorting across schools and defines the sorting conditions used in the simulation (Supplement S6).

### 2.4 Number of Strata

Given the fixed number of students, changing the number of strata *J* also changes stratum size and the demographic composition of each stratum. Adding a stratifying variable increases *J*, places fewer students in each cell, and alters which students are grouped together. Crossing gender with five race/ethnicity groups produced 10 strata, each containing at least 66 students. Two simulations examined what a dataset of this size can show (Supplement S6). In the first, models with paths that vary over strata were not estimated reliably with any number of strata from 10 to 96, so the student-level paths in this report do not vary over strata. The second showed that the cross-classified model of Section 2.6 recovers the school-level indirect effect with 10 strata, whereas information at the stratum level is limited: a stratum-level effect of the fitted size was detected in only 4 of 80 simulated datasets.

### 2.5 Paths Within and Between Schools

Let *a* denote the slope of OTL on SES, *b* the slope of achievement on OTL with SES held constant, *c*′ the slope of achievement on SES with OTL held constant, and *c* = *c*′ + *ab* the total slope. Subscripts W and B distinguish within-school and between-school slopes. We estimated these slopes using ordinary least squares. Within-school slopes used student deviations from school means, whereas between-school slopes used the 136 school means weighted by student counts. A second set of models held strata constant by including stratum indicators. All intervals are based on 1,999 bootstrap samples of schools. Quantities that involve only SES and OTL have percentile intervals. Quantities that involve achievement were estimated for each plausible value, and the five estimates and their bootstrap variances were combined using Rubin's (1987, 1996) rules. The hypotheses were first evaluated with the first plausible value of mathematics, and the conclusions were the same (Supplement S3).

### 2.6 Cross-Classified Mediation Model

The model assigns each student *i* to one school *g* and one demographic stratum *s* (Figure 1). For SES (*X*), OTL (*M*), and achievement (*Y*), the model decomposes OTL and achievement into student-level, school-level, and stratum-level components. The student-level component (Figure 1, upper panel) follows

```math
M^{W}_{igs} = a_W X_{igs} + e^{M}_{igs}, \qquad Y^{W}_{igs} = b_W M^{W}_{igs} + c'_W X_{igs} + e^{Y}_{igs}, \tag{2}
```

where SES is centered at the grand mean and overall intercepts are omitted. The school part (Figure 1, middle panel) and the stratum part (Figure 1, lower panel) are

```math
U^{M}_{g} = \gamma^{M}_{sch} \bar{X}_{g} + \zeta^{M}_{g}, \qquad U^{Y}_{g} = b_{sch} U^{M}_{g} + \gamma^{Y}_{sch} \bar{X}_{g} + \zeta^{Y}_{g}, \tag{3.1}
```

```math
V^{M}_{s} = \gamma^{M}_{str} \bar{X}_{s} + \xi^{M}_{s}, \qquad V^{Y}_{s} = b_{str} V^{M}_{s} + \gamma^{Y}_{str} \bar{X}_{s} + \xi^{Y}_{s}. \tag{3.2}
```

In these equations, *X̄*<sub>g</sub> and *X̄*<sub>s</sub> are the observed school and stratum means of SES; *U* and *V* are the corresponding random intercepts for schools and strata; and *e*, ζ, and ξ are residual terms.

**Figure 1**

*Cross-Classified Mediation Model*

<p align="center"><img src="../results/figures/figure1_model.png" width="616" alt="Path diagram of the cross-classified mediation model at the student, school and stratum levels"></p>

*Note.* Rectangles are observed variables and ellipses are random intercepts. Gray = student level, blue = school level, green = stratum level. The paths marked γ are contextual effects. SES = socioeconomic status. OTL = opportunity to learn. M and Y mark the equations of OTL and achievement.

Student SES in Equation 2 is not centered within schools. Consequently, the coefficient for the school mean represents a *contextual effect*: it equals the between-school slope minus the within-school slope (Lüdtke et al., 2008; Mundlak, 1978), and the between-school slope, with strata held constant, is *a*<sub>W</sub> + γ<sup>M</sup><sub>sch</sub>. The contextual indirect effects are

```math
IND_{sch} = \gamma^{M}_{sch}\, b_{sch}, \qquad IND_{str} = \gamma^{M}_{str}\, b_{str}. \tag{4}
```

These effects represent the indirect association remaining at the school or stratum level beyond the association among individual students.

### 2.7 Software and Estimation

The model required software that could estimate crossed random effects for schools and strata, equations for OTL and achievement simultaneously, and latent OTL intercepts that predict achievement at both the school and stratum levels. Table 2 compares three programs used with PISA data or intersectional strata, and Supplement S7 (Figure S3) describes what each program estimates. WeMix fits weighted mixed models one equation at a time and is restricted to fully nested data (Bailey et al., 2023). The R package MAIHDA estimates variance partitions and stratum effects for a single outcome and can include a crossed school effect (Bulut, 2026). Although each program is suited to its intended use, neither estimates the path from the latent OTL intercept to the achievement intercept. Of the three programs, only Mplus met all requirements (Muthén & Muthén, 1998–2017). General Bayesian programs such as Stan could provide alternatives but were not examined.

**Table 2**

*Three Programs and the Requirements of the Model*

|Feature|WeMix 4.0.3|MAIHDA 0.3.1|Mplus 9.1|
|:---|:---|:---|:---|
|Intended use|Weighted mixed models for survey data|Variance partition and effects of strata|General latent variable models|
|Crossed effects of schools and strata|No, nested data only|Yes, without weights in WeMix|Yes|
|Equations for OTL and achievement estimated together|No|No|Yes|
|Latent OTL intercepts as predictors at the school and stratum levels|No|No|Yes|
|Sampling weights in the crossed model|No crossed model|Not with the WeMix engine|No|
|Meets the three requirements|No|No|Yes|

*Note.* Sources: Bailey et al. (2023), Bulut (2026), and Muthén and Muthén (1998–2017). The entries refer to the versions named and to documented features. OTL = opportunity to learn.


We estimated the models in Mplus 9.1 using Gibbs sampling. Bayesian estimates are therefore reported with 95% credible intervals, which contain the parameter with a probability of .95 given the data, the model, and the prior. The least squares estimates of Sections 2.3 and 2.5 are reported with 95% confidence intervals. Mplus can implement cross-classified analysis only in Bayesian mode and does not accept sampling weights (Muthén & Muthén, 1998–2017), so all analyses in this report are unweighted. We fitted each model to all 30 combinations of outcome and plausible value, using two chains of 100,000 iterations. A model run was considered converged if the largest potential scale reduction (Gelman & Rubin, 1992) was below 1.01. For paths and indirect effects, we combined posterior medians and variances across the five plausible values using Rubin's (1987, 1996) rules, which give approximate and symmetric credible intervals. Because variance posterior distributions are skewed, we averaged the medians and interval limits rather than combining posterior variances for stratum-level variance estimates.

Using the software's default priors, 26 of the 30 full-model runs converged. We then placed an informative prior on the stratum residual variances of OTL and achievement because the 10 strata provided limited information for estimating them. The prior was inverse gamma, IG(2, 0.15*v*), where *v* was the total variance of the variable. For mathematics, this prior implied a central 95% range of approximately 2 to 49 for the stratum variance. Under this prior, 28 of 30 runs converged at 100,000 iterations, and the remaining two converged at 400,000 iterations. Section 3 reports results based on the informative prior. The default-prior results were retained only to assess sensitivity of the stratum-level estimates to prior specification (Section 3.6 and Supplement S4).

We also fitted a strata-only model to the same data, nesting students within strata while omitting schools. This model showed how student-level paths changed when the clustering of students within schools was ignored.

## 3 Results

Figure 2 shows how the three approaches group the same students (Panels A to C) and what each hypothesis compares (Panels D to G).

**Figure 2**

*Three Ways to Group the Same Students, and What Each Hypothesis Compares*

<p align="center"><img src="../results/figures/figure_anatomy.png" width="671" alt="Seven panels: three ways to group the same students, and what each hypothesis compares"></p>

*Note.* Panels A to C are schematic and show 40 invented students in four schools (Sch.) and three strata (Str.), with SES rising over schools and strata. Panels D to G are drawn from the estimates of this report. (A) A school-only model assigns the variance that schools and strata share to schools. (B) A strata-only model assigns it to strata. (C) With both groupings in one model, neither takes the other's part. The shared part itself is computed with Equation 1. (D) Adjusted *R*² divided into the part unique to schools, the common part, and the part unique to strata. (E) Slopes of OTL on SES. The positions of the four schools are illustrative, and differences are computed from unrounded values. H3 also concerns the slope of achievement on OTL, which is not drawn. (F) Equation S2 in Supplement S3. The strata-only slope is a weighted mean of the slope within schools and strata and the slope of the between-school part. The two end slopes are held fixed along the line. (G) Contextual indirect effects for mathematics, 1.65 [0.64, 2.67] for schools and 1.17 [−3.43, 5.76] for strata. The path diagrams are not on the scale of the axis. Intervals are 95% confidence intervals in Panels D and E and 95% credible intervals in Panel G. SES = socioeconomic status. OTL = opportunity to learn. Achieve. = achievement.

### 3.1 Variance Shares of Schools and Strata (RQ1)

Schools explained more variance in SES than demographic strata did (Table 3 and Figure 2, Panel D). The adjusted *R*² was .255 (95% confidence interval [.204, .298]) for schools and .159 [.118, .209] for strata. Together, the two groupings explained .301 [.254, .346] of the variance, yielding a common component of κ = .113 [.074, .156]. This result supported H1. The ratio κ/*R*²<sub>str</sub> was .71, indicating that schools accounted for 71% of the variance in SES explained by strata. For OTL, the variance unique to schools exceeded the variance unique to strata by .064 [.031, .090], supporting H2. Thus, stratum differences in SES largely overlapped with differences between schools.

**Table 3**

*Variance Shares of Schools and Strata*

|Share of variance|SES|OTL|Mathematics|
|:---|---:|---:|---:|
|Schools (*R*²<sub>sch</sub>)|.255|.110|.236|
|Strata (*R*²<sub>str</sub>)|.159|.046|.147|
|Schools and strata (*R*²<sub>both</sub>)|.301|.128|.284|
|Unique to schools (*U*<sub>sch</sub>)|.142|.082|.137|
|Unique to strata (*U*<sub>str</sub>)|.046|.018|.047|
|Common (κ)|.113|.028|.100|
|κ/*R*²<sub>str</sub>|.71|.60|.68|

*Note.* Adjusted *R*² from regressions on indicators of 136 schools and 10 strata, *N* = 2,830. Mathematics is the mean over five plausible values. Components may not add exactly because of rounding. SES = socioeconomic status. OTL = opportunity to learn.


### 3.2 Paths Within and Between Schools (RQ2)

Between-school slopes were larger than within-school slopes. The slope of OTL on SES was .161 [.121, .201] within schools and .433 [.341, .521] between schools, a difference of .272 [.177, .362] (Figure 2, Panel E). For mathematics, the slope of achievement on OTL was 3.42 within schools and 5.22 between schools, a difference of 1.80 [0.07, 3.53]. Both differences supported H3 for mathematics, although the interval for the achievement-on-OTL difference had a lower limit close to zero. In the other outcomes, the achievement-on-OTL difference was 2.43 [0.90, 3.97] for reading, 2.54 [0.62, 4.45] for computer-based mathematics, 1.31 [−0.44, 3.07] for science, 1.36 [−0.60, 3.32] for digital reading, and 0.33 [−1.88, 2.55] for problem solving. The interval thus included zero in three of the six outcomes. Across the six outcomes, the total achievement slope on SES was 2.7 to 3.5 times as large between schools as within schools (Table 4). Thus, two students in the same school who differ by one unit of SES have a smaller expected achievement difference than two schools whose SES means differ by one unit.

**Table 4**

*Total Slope of Achievement on SES Within and Between Schools*

|Outcome|Within schools|Between schools|Ratio|Between schools, strata constant|
|:---|---:|---:|---:|---:|
|Mathematics|2.50 [2.12, 2.87]|6.68 [5.76, 7.59]|2.7|5.47 [4.21, 6.72]|
|Reading|2.24 [1.83, 2.65]|6.48 [5.45, 7.51]|2.9|5.56 [4.33, 6.79]|
|Science|2.54 [2.14, 2.93]|6.73 [5.79, 7.67]|2.7|4.65 [3.38, 5.92]|
|Digital reading|1.95 [1.58, 2.32]|6.84 [5.66, 8.03]|3.5|6.26 [4.75, 7.77]|
|Computer-based mathematics|1.94 [1.55, 2.32]|6.57 [5.16, 7.98]|3.4|5.83 [4.20, 7.45]|
|Problem solving|2.00 [1.63, 2.37]|5.83 [4.32, 7.34]|2.9|5.33 [3.29, 7.36]|

*Note.* Estimates with 95% confidence intervals, combined over five plausible values. Ordinary least squares, unweighted, *N* = 2,830. The unit is 10 PISA points per unit of SES. Ratio = between-school slope divided by within-school slope. SES = socioeconomic status.


### 3.3 School Paths With Strata Held Constant (RQ2)

Holding intersectional strata constant changed the school-level pattern little for OTL and more substantially for achievement (Table 5). The between-school slope of OTL on SES decreased from .433 to .394 [.261, .538], and strata accounted for .091 of this slope. The 95% confidence interval for that share ranged from −.180 to .331, remaining below .5. After adjustment, the between-school slope still exceeded the within-school slope by .233 [.099, .377], supporting H4 (Figure 2, Panel E). For mathematics, the between-school total achievement slope decreased from 6.68 to 5.47 [4.21, 6.72]. Across the six outcomes, adjustment reduced the between-school slopes by 0.50 to 2.08, or 5 to 21 PISA points (Table 4). Within schools, holding strata constant changed the OTL-on-SES slope by −.008 [−.021, .003] (Figure 2, Panel E). The interval included zero, so the change was not statistically significant, which is consistent with H5 (see also Supplement S3). A nonsignificant change does not prove that the two slopes are equal. Stratum indicators adjust for mean differences among strata and do not test whether the slope differs from stratum to stratum, which would require stratum-by-SES interactions. Overall, the steeper between-school OTL slope was not mostly attributable to the demographic composition of schools as represented by these strata.

**Table 5**

*Paths for Mathematics Within and Between Schools, With and Without Strata Held Constant*

|Path|Within schools|Within schools, strata constant|Between schools|Between schools, strata constant|
|:---|---:|---:|---:|---:|
|*a*, SES → OTL|.161 [.121, .201]|.152 [.113, .193]|.433 [.341, .521]|.394 [.261, .538]|
|*b*, OTL → achievement|3.42 [3.09, 3.75]|3.41 [3.09, 3.73]|5.22 [3.59, 6.85]|5.15 [3.74, 6.56]|
|*c*′, direct|1.95 [1.60, 2.29]|1.85 [1.51, 2.19]|4.41 [3.34, 5.49]|3.44 [2.31, 4.57]|
|*ab*, indirect|0.55 [0.40, 0.70]|0.52 [0.37, 0.66]|2.26 [1.47, 3.06]|2.03 [1.25, 2.80]|
|*c*, total|2.50 [2.12, 2.87]|2.37 [2.00, 2.74]|6.68 [5.76, 7.59]|5.47 [4.21, 6.72]|

*Note.* Estimates with 95% confidence intervals. The slope *a* does not involve achievement and has a bootstrap percentile interval. The other rows are combined over five plausible values. Ordinary least squares, unweighted, *N* = 2,830. SES = socioeconomic status. OTL = opportunity to learn.


### 3.4 Student-Level Paths With and Without Schools (RQ3)

The strata-only model overestimated the student-level paths. The slope of OTL on SES was .21 in the strata-only model and .15 to .16 in the cross-classified model, representing an increase of about 40%. The slopes of achievement on OTL and achievement on SES were also larger in the strata-only model, by 6% to 14% and 24% to 51%, respectively. Across the corresponding regressions, omitting schools increased the student-level indirect effect by 49% to 61%. The algebraic derivation is provided in Supplement S3.

This bias arose from how students were clustered. Members of a given stratum attend different schools, and about 21% of the within-stratum variance in SES lies between schools. By omitting schools (Figure 2, Panel B), the strata-only model assigns this between-school variance to the student level. Its estimated student-level slope is therefore a weighted combination of the within-school slope and the steeper between-school slope (Figure 2, Panel F, and Supplement S3, Equation S2). The strata-only model also produced narrower intervals for both SES slopes in every outcome, as expected when students from the same school are treated as independent. Consequently, its student-level estimates describe differences within strata that combine variation within and between schools; they do not estimate associations among students within the same school.

### 3.5 School-Level Contextual Indirect Effect (RQ3)

The school-level contextual indirect effect was positive in five of the six outcomes (Table 6 and, for mathematics, Figure 2, Panel G). The contextual slope of OTL on SES ranged from .24 to .25. Combined with the school-level slope of achievement on OTL, this slope produced contextual indirect effects of 1.24 to 1.99 in these five outcomes, equivalent to 12 to 20 PISA points per one-unit difference in school-mean SES. For problem solving, the effect was 0.92 with a 95% credible interval of [−0.18, 2.02]. Thus, the school-level component of H6 was supported in five of six outcomes. The informative prior was applied only to the stratum-level variances. Across the school-level paths, the largest difference from the default-prior estimates was 0.12 posterior standard deviations, showing that the school-level contextual indirect effects were robust to the stratum-level prior specification.

**Table 6**

*School-Level Contextual Effects by Outcome*

|Outcome|Contextual slope, SES → OTL (γ<sup>M</sup><sub>sch</sub>)|School-level slope, OTL → achievement (*b*<sub>sch</sub>)|Contextual indirect effect (IND<sub>sch</sub>)|
|:---|---:|---:|---:|
|Mathematics|0.24 [0.14, 0.35]|6.87 [4.05, 9.68]|1.65 [0.64, 2.67]|
|Reading|0.24 [0.14, 0.35]|7.81 [5.01, 10.61]|1.87 [0.79, 2.95]|
|Science|0.25 [0.14, 0.35]|6.62 [3.78, 9.46]|1.61 [0.60, 2.62]|
|Digital reading|0.24 [0.14, 0.35]|5.24 [1.73, 8.75]|1.24 [0.20, 2.28]|
|Computer-based mathematics|0.24 [0.14, 0.35]|8.34 [3.95, 12.74]|1.99 [0.58, 3.39]|
|Problem solving|0.24 [0.14, 0.35]|3.94 [−0.12, 8.00]|0.92 [−0.18, 2.02]|

*Note.* Posterior medians with 95% credible intervals, combined over five plausible values. Cross-classified model with the informative prior. SES = socioeconomic status. OTL = opportunity to learn.


The contextual effect is smaller than the between-school indirect effect because it excludes the association among students. For mathematics, the between-school slope of OTL on SES is about .155 + .244 = .40. For the two runs with stored posterior draws, the between-school indirect effect, defined as the product (*a*<sub>W</sub> + γ<sup>M</sup><sub>sch</sub>) *b*<sub>sch</sub>, was 3.03 in reading and 1.42 in problem solving, against contextual effects of 1.84 and 0.84 (Supplement S2).

### 3.6 Stratum-Level Contextual Indirect Effect (RQ3)

The stratum-level contextual indirect effect could not be distinguished from zero in any outcome (Table 7 and, for mathematics, Figure 2, Panel G). Posterior medians ranged from 0.59 to 2.43, and every 95% credible interval included zero. The intervals also extended to magnitudes comparable with the school-level effects, so intervals that include zero should not be interpreted as evidence that no stratum-level effect exists. Stratum-level variance estimates of achievement were sensitive to prior specification: with the informative prior, their medians were 8% to 45% smaller and their intervals were narrower in every outcome (Supplement S4, Figure S1). Together, these results leave the stratum-level component of H6 undetermined.

**Table 7**

*Stratum Variance of Achievement and Stratum-Level Contextual Indirect Effect*

|Outcome|Variance, default prior|PVs|Variance, informative prior|Contextual indirect effect (IND<sub>str</sub>), informative prior|
|:---|---:|---:|---:|---:|
|Mathematics|11.60 [3.66, 61.58]|3|7.25 [3.28, 19.97]|1.17 [−3.43, 5.76]|
|Reading|4.72 [1.24, 26.81]|5|4.36 [1.96, 12.18]|2.38 [−3.04, 7.80]|
|Science|6.80 [2.08, 36.95]|5|5.29 [2.40, 14.77]|0.59 [−2.95, 4.12]|
|Digital reading|6.13 [1.68, 36.01]|4|4.60 [2.03, 13.01]|2.43 [−3.04, 7.90]|
|Computer-based mathematics|9.87 [3.06, 59.79]|5|6.27 [2.83, 17.45]|1.19 [−3.18, 5.56]|
|Problem solving|15.22 [4.87, 81.14]|4|8.35 [3.77, 23.02]|1.29 [−3.64, 6.22]|

*Note.* Posterior medians with 95% credible intervals. PVs = number of plausible values (of five) whose run converged with the default prior and entered the average. All five entered with the informative prior.


The stratum-level credible intervals were 3.1 to 5.3 times as wide as the school-level intervals. This imbalance reflects the limited information available to estimate stratum-level effects. The stratum-level paths rest on 10 stratum intercepts, compared with 136 school intercepts, and adding students to an existing stratum does not create an additional stratum-level observation. Strata also explained relatively little variance in OTL (adjusted *R*² = .046, compared with .110 for schools), and the indirect effect combines uncertainty from two separate paths. The wide intervals therefore indicate limited precision, consistent with the simulation described in Section 2.4 (Supplement S6, Figure S2), rather than evidence that the stratum-level effect is absent.

### 3.7 Summary of Hypotheses

Table 8 gives the status of each hypothesis. The comparisons are shown in Figure 2: H1 and H2 in Panel D, H3 to H5 in Panel E, and H6 in Panel G.

**Table 8**

*Status of the Hypotheses*

|Hypothesis|Status|Evidence|
|:---|:---|:---|
|H1, overlap in SES|Supported|κ = .113 [.074, .156] (Section 3.1)|
|H2, OTL unique to schools|Supported|Difference .064 [.031, .090] (Section 3.1)|
|H3, steeper between schools|Supported|*a*: .272 [.177, .362]. *b*, mathematics: 1.80 [0.07, 3.53]. The interval included zero in three other outcomes (Section 3.2)|
|H4, not mostly due to strata|Supported|Share .091 [−.180, .331]. Adjusted between-school minus within-school slope .233 [.099, .377] (Section 3.3)|
|H5, within-school slope unchanged|No detectable change|Change −.008 [−.021, .003] (Section 3.3)|
|H6, school positive, stratum smaller or negative|Partly supported|School level: positive in five of six outcomes (Table 6). Stratum level: undetermined (Table 7)|

*Note.* Supported = the result named in Table 1 was obtained. No detectable change = the interval includes zero, which does not prove that the slopes are equal. Partly supported = one part of the statement was supported and the other remains undetermined. Intervals are 95% confidence intervals for H1 to H5 and 95% credible intervals for H6.


## 4 Discussion

**Schools and strata carry much of the same information about SES.** Most of the variance in SES explained by demographic strata was also explained by schools. This overlap is consistent with the sorting of students by SES across schools and the uneven distribution of demographic groups among schools. A strata-only analysis, as in MAIHDA without a school effect, would assign this shared variance to strata, whereas a school-only analysis would assign it to schools (Figure 2, Panels A and B). Commonality analysis makes this overlap explicit before the path estimates are interpreted.

**The association is located more strongly between schools than in intersectional composition.** The between-school slopes exceeded the within-school slopes, and holding strata constant changed the slope of OTL on SES little, from .433 to .394, although it reduced the total achievement slopes by 0.50 to 2.08. This pattern agrees in direction with the two-level analysis of a larger PISA sample using sampling weights and latent means (Wang & Zhang, 2026c). Two school-level interpretations should be distinguished. The between-school slope indicates that schools with higher mean SES also had higher mean OTL. The contextual effect measures how much this slope exceeded the slope among students within the same school. The indirect effects in Table 6 are contextual effects and are therefore smaller than the corresponding between-school indirect effects.

Several mechanisms could produce the contextual effect, but the data do not distinguish among them. Schools with higher mean SES may offer more formal mathematics. Measurement error in student-level SES could attenuate the within-school slope more than the between-school slope. Observed school means may also differ from the means of all students enrolled in the school, which could affect contextual estimates (Lüdtke et al., 2008). In addition, unmeasured student characteristics, such as prior achievement, may differ across schools. As a result, a school-level association involving SES or OTL could partly reflect differences in students' prior achievement rather than differences in schools' resources or practices.

**Omitting schools biases a strata-only analysis.** The strata-only model attributed part of the between-school differences to individual students and overestimated the student-level indirect effect by 49% to 61%. Figure 2, Panel F, shows the source of this bias for the slope of OTL on SES. An analysis that models demographic strata but omits schools can describe differences among strata, but its student-level paths should not be interpreted as associations among schoolmates.

**The stratum level remains undetermined.** A stratum-level indirect association may exist or may be absent. The results for 10 strata are limited because only a small number of group-level units were available. Simulation evidence also suggests that with relatively few groups, model-based intervals can be misleading (Maas & Hox, 2005), while a methodological review recommends at least 15 groups for estimating coefficients of group-level predictors and 30 groups for estimating their standard errors (McNeish & Stapleton, 2016). These recommendations concern maximum likelihood estimation and serve as guides rather than thresholds for the Bayesian model used here. In this study, increasing the number of strata would create more groups but would reduce the number of students in each cell because the total sample size is fixed.

**Limitations.** The estimates are unweighted and based on complete cases, so they describe the 2,830 sampled students rather than the full US PISA population. Students without an OTL value were excluded. School and stratum means of SES were observed rather than latent. Digital reading, computer-based mathematics, and problem solving were administered to only part of the sample, and plausible values for students who did not take those assessments were imputed. An analysis of the 1,436 students who completed the computer-based tests yielded between-school total slopes that were 0.5 to 0.7 units smaller but showed the same overall pattern (Supplement S5). The OTL-on-SES slope was estimated across six outcomes but represents the same coefficient rather than six independent replicates. The informative prior was selected after default-prior results were known. The simulation of the cross-classified model included only 10 strata, one outcome, and 20 datasets per setting. The data come from a single country and assessment cycle, and the observational study design does not support causal interpretation.

**Future studies** should examine intersectional strata as the only clustering level, including paths between strata, and compare these results with school-only and cross-classified models. Researchers should also test whether designs with more demographic strata, such as pooled countries or assessment cycles, provide sufficient information to estimate the stratum-level indirect effect. Evans et al. (2024) described crossed strata-and-school models as a possible extension of MAIHDA and noted that the separate contributions of strata and schools can be difficult to interpret. Future research should therefore report the common variance component κ alongside the unique school and stratum components. It should also evaluate latent SES means and sampling weights when software permits and determine whether the school-level contextual effect remains after prior achievement is considered.

## 5 Conclusion

In the US PISA 2012 sample, the slope of OTL on SES and the total slope of achievement on SES were steeper between schools than within schools, and intersectional strata did not account for most of the between-school slope of OTL on SES. In the cross-classified model, the contextual indirect effect through OTL was positive at the school level in five of six outcomes. The 10 demographic strata did not provide sufficient information to establish or rule out an indirect effect at the stratum level. Schools and strata also shared much of the SES variance explained by strata.

## Data and Code Availability

The PISA 2012 data are publicly available from the OECD. The code, Mplus input files, and saved results are archived on Zenodo (https://doi.org/10.5281/zenodo.25778867) and maintained on GitHub (https://github.com/wangqiu-syr/ses-otl-achievement-school-strata-PISA2012). No student-level data are included in the repository.

## AI Assistance

Claude (Anthropic) assisted with code writing and with drafting and editing the text under the author's direction. The author designed the study, made all substantive decisions, verified the results, and remains responsible for the content.

## References

Bailey, P., Webb, B., Kelley, C., Nguyen, T., & Huo, H. (2023). *WeMix: Weighted mixed-effects models using multilevel pseudo maximum likelihood estimation* (Version 4.0.3) [R package]. https://cran.r-project.org/package=WeMix

Bennett, N. C., Bell, A., Griffith, G. J., Leckie, G., & Evans, C. R. (2026). Examining inequalities: Cautions and considerations when shifting intersectional MAIHDA from a descriptive to a causal inference framework. *Annals of Epidemiology*, Article 110314. https://doi.org/10.1016/j.annepidem.2026.110314

Bulut, H. (2026). *MAIHDA: Multilevel analysis of individual heterogeneity and discriminatory accuracy* (Version 0.3.1) [R package]. https://cran.r-project.org/package=MAIHDA

Contin, E., & Grilli, L. (2025). Multilevel intersectional analysis to identify extreme profiles in Italian student achievement data. *Social Sciences, 14*(11), Article 672. https://doi.org/10.3390/socsci14110672

Evans, C. R., Leckie, G., Subramanian, S. V., Bell, A., & Merlo, J. (2024). A tutorial for conducting intersectional multilevel analysis of individual heterogeneity and discriminatory accuracy (MAIHDA). *SSM - Population Health, 26*, Article 101664. https://doi.org/10.1016/j.ssmph.2024.101664

Evans, C. R., Williams, D. R., Onnela, J.-P., & Subramanian, S. V. (2018). A multilevel approach to modeling health inequalities at the intersection of multiple social identities. *Social Science & Medicine, 203*, 64–73. https://doi.org/10.1016/j.socscimed.2017.11.011

Fielding, A., & Goldstein, H. (2006). *Cross-classified and multiple membership structures in multilevel models: An introduction and review* (Research Report RR791). Department for Education and Skills.

Gelman, A., & Rubin, D. B. (1992). Inference from iterative simulation using multiple sequences. *Statistical Science, 7*(4), 457–472. https://doi.org/10.1214/ss/1177011136

Keller, L., Lüdtke, O., Preckel, F., & Brunner, M. (2023). Educational inequalities at the intersection of multiple social categories: An introduction and systematic review of the multilevel analysis of individual heterogeneity and discriminatory accuracy (MAIHDA) approach. *Educational Psychology Review, 35*, Article 31. https://doi.org/10.1007/s10648-023-09733-5

Leckie, G., Bell, A., Merlo, J., Subramanian, S. V., & Evans, C. R. (2025). The statistical advantages of multilevel analysis of individual heterogeneity and discriminatory accuracy for estimating intersectional inequalities. *Sociological Methods & Research*. Advance online publication. https://doi.org/10.1177/00491241251385123

Lüdtke, O., Marsh, H. W., Robitzsch, A., Trautwein, U., Asparouhov, T., & Muthén, B. (2008). The multilevel latent covariate model: A new, more reliable approach to group-level effects in contextual studies. *Psychological Methods, 13*(3), 203–229. https://doi.org/10.1037/a0012869

Maas, C. J. M., & Hox, J. J. (2005). Sufficient sample sizes for multilevel modeling. *Methodology, 1*(3), 86–92. https://doi.org/10.1027/1614-2241.1.3.86

McNeish, D. M., & Stapleton, L. M. (2016). The effect of small sample size on two-level model estimates: A review and illustration. *Educational Psychology Review, 28*, 295–314. https://doi.org/10.1007/s10648-014-9287-x

Merlo, J. (2018). Multilevel analysis of individual heterogeneity and discriminatory accuracy (MAIHDA) within an intersectional framework. *Social Science & Medicine, 203*, 74–80. https://doi.org/10.1016/j.socscimed.2017.12.026

Mundlak, Y. (1978). On the pooling of time series and cross section data. *Econometrica, 46*(1), 69–85. https://doi.org/10.2307/1913646

Muthén, L. K., & Muthén, B. O. (1998–2017). *Mplus user's guide* (8th ed.). Muthén & Muthén.

Nimon, K. F., & Oswald, F. L. (2013). Understanding the results of multiple linear regression: Beyond standardized regression coefficients. *Organizational Research Methods, 16*(4), 650–674. https://doi.org/10.1177/1094428113493929

Organisation for Economic Co-operation and Development. (2014). *PISA 2012 technical report*. OECD Publishing. https://www.oecd.org/content/dam/oecd/en/about/programmes/edu/pisa/publications/technical-report/PISA-2012-technical-report-final.pdf

Prior, L., & Leckie, G. (2025). Student intersectional sociodemographic and school variation in GCSE final grades in England following Covid-19 examination cancellations. *Oxford Review of Education, 51*(5), 763–784. https://doi.org/10.1080/03054985.2024.2407624

Raudenbush, S. W. (1993). A crossed random effects model for unbalanced data with applications in cross-sectional and longitudinal research. *Journal of Educational Statistics, 18*(4), 321–349. https://doi.org/10.3102/10769986018004321

Rubin, D. B. (1987). *Multiple imputation for nonresponse in surveys*. Wiley.

Rubin, D. B. (1996). Multiple imputation after 18+ years. *Journal of the American Statistical Association, 91*(434), 473–489. https://doi.org/10.1080/01621459.1996.10476908

Schmidt, W. H., Burroughs, N. A., Zoido, P., & Houang, R. T. (2015). The role of schooling in perpetuating educational inequality: An international perspective. *Educational Researcher, 44*(7), 371–386. https://doi.org/10.3102/0013189X15603982

Wang, Q., & Zhang, Y. (2026a). *Do school ICT resources bend the within-school socioeconomic gradient? A two-level test with US PISA 2012* [Preprint]. https://doi.org/10.5281/zenodo.24665331

Wang, Q., & Zhang, Y. (2026b). *Opportunity to learn, socioeconomic status and school ICT in US achievement: From TIMSS 2011 to PISA 2012* [Preprint]. EdArXiv. https://osf.io/preprints/edarxiv/xsv5g_v1

Wang, Q., & Zhang, Y. (2026c). *Where opportunity to learn is sorted: A two-level iron triangle of SES, OTL and achievement in US PISA 2012* [Preprint]. EdArXiv. https://doi.org/10.35542/osf.io/2zm94_v1

Zhang, Y., & Wang, Q. (2020). Content learning opportunities, computer-based instruction, and students' mathematics and science achievement. *International Journal of Mathematical Education in Science and Technology, 51*(8), 1164–1180. https://doi.org/10.1080/0020739X.2020.1717659


