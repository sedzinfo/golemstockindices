# Compute the next weekdays after a date

Computes the days of a forecast: markets are closed at weekends.

## Usage

``` r
compute_next_weekdays(date, n)
```

## Arguments

- date:

  a Date

- n:

  number of weekdays

## Value

the `n` weekdays after `date`

## Details

Holidays are not known, so a forecast day can fall on one.

## Examples

``` r
# the Friday 6 November 2026, then the next 3 weekdays
golemstockindices:::compute_next_weekdays(
  date = as.Date("2026-11-06"),
  n = 3
)
#> [1] "2026-11-09" "2026-11-10" "2026-11-11"
```
