# Write the current fall in words

Writes the headline and the sentences of the card on the current fall.

## Usage

``` r
generate_drawdown_now_text(analysis)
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
golemstockindices:::generate_drawdown_now_text(
  analysis = compute_drawdown_analysis(history = history)
)
#> $headline
#> [1] "Now: −30.0% from the all-time high, in its 2nd deepest fall"
#> 
#> $points
#> [1] "The all-time high: 150.00 on 9 Jan 2026, 2 days ago. The lowest close since: 105.00 on 11 Jan 2026, −30.0%."                                                      
#> [2] "Back to the high takes a rise of +42.9% from the last close of 105.00."                                                                                           
#> [3] "Earlier falls as deep as −30.0% or deeper: 1. They got back to their high 3 days after the peak, and 2 days after the trough. This fall has lasted 2 days so far."
#> 
```
