# Whether the differences could be chance, in words

Whether the differences could be chance, in words

## Usage

``` r
seasonality_chance_text(analysis)
```

## Arguments

- analysis:

  The result of
  [`seasonality_analysis()`](https://sedzinfo.github.io/golemstockindices/reference/seasonality_analysis.md).

## Value

A list with a `headline` and `points`.

## Examples

``` r
if (FALSE) { # interactive()
spx <- get_history(labels = "S&P 500", start_date = as.Date("1950-01-01"))
analysis <- seasonality_analysis(history = spx, period = "month")
golemstockindices:::seasonality_chance_text(analysis = analysis)
}
```
