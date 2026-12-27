# Compute the value at risk and expected shortfall of a day

Computes the loss exceeded with probability `1 - level`, and the average
loss beyond it.

## Usage

``` r
compute_garch_risk(mu, sigma, nu, level)
```

## Arguments

- mu, sigma:

  mean and standard deviation of the log return, in percent

- nu:

  degrees of freedom, above 2

- level:

  probability, such as 0.95 for the worst 5% of days

## Value

list with `var` and `es`, in percent

## Details

The log return of the day, in percent, is \\\mu + \sigma z\\ with \\z\\
from the Student-t distribution scaled to a variance of 1. Both measures
are price falls in percent, \\100 (1 - e^{r/100})\\, so they cannot
exceed 100. With \\L\\ the `level`, \\q = q\_{1-L}\\ from
[`compute_t_quantile()`](https://sedzinfo.github.io/golemstockindices/reference/compute_t_quantile.md),
\\s = \sqrt{(\nu - 2) / \nu}\\ and \\f\_\nu\\ the density of the
Student-t distribution: \$\$\mathrm{VaR} = 100 \left( 1 - e^{(\mu +
\sigma q)/100} \right), \qquad \mathrm{ES} = \frac{1}{1-L}
\int\_{-\infty}^{q} 100 \left( 1 - e^{(\mu + \sigma z)/100} \right)
\frac{1}{s} f\_\nu \left( \frac{z}{s} \right) dz\$\$

## Examples

``` r
golemstockindices:::compute_garch_risk(
  mu = 0,
  sigma = 2.5,
  nu = 4,
  level = 0.95
)
#> $var
#> [1] 3.69848
#> 
#> $es
#> [1] 5.47662
#> 
```
