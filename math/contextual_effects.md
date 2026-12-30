# Contextual, Between-School and Indirect Effects

This note derives the effects of Equations 2 to 4 of the report and Equation S1 of the supplement. It is written for schools. For strata, replace the subscript *sch* by *str* and the school mean by the stratum mean.

## Model

Let *X* be SES, *M* OTL and *Y* achievement for student *i* in school *g* and stratum *s*. Intercepts are omitted. With $\bar X_g$ and $\bar X_s$ the school and stratum means of SES, the parts of the model that depend on SES are

$$M: \quad a_W X_{igs} + \gamma^M_{sch}\bar X_g + \gamma^M_{str}\bar X_s,$$

$$Y: \quad b_W\,(a_W X_{igs}) + c'_W X_{igs} + (b_{sch}\gamma^M_{sch}+\gamma^Y_{sch})\,\bar X_g + (b_{str}\gamma^M_{str}+\gamma^Y_{str})\,\bar X_s.$$

The student part of OTL acts on achievement through $b_W$, and the school intercept of OTL acts through $b_{sch}$.

## Why γ is a contextual effect

SES is centered at the grand mean and not within schools. Let $d_{igs} = X_{igs}-\bar X_g-\bar X_s$, so that $X_{igs} = d_{igs}+\bar X_g+\bar X_s$. Then

$$a_W X_{igs} + \gamma^M_{sch}\bar X_g + \gamma^M_{str}\bar X_s = a_W d_{igs} + (a_W+\gamma^M_{sch})\bar X_g + (a_W+\gamma^M_{str})\bar X_s.$$

With strata held constant, the between-school slope of OTL on SES is $a_B = a_W+\gamma^M_{sch}$. Hence $\gamma^M_{sch} = a_B-a_W$, the between-school slope minus the within-school slope.

## Total slopes of achievement on SES

Within schools, $c_W = c'_W + a_W b_W$. Between schools, with strata held constant,

$$c_B = c'_W+\gamma^Y_{sch}+a_W b_W+\gamma^M_{sch}b_{sch}.$$

The total contextual effect is $c_B-c_W = \gamma^Y_{sch}+\gamma^M_{sch}b_{sch}$. Its indirect part is

$$IND_{sch} = \gamma^M_{sch}\,b_{sch}.$$

## Two ways to divide the between-school slope

| | Indirect part | Direct part |
|---|---|---|
| Product of the between-school slopes | $(a_W+\gamma^M_{sch})\,b_{sch}$ | $c'_W+\gamma^Y_{sch}-a_W(b_{sch}-b_W)$ |
| Student part of OTL traced through $b_W$ | $a_W b_W+\gamma^M_{sch}\,b_{sch}$ | $c'_W+\gamma^Y_{sch}$ |

In both rows the two parts sum to $c_B$. The rows differ by $a_W(b_{sch}-b_W)$, which moves between the direct and the indirect part. They agree when $b_{sch} = b_W$.

- The report uses the first row. It is the product that a regression on school means estimates: in large schools the residuals of students average out, and the slope of mean achievement on mean OTL with mean SES held constant is $b_{sch}$. The first row exceeds $IND_{sch}$ by $a_W b_{sch}$.
- In the second row, the between-school indirect part minus the within-school indirect effect $a_W b_W$ equals $IND_{sch}$ exactly.

$IND_{sch}$ is the same quantity under both divisions.

## Check values

Mathematics, cross-classified model with the informative prior, posterior medians averaged over five plausible values (`results/mplus_estimates.csv`):

| $a_W$ | $b_W$ | $c'_W$ | $\gamma^M_{sch}$ | $b_{sch}$ | $\gamma^Y_{sch}$ |
|---:|---:|---:|---:|---:|---:|
| .155 | 3.41 | 1.85 | .244 | 6.87 | 1.52 |

| Quantity | From the medians | Compare with |
|---|---:|---|
| $a_B = a_W+\gamma^M_{sch}$ | .399 | .394, least squares on school means with strata constant (Table 5) |
| $\gamma^M_{sch}b_{sch}$ | 1.68 | 1.65, posterior median of the product (Table 6) |
| $(a_W+\gamma^M_{sch})\,b_{sch}$ | 2.74 | |
| $a_W b_W+\gamma^M_{sch}b_{sch}$ | 2.21 | |
| $c_B$ | 5.58 | 5.47, least squares on school means with strata constant (Table 5) |

A product of medians is not the median of the product, so the values agree only approximately. The posterior draws of two runs give the first-row product with an interval (Table S2, `R/07_between_school_effect.R`).
