# Volatility, drawdowns and seasonality

The Volatility, Drawdowns and Seasonality tabs of the [golemstockindices
app](https://sedzinfo-golemstockindices.share.connect.posit.cloud/) work
the same way in R. A `compute_*_analysis()` function does the
calculations, and its result goes to three functions:

- `generate_*_text()` sums it up in sentences, as the app does below its
  charts;
- `plot_*()` draws its chart;
- `generate_*_table()`, for drawdowns and seasonality, shows its numbers
  as a sortable table.

All three analyses compare the present with an index’s past, so pass
them the whole history. [Get
started](https://sedzinfo.github.io/golemstockindices/articles/golemstockindices.md)
shows how to find indices and download their prices. This page uses the
S&P 500 since 1950.

``` r
library(golemstockindices)
spx <- get_history(labels = "S&P 500", start_date = as.Date("1950-01-01"))
```

## Volatility

[`compute_volatility_analysis()`](https://sedzinfo.github.io/golemstockindices/reference/compute_volatility_analysis.md)
asks whether the volatility of the last 21 trading days, and the move of
the last 2 days, are normal for the index. It compares them with the
index’s history and with a GARCH(1,1) model, and forecasts the next 5
trading days. All its windows count trading days, and a year is 252 of
them. It needs more than a year of history.

The return of a day is r_t = \ln(\mathrm{close}\_t /
\mathrm{close}\_{t-1}), and the volatility of n days is
\mathrm{sd}(r\_{t-n+1},\dots,r_t)\sqrt{252}. The GARCH(1,1) model says
that the variance of a day depends on the size of the move before it and
on the variance before it:

\sigma_t^2 = \omega + \alpha\\ e\_{t-1}^2 + \beta\\ \sigma\_{t-1}^2,
\quad e_t = r_t - \mu

``` r
analysis <- compute_volatility_analysis(history = spx)
text <- generate_volatility_text(analysis = analysis)
text$month$headline
#> [1] "Volatility of the last 21 trading days: high"
writeLines(strwrap(paste("-", text$month$points), width = 70, exdent = 2))
#> - 20.0% a year, against 15.0% in the year before and a median of
#>   11.5% for all 21-day periods since 1950: the 87th percentile.
#> - Its variance is 1.8 times that of the year before (F test p =
#>   0.024), but the robust Fligner test finds no difference (p = 0.15):
#>   a few very large days, not a rougher month overall.
#> - The largest day, 17 Dec (+3.19%), was 3.3 standard deviations of
#>   the year before: unusual, as days that large come about 2.4 times a
#>   year.
#> - The return of the 21 trading days, +1.3%, is in the 52nd percentile
#>   of all 21-day periods: an ordinary month.
```

[`generate_volatility_text()`](https://sedzinfo.github.io/golemstockindices/reference/generate_volatility_text.md)
has two more parts, `$recent` for the last 2 days and `$forecast` for
the next 5. Each has a `headline` and `points`, a character vector of
sentences. The numbers behind the sentences are in the analysis, such as
the forecast ranges of the next closes:

``` r
analysis$forecast$days
#>         date    sigma      low   low_50   median  high_50     high
#> 1 2026-12-30 1.039638 7248.929 7356.310 7401.036 7446.034 7556.334
#> 2 2026-12-31 1.033086 7196.902 7343.288 7408.389 7473.836 7625.393
#> 3 2027-01-01 1.026887 7156.711 7335.873 7415.196 7496.318 7681.763
#> 4 2027-01-04 1.021025 7128.189 7331.412 7424.011 7515.723 7730.695
#> 5 2027-01-05 1.015482 7103.991 7328.231 7430.851 7534.605 7777.760
```

[`plot_volatility()`](https://sedzinfo.github.io/golemstockindices/reference/plot_volatility.md)
draws three panels:

- the volatility of every 21-day period of the history, with its median
  and 95th percentile;
- each of the last 63 days, as its move in the standard deviations the
  GARCH model expected;
- the last 21 closes, followed by the forecast.

``` r
plot_volatility(analysis = analysis)
```

[`plot_forecast()`](https://sedzinfo.github.io/golemstockindices/reference/plot_forecast.md)
draws a chart like the lower panel on its own: by default the last 30
closes (`context_days = 30`), then the median close of the next 5
trading days, with the ranges of the middle half and of 95% around it.
The ranges start from the last close. Hover over the median line for the
ranges of a day:

``` r
plot_forecast(analysis = analysis)
```

The GARCH model needs at least 500 days before the last days. Without
one,
[`plot_volatility()`](https://sedzinfo.github.io/golemstockindices/reference/plot_volatility.md)
draws only its upper panel, and
[`plot_forecast()`](https://sedzinfo.github.io/golemstockindices/reference/plot_forecast.md)
stops with an error that says there is no forecast.

The arguments of
[`compute_volatility_analysis()`](https://sedzinfo.github.io/golemstockindices/reference/compute_volatility_analysis.md)
change the periods. For example, `month_days = 5` and `recent_days = 1`
ask about the last week and the last day:

``` r
week <- compute_volatility_analysis(history = spx, month_days = 5, recent_days = 1)
generate_volatility_text(analysis = week)$month$headline
#> [1] "Volatility of the last 5 trading days: normal"
generate_volatility_text(analysis = week)$recent$headline
#> [1] "Last day, 29 Dec: −0.3%, a normal fall"
```

[`plot_volatility()`](https://sedzinfo.github.io/golemstockindices/reference/plot_volatility.md)
takes `days` for the days of the middle panel and `context_days` for the
closes before the forecast, which
[`plot_forecast()`](https://sedzinfo.github.io/golemstockindices/reference/plot_forecast.md)
takes too. The length and the probability of the forecast are set in
[`compute_volatility_analysis()`](https://sedzinfo.github.io/golemstockindices/reference/compute_volatility_analysis.md),
with `forecast_days` and `level`. For example, the next 10 trading days
with 90% ranges, after the last 60 closes:

``` r
ten_days <- compute_volatility_analysis(history = spx, forecast_days = 10, level = 0.9)
plot_forecast(analysis = ten_days, context_days = 60)
```

## Drawdowns

[`compute_drawdown_analysis()`](https://sedzinfo.github.io/golemstockindices/reference/compute_drawdown_analysis.md)
measures how far the index is below its all-time high, and lists its
earlier falls of 20% or more with how long they took to recover. The
fall of a day is its distance below the highest close so far:

\mathrm{fall}\_t = \left(\frac{\mathrm{close}\_t}{\max\_{s \le t}
\mathrm{close}\_s} - 1\right) \times 100

``` r
falls <- compute_drawdown_analysis(history = spx)
now <- generate_drawdown_text(analysis = falls)$now
now$headline
#> [1] "Now: −5.4% from the all-time high, in its 22nd deepest fall"
writeLines(strwrap(paste("-", now$points), width = 70, exdent = 2))
#> - The all-time high: 7,818.93 on 6 Oct 2026, 84 days ago. The lowest
#>   close since: 6,893.46 on 15 Dec 2026, −11.8%.
#> - Back to the high takes a rise of +5.8% from the last close of
#>   7,393.40.
#> - Earlier falls as deep as −11.8% or deeper: 21. They got back to
#>   their high 102 to 2,744 days (median 469) after the peak, and 32 to
#>   2,114 days (median 178) after the trough. This fall has lasted 84
#>   days so far.
```

The falls are in `falls$episodes`, the deepest first. A fall that has
not gotten back to its high yet is marked `ongoing`:

``` r
columns <- c(
  "peak_date", "trough_date", "depth_pct",
  "recovery_date", "days_total", "ongoing"
)
head(falls$episodes[, columns])
#>    peak_date trough_date depth_pct recovery_date days_total ongoing
#> 1 2007-10-09  2009-03-09 -56.77539    2013-03-28       1997   FALSE
#> 2 2000-03-24  2002-10-09 -49.14695    2007-05-30       2623   FALSE
#> 3 1973-01-11  1974-10-03 -48.20359    1980-07-17       2744   FALSE
#> 4 1968-11-29  1970-05-26 -36.06164    1972-03-06       1193   FALSE
#> 5 2020-02-19  2020-03-23 -33.92496    2020-08-18        181   FALSE
#> 6 1987-08-25  1987-12-04 -33.50952    1989-07-26        701   FALSE
```

[`plot_drawdowns()`](https://sedzinfo.github.io/golemstockindices/reference/plot_drawdowns.md)
draws the close on a log scale with the all-time high so far, and under
it the drawdown. The falls are shaded from their peak to their recovery,
the current one in amber, and their troughs are numbered by depth:

``` r
plot_drawdowns(analysis = falls)
```

[`generate_drawdown_table()`](https://sedzinfo.github.io/golemstockindices/reference/generate_drawdown_table.md)
shows the same falls as a sortable table:

``` r
generate_drawdown_table(analysis = falls)
```

To list smaller falls as well, lower `min_depth`, for example
`compute_drawdown_analysis(history = spx, min_depth = 10)`.

## Seasonality

[`compute_seasonality_analysis()`](https://sedzinfo.github.io/golemstockindices/reference/compute_seasonality_analysis.md)
asks whether some periods bring better returns than others. The period
is one of:

- `"day"`, the days of the week;
- `"week"`, the weeks of the year;
- `"month"`, the months;
- `"year"`, the years of the US presidential cycle.

or a calendar effect, its returns against the rest:

- `"turn"`, the turn of the month: the last trading day of a month and
  the first 3 of the next;
- `"holiday"`, the trading days before a holiday;
- `"santa"`, the Santa rally: the last 5 trading days of December and
  the first 2 of January;
- `"half"`, Sell in May: May to October against November to April.

The return of a period is its last close against the last close of the
period before:

r_p = \left(\frac{\mathrm{last\\ close\\ of\\ the\\
period}}{\mathrm{last\\ close\\ of\\ the\\ period\\ before}} - 1\right)
\times 100

A Kruskal-Wallis test then asks whether the differences could be chance.
It ranks all N returns together, and compares the sums of ranks R_i of
the k groups, which have n_i returns each (the formula is without the
correction for tied ranks, which the test also makes):

H = \frac{12}{N(N+1)} \sum\_{i=1}^{k} \frac{R_i^2}{n_i} - 3(N+1)

``` r
months <- compute_seasonality_analysis(history = spx, period = "month")
text <- generate_seasonality_text(analysis = months)
text$groups$headline
#> [1] "Best month: November, mean +1.8%; worst: September, −0.6%"
text$chance$headline
#> [1] "The months differ by more than chance usually gives (p = 0.0054)"
```

The `$points` of each part give the details, such as the p-value of the
test and how many months it compared.

[`plot_seasonality()`](https://sedzinfo.github.io/golemstockindices/reference/plot_seasonality.md)
shows the mean return of each group, with the median as a diamond, and
under it the share of returns above 0. Hover over a bar for all the
numbers of its group:

``` r
plot_seasonality(analysis = months)
```

[`generate_seasonality_table()`](https://sedzinfo.github.io/golemstockindices/reference/generate_seasonality_table.md)
shows the numbers as a table:

``` r
generate_seasonality_table(analysis = months)
```

The other periods work the same way, for example the days of the week:

``` r
plot_seasonality(analysis = compute_seasonality_analysis(history = spx, period = "day"))
```

and the calendar effects, for example the turn of the month, whose two
groups are the days of the turn and the rest of the month:

``` r
turn <- compute_seasonality_analysis(history = spx, period = "turn")
generate_seasonality_text(analysis = turn)$groups$headline
#> [1] "Turn of the month: mean +0.11% a day; rest of the month: +0.02%"
generate_seasonality_text(analysis = turn)$chance$headline
#> [1] "The turn of the month and the rest of the month differ by more than chance usually gives (p < 0.001)"
```

## Dark mode and saving

Like the price charts, every `plot_` function takes `mode = "dark"` for
a dark page. The charts are plotly objects, and the tables are DT
tables, so
[`htmlwidgets::saveWidget()`](https://rdrr.io/pkg/htmlwidgets/man/saveWidget.html)
saves any of them as a web page:

``` r
htmlwidgets::saveWidget(plot_drawdowns(analysis = falls), "drawdowns.html")
htmlwidgets::saveWidget(generate_drawdown_table(analysis = falls), "drawdowns_table.html")
```
