# Compute the current run of rises or falls

Computes how many closes in a row, up to the last one, rose or fell from
the close before.

## Usage

``` r
compute_streak(close)
```

## Arguments

- close:

  numeric vector of close prices, sorted by date

## Value

integer: positive for rises, such as 3 for three rises in a row,
negative for falls, and 0 when the last close did not move or there is
only one

## Details

A close equal to the one before ends a run.

## Examples

``` r
golemstockindices:::compute_streak(close = c(100, 99, 101, 102, 103))
#> [1] 3
golemstockindices:::compute_streak(close = c(100, 101, 99, 98))
#> [1] -2
```
