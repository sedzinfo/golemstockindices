# Compute the minutes since a time

Computes the minutes from a time until now.

## Usage

``` r
compute_minutes_since(time)
```

## Arguments

- time:

  POSIXct time

## Value

number of minutes from `time` until now

## Details

With \\t\\ the `time` and \\t_0\\ the time now, in seconds, the result
is \\(t_0 - t) / 60\\.

## Examples

``` r
golemstockindices:::compute_minutes_since(time = Sys.time() - 90)
#> [1] 1.499999
```
