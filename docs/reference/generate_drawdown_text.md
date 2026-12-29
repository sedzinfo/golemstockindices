# Write the drawdown analysis in words

Writes sentences from the numbers of
[`compute_drawdown_analysis()`](https://sedzinfo.github.io/golemstockindices/reference/compute_drawdown_analysis.md)
for the Drawdowns tab.

## Usage

``` r
generate_drawdown_text(analysis)
```

## Arguments

- analysis:

  result of
  [`compute_drawdown_analysis()`](https://sedzinfo.github.io/golemstockindices/reference/compute_drawdown_analysis.md)

## Value

list with `now` and `history`, each with a `headline` and `points`, a
character vector of sentences

## Examples

``` r
history <- data.frame(
  label = "Alpha (A)",
  timestamp = as.Date("2026-01-01") + 0:10,
  close = c(100, 120, 90, 130, 65, 70, 140, 100, 150, 110, 105)
)
generate_drawdown_text(
  analysis = compute_drawdown_analysis(history = history)
)
#> $now
#> $now$headline
#> [1] "Now: −30.0% from the all-time high, in its 2nd deepest fall"
#> 
#> $now$points
#> [1] "The all-time high: 150.00 on 9 Jan 2026, 2 days ago. The lowest close since: 105.00 on 11 Jan 2026, −30.0%."                                                      
#> [2] "Back to the high takes a rise of +42.9% from the last close of 105.00."                                                                                           
#> [3] "Earlier falls as deep as −30.0% or deeper: 1. They got back to their high 3 days after the peak, and 2 days after the trough. This fall has lasted 2 days so far."
#> 
#> 
#> $history
#> $history$headline
#> [1] "Since 1 Jan 2026: 4 falls of 20% or more"
#> 
#> $history$points
#> [1] "The deepest: −50.0%, from 130.00 on 4 Jan 2026 to 65.00 on 5 Jan 2026; the index was back at the high on 7 Jan 2026, 3 days after the peak."
#> [2] "The median fall: −29.3%, with the trough 1 day after the peak; the falls that ended got back to the high a median of 2 days after it."      
#> [3] "Of its 11 trading days, 55% closed 20% or more below the high so far, and 4 set a new all-time high."                                       
#> 
#> 
```
