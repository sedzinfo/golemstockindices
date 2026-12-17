# Compute a quantile of the scaled Student-t distribution

Computes a quantile of the Student-t distribution scaled to a variance
of 1.

## Usage

``` r
compute_t_quantile(p, nu)
```

## Arguments

- p:

  numeric vector of probabilities

- nu:

  degrees of freedom, above 2

## Value

numeric vector of quantiles, in standard deviations

## Details

With \\t\_{\nu,p}\\ the quantile of the Student-t distribution with
\\\nu\\ degrees of freedom: \$\$q_p = t\_{\nu,p} \sqrt{\frac{\nu -
2}{\nu}}\$\$

## Examples

``` r
golemstockindices:::compute_t_quantile(p = c(0.025, 0.975), nu = 4)
#> [1] -1.963243  1.963243
```
