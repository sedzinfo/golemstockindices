# Forecast the variance and returns of a GARCH model

Forecasts the variance the model expects for each of the next days, and
the range of the return from the last close to the end of each day.

## Usage

``` r
compute_garch_forecast(
  garch,
  e_last,
  variance_last,
  days,
  level,
  paths = 50000
)
```

## Arguments

- garch:

  model from
  [`compute_garch_fit()`](https://sedzinfo.github.io/golemstockindices/reference/compute_garch_fit.md)

- e_last:

  the last day's return minus `mu`, in percent

- variance_last:

  the variance the model expected for the last day

- days:

  number of days to forecast

- level:

  probability of the range, such as 0.95

- paths:

  number of simulated paths

## Value

data frame with a row per day and the columns `day`, `sigma` (the daily
standard deviation the model expects, in percent) and the quantiles of
the log return from the last close, in percent: `low` and `high` for the
range of probability `level`, `low_50` and `high_50` for the middle
half, and `median`

## Details

The variance of the next day is known from the last day, and later days
fall back to the long-run variance at the rate \\\alpha + \beta\\ a day:
\$\$\sigma\_{T+1}^2 = \omega + \alpha \\ \varepsilon_T^2 + \beta \\
\sigma_T^2, \qquad \mathrm{E}\[\sigma\_{T+h}^2\] = \bar{\sigma}^2 +
(\alpha + \beta)^{h-1} (\sigma\_{T+1}^2 - \bar{\sigma}^2), \quad
\bar{\sigma}^2 = \frac{\omega}{1 - \alpha - \beta}\$\$ where \\T\\ is
the last day, \\\varepsilon_T\\ is `e_last`, \\\sigma_T^2\\ is
`variance_last`, and `sigma` is
\\\sqrt{\mathrm{E}\[\sigma\_{T+h}^2\]}\\.

The range of the next day is exact, from the Student-t distribution of
the model: its quantiles are \\\mu + \sigma\_{T+1} \\ q_p\\, with
\\q_p\\ from
[`compute_t_quantile()`](https://sedzinfo.github.io/golemstockindices/reference/compute_t_quantile.md).
The ranges of the later days come from `paths` simulated paths of the
model, with a fixed seed so that they do not change from one run to the
next. A path has the cumulative return \\R_h = \sum\_{j \le h} (\mu +
\varepsilon_j)\\, with \\\varepsilon_j = \sigma_j z_j\\, \\z_j\\ drawn
from the scaled Student-t distribution, and \\\sigma\_{j+1}^2 = \omega +
\alpha \varepsilon_j^2 + \beta \sigma_j^2\\ starting from
\\\sigma\_{T+1}^2\\. The quantiles of \\R_h\\ over the paths are the
ranges.

## Examples

``` r
garch <- list(mu = 0.05, omega = 0.4, alpha = 0.1, beta = 0.85, nu = 4)
golemstockindices:::compute_garch_forecast(
  garch = garch, e_last = -5, variance_last = 6, days = 7,
  level = 0.95
)
#>   day    sigma        low    low_50     median  high_50      high
#> 1   1 2.828427  -5.502890 -1.431394 0.05000000 1.531394  5.602890
#> 2   2 2.828427  -7.774688 -2.097403 0.08561467 2.272838  7.924958
#> 3   3 2.828427  -9.519619 -2.609086 0.12640947 2.876574  9.759043
#> 4   4 2.828427 -10.899962 -3.002712 0.19307256 3.400057 11.381648
#> 5   5 2.828427 -12.130463 -3.350509 0.26002110 3.844832 12.667964
#> 6   6 2.828427 -13.212424 -3.681198 0.32123444 4.250505 13.923125
#> 7   7 2.828427 -14.333559 -3.958686 0.32850063 4.661422 14.862589
```
