# Get daily exchange rates against the US dollar

Gets the daily rates of Yahoo Finance, such as `EUR=X`, the euros a US
dollar buys.

## Usage

``` r
get_currency_rates(currencies)
```

## Arguments

- currencies:

  character vector of currency codes, such as "EUR": the US dollar,
  which needs no rate, and `NA` are left out

## Value

data frame with a row per currency and day: `currency`, `timestamp` (a
Date) and `per_usd`, the units of the currency a US dollar buys; a
currency whose rates cannot be downloaded has no rows

## Details

The rates go back as far as Yahoo Finance has them: 1996 for the yen,
2001 to 2006 for the other currencies. They are downloaded, kept on disk
and brought up to date like the prices of the indices (see
[`get_index_histories()`](https://sedzinfo.github.io/golemstockindices/reference/get_index_histories.md)).
The rates of weekends, when the currency markets are closed and Yahoo
Finance has a few stray ones, are left out, and so are those far from
the rates around them (see
[`compute_bad_rates()`](https://sedzinfo.github.io/golemstockindices/reference/compute_bad_rates.md)).

## Examples

``` r
# downloads from Yahoo Finance, kept in a temporary folder;
# no rows when offline
options(stockindices.cache_dir = tempfile())
head(golemstockindices:::get_currency_rates(currencies = "EUR"))
#>   currency  timestamp per_usd
#> 1      EUR 2003-12-01 0.83577
#> 2      EUR 2003-12-02 0.82720
#> 3      EUR 2003-12-03 0.82488
#> 4      EUR 2003-12-04 0.82775
#> 5      EUR 2003-12-05 0.82055
#> 6      EUR 2003-12-08 0.81833
```
