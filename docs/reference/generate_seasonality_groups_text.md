# Write the best and the worst group in words

Writes the best and the worst group of an analysis by the mean return.

## Usage

``` r
generate_seasonality_groups_text(analysis)
```

## Arguments

- analysis:

  result of
  [`compute_seasonality_analysis()`](https://sedzinfo.github.io/golemstockindices/reference/compute_seasonality_analysis.md)

## Value

list with a `headline` and `points`

## Details

The groups compared are those with at least half the returns of the
largest group: week 53, which only some years have, would otherwise
often come first or last by luck. With \\n_g\\ the returns of group
\\g\\, a group is left out when \\n_g \< \max_h n_h / 2\\. A calendar
effect gives both of its groups, however few the returns of the effect,
and how the effect is defined.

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
golemstockindices:::generate_seasonality_groups_text(analysis = analysis)
#> $headline
#> [1] "Best month: December, mean +3.6%; worst: February, −2.0%"
#> 
#> $points
#> [1] "December: mean +3.6%, median +2.4%, up 5 of 6 times (83%)."            "February: mean −2.0%, median −2.0%, up 2 of 7 times (29%)."           
#> [3] "All 81 months together: mean +0.4%, median +0.6%, up 56% of the time."
#> 
```
