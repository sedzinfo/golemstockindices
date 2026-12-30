# Describe the forecast and the value at risk in words

Builds the sentences of the third card of the Volatility tab, see
[`generate_volatility_text()`](https://sedzinfo.github.io/golemstockindices/reference/generate_volatility_text.md).

## Usage

``` r
generate_forecast_text(analysis, p_text)
```

## Arguments

- analysis:

  result of
  [`compute_volatility_analysis()`](https://sedzinfo.github.io/golemstockindices/reference/compute_volatility_analysis.md)

- p_text:

  function that formats a p-value

## Value

list with a `headline` and `points`, a character vector of sentences

## Examples

``` r
# a made-up history of weekdays, so that the example needs no download
set.seed(1)
days <- Sys.Date() - 1500:0
days <- days[as.POSIXlt(days)$wday %in% 1:5]
close <- 100 * exp(cumsum(rnorm(length(days), 0.0003, 0.01)))
history <- data.frame(
  label = "S&P 500", timestamp = days, open = close, high = close * 1.01,
  low = close * 0.99, close = close, volume = 1e6
)
golemstockindices:::generate_forecast_text(
  analysis = compute_volatility_analysis(history = history),
  p_text = format
)
#> $headline
#> [1] "Expected move on 31 Dec (95% range): −2.1% to +2.1%"
#> 
#> $points
#> [1] "Over the next 5 trading days, to 6 Jan (95% range): −4.5% to +4.8%, a close between 112.96 and 123.98."                                              
#> [2] "The model expects the volatility on 31 Dec to be close to its long-run level of the last 4 years."                                                   
#> [3] "Value at risk: on 1 day in 20, the loss on 31 Dec would exceed 1.7%, and average 2.2% on those days (the 95% VaR and expected shortfall)."           
#> [4] "In the last year, the worst 5% of trading days lost at least 1.7%, and 2.2% on average."                                                             
#> [5] "Check: losses beyond the model's daily VaR came on 13 of the last 252 trading days (5.2%), in line with the 5% expected (Kupiec test p = 0.9084112)."
#> 
```
