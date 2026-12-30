# The Student-Level Slope When Schools Are Omitted

This note derives Equation S2 of the supplement for the slope of OTL on SES in least squares regressions with indicator variables.

## Result

$$a_{str} = (1-\rho)\,a_{both}+\rho\,a_{rest}, \qquad \rho = \frac{R^2_{both}-R^2_{str}}{1-R^2_{str}}.$$

- $a_{str}$: slope with strata held constant and schools omitted
- $a_{both}$: slope with schools and strata held constant
- $a_{rest}$: slope of OTL on the part of SES that lies between schools within strata
- $R^2$: unadjusted explained variance of SES by strata, or by schools and strata

## Derivation

1. Let *x* be the residual of SES after regression on the stratum indicators. By the Frisch–Waugh–Lovell theorem, $a_{str} = \langle x, M\rangle/\lVert x\rVert^2$, where *M* is OTL.
2. Let $x_{in}$ be the residual of SES after regression on the school and stratum indicators. By the same theorem, $a_{both} = \langle x_{in}, M\rangle/\lVert x_{in}\rVert^2$.
3. Let $x_{rest} = x-x_{in}$. This is a combination of school and stratum indicators, and $x_{in}$ is orthogonal to all of them. Hence $\langle x_{in}, x_{rest}\rangle = 0$ and $\lVert x\rVert^2 = \lVert x_{in}\rVert^2+\lVert x_{rest}\rVert^2$. Define $a_{rest} = \langle x_{rest}, M\rangle/\lVert x_{rest}\rVert^2$.
4. Substitute into step 1:

$$a_{str} = \frac{\lVert x_{in}\rVert^2\,a_{both}+\lVert x_{rest}\rVert^2\,a_{rest}}{\lVert x\rVert^2} = (1-\rho)\,a_{both}+\rho\,a_{rest}, \qquad \rho = \frac{\lVert x_{rest}\rVert^2}{\lVert x\rVert^2}.$$

5. Let *T* be the total sum of squares of SES. Then $\lVert x\rVert^2 = (1-R^2_{str})T$ and $\lVert x_{in}\rVert^2 = (1-R^2_{both})T$, which gives the expression for ρ.

## Reading

ρ is the proportion of the within-stratum variance of SES that lies between schools. The strata-only slope equals the within-school slope in two cases: when ρ = 0, or when $a_{rest} = a_{both}$. If the slope is steeper between schools and ρ > 0, the strata-only slope is larger than the within-school slope.

The identity is exact for one predictor and least squares. The slopes of achievement on OTL and on SES come from regressions with two predictors, and their weights are matrices. The cross-classified models are estimated by Bayesian methods, so for them the identity explains the direction of the difference and not its exact size.

## Check values

| $R^2_{both}$ | $R^2_{str}$ | ρ | $a_{both}$ | $a_{rest}$ | $a_{str}$ |
|---:|---:|---:|---:|---:|---:|
| .3369 | .1620 | .2087 | .1524 | .4495 | .2144 |

(1 − .2087)(.1524) + (.2087)(.4495) = .2144. A direct regression on $x_{rest}$ in the student data gives the same $a_{rest}$. Source: `results/shares_and_paths_mathematics.csv` (`ses_r2both`, `ses_r2str`, `E_a`, `SW_a`).
