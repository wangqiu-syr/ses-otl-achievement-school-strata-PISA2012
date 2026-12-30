# School Sorting, Intersectional Stratification, and Cross-Classified Modeling of the SES–OTL–Achievement Triangle (US PISA 2012)

**Report:** *Schools and Demographic Strata in the Association of Socioeconomic Status, Opportunity to Learn, and Achievement: A Cross-Classified Analysis of US PISA 2012*

[Qiu Wang](https://orcid.org/0000-0003-1635-8050), Syracuse University · Version 1.0.0 · December 2026 · **[Read the report](report/report.md)** ([PDF](report/report.pdf)) · [Supplement](report/supplement.md) ([PDF](report/supplement.pdf))

[![DOI](https://img.shields.io/badge/DOI-10.5281%2Fzenodo.25778867-1682D4)](https://doi.org/10.5281/zenodo.25778867)
![R 4.5.1](https://img.shields.io/badge/R-4.5.1-276DC3?logo=r&logoColor=white)
![Mplus 9.1](https://img.shields.io/badge/Mplus-9.1-6f42c1)
![Data: PISA 2012, OECD](https://img.shields.io/badge/data-PISA_2012,_OECD-0969da)
![Analysis: stratification and cross-classified model](https://img.shields.io/badge/analysis-stratification_and_cross--classified_model-e36209)
[![Code license: MIT](https://img.shields.io/badge/code-MIT-2E7D32)](LICENSE)
[![Report license: CC BY 4.0](https://img.shields.io/badge/report-CC_BY_4.0-A0522D)](LICENSE-report)

This repository is the replication package for the report. It has two parts:

- **The study.** Students belong to a school and to a demographic stratum at the same time, and the two groupings overlap because students are sorted into schools. The study places both groupings in one cross-classified mediation model of socioeconomic status (SES), opportunity to learn (OTL), and achievement. It uses 2,830 students in 136 US schools and 10 intersectional strata (gender by race/ethnicity), with six achievement outcomes.
- **The code.** R scripts and Mplus input files for the variance shares, the slopes, the cross-classified models, and two simulations. The saved results rebuild the numerical tables and all figures without the data and without Mplus.

**Go to:** [Key findings](#key-findings) · [Six hypotheses in one figure](#six-hypotheses-in-one-figure-school-sorting-intersectional-strata-and-cross-classified-models) · [In practice](#in-practice) · [Results](#results) · [Data](#data) · [Reproduce](#reproduce) · [How to cite](#how-to-cite)

## Key findings

Where is the association among SES, OTL, and achievement located: within schools, between schools, or between demographic strata?

- 🟢 **Schools and strata carry much of the same information about SES.** Schools explain .255 of the variance of SES and strata explain .159. Of the part explained by strata, 71% is also explained by schools.
- 🟢 **The association is steeper between schools.** Across the six outcomes, the total slope of achievement on SES is 2.7 to 3.5 times as large between schools as within schools. Strata do not account for most of the between-school slope of OTL on SES.
- 🟢 **At the school level, there is a contextual indirect association through OTL.** It is positive in five of six outcomes.
- 🟡 **A strata-only analysis overstates the student-level paths.** When schools are omitted, the student-level indirect effect is 49% to 61% larger.
- 🔴 **At the stratum level, the question stays open.** The interval includes zero in all six outcomes. In a simulation with the same 10 strata, an effect of the fitted size was detected in only 4 of 80 datasets.

🟢 clear in these data · 🟡 needs caution · 🔴 undetermined

The estimates are unweighted, associational, and exploratory. "Indirect effect" is the usual name for a part of a statistical decomposition. It does not mean that SES or OTL causes achievement.

## Six hypotheses in one figure: School sorting, intersectional strata, and cross-classified models

<p align="center"><img src="results/figures/figure_anatomy_readme.png" width="760" alt="Six panels: sorting of strata over schools, explained variance, slopes within and between schools, the slope when schools are omitted, slopes with strata held constant, and contextual indirect effects at the school and stratum levels"></p>

- **A. Sorting.** When strata are spread evenly over schools, the two groupings share no variance. When each school has one stratum, schools explain all that strata explain. The panel is schematic. κ/*R*²<sub>str</sub> is the proportion of the variance explained by strata that schools also explain: 0 = no overlap, 1 = full overlap. In the US data it is .71.
- **B. Overlap.** Schools and strata share part of the explained variance of SES. Schools explain .142 + .113 = .255, strata explain .113 + .046 = .159, and .113/.159 = .71. For OTL, the part unique to schools is larger than the part unique to strata.
- **C. School approach.** The slope of OTL on SES is steeper between schools than within schools. The positions of the five schools are illustrative. H3 also concerns the slope of achievement on OTL, which is not shown.
- **D. Strata-only approach.** When schools are omitted, the student-level slope mixes the within-school slope with the steeper between-school part. The weights are the shares of the SES variance within strata: .791 lies within schools and .209 between schools. The within-school slope is .152 here and .161 in C because D holds strata constant.
- **E. Strata held constant.** The between-school slope remains steeper than the within-school slope: .394 − .161 = .233. The share attributable to strata is the relative decrease from .433 to .394. A negative share would mean that the slope becomes steeper when strata are held constant. The within-school slope shows no detectable change.
- **F. Cross-classified approach.** The contextual indirect effect is above zero at the school level in five of six outcomes. The exception is problem solving. At the stratum level, zero is not ruled out in any outcome. The stratum intervals are 3 to 5 times as wide as the school intervals, so a stratum point to the right of a school point does not show a larger effect.

Blue = schools, green = strata, gold = common to both, gray = within schools. Intervals are 95% confidence intervals in C and E and 95% credible intervals in F. Differences are computed from unrounded values. Figure 2 of the report shows how the three approaches group the same students. Its panel letters and line types differ from those of this figure.

## In practice

For a researcher who has students in schools and in demographic strata. Section numbers are those of the [report](report/report.md).

1. **Measure the overlap first.** Compute the variance explained by schools, by strata, and by both, and report the common part κ beside the two unique parts (Sections 2.3 and 3.1). A model with one grouping assigns the common part to that grouping.
2. **Do not read strata-only student paths as paths within schools.** They mix differences within schools with differences between schools (Section 3.4 and Supplement S3).
3. **Say which school effect is reported.** A contextual effect is the between-school slope minus the within-school slope. It is smaller than the between-school effect (Section 2.6 and Supplement S2).
4. **Check what the number of strata can show.** With 10 strata, the model recovered the school-level effect in simulation but gave little information at the stratum level (Section 3.6 and Supplement S6). An interval that includes zero is then not evidence of no effect. The simulation does not show how many strata would be sufficient.
5. **Report the prior.** With few strata, the stratum variances depend on the prior. The report gives the results under the default and the informative prior (Section 3.6 and Supplement S4).

## Results

Status of each hypothesis (Table 8 of the [report](report/report.md)). The hypotheses were written after earlier analyses of the same data and were not preregistered.

| Hypothesis | Status | Evidence |
|---|---|---|
| H1. Schools and strata share part of the explained variance of SES | ✅ Supported | κ = .113 [.074, .156]. Table 3, Figure 2D |
| H2. For OTL, more variance is unique to schools than to strata | ✅ Supported | Difference .064 [.031, .090]. Table 3, Figure 2D |
| H3. The slopes of OTL on SES and of achievement on OTL are larger between schools than within schools | ✅ Supported | OTL on SES: .272 [.177, .362]. Mathematics on OTL: 1.80 [0.07, 3.53]. For achievement on OTL, the interval includes zero in three other outcomes. Section 3.2, Figure 2E |
| H4. The between-school slope of OTL on SES is not mostly due to strata | ✅ Supported | Share .091 [−.180, .331]. Adjusted between-school minus within-school slope .233 [.099, .377]. Section 3.3, Figure 2E |
| H5. Holding strata constant leaves the within-school slope of OTL on SES unchanged | ✅ No detectable change | Change −.008 [−.021, .003]. Section 3.3, Figure 2E |
| H6. The contextual indirect effect is positive at the school level and smaller or negative at the stratum level | 🔶 Partly supported | School level: positive in five of six outcomes (Table 6). Stratum level: undetermined (Table 7). For mathematics, Figure 2G |

*Note.* The criterion for each hypothesis is in Table 1 of the report. No detectable change = the interval includes zero, which does not prove that the slopes are equal. Slopes of achievement are in units of 10 PISA points. Intervals are 95% confidence intervals. Figure 2 is the figure of the report, not the one above.

## Data

The PISA 2012 student and school files are public and available from the [OECD](https://www.oecd.org/en/data/datasets/pisa-2012-database.html). **No student data are in this repository.** The scripts read the US student file merged with the school file, and `config.R` holds its local path. The analysis file has 2,830 of the 4,978 students in the US file: those with complete data in the 136 schools of the earlier analysis (Wang & Zhang, 2026a). SES, OTL, and the strata are defined in Section 2.2 of the report.

## Repository layout

<details>
<summary>Show the files and folders</summary>

```
README.md                 this file: the replication guide
CITATION.cff              citation metadata
LICENSE                   MIT, for the code
LICENSE-report            CC BY 4.0, for the report text and figures
config.example.R          local paths for R: copy to config.R
config.example.ps1        local paths for Mplus: copy to config.ps1
R/
  01_prepare_data.R       analysis file, strata, crossing of schools and strata
  02, 03                  variance shares and slopes, H1 to H5; students with a computer-based test
  04 to 07                Mplus inputs, runs and estimates; between-school indirect effect
  08                      first simulation: number of strata
  09 to 11                second simulation: the cross-classified model with 10 strata
  12_tables.R             Tables 3 to 7 and S1 to S7
  13_figures.R            Figure 1 and Figures S1 to S3
  14_figure_anatomy.R     Figure 2 of the report and the figure of this README
  functions*.R            functions used by the scripts
mplus/                    one example Mplus input per model (first plausible value of mathematics)
results/                  saved summaries (.csv)
  tables/                 one .csv file per table
  figures/                all figures (.png)
math/                     derivations: variance shares, contextual effects, strata-only slope
report/
  report.md, report.pdf             the study
  supplement.md, supplement.pdf     Supplement S1 to S7
docs/
  run_order.md            every script with input, output and time
  session_info.txt        software versions
```

</details>

## Computational requirements

<details>
<summary>Show software, runtime, seeds and storage</summary>

- **Software.** R 4.5.1 on Windows, with the packages and versions in [docs/session_info.txt](docs/session_info.txt). The cross-classified models need Mplus 9.1, which is commercial. Script 05 is a PowerShell script and needs Windows.
- **Runtime.** Tables and figures from the saved results take seconds. The full analysis takes about 5.5 hours: 214 Mplus runs for the study (1 hour 40 minutes), 200 Mplus runs for the second simulation (1 hour 50 minutes), and the first simulation (2 hours). Mplus times are for four runs at a time.
- **Randomness.** All seeds are set in the scripts. The confidence intervals use 1,999 bootstrap samples of schools.
- **Storage.** Student data, Mplus outputs, and posterior draws are written outside the repository and are not posted. A rerun regenerates them.
- **Restart.** Script 05 skips finished runs, and script 08 skips finished settings.

</details>

## Reproduce

**Tables and figures only.** No data and no Mplus are needed. From the repository root:

```sh
Rscript R/12_tables.R             # Tables 3 to 7 and S1 to S7 -> results/tables/
Rscript R/13_figures.R            # Figures 1 and S1 to S3     -> results/figures/
Rscript R/14_figure_anatomy.R     # Figure 2 and the figure of this README
```

**Full analysis.** Copy `config.example.R` to `config.R` and `config.example.ps1` to `config.ps1`, enter the local paths, and run in this order:

```sh
# 1. Data, variance shares and slopes (minutes)
Rscript R/01_prepare_data.R
Rscript R/02_variance_and_slopes.R
Rscript R/03_computer_based_test.R

# 2. Cross-classified models in Mplus
Rscript R/04_mplus_inputs.R
powershell -ExecutionPolicy Bypass -File R/05_run_mplus.ps1 -Folder mplus_main      # 210 runs
powershell -ExecutionPolicy Bypass -File R/05_run_mplus.ps1 -Folder mplus_long      # 4 runs with 400,000 iterations
Rscript R/06_mplus_results.R
Rscript R/07_between_school_effect.R

# 3. First simulation: number of strata (set SIM1_OUT to another file to repeat it)
Rscript R/08_simulation1_number_of_strata.R

# 4. Second simulation: the cross-classified model with 10 strata
Rscript R/09_simulation2_calibration.R
Rscript R/10_simulation2_inputs.R
powershell -ExecutionPolicy Bypass -File R/05_run_mplus.ps1 -Folder mplus_simulation2            # 160 runs
powershell -ExecutionPolicy Bypass -File R/05_run_mplus.ps1 -Folder mplus_simulation2_default    # 40 runs, default prior
Rscript R/11_simulation2_results.R

# 5. Tables and figures: scripts 12 to 14, as above
```

Inputs, outputs, and times of every script are in [docs/run_order.md](docs/run_order.md).

## Names in the code

<details>
<summary>Show code names and report names</summary>

| Code | Report |
|---|---|
| S1 | Strata-only model |
| X1 | Cross-classified model with random intercepts only |
| X2 | Cross-classified model with the school mean of SES |
| X3 | Full cross-classified model, with the school and stratum means of SES (Equations 2 to 4) |
| MAT, REA, SCI | Mathematics, reading, science |
| CRE, CMA, CPR | Digital reading, computer-based mathematics, problem solving |
| 1 to 5 after an outcome | Plausible value: `MAT1_X3` is the full model for the first plausible value of mathematics |
| `p` after a model (`MAT1_X3p`) | Informative prior |
| `_L` at the end of a run name | Rerun with 400,000 iterations |
| `ses_kappa` | κ for SES, the common part (Equation 1) |

</details>

## Related repositories

- [ses-otl-achievement-two-level-PISA2012](https://github.com/wangqiu-syr/ses-otl-achievement-two-level-PISA2012): the same triangle with students nested in schools (Wang & Zhang, 2026c).
- [ses-x-ict-otl-achievement-multilevel-PISA2012](https://github.com/wangqiu-syr/ses-x-ict-otl-achievement-multilevel-PISA2012): school ICT and the within-school gradient, the source of the analytic sample (Wang & Zhang, 2026a).
- [ses-olt-achievement-TIMSS2011vsPISA2012](https://github.com/wangqiu-syr/ses-olt-achievement-TIMSS2011vsPISA2012): the triangle with school means, from TIMSS 2011 to PISA 2012 (Wang & Zhang, 2026b).

## Acknowledgment

The analyses use the PISA 2012 data of the OECD. The OECD bears no responsibility for the analyses or their interpretation.

## AI assistance

Claude (Anthropic) assisted with code writing and with drafting and editing the text under the author's direction. The author designed the study, made all substantive decisions, verified the results, and remains responsible for the content.

## How to cite

> Wang, Q. (2026). *Schools and demographic strata in the association of socioeconomic status, opportunity to learn, and achievement: A cross-classified analysis of US PISA 2012* (Version 1.0.0) [Report and computer software]. Zenodo. https://doi.org/10.5281/zenodo.25778868

This DOI is for version 1.0.0. The DOI for all versions, which always opens the latest one, is https://doi.org/10.5281/zenodo.25778867.

Citation metadata are in [CITATION.cff](CITATION.cff). Please also cite the earlier studies of the triangle:

> Wang, Q., & Zhang, Y. (2026a). *Do school ICT resources bend the within-school socioeconomic gradient? A two-level test with US PISA 2012* [Preprint]. https://doi.org/10.5281/zenodo.24665331
>
> Wang, Q., & Zhang, Y. (2026b). *Opportunity to learn, socioeconomic status and school ICT in US achievement: From TIMSS 2011 to PISA 2012* [Preprint]. EdArXiv. https://osf.io/preprints/edarxiv/xsv5g_v1
>
> Wang, Q., & Zhang, Y. (2026c). *Where opportunity to learn is sorted: A two-level iron triangle of SES, OTL and achievement in US PISA 2012* [Preprint]. EdArXiv. https://doi.org/10.35542/osf.io/2zm94_v1

## License

Code: MIT ([LICENSE](LICENSE)). Report text and figures: CC BY 4.0 ([LICENSE-report](LICENSE-report)).
