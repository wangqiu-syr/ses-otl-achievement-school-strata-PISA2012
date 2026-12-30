# Variance Shares of Schools and Strata

This note derives Equation 1 of the report and the ratio κ/*R*²<sub>str</sub>. Code: `R/functions_slopes.R` (`slope_quantities`).

## Definitions

For one variable (SES, OTL or achievement), fit three least squares regressions on indicator variables:

| Regression on | Explained variance | Number of predictors |
|---|---|---|
| *G* schools | $R^2_{sch}$ | $G-1$ |
| *J* strata | $R^2_{str}$ | $J-1$ |
| Schools and strata | $R^2_{both}$ | $G+J-2$ |

Each value is adjusted for its number of predictors *p*, with *N* students:

$$R^2_{adj} = 1 - (1-R^2)\,\frac{N-1}{N-p-1}.$$

Here *N* = 2,830, *G* = 136 and *J* = 10. The shares below use the adjusted values.

## Partition

The part unique to one grouping is what it adds after the other grouping is in the model. The common part is what remains:

$$U_{sch} = R^2_{both}-R^2_{str}, \qquad U_{str} = R^2_{both}-R^2_{sch},$$

$$\kappa = R^2_{both}-U_{sch}-U_{str} = R^2_{sch}+R^2_{str}-R^2_{both}.$$

It follows that $R^2_{sch} = U_{sch}+\kappa$ and $R^2_{str} = U_{str}+\kappa$. A model with schools only therefore counts κ as school variance, and a model with strata only counts the same κ as stratum variance.

## Two limiting cases

Both cases are stated for the unadjusted $R^2$.

1. **Strata spread evenly.** If every school has the same proportions of the strata, the centered school indicators and the centered stratum indicators are orthogonal. Then $R^2_{both} = R^2_{sch}+R^2_{str}$ and κ = 0.
2. **One stratum per school.** If all students of a school belong to one stratum, the stratum indicators are sums of school indicators and add nothing to them. Then $R^2_{both} = R^2_{sch}$, κ = $R^2_{str}$, and κ/$R^2_{str}$ = 1.

The ratio κ/$R^2_{str}$ is the proportion of the variance explained by strata that schools also explain. It is not a variance component and can be negative in other data, for example when one grouping hides differences in the other.

## Check values

Adjusted *R*². The mathematics column is the mean over five plausible values.

| Share | SES | OTL | Mathematics |
|---|---:|---:|---:|
| $R^2_{sch}$ | .255 | .110 | .236 |
| $R^2_{str}$ | .159 | .046 | .147 |
| $R^2_{both}$ | .301 | .128 | .284 |
| $U_{sch}$ | .142 | .082 | .137 |
| $U_{str}$ | .046 | .018 | .047 |
| κ | .113 | .028 | .100 |
| κ/$R^2_{str}$ | .71 | .60 | .68 |

For SES, κ = .2550 + .1594 − .3014 = .1130 and κ/$R^2_{str}$ = .1130/.1594 = .71. Source: `results/shares_and_paths_mathematics.csv` (SES and OTL) and `results/paths_by_outcome.csv` (mathematics).
