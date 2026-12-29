# Analyze the volatility of an index

Analyzes whether the recent volatility of an index is normal, from its
daily log returns.

## Usage

``` r
compute_volatility_analysis(
  history,
  month_days = 21,
  recent_days = 2,
  garch_years = 4,
  forecast_days = 5,
  level = 0.95,
  volume_days = 21
)
```

## Arguments

- history:

  price history of one index from
  [`get_history()`](https://sedzinfo.github.io/golemstockindices/reference/get_history.md),
  sorted by date; the comparisons use the whole history, so pass all of
  it

- month_days:

  trading days of the volatility window, the "month": 21, or for example
  5 for the last week or 63 for the last quarter

- recent_days:

  trading days in the recent move, such as 1 for the last day alone

- garch_years:

  years of history to fit the GARCH model to

- forecast_days:

  trading days to forecast, the weekdays after the last day

- level:

  probability of the forecast ranges, and of the value at risk: 0.95 is
  the 95% range and the worst 5% of days

- volume_days:

  trading days before each day whose median volume the day's volume is
  compared with

## Value

`NULL` when the history is not longer than a year and the longer of
`month_days` and `recent_days`, or the price did not move at all in the
year before the month or the last days, otherwise a list with

- `index`, `first_date` and `last_date`;

- `month`: `from`, the first day of the window; `return_pct` and
  `return_percentile`; `volatility` (annualized, in percent),
  `volatility_year_before`, `volatility_median` and
  `volatility_percentile`; `level` ("normal", "elevated", "high" or
  "extreme"); `variance_ratio` against the year before, with the
  p-values `p_f` (F test) and `p_fligner` (Fligner-Killeen test);
  `biggest_date`, `biggest_pct` and `biggest_sigma`, the largest daily
  move in standard deviations of the year before, and
  `biggest_per_year`, how many days a year move that far;

- `recent`: `from`; `return_pct`, `percentile` and `per_year`; `z` and
  `z_per_year`, the move in standard deviations of the year before;
  `garch_z` and `one_in_days`, the move against the volatility the model
  expected, and how many trading days it takes to see one that large;
  `days`, a data frame with a row per day (`date`, `return_pct`,
  `garch_z`, `one_in_days`, `volume`, `volume_ratio` and
  `volume_one_in_days`, `NA` where not available);

- `garch`: the fitted model from
  [`compute_garch_fit()`](https://sedzinfo.github.io/golemstockindices/reference/compute_garch_fit.md),
  or `NULL` when it could not be fitted or there are fewer than 500 days
  before the last days;

- `forecast`: `NULL` without a model, otherwise a list with `days`, a
  data frame with a row per day ahead: its `date`, `sigma` (the daily
  standard deviation the model expects, in percent) and the closes
  `low`, `low_50`, `median`, `high_50` and `high` of the ranges (see
  [`compute_garch_forecast()`](https://sedzinfo.github.io/golemstockindices/reference/compute_garch_forecast.md));
  `sigma` and `sigma_long_run`, the daily standard deviation expected
  for the next day and in the long run; `half_life`, the days for the
  volatility to get halfway back to the long run; `var` and `es`, the
  value at risk and expected shortfall of the next day; and `backtest`,
  the `days`, `exceedances` and `p_value` of the Kupiec test;

- `history_risk`: `var` and `es` of the daily returns of the last
  `days` (252) trading days, in percent;

- `series`: a data frame with a row per day and the columns `date`,
  `close`, `volume`, `return_pct`, `volume_ratio` (see
  [`compute_volume_ratio()`](https://sedzinfo.github.io/golemstockindices/reference/compute_volume_ratio.md)),
  `volatility_month` (of the `month_days` days up to the day,
  annualized, in percent), `garch_sigma` (the daily standard deviation
  the model expected, in percent), `garch_z` (the day's move in those
  standard deviations) and `garch_var` (the model's value at risk for
  the day, in percent);

- `settings`: `month_days`, `recent_days`, `garch_years`,
  `forecast_days`, `level` and `volume_days`

## Details

The daily log returns are \\r_t = \ln (C_t / C\_{t-1})\\, from the close
\\C_t\\ of one trading day to the next. All the windows count trading
days, and a year is 252 of them. With \\m\\ the `month_days`, \\k\\ the
`recent_days`, \\s_m\\ the standard deviation (divisor \\m - 1\\) of the
last \\m\\ returns and \\\text{pct}(x) = 100 (e^x - 1)\\:

**The last month** (`month_days` trading days, 21 by default): its
volatility against the year before it and against every past period of
the same length; an F test of whether its variance is larger than the
year before, and the Fligner-Killeen test, which is robust to a few
extreme days, of whether it differs; its largest daily move, in standard
deviations of the year before; and its return against every past period
of the same length. \$\$\text{volatility} = 100 \sqrt{252} \\ s_m,
\qquad \text{return} = \text{pct} \left( \sum\_{t \in \text{last } m}
r_t \right), \qquad \text{variance ratio} = \frac{s_m^2}{s\_{\text{year
before}}^2}\$\$ The percentiles are \\100 \cdot \mathrm{mean}(x_s \le
x_T)\\, over all the windows \\s\\ of the history, with \\x_T\\ the
value of the last one. The largest move is \\\max \|r_t\| /
s\_{\text{year before}}\\ over the last month, and `biggest_per_year` is
\\252 \cdot \mathrm{mean}(\|r_t\| / s\_{t-1} \ge \text{biggest sigma})\\
over all the days of the history, with \\s\_{t-1}\\ the standard
deviation of the 252 returns up to the day before.

**The last days** (`recent_days` days): their return against every past
period of as many days; the same, in standard deviations of the year
before; a GARCH(1,1) model with Student-t errors (see
[`compute_garch_fit()`](https://sedzinfo.github.io/golemstockindices/reference/compute_garch_fit.md)),
fitted to the `garch_years` years before them, which judges each day
against the volatility the model expected for it given the days before;
and each day's volume against the `volume_days` days before it (see
[`compute_volume_ratio()`](https://sedzinfo.github.io/golemstockindices/reference/compute_volume_ratio.md)),
judged by how often the index's volume was as far from usual. The move
in standard deviations is \$\$z = \frac{\sum\_{t \in \text{last } k}
r_t}{s\_{252} \sqrt{k}}\$\$ with \\s\_{252}\\ the standard deviation of
the 252 returns before the \\k\\ days. `per_year` is 252 times the share
of the windows of \\k\\ days whose return was at least as far from 0 in
the same direction, and `z_per_year` the same for \\z\\. With the model,
the move is \$\$z^{\text{garch}} = \frac{\sum \varepsilon_t}{\sqrt{\sum
\sigma_t^2}}, \qquad \text{one in days} =
\frac{1}{P(z^{\text{garch}})}\$\$ over the last \\k\\ days, with \\P\\
from
[`compute_tail_probability()`](https://sedzinfo.github.io/golemstockindices/reference/compute_tail_probability.md).

**The next days** (`forecast_days` days): the same model, with its
variance brought up to the last day, forecasts the volatility and the
range of the price (see
[`compute_garch_forecast()`](https://sedzinfo.github.io/golemstockindices/reference/compute_garch_forecast.md)),
and gives the value at risk and the expected shortfall of the next day
(see
[`compute_garch_risk()`](https://sedzinfo.github.io/golemstockindices/reference/compute_garch_risk.md)).
The closes of the ranges are \\C_T \\ e^{R/100}\\ for a log return \\R\\
in percent. The half-life and the long-run volatility of the model are
\$\$\text{half-life} = \frac{\ln 0.5}{\ln (\alpha + \beta)}, \qquad
\sigma\_{\text{long run}} = \sqrt{\frac{\omega}{1 - \alpha - \beta}}\$\$
A Kupiec test (see
[`compute_kupiec_test()`](https://sedzinfo.github.io/golemstockindices/reference/compute_kupiec_test.md))
checks how often the model's value at risk was exceeded over the last
year. The value at risk and expected shortfall of the last year's daily
returns are given without the model too: with \\x = \text{pct}(r)\\ of
the last 252 days and \\c\\ the \\(1 - L)\\ quantile of \\x\\, for the
`level` \\L\\, \\\mathrm{VaR} = -c\\ and \\\mathrm{ES} =
-\mathrm{mean}(x \mid x \le c)\\.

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
analysis$month$level
#> [1] "high"
analysis$recent$days
#>         date return_pct    garch_z one_in_days volume volume_ratio volume_one_in_days
#> 1 2026-12-28  0.8894515  0.8284266    4.908859  1e+06            1                  1
#> 2 2026-12-29 -0.7868511 -0.7500824    4.413036  1e+06            1                  1
analysis$forecast$days
#>         date    sigma      low   low_50   median  high_50     high
#> 1 2026-12-30 1.061437 115.9807 117.5741 118.4188 119.2697 120.9082
#> 2 2026-12-31 1.061441 114.9931 117.2290 118.4167 119.6287 121.9742
#> 3 2027-01-01 1.061444 114.2136 116.9733 118.4265 119.9083 122.7748
#> 4 2027-01-04 1.061447 113.6014 116.7671 118.4428 120.1194 123.5131
#> 5 2027-01-05 1.061450 113.0990 116.5978 118.4528 120.3215 124.0914
generate_volatility_text(analysis = analysis)
#> $month
#> $month$headline
#> [1] "Volatility of the last 21 trading days: high"
#> 
#> $month$points
#> [1] "20.1% a year, against 16.6% in the year before and a median of 16.2% for all 21-day periods since 2022: the 93rd percentile."            
#> [2] "No significant difference from the year before (variance ratio 1.47, p = 0.091 and 0.2)."                                                
#> [3] "The largest day, 3 Dec (+2.46%), was 2.3 standard deviations of the year before: common, as days that large come about 4.9 times a year."
#> [4] "The return of the 21 trading days, −1.8%, is in the 31st percentile of all 21-day periods: an ordinary month."                           
#> 
#> 
#> $recent
#> $recent$headline
#> [1] "Last 2 trading days: +0.1% together, a normal rise"
#> 
#> $recent$points
#> [1] "Day by day: 28 Dec +0.89%, 29 Dec −0.79%."                                                                                                                                                                             
#> [2] "Since 2022, 2-day moves this large came about 122 times a year (the 52nd percentile)."                                                                                                                                 
#> [3] "Against the volatility of the year before, the move is +0.1 standard deviations, which came about 123 times a year."                                                                                                   
#> [4] "A GARCH model fitted to the 4 years before saw +0.8 and −0.8 standard deviations (+0.1 together), given the volatility it expected: about 1 in 2 trading days. The days went opposite ways, so they partly cancel out."
#> [5] "The most extreme single day, 28 Dec (+0.89%), was +0.8 standard deviations: a normal rise, about 1 in 5 trading days (about 51 times a year)."                                                                         
#> [6] "Volume: 28 Dec 1.0m shares and 29 Dec 1.0m shares, 1.0 and 1.0 times the median of the 21 trading days before; 28 Dec is normal for the index, as volume that far above its month came about 252 times a year."        
#> 
#> 
#> $forecast
#> $forecast$headline
#> [1] "Expected move on 30 Dec (95% range): −2.1% to +2.1%"
#> 
#> $forecast$points
#> [1] "Over the next 5 trading days, to 5 Jan (95% range): −4.5% to +4.8%, a close between 113.10 and 124.09."                                         
#> [2] "The model expects the volatility on 30 Dec to be close to its long-run level of the last 4 years."                                              
#> [3] "Value at risk: on 1 day in 20, the loss on 30 Dec would exceed 1.7%, and average 2.2% on those days (the 95% VaR and expected shortfall)."      
#> [4] "In the last year, the worst 5% of trading days lost at least 1.7%, and 2.2% on average."                                                        
#> [5] "Check: losses beyond the model's daily VaR came on 13 of the last 252 trading days (5.2%), in line with the 5% expected (Kupiec test p = 0.91)."
#> 
#> 
# the volatility of the last week, and the move of the last day
week <- compute_volatility_analysis(
  history = history,
  month_days = 5,
  recent_days = 1
)
generate_volatility_text(analysis = week)$month$headline
#> [1] "Volatility of the last 5 trading days: normal"
```
