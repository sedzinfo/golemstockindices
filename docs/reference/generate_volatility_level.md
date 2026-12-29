# Describe the level of a volatility

Describes a volatility in words, from its percentile.

## Usage

``` r
generate_volatility_level(percentile)
```

## Arguments

- percentile:

  where the volatility falls among all the index's past periods of the
  same length, from 0 to 100

## Value

character vector of "normal", "elevated", "high" or "extreme"

## Details

The cut points of the percentile are 60, 85 and 95, with each upper end
included: "normal" up to the 60th percentile, "elevated" above it up to
the 85th, "high" up to the 95th, and "extreme" above it.

## Examples

``` r
golemstockindices:::generate_volatility_level(percentile = c(40, 70, 90, 99))
#> [1] "normal"   "elevated" "high"     "extreme" 
```
