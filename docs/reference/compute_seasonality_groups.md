# Compute the groups of a seasonality analysis as one table

Computes the groups of an analysis as the table behind the CSV button of
the Seasonality tab.

## Usage

``` r
compute_seasonality_groups(analysis)
```

## Arguments

- analysis:

  result of
  [`compute_seasonality_analysis()`](https://sedzinfo.github.io/golemstockindices/reference/compute_seasonality_analysis.md)

## Value

the `groups` of the analysis, with the period in front and the group
column named after the period, such as `month`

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
golemstockindices:::compute_seasonality_groups(analysis = analysis)
#>    month returns   mean_pct median_pct   up_pct  best_pct  worst_pct
#> 1    Jan       6  0.8596173  1.1528875 66.66667  4.379040  -3.724482
#> 2    Feb       7 -1.9642148 -1.9944501 28.57143  4.341243  -5.978319
#> 3    Mar       7  2.1773751  5.6474091 71.42857  8.072319 -11.420921
#> 4    Apr       7 -1.5010353 -0.5421868 42.85714  2.690436  -6.346280
#> 5    May       7  0.2661798  1.6820307 57.14286  5.540236  -6.955510
#> 6    Jun       7 -0.4201573 -2.2573957 42.85714 15.117840  -9.510071
#> 7    Jul       7  0.2128481 -2.4404627 42.85714  7.720453  -8.375828
#> 8    Aug       7  0.9240349  0.1672250 57.14286  8.591063  -4.951897
#> 9    Sep       7 -0.4818390  0.5936925 57.14286  4.599183  -6.871081
#> 10   Oct       7  1.2342345  1.2354123 71.42857  4.918247  -5.479325
#> 11   Nov       6 -0.1593762 -0.1684605 50.00000  6.638951  -5.740030
#> 12   Dec       6  3.5596427  2.4003432 83.33333 14.393888  -3.873274
```
