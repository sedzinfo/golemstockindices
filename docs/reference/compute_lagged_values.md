# Compute a vector shifted later by some days

Computes a vector shifted later, so that day \\t\\ holds the value of
day \\t - d\\.

## Usage

``` r
compute_lagged_values(x, days)
```

## Arguments

- x:

  a vector

- days:

  number of days, \\d\\

## Value

`x` without its last `days` values, after `days` `NA`s

## Examples

``` r
golemstockindices:::compute_lagged_values(x = 1:5, days = 2)
#> [1] NA NA  1  2  3
```
