# Compute the falls of a drawdown analysis as one table

Computes the table behind the CSV button of the Drawdowns tab.

## Usage

``` r
compute_drawdown_falls(analysis)
```

## Arguments

- analysis:

  result of
  [`compute_drawdown_analysis()`](https://sedzinfo.github.io/golemstockindices/reference/compute_drawdown_analysis.md)

## Value

the `episodes` of the analysis, with the depth renamed `fall_pct`

## Examples

``` r
history <- data.frame(
  label = "Alpha (A)",
  timestamp = as.Date("2026-01-01") + 0:10,
  close = c(100, 120, 90, 130, 65, 70, 140, 100, 150, 110, 105)
)
golemstockindices:::compute_drawdown_falls(
  analysis = compute_drawdown_analysis(history = history)
)
#>   rank  peak_date peak_price trough_date trough_price  fall_pct days_to_trough recovery_date days_to_recover days_total ongoing
#> 1    1 2026-01-04        130  2026-01-05           65 -50.00000              1    2026-01-07               2          3   FALSE
#> 2    2 2026-01-09        150  2026-01-11          105 -30.00000              2          <NA>              NA          2    TRUE
#> 3    3 2026-01-07        140  2026-01-08          100 -28.57143              1    2026-01-09               1          2   FALSE
#> 4    4 2026-01-02        120  2026-01-03           90 -25.00000              1    2026-01-04               1          2   FALSE
```
