# Write the falls of the history in words

Writes the headline and the sentences of the card on the falls of the
history.

## Usage

``` r
generate_drawdown_history_text(analysis)
```

## Arguments

- analysis:

  result of
  [`compute_drawdown_analysis()`](https://sedzinfo.github.io/golemstockindices/reference/compute_drawdown_analysis.md)

## Value

list with a `headline` and `points`

## Examples

``` r
history <- data.frame(
  label = "Alpha (A)",
  timestamp = as.Date("2026-01-01") + 0:10,
  close = c(100, 120, 90, 130, 65, 70, 140, 100, 150, 110, 105)
)
golemstockindices:::generate_drawdown_history_text(
  analysis = compute_drawdown_analysis(history = history)
)
#> $headline
#> [1] "Since 1 Jan 2026: 4 falls of 20% or more"
#> 
#> $points
#> [1] "The deepest: −50.0%, from 130.00 on 4 Jan 2026 to 65.00 on 5 Jan 2026; the index was back at the high on 7 Jan 2026, 3 days after the peak."
#> [2] "The median fall: −29.3%, with the trough 1 day after the peak; the falls that ended got back to the high a median of 2 days after it."      
#> [3] "Of its 11 trading days, 55% closed 20% or more below the high so far, and 4 set a new all-time high."                                       
#> 
```
