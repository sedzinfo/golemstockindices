# Describe how rare a volume is

Describes a volume in words, from how often a volume this far from usual
comes.

## Usage

``` r
volume_verdict(one_in_days)
```

## Arguments

- one_in_days:

  a volume this far from usual comes about once in so many days

## Value

character vector of "normal", "unusual", "rare" or "very rare", or `NA`

## Details

The thresholds are those of
[`move_verdict()`](https://sedzinfo.github.io/golemstockindices/reference/move_verdict.md).

## Examples

``` r
golemstockindices:::volume_verdict(one_in_days = c(10, 100, 1000, 5000))
#> [1] "normal"    "unusual"   "rare"      "very rare"
```
