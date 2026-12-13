# The market overview

The Overview and Performance tabs of the [golemstockindices
app](https://sedzinfo-golemstockindices.share.connect.posit.cloud/) show
where every index stands. In R,
[`index_summary()`](https://sedzinfo.github.io/golemstockindices/reference/index_summary.md)
calculates the numbers,
[`overview_table()`](https://sedzinfo.github.io/golemstockindices/reference/overview_table.md)
shows them as a table,
[`plot_performance()`](https://sedzinfo.github.io/golemstockindices/reference/plot_performance.md)
draws them as a chart, and
[`market_status()`](https://sedzinfo.github.io/golemstockindices/reference/market_status.md)
says which exchanges are open.

## Download every index

[`get_indices()`](https://sedzinfo.github.io/golemstockindices/reference/get_indices.md)
lists the indices, and
[`get_history()`](https://sedzinfo.github.io/golemstockindices/reference/get_history.md)
downloads the prices of all of them. Start in 1900 to get all the
history there is, because the highest close is that of the history you
pass:

[`library`](https://rdrr.io/r/base/library.html)`(`[`golemstockindices`](https://sedzinfo.github.io/golemstockindices/)`)`` ``indices`` ``<-`` `[`get_indices`](https://sedzinfo.github.io/golemstockindices/reference/get_indices.md)`(``)`` ``history`` ``<-`` `[`get_history`](https://sedzinfo.github.io/golemstockindices/reference/get_history.md)`(``labels ``=`` ``indices``$``label``, start_date ``=`` `[`as.Date`](https://rdrr.io/r/base/as.Date.html)`(``"1900-01-01"``)``)`` `[`nrow`](https://rdrr.io/r/base/nrow.html)`(``indices``)`` ``#> [1] 55`

The first download of all the indices takes a few seconds, as they are
downloaded at the same time. After that they are kept on disk.

## Where every index stands

[`index_summary()`](https://sedzinfo.github.io/golemstockindices/reference/index_summary.md)
gives a row per index with its last close and its change in percent
since the close before, a week, 1, 3, 6 and 9 months, the start of the
year and a year before, and how far it is below its highest close:

`summary`` ``<-`` `[`index_summary`](https://sedzinfo.github.io/golemstockindices/reference/index_summary.md)`(``history ``=`` ``history``)`` ``columns`` ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(`` `` ``"label"``, ``"date"``, ``"close"``, ``"day_pct"``, ``"ytd_pct"``, ``"year_pct"``,`` `` ``"from_high_pct"`` ``)`` `[`print`](https://rdrr.io/r/base/print.html)`(`[`head`](https://rdrr.io/r/utils/head.html)`(``summary``[``, ``columns``]``)``, digits ``=`` ``3``)`` ``#> label date close day_pct ytd_pct year_pct from_high_pct`` ``#> 1 AEX 2026-12-11 1102 -0.614 15.840 16.36 -3.77`` ``#> 2 All Ordinaries 2026-12-11 8986 -2.423 -0.363 1.22 -4.93`` ``#> 3 ASX 200 2026-12-11 8875 -2.437 1.842 3.29 -4.28`` ``#> 4 Athens General 2026-12-11 2540 -2.776 19.755 20.60 -60.04`` ``#> 5 ATX 2026-12-11 6198 -2.507 16.375 19.82 -11.60`` ``#> 6 BEL 20 2026-12-11 6169 -0.345 21.478 23.37 -1.94`

A change is empty when the history does not go back far enough.
`from_high_pct` is 0 for an index that closed at its high.

The summary also gives the trend of the last year: `streak`, the run of
rises (positive) or falls (negative) up to the last close, and how far
the last close is from its 200-day average and from its lowest and
highest close of the last 52 weeks:

`trend`` ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(``"label"``, ``"streak"``, ``"from_average200_pct"``, ``"from_low52_pct"``, ``"from_high52_pct"``)`` `[`print`](https://rdrr.io/r/base/print.html)`(`[`head`](https://rdrr.io/r/utils/head.html)`(``summary``[``, ``trend``]``)``, digits ``=`` ``3``)`` ``#> label streak from_average200_pct from_low52_pct from_high52_pct`` ``#> 1 AEX -4 2.669 18.54 -3.77`` ``#> 2 All Ordinaries -1 -0.292 5.07 -4.93`` ``#> 3 ASX 200 -1 0.527 6.08 -4.28`` ``#> 4 Athens General -1 3.168 26.54 -7.26`` ``#> 5 ATX -2 -1.132 21.46 -11.60`` ``#> 6 BEL 20 -2 9.439 25.47 -1.94`

## Table

[`overview_table()`](https://sedzinfo.github.io/golemstockindices/reference/overview_table.md)
shows the summary as a sortable table, in the order of
[`get_indices()`](https://sedzinfo.github.io/golemstockindices/reference/get_indices.md).
It adds the region and the currency of each index from `indices`, and,
when you pass the history, a small line of its last year. The streak
shows as *3 up*, *2 down* or *flat*. The changes are shaded red for
falls and green for rises, each column on its own scale, and the
distance from the high is red, more strongly the further it is:

[`overview_table`](https://sedzinfo.github.io/golemstockindices/reference/overview_table.md)`(``summary ``=`` ``summary``, indices ``=`` ``indices``, history ``=`` ``history``)`

## Performance chart

[`plot_performance()`](https://sedzinfo.github.io/golemstockindices/reference/plot_performance.md)
draws a bar per index with its change over a period, green for rises and
red for falls, the best at the top. The period is one of `"day"`,
`"week"`, `"month"`, `"month3"`, `"month6"`, `"month9"`, `"ytd"` (the
year to date) and `"year"`. The VIX is left out, as its swings of tens
of percent would squeeze the others. Hover over a bar for the numbers:

[`plot_performance`](https://sedzinfo.github.io/golemstockindices/reference/plot_performance.md)`(``summary ``=`` ``summary``, indices ``=`` ``indices``, period ``=`` ``"ytd"``)`

The other periods work the same way:

[`plot_performance`](https://sedzinfo.github.io/golemstockindices/reference/plot_performance.md)`(``summary ``=`` ``summary``, indices ``=`` ``indices``, period ``=`` ``"year"``)`` `[`plot_performance`](https://sedzinfo.github.io/golemstockindices/reference/plot_performance.md)`(``summary ``=`` ``summary``, indices ``=`` ``indices``, period ``=`` ``"month3"``)`

To compare the indices in one currency, convert the prices first, as in
[Get
started](https://sedzinfo.github.io/golemstockindices/articles/golemstockindices.md),
and tell
[`plot_performance()`](https://sedzinfo.github.io/golemstockindices/reference/plot_performance.md)
the currency, for the title. This chart is not drawn here, to keep the
page light:

`dollars`` ``<-`` `[`convert_prices`](https://sedzinfo.github.io/golemstockindices/reference/convert_prices.md)`(``history ``=`` ``history``, to ``=`` ``"USD"``)`` `[`plot_performance`](https://sedzinfo.github.io/golemstockindices/reference/plot_performance.md)`(`` `` summary ``=`` `[`index_summary`](https://sedzinfo.github.io/golemstockindices/reference/index_summary.md)`(``history ``=`` ``dollars``)``, indices ``=`` ``indices``,`` `` period ``=`` ``"ytd"``, currency ``=`` ``"USD"`` ``)`

## Which exchanges are open

[`market_status()`](https://sedzinfo.github.io/golemstockindices/reference/market_status.md)
gives a row per exchange, from west to east, with its local time and
whether it is open, at lunch or closed, and when that changes. Without
an argument it judges the present. Here it judges a Monday at 15:00 UTC:

`status`` ``<-`` `[`market_status`](https://sedzinfo.github.io/golemstockindices/reference/market_status.md)`(``now ``=`` `[`as.POSIXct`](https://rdrr.io/r/base/as.POSIXlt.html)`(``"2026-11-09 15:00"``, tz ``=`` ``"UTC"``)``)`` ``cities`` ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(``"New York"``, ``"London"``, ``"Frankfurt"``, ``"Tokyo"``)`` ``columns`` ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(``"exchange"``, ``"local_time"``, ``"state"``, ``"text"``, ``"hours"``)`` ``status``[``status``$``exchange`` `[`%in%`](https://rdrr.io/r/base/match.html)` ``cities``, ``columns``]`` ``#> exchange local_time state text hours`` ``#> 3 New York 10:00 open closes 16:00 09:30–16:00`` ``#> 7 London 15:00 open closes 16:30 08:00–16:30`` ``#> 8 Frankfurt 16:00 open closes 17:30 09:00–17:30`` ``#> 33 Tokyo 00:00 closed opens 09:00 09:00–11:30, 12:30–15:30`

It knows the regular sessions on weekdays, but not the holidays, so on a
holiday an exchange shows as open. Its `indices` column lists the
indices of each exchange.

## Dark mode and saving

[`plot_performance()`](https://sedzinfo.github.io/golemstockindices/reference/plot_performance.md)
takes `mode = "dark"` for a dark page. The chart is a plotly object and
the table a DT table, so
[`htmlwidgets::saveWidget()`](https://rdrr.io/pkg/htmlwidgets/man/saveWidget.html)
saves either as a web page:

`chart`` ``<-`` `[`plot_performance`](https://sedzinfo.github.io/golemstockindices/reference/plot_performance.md)`(``summary ``=`` ``summary``, indices ``=`` ``indices``, period ``=`` ``"ytd"``, mode ``=`` ``"dark"``)`` ``htmlwidgets``::`[`saveWidget`](https://rdrr.io/pkg/htmlwidgets/man/saveWidget.html)`(``chart``, ``"performance.html"``)`` ``htmlwidgets``::`[`saveWidget`](https://rdrr.io/pkg/htmlwidgets/man/saveWidget.html)`(`` `` `[`overview_table`](https://sedzinfo.github.io/golemstockindices/reference/overview_table.md)`(``summary ``=`` ``summary``, indices ``=`` ``indices``, history ``=`` ``history``)``,`` `` ``"overview.html"`` ``)`
