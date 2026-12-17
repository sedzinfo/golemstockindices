# Compute the conditional variance of a GARCH(1,1) model

Computes the variance the model expects for each day, started at
`start`.

## Usage

``` r
compute_garch_variance(e, omega, alpha, beta, start)
```

## Arguments

- e:

  numeric vector of the returns minus their mean

- omega, alpha, beta:

  the parameters of the model

- start:

  the variance of the first day

## Value

numeric vector of variances, as long as `e`

## Details

Each day's variance depends only on the days before it: \$\$\sigma_t^2 =
\omega + \alpha \\ \varepsilon\_{t-1}^2 + \beta \\ \sigma\_{t-1}^2,
\quad \sigma_1^2 = \text{start}, \quad \varepsilon_t = r_t - \mu\$\$
where \\r_t\\ is the return of day \\t\\ and \\\mu\\ its mean, so that
`e` holds \\\varepsilon_t\\.

## Examples

``` r
golemstockindices:::compute_garch_variance(
  e = c(1, -2, 0.5, 3),
  omega = 0.1, alpha = 0.1, beta = 0.8, start = 2
)
#> [1] 2.000 1.800 1.940 1.677
```
