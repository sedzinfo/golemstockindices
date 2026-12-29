# Download the daily prices of an index

Downloads the daily prices of one index, as
[`download_histories()`](https://sedzinfo.github.io/golemstockindices/reference/download_histories.md)
does.

## Usage

``` r
download_history(index, start_date)
```

## Arguments

- index:

  one row of
  [`get_indices()`](https://sedzinfo.github.io/golemstockindices/reference/get_indices.md)

- start_date:

  first day to download, a Date

## Value

the prices, as described in
[`parse_chart()`](https://sedzinfo.github.io/golemstockindices/reference/parse_chart.md),
or `NULL` when nothing could be downloaded

## Examples

``` r
# a failed download gives a message and NULL
golemstockindices:::download_history(
  index = get_indices()[1, ],
  start_date = Sys.Date() - 7
)
#>     label  timestamp    open    high     low   close     volume
#> 1 S&P 500 2026-12-22 7313.68 7322.54 7277.36 7318.07 5006810000
#> 2 S&P 500 2026-12-23 7316.93 7380.31 7301.82 7378.44 4013590000
#> 3 S&P 500 2026-12-24 7396.35 7436.59 7393.87 7430.93 2065920000
#> 4 S&P 500 2026-12-28 7395.00 7422.55 7379.10 7418.97 1866570000
```
