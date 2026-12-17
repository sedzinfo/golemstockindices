# Normalize close prices to 100

Divides the close of each index by its first close on or after the date
by which all of them have started, times 100.

## Usage

``` r
compute_normalized_prices(history)
```

## Arguments

- history:

  price history from
  [`get_history()`](https://sedzinfo.github.io/golemstockindices/reference/get_history.md),
  with `label`, `timestamp` and `close` columns, sorted by index and
  date

## Value

`history` from the first common date on, with an `index` column

## Details

Every index starts at 100 on its first close in that period, so their
lines can be compared directly: 150 means the price rose by half since
then. With \\C\_{i,t}\\ the close of index \\i\\ on day \\t\\, the
`index` column is

\$\$I\_{i,t} = 100 \\ \frac{C\_{i,t}}{C\_{i,t_i}}, \quad t \ge t_i =
\min \\ t \ge t_0 : C\_{i,t} \text{ exists} \\, \quad t_0 = \max_i \min
\\ t : C\_{i,t} \text{ exists} \\\$\$

where \\t_0\\ is the date by which all indices have started, and \\t_i\\
the first day of index \\i\\ from then on: later than \\t_0\\ when index
\\i\\ has no close on \\t_0\\, such as on a holiday of its market.

## Examples

``` r
history <- data.frame(
  label = rep(c("Alpha (A)", "Beta (B)"), each = 3),
  timestamp = rep(as.Date("2024-01-01") + 0:2, 2),
  close = c(10, 11, 12, 200, 180, 220)
)
compute_normalized_prices(history = history)
#>       label  timestamp close index
#> 1 Alpha (A) 2024-01-01    10   100
#> 2 Alpha (A) 2024-01-02    11   110
#> 3 Alpha (A) 2024-01-03    12   120
#> 4  Beta (B) 2024-01-01   200   100
#> 5  Beta (B) 2024-01-02   180    90
#> 6  Beta (B) 2024-01-03   220   110
```
