# Write the seasonality analysis in words

Writes sentences from the numbers of
[`compute_seasonality_analysis()`](https://sedzinfo.github.io/golemstockindices/reference/compute_seasonality_analysis.md),
for the Seasonality tab.

## Usage

``` r
generate_seasonality_text(analysis)
```

## Arguments

- analysis:

  result of
  [`compute_seasonality_analysis()`](https://sedzinfo.github.io/golemstockindices/reference/compute_seasonality_analysis.md)

## Value

list with `groups` and `chance`, each with a `headline` and `points`, a
character vector of sentences

## Details

The sentences are the best and the worst group, or for a calendar effect
its two groups, and whether the differences between the groups could be
chance.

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
generate_seasonality_text(
  analysis = compute_seasonality_analysis(history = history, period = "day")
)
#> $groups
#> $groups$headline
#> [1] "Best day: Friday, mean +0.13%; worst: Thursday, −0.07%"
#> 
#> $groups$points
#> [1] "Friday: mean +0.13%, median +0.09%, up 190 of 357 times (53%)."           "Thursday: mean −0.07%, median −0.05%, up 171 of 357 times (48%)."        
#> [3] "All 1,786 days together: mean +0.02%, median −0.01%, up 50% of the time."
#> 
#> 
#> $chance
#> $chance$headline
#> [1] "The differences between the days of the week could well be chance (p = 0.05)"
#> 
#> $chance$points
#> [1] "A Kruskal-Wallis test asks whether the returns of the days of the week could all come from the same distribution: p = 0.05, so differences as large as these would turn up in about 5% of histories in which they did not matter."
#> [2] "The returns run from 2 Jan 2018 to 5 Nov 2024: 1,786 days, 357 to 358 per group."                                                                                                                                                 
#> [3] "With 5 days of the week to pick from, the best one looks good partly by luck, and a pattern of the past need not hold: markets change, and a pattern that traders know about tends to fade."                                      
#> 
#> 
```
