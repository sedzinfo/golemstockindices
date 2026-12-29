# Write whether the differences could be chance

Writes the p-value of the Kruskal-Wallis test of an analysis and what it
says about chance.

## Usage

``` r
generate_seasonality_chance_text(analysis)
```

## Arguments

- analysis:

  result of
  [`compute_seasonality_analysis()`](https://sedzinfo.github.io/golemstockindices/reference/compute_seasonality_analysis.md)

## Value

list with a `headline` and `points`

## Examples

``` r
# a made-up history of weekdays, so that the example needs no download
set.seed(1)
days <- as.Date("2018-01-01") + 0:2500
days <- days[as.POSIXlt(days)$wday %in% 1:5]
close <- 100 * exp(cumsum(rnorm(length(days), 0.0003, 0.01)))
history <- data.frame(
  label = "Alpha", timestamp = days, open = close, high = close * 1.01,
  low = close * 0.99, close = close, volume = 1e6
)
analysis <- compute_seasonality_analysis(history = history, period = "month")
golemstockindices:::generate_seasonality_chance_text(analysis = analysis)
#> $headline
#> [1] "The differences between the months could well be chance (p = 0.73)"
#> 
#> $points
#> [1] "A Kruskal-Wallis test asks whether the returns of the months could all come from the same distribution: p = 0.73, so differences as large as these would turn up in about 73% of histories in which they did not matter."
#> [2] "The returns run from 1 Feb 2018 to 31 Oct 2024: 81 months, 6 to 7 per group."                                                                                                                                            
#> [3] "With 12 months to pick from, the best one looks good partly by luck, and a pattern of the past need not hold: markets change, and a pattern that traders know about tends to fade."                                      
#> 
```
