# Run Order

Run every script from the repository root. Copy `config.example.R` to `config.R` and `config.example.ps1` to `config.ps1`, and edit the paths. Student data, Mplus files and posterior draws are written outside the repository.

**Without data or Mplus.** Scripts 12, 13 and 14 rebuild all tables and figures from the saved summaries in `results/`.

| Script | Purpose | Input | Output | Time |
|---|---|---|---|---|
| `R/01_prepare_data.R` | Analysis file, strata, crossing of schools and strata | Public PISA 2012 file | `students.csv` (outside), `strata_sizes.csv`, `crossing.csv` | Under 1 minute |
| `R/02_variance_and_slopes.R` | Variance shares, slopes, H1 to H5 | `students.csv` | `shares_and_paths_mathematics.csv`, `paths_by_outcome.csv`, `hypotheses.csv` | 1 minute |
| `R/03_computer_based_test.R` | Slopes for the students with a computer-based test | `students.csv` | `paths_computer_based_test.csv` | 1 minute |
| `R/04_mplus_inputs.R` | Data and inputs for 214 Mplus runs | `students.csv` | Mplus files (outside), `mplus/*.inp` | 1 minute |
| `R/05_run_mplus.ps1 -Folder mplus_main` | 210 runs | Script 04 | Mplus outputs (outside) | About 1.5 hours |
| `R/05_run_mplus.ps1 -Folder mplus_long` | Four runs with 400,000 iterations | Script 04 | Mplus outputs, posterior draws (outside) | About 10 minutes |
| `R/06_mplus_results.R` | Estimates and convergence | Mplus outputs | `mplus_estimates.csv`, `mplus_runs.csv` | 1 minute |
| `R/07_between_school_effect.R` | Between-school indirect effect | Posterior draws | `between_school_effect.csv` | Under 1 minute |
| `R/08_simulation1_number_of_strata.R` | First simulation, 54 settings | None | `simulation1.csv` | About 2 hours |
| `R/09_simulation2_calibration.R` | Settings of the second simulation | `students.csv` | `simulation2_sorting.csv`, `simulation2_matched_variances.csv` | 1 minute |
| `R/10_simulation2_inputs.R` | 160 simulated datasets and inputs | Script 09, `students.csv` | Mplus files (outside) | 1 minute |
| `R/05_run_mplus.ps1 -Folder mplus_simulation2` | 160 runs | Script 10 | Mplus outputs (outside) | About 1.5 hours |
| `R/05_run_mplus.ps1 -Folder mplus_simulation2_default` | 40 runs with the default prior | Script 10 | Mplus outputs (outside) | About 20 minutes |
| `R/11_simulation2_results.R` | Summary of the second simulation | Mplus outputs, `students.csv` | `simulation2_settings.csv`, `simulation2_default_prior.csv`, `simulation2_intervals.csv` | 1 minute |
| `R/12_tables.R` | Tables 3 to 7 and S1 to S7 | `results/*.csv` | `results/tables/` | Seconds |
| `R/13_figures.R` | Figures 1 and S1 to S3 | `results/` | `results/figures/` | Seconds |
| `R/14_figure_anatomy.R` | Anatomy of the hypotheses: figure of the report and figure of the README | Script 12, `results/` | `figure_anatomy.png`, `figure_anatomy_readme.png` in `results/figures/` | Seconds |

Mplus times are approximate, for four runs at a time. Finished Mplus runs are skipped, so script 05 can be restarted. Script 08 skips settings that are already in `results/simulation1.csv`. To repeat the simulation, set `SIM1_OUT` to another file. All random seeds are set in the scripts. The PowerShell script needs Windows. If Windows blocks it, use `powershell -ExecutionPolicy Bypass -File R/05_run_mplus.ps1 -Folder mplus_main`, which applies to that one call only.

Output files without a folder are in `results/`.

`math/` holds the derivations behind Equations 1 to 4, S1 and S2.

`mplus/` holds one example input per model, for the first plausible value of mathematics.
