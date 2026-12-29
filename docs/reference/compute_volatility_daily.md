# Compute the daily data of a volatility analysis

Computes the `series` of
[`compute_volatility_analysis()`](https://sedzinfo.github.io/golemstockindices/reference/compute_volatility_analysis.md)
and the days of its forecast in one table, for the CSV button of the
Volatility tab.

## Usage

``` r
compute_volatility_daily(analysis)
```

## Arguments

- analysis:

  result of
  [`compute_volatility_analysis()`](https://sedzinfo.github.io/golemstockindices/reference/compute_volatility_analysis.md)

## Value

data frame with a row per day, sorted by date: the columns of `series`,
and the forecast columns `forecast_sigma`, `forecast_low`,
`forecast_low_50`, `forecast_median`, `forecast_high_50` and
`forecast_high`, which are filled on the days ahead only; without a
forecast, `series` alone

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
analysis <- compute_volatility_analysis(history = history)
utils::tail(
  golemstockindices:::compute_volatility_daily(analysis = analysis),
  10
)
#>            date    close volume return_pct volume_ratio volatility_month garch_sigma    garch_z garch_var forecast_sigma forecast_low forecast_low_50 forecast_median forecast_high_50 forecast_high
#> 1068 2026-12-23 118.9995  1e+06 -1.7877552            1         19.64934    1.061421 -1.7053824  1.724636             NA           NA              NA              NA               NA            NA
#> 1069 2026-12-24 118.0696  1e+06 -0.7813991            1         19.80932    1.061429 -0.7449098  1.724648             NA           NA              NA              NA               NA            NA
#> 1070 2026-12-25 118.2984  1e+06  0.1937596            1         19.72150    1.061431  0.1765274  1.724652             NA           NA              NA              NA               NA            NA
#> 1071 2026-12-28 119.3506  1e+06  0.8894515            1         19.98863    1.061432  0.8284266  1.724654             NA           NA              NA              NA               NA            NA
#> 1072 2026-12-29 118.4115  1e+06 -0.7868511            1         20.14595    1.061435 -0.7500824  1.724658             NA           NA              NA              NA               NA            NA
#> 1073 2026-12-30       NA     NA         NA           NA               NA          NA         NA        NA       1.061437     115.9807        117.5741        118.4188         119.2697      120.9082
#> 1074 2026-12-31       NA     NA         NA           NA               NA          NA         NA        NA       1.061441     114.9931        117.2290        118.4167         119.6287      121.9742
#> 1075 2027-01-01       NA     NA         NA           NA               NA          NA         NA        NA       1.061444     114.2136        116.9733        118.4265         119.9083      122.7748
#> 1076 2027-01-04       NA     NA         NA           NA               NA          NA         NA        NA       1.061447     113.6014        116.7671        118.4428         120.1194      123.5131
#> 1077 2027-01-05       NA     NA         NA           NA               NA          NA         NA        NA       1.061450     113.0990        116.5978        118.4528         120.3215      124.0914
```
