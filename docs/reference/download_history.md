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
golemstockindices:::download_history(index = get_indices()[1, ], start_date = Sys.Date() - 7)
#>     label  timestamp    open    high     low   close     volume
#> 1 S&P 500 2026-12-10 7206.08 7266.13 7038.67 7046.57 5421020000
#> 2 S&P 500 2026-12-11 7035.73 7124.74 7029.13 7066.17 6409710000
#> 3 S&P 500 2026-12-14 7081.46 7126.60 6983.69 6984.58 5560250000
#> 4 S&P 500 2026-12-15 7019.08 7025.14 6893.32 6893.46 5800150000
#> 5 S&P 500 2026-12-16 6929.51 6993.77 6885.91 6974.08 6076920000
```
