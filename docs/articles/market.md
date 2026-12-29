# The market overview

The Overview and Performance tabs of the [golemstockindices
app](https://sedzinfo-golemstockindices.share.connect.posit.cloud/) show
where every index stands. In R,
[`compute_index_summary()`](https://sedzinfo.github.io/golemstockindices/reference/compute_index_summary.md)
calculates the numbers,
[`generate_overview_table()`](https://sedzinfo.github.io/golemstockindices/reference/generate_overview_table.md)
shows them as a table,
[`plot_performance()`](https://sedzinfo.github.io/golemstockindices/reference/plot_performance.md)
draws them as a chart, and
[`compute_market_status()`](https://sedzinfo.github.io/golemstockindices/reference/compute_market_status.md)
says which exchanges are open.

## Download every index

[`get_indices()`](https://sedzinfo.github.io/golemstockindices/reference/get_indices.md)
lists the indices, and
[`get_history()`](https://sedzinfo.github.io/golemstockindices/reference/get_history.md)
downloads the prices of all of them. Start in 1900 to get all the
history there is, because the highest close is that of the history you
pass:

``` r
library(golemstockindices)
indices <- get_indices()
history <- get_history(labels = indices$label, start_date = as.Date("1900-01-01"))
nrow(indices)
#> [1] 55
```

The first download of all the indices takes a few seconds, as they are
downloaded at the same time. After that they are kept on disk.

## Where every index stands

[`compute_index_summary()`](https://sedzinfo.github.io/golemstockindices/reference/compute_index_summary.md)
gives a row per index with its last close and its change in percent
since the close before, a week, 1, 3, 6 and 9 months, the start of the
year and a year before, and how far it is below its highest close:

``` r
overview_summary <- compute_index_summary(history = history)
columns <- c(
  "label", "date", "close", "day_pct", "ytd_pct", "year_pct",
  "from_high_pct"
)
print(head(overview_summary[, columns]), digits = 3)
#>            label       date close day_pct ytd_pct year_pct from_high_pct
#> 1            AEX 2026-12-28  1144   0.592   20.31    21.58       -0.0559
#> 2 All Ordinaries 2026-12-29  9222   0.556    2.25     2.10       -2.4386
#> 3        ASX 200 2026-12-29  9078   0.566    4.17     4.04       -2.0881
#> 4 Athens General 2026-12-29  2519   1.002   18.78    18.62      -60.3639
#> 5            ATX 2026-12-28  6384   0.674   19.85    21.66       -8.9620
#> 6         BEL 20 2026-12-28  6242   0.102   22.91    23.84       -0.7850
```

With C_T the last close, on day T, and t_k the last day at or before the
reference day of each change (the day before, 7 days before, or 1, 3, 6,
9 and 12 months before T, or, for the year to date, the last close
before 1 January of the year of T), a change is

\Delta_k = \left( \frac{C_T}{C\_{t_k}} - 1 \right) \times 100

and the distance from the highest close of the history is (C_T / \max
C - 1) \times 100 (`from_high_pct`). A change is empty when the history
does not go back far enough. `from_high_pct` is 0 for an index that
closed at its high.

The summary also gives the trend of the last year: `streak`, the run of
rises (positive) or falls (negative) up to the last close, and how far
the last close is from its 200-day average and from its lowest and
highest close of the last 52 weeks. With \mathrm{SMA}\_{200,T} the
average of the last 200 closes, and L and H the lowest and the highest
close after the day a year before T:

\mathrm{from\\average200\\pct} = \left(
\frac{C_T}{\mathrm{SMA}\_{200,T}} - 1 \right) \times 100

`from_low52_pct` is (C_T / L - 1) \times 100 and `from_high52_pct` is
(C_T / H - 1) \times 100:

``` r
trend <- c("label", "streak", "from_average200_pct", "from_low52_pct", "from_high52_pct")
print(head(overview_summary[, trend]), digits = 3)
#>            label streak from_average200_pct from_low52_pct from_high52_pct
#> 1            AEX      7                6.05          20.96         -0.0559
#> 2 All Ordinaries      7                2.28           7.82         -2.4386
#> 3        ASX 200      7                2.73           8.51         -2.0881
#> 4 Athens General      2                1.75          25.51         -8.0143
#> 5            ATX      6                1.23          22.89         -8.9620
#> 6         BEL 20      7                9.82          26.95         -0.7850
```

## Table

[`generate_overview_table()`](https://sedzinfo.github.io/golemstockindices/reference/generate_overview_table.md)
shows the summary as a sortable table, in the order of
[`get_indices()`](https://sedzinfo.github.io/golemstockindices/reference/get_indices.md).
It adds the region and the currency of each index from `indices`, and,
when you pass the history, a small line of its last year. The streak
shows as *3 up*, *2 down* or *flat*. The changes are shaded red for
falls and green for rises, each column on its own scale, and the
distance from the high is red, more strongly the further it is:

``` r
generate_overview_table(summary = overview_summary, indices = indices, history = history)
```

## Performance chart

[`plot_performance()`](https://sedzinfo.github.io/golemstockindices/reference/plot_performance.md)
draws a bar per index with its change over a period, green for rises and
red for falls, the best at the top. The period is one of `"day"`,
`"week"`, `"month"`, `"month3"`, `"month6"`, `"month9"`, `"ytd"` (the
year to date) and `"year"`. The VIX is left out, as its swings of tens
of percent would squeeze the others. Hover over a bar for the numbers:

``` r
plot_performance(summary = overview_summary, indices = indices, period = "ytd")
```

The other periods work the same way:

``` r
plot_performance(summary = overview_summary, indices = indices, period = "year")
plot_performance(summary = overview_summary, indices = indices, period = "month3")
```

To compare the indices in one currency, convert the prices first, as in
[Get
started](https://sedzinfo.github.io/golemstockindices/articles/golemstockindices.md),
and tell
[`plot_performance()`](https://sedzinfo.github.io/golemstockindices/reference/plot_performance.md)
the currency, for the title. This chart is not drawn here, to keep the
page light:

``` r
dollars <- convert_prices(history = history, to = "USD")
plot_performance(
  summary = compute_index_summary(history = dollars), indices = indices,
  period = "ytd", currency = "USD"
)
```

## Which exchanges are open

[`compute_market_status()`](https://sedzinfo.github.io/golemstockindices/reference/compute_market_status.md)
gives a row per exchange, from west to east, with its local time and
whether it is open, at lunch or closed, and when that changes. Without
an argument it judges the present. Here it judges a Monday at 15:00 UTC:

``` r
status <- compute_market_status(now = as.POSIXct("2026-11-09 15:00", tz = "UTC"))
cities <- c("New York", "London", "Frankfurt", "Tokyo")
columns <- c("exchange", "local_time", "state", "text", "hours")
status[status$exchange %in% cities, columns]
#>     exchange local_time  state         text                    hours
#> 3   New York      10:00   open closes 16:00              09:30–16:00
#> 7     London      15:00   open closes 16:30              08:00–16:30
#> 8  Frankfurt      16:00   open closes 17:30              09:00–17:30
#> 33     Tokyo      00:00 closed  opens 09:00 09:00–11:30, 12:30–15:30
```

It knows the regular sessions on weekdays, but not the holidays, so on a
holiday an exchange shows as open. Its `indices` column lists the
indices of each exchange.

## Dark mode and saving

[`plot_performance()`](https://sedzinfo.github.io/golemstockindices/reference/plot_performance.md)
takes `mode = "dark"` for a dark page. The chart is a plotly object and
the table a DT table, so
[`htmlwidgets::saveWidget()`](https://rdrr.io/pkg/htmlwidgets/man/saveWidget.html)
saves either as a web page:

``` r
chart <- plot_performance(summary = overview_summary, indices = indices, period = "ytd", mode = "dark")
htmlwidgets::saveWidget(chart, "performance.html")
htmlwidgets::saveWidget(
  generate_overview_table(summary = overview_summary, indices = indices, history = history),
  "overview.html"
)
```
