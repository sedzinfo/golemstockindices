# Fit a GARCH(1,1) model with Student-t errors

Fits the model of daily volatility most used in finance by maximum
likelihood.

## Usage

``` r
compute_garch_fit(r)
```

## Arguments

- r:

  numeric vector of daily returns, in percent

## Value

list with `mu`, `omega`, `alpha`, `beta`, `nu` and `start`, the variance
of the first day, or `NULL` when the fit fails

## Details

A day's return is \\r_t = \mu + \sigma_t z_t\\, where \\z_t\\ follows a
Student-t distribution scaled to a variance of 1 and \\\sigma_t^2\\
follows
[`compute_garch_variance()`](https://sedzinfo.github.io/golemstockindices/reference/compute_garch_variance.md):
\$\$z_t \sim t\_\nu \sqrt{\frac{\nu - 2}{\nu}}\$\$ With \\\varepsilon_t
= r_t - \mu\\, the log-likelihood to maximize with
[`stats::optim()`](https://rdrr.io/r/stats/optim.html) is \$\$\ell =
\sum_t \left\[ \ln \Gamma \left( \tfrac{\nu+1}{2} \right) - \ln \Gamma
\left( \tfrac{\nu}{2} \right) - \tfrac{1}{2} \ln (\pi (\nu - 2)) -
\tfrac{1}{2} \ln \sigma_t^2 - \tfrac{\nu+1}{2} \ln \left( 1 +
\frac{\varepsilon_t^2}{\sigma_t^2 (\nu - 2)} \right) \right\]\$\$ The
parameters are fitted in a form that keeps \\\omega\\ positive,
\\\alpha\\ and \\\beta\\ positive with \\\alpha + \beta\\ below 1, and
\\\nu\\ above 2. With the numbers \\p_1\\ to \\p_5\\ that the optimizer
changes: \\\mu = p_1\\, \\\omega = e^{p_2}\\, \\\alpha + \beta = 0.999
\\ \mathrm{logistic}(p_3)\\, \\\alpha = (\alpha + \beta) \\
\mathrm{logistic}(p_4)\\ and \\\nu = 2.05 + e^{p_5}\\, with \\\sigma_1^2
= \mathrm{var}(r)\\.

## Examples

``` r
set.seed(1)
golemstockindices:::compute_garch_fit(
  r = rnorm(1000, sd = 3)
)[c("alpha", "beta", "nu")]
#> $alpha
#> [1] 3.165167e-05
#> 
#> $beta
#> [1] 0.4641205
#> 
#> $nu
#> [1] 4557.462
#> 
```
