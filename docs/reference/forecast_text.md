# The forecast and the value at risk in words

The third card of the Volatility tab, see
[`volatility_text()`](https://sedzinfo.github.io/golemstockindices/reference/volatility_text.md).

## Usage

``` r
forecast_text(analysis, p_text)
```

## Arguments

- analysis:

  The result of
  [`volatility_analysis()`](https://sedzinfo.github.io/golemstockindices/reference/volatility_analysis.md).

- p_text:

  Function that formats a p-value.

## Value

A list with a `headline` and `points`, a character vector of sentences.

## Examples

``` r
if (FALSE) { # \dontrun{
spx <- get_history(labels = "S&P 500", start_date = as.Date("1950-01-01"))
golemstockindices:::forecast_text(analysis = volatility_analysis(history = spx), p_text = format)
} # }
```
