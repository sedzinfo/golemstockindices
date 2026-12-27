# Compute the ISO 8601 week number of dates

Computes the ISO 8601 week of the year of each date.

## Usage

``` r
compute_iso_week(date)
```

## Arguments

- date:

  dates

## Value

integers from 1 to 53

## Details

Week 1 is the week, Monday to Sunday, with the first Thursday of the
year, so the last days of December can be in week 1 and the first days
of January in week 52 or 53 of the year before. With \\d_T\\ the day of
the year of the Thursday of the week, counted from 0 on 1 January, the
week is

\$\$w = \left\lfloor \frac{d_T}{7} \right\rfloor + 1\$\$

## Examples

``` r
golemstockindices:::compute_iso_week(
  date = as.Date(c("2021-01-03", "2024-01-01", "2024-12-30"))
)
#> [1] 53  1  1
```
