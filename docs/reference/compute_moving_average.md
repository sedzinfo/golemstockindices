# Compute the moving average of prices

Computes the mean of the last `days` closes, that day included, for each
day.

## Usage

``` r
compute_moving_average(close, days)
```

## Arguments

- close:

  numeric vector of close prices, sorted by date

- days:

  number of days to average, such as 50 or 200

## Value

numeric vector as long as `close`, `NA` for the first `days - 1` days,
and all `NA` when there are fewer than `days` closes, as for an index
younger than the average

## Details

This is the simple moving average, so the first `days - 1` days have
none. With \\C_t\\ the close of day \\t\\ and \\n\\ the number of
`days`,

\$\$\mathrm{SMA}\_t = \frac{1}{n} \sum\_{k=0}^{n-1} C\_{t-k}, \quad t
\ge n\$\$

## Examples

``` r
compute_moving_average(close = c(1, 2, 3, 4, 5), days = 3)
#> [1] NA NA  2  3  4
```
