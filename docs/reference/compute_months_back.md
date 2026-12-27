# Compute dates moved back by months

Computes each date moved back `n` months, to the same day of the month
or the last day of a shorter month.

## Usage

``` r
compute_months_back(date, n)
```

## Arguments

- date:

  dates

- n:

  number of months back, 12 for a year

## Value

dates, as many as `date`

## Details

A month before 31 March is 28 February (29 in a leap year), where
[`seq()`](https://rdrr.io/r/base/seq.html) would overflow to 3 March,
and a year before 29 February is 28 February.

## Examples

``` r
golemstockindices:::compute_months_back(
  date = as.Date(c("2025-03-31", "2025-05-15")),
  n = 1
)
#> [1] "2025-02-28" "2025-04-15"
golemstockindices:::compute_months_back(
  date = as.Date("2024-02-29"),
  n = 12
)
#> [1] "2023-02-28"
```
