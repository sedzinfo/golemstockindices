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
#> 1 S&P 500 2026-12-23 7316.93 7380.31 7301.82 7378.44 4013590000
#> 2 S&P 500 2026-12-24 7396.35 7436.59 7393.87 7430.93 2065920000
#> 3 S&P 500 2026-12-28 7395.00 7422.55 7379.10 7418.97 3919760000
#> 4 S&P 500 2026-12-29 7406.85 7418.03 7376.74 7393.40 4014760000
#> 
```
