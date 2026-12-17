# Compute a rolling sum and standard deviation

Computes the sum and the standard deviation of right-aligned windows.

## Usage

``` r
compute_rolling_sum(x, width)

compute_rolling_sd(x, width)
```

## Arguments

- x:

  numeric vector without `NA`

- width:

  number of days in each window

## Value

numeric vector as long as `x`

## Details

The value of day \\t\\ covers days \\t - w + 1\\ to \\t\\, where \\w\\
is the `width`, and the first `width - 1` days are `NA`. They are
computed from cumulative sums, so a long history takes no time: \$\$S_t
= \sum\_{k=0}^{w-1} x\_{t-k}, \qquad s_t = \sqrt{\frac{1}{w-1} \left(
\sum\_{k=0}^{w-1} x\_{t-k}^2 - w \bar{x}\_t^2 \right)}\$\$ where
\\\bar{x}\_t = S_t / w\\. The values are centered on their mean first,
which leaves \\s_t\\ as it is and keeps the sums of squares small.

## Examples

``` r
golemstockindices:::compute_rolling_sum(x = 1:5, width = 2)
#> [1] NA  3  5  7  9
golemstockindices:::compute_rolling_sd(x = c(1, 3, 2, 5, 4), width = 3)
#> [1]       NA       NA 1.000000 1.527525 1.527525
# a flat series has no spread, and a window longer than the data gives NA
golemstockindices:::compute_rolling_sd(x = c(5, 5, 5, 5), width = 2)
#> [1] NA  0  0  0
golemstockindices:::compute_rolling_sd(x = c(5, 6), width = 3)
#> [1] NA NA
```
