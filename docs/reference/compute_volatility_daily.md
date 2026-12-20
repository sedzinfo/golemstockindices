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
#>            date    close volume return_pct volume_ratio volatility_month garch_sigma    garch_z garch_var forecast_sigma forecast_low forecast_low_50 forecast_median forecast_high_50 forecast_high
#> 1067 2026-12-14 121.1656  1e+06 -0.2387281            1         18.70646    1.058992 -0.2312847  1.720990             NA           NA              NA              NA               NA            NA
#> 1068 2026-12-15 118.9995  1e+06 -1.7877552            1         19.64934    1.058992 -1.7090244  1.720991             NA           NA              NA              NA               NA            NA
#> 1069 2026-12-16 118.0696  1e+06 -0.7813991            1         19.80932    1.058994 -0.7463531  1.720993             NA           NA              NA              NA               NA            NA
#> 1070 2026-12-17 118.2984  1e+06  0.1937596            1         19.72150    1.058994  0.1772031  1.720994             NA           NA              NA              NA               NA            NA
#> 1071 2026-12-18 119.3506  1e+06  0.8894515            1         19.98863    1.058995  0.8306028  1.720995             NA           NA              NA              NA               NA            NA
#> 1072 2026-12-21       NA     NA         NA           NA               NA          NA         NA        NA       1.058996     116.9058        118.5081        119.3577         120.2133      121.8609
#> 1073 2026-12-22       NA     NA         NA           NA               NA          NA         NA        NA       1.058996     115.9207        118.1633        119.3653         120.5772      122.9003
#> 1074 2026-12-23       NA     NA         NA           NA               NA          NA         NA        NA       1.058997     115.1545        117.8978        119.3692         120.8533      123.7159
#> 1075 2026-12-24       NA     NA         NA           NA               NA          NA         NA        NA       1.058998     114.5578        117.6963        119.3771         121.0924      124.4336
#> 1076 2026-12-25       NA     NA         NA           NA               NA          NA         NA        NA       1.058999     114.0052        117.5155        119.3919         121.3086      125.0574
```
