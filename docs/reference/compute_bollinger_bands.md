# Compute the Bollinger bands of prices

Computes the moving average of the last `days` closes and the bands
`width` standard deviations above and below it.

## Usage

``` r
compute_bollinger_bands(close, days = 20, width = 2)
```

## Arguments

- close:

  numeric vector of close prices, sorted by date

- days:

  number of days of the average, 20 by default

- width:

  number of standard deviations from the average to the bands, 2 by
  default

## Value

data frame as long as `close` with `middle`, `upper` and `lower`, `NA`
for the first `days - 1` days

## Details

These are John Bollinger's bands. They widen when the index swings and
narrow when it is calm; a close outside them is far from its recent
level. The moving average is that of
[`compute_moving_average()`](https://sedzinfo.github.io/golemstockindices/reference/compute_moving_average.md).
The standard deviation is that of the closes in the window, divided by
`days` and not `days - 1`, as Bollinger defined it. With \\n\\ the
`days` and \\w\\ the `width`,

\$\$M_t = \mathrm{SMA}\_t, \quad s_t = \sqrt{\frac{1}{n}
\sum\_{k=0}^{n-1} (C\_{t-k} - M_t)^2}, \quad U_t = M_t + w \\ s_t, \quad
L_t = M_t - w \\ s_t\$\$

## Examples

``` r
compute_bollinger_bands(close = c(10, 11, 12, 11, 10, 12, 14), days = 3)
#>     middle    upper     lower
#> 1       NA       NA        NA
#> 2       NA       NA        NA
#> 3 11.00000 12.63299  9.367007
#> 4 11.33333 12.27614 10.390524
#> 5 11.00000 12.63299  9.367007
#> 6 11.00000 12.63299  9.367007
#> 7 12.00000 15.26599  8.734014
```
