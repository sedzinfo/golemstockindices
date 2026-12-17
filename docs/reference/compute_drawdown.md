# Compute the drawdown of prices

Computes how far each close is below the highest close up to that day,
in percent.

## Usage

``` r
compute_drawdown(close)
```

## Arguments

- close:

  numeric vector of close prices, sorted by date

## Value

numeric vector as long as `close`, from -100 to 0

## Details

The highest close up to a day is the all-time high so far: the drawdown
is 0 on a new high and -50 at half of it.

\$\$D_t = \left( \frac{C_t}{\max\_{s \le t} C_s} - 1 \right) \times
100\$\$

## Examples

``` r
compute_drawdown(close = c(100, 120, 90, 130, 65))
#> [1]   0   0 -25   0 -50
```
