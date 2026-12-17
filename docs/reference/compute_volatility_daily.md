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
utils::tail(golemstockindices:::compute_volatility_daily(analysis = analysis), 10)
#>            date    close volume  return_pct volume_ratio volatility_month garch_sigma     garch_z garch_var forecast_sigma forecast_low forecast_low_50 forecast_median forecast_high_50 forecast_high
#> 1069 2026-12-11 118.0696  1e+06 -0.78139910            1         19.80932    1.061253 -0.74519481  1.724194             NA           NA              NA              NA               NA            NA
#> 1070 2026-12-14 118.2984  1e+06  0.19375959            1         19.72150    1.061255  0.17639501  1.724198             NA           NA              NA              NA               NA            NA
#> 1071 2026-12-15 119.3506  1e+06  0.88945154            1         19.98863    1.061257  0.82840216  1.724200             NA           NA              NA              NA               NA            NA
#> 1072 2026-12-16 118.4115  1e+06 -0.78685112            1         20.14595    1.061259 -0.75036812  1.724205             NA           NA              NA              NA               NA            NA
#> 1073 2026-12-17 118.3007  1e+06 -0.09355897            1         20.10750    1.061262 -0.09420368  1.724209             NA           NA              NA              NA               NA            NA
#> 1074 2026-12-18       NA     NA          NA           NA               NA          NA          NA        NA       1.061263     115.8728        117.4644        118.3082         119.1581      120.7949
#> 1075 2026-12-21       NA     NA          NA           NA               NA          NA          NA        NA       1.061266     114.8874        117.1256        118.3129         119.5220      121.8449
#> 1076 2026-12-22       NA     NA          NA           NA               NA          NA          NA        NA       1.061270     114.1366        116.8674        118.3277         119.7858      122.6757
#> 1077 2026-12-23       NA     NA          NA           NA               NA          NA          NA        NA       1.061273     113.4998        116.6662        118.3280         120.0283      123.3286
#> 1078 2026-12-24       NA     NA          NA           NA               NA          NA          NA        NA       1.061276     112.9570        116.4875        118.3569         120.2371      123.9754
```
