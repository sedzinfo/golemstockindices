# Download the daily prices of several indices at the same time

Asks Yahoo Finance for the daily prices of each index from its start
date to now.

## Usage

``` r
download_histories(indices, starts)
```

## Arguments

- indices:

  rows of
  [`get_indices()`](https://sedzinfo.github.io/golemstockindices/reference/get_indices.md)

- starts:

  dates, one per row: the first day to download

## Value

list with an element per row: the prices, as described in
[`parse_chart()`](https://sedzinfo.github.io/golemstockindices/reference/parse_chart.md),
or `NULL` when nothing could be downloaded

## Details

There is one request per index, all sent at once (see
[`fetch_all()`](https://sedzinfo.github.io/golemstockindices/reference/fetch_all.md)).
A failed download is reported as a message instead of an error, and the
other indices are still read.

## Examples

``` r
# a failed download gives a message and NULL
golemstockindices:::download_histories(
  indices = get_indices()[1, ],
  starts = Sys.Date() - 7
)
#> [[1]]
#>     label  timestamp    open    high     low   close     volume
#> 1 S&P 500 2026-12-14 7081.46 7126.60 6983.69 6984.58 5560250000
#> 2 S&P 500 2026-12-15 7019.08 7025.14 6893.32 6893.46 5800150000
#> 3 S&P 500 2026-12-16 6929.51 6993.77 6885.91 6974.08 6076920000
#> 4 S&P 500 2026-12-17 7055.47 7198.50 7055.47 7196.60 5906370000
#> 5 S&P 500 2026-12-18 7199.26 7317.13 7181.06 7301.33 8882850000
#> 
```
