# Compute prices relative to one index

Divides the normalized price of each index by that of a base index,
times 100.

## Usage

``` r
compute_relative_prices(prices, base)
```

## Arguments

- prices:

  prices from
  [`compute_normalized_prices()`](https://sedzinfo.github.io/golemstockindices/reference/compute_normalized_prices.md)

- base:

  label of the index to divide by, one of those of `prices`

## Value

the rows of `prices` of the other indices, with `index` the ratio to the
base times 100, the base's own `index` in `base_index`, and `base`

## Details

This is the relative strength of each index against the base, 100 on the
first common date, as in
[`compute_normalized_prices()`](https://sedzinfo.github.io/golemstockindices/reference/compute_normalized_prices.md).
A line that rises did better than the base, one that falls did worse,
and 120 means 20% better since the start. The exchanges have holidays of
their own, so on a day the base has no close, its last close before
stands in. With \\I\\ the normalized prices and \\b\\ the base, the
`index` column is

\$\$R\_{i,t} = 100 \\ \frac{I\_{i,t}}{I\_{b,s(t)}}, \quad s(t) = \max \\
s \le t : \text{the base has a close on } s \\\$\$

and `base_index` is \\I\_{b,s(t)}\\. A row with no such day \\s\\ is
left out.

## Examples

``` r
history <- data.frame(
  label = rep(c("Alpha (A)", "Beta (B)"), each = 3),
  timestamp = rep(as.Date("2024-01-01") + 0:2, 2),
  close = c(10, 11, 12, 200, 180, 220)
)
compute_relative_prices(
  prices = compute_normalized_prices(history = history),
  base = "Beta (B)"
)
#>       label  timestamp close    index base_index     base
#> 1 Alpha (A) 2024-01-01    10 100.0000        100 Beta (B)
#> 2 Alpha (A) 2024-01-02    11 122.2222         90 Beta (B)
#> 3 Alpha (A) 2024-01-03    12 109.0909        110 Beta (B)
```
