# Get started

The charts of the [golemstockindices
app](https://sedzinfo-golemstockindices.share.connect.posit.cloud/) are
also R functions. Each one takes the prices you download with
[`get_history()`](https://sedzinfo.github.io/golemstockindices/reference/get_history.md)
and returns an interactive [plotly](https://plotly.com/r/) chart. Run it
in the console and the chart opens in the RStudio Viewer or your
browser. In an R Markdown or Quarto document it appears in the page.

This article shows the price charts. [Volatility, drawdowns and
seasonality](https://sedzinfo.github.io/golemstockindices/articles/analyses.md)
shows the charts of the analyses, and [The market
overview](https://sedzinfo.github.io/golemstockindices/articles/market.md)
shows the table and the chart that put all the indices side by side.

## Install and load the package

[`install.packages`](https://rdrr.io/r/utils/install.packages.html)`(``"golemstockindices"``,`` `` repos ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"https://sedzinfo.r-universe.dev"``, ``"https://cloud.r-project.org"``)`` ``)`

[`library`](https://rdrr.io/r/base/library.html)`(`[`golemstockindices`](https://sedzinfo.github.io/golemstockindices/)`)`

The prices need no API key. They come from Yahoo Finance.

## Find an index

Indices are picked by their label, such as `"S&P 500"`.
[`get_indices()`](https://sedzinfo.github.io/golemstockindices/reference/get_indices.md)
lists them, with the `label` of each, its `region`, the `currency` of
the shares in it and its `type`:

`indices`` ``<-`` `[`get_indices`](https://sedzinfo.github.io/golemstockindices/reference/get_indices.md)`(``)`` `[`table`](https://rdrr.io/r/base/table.html)`(``indices``$``region``)`` ``#> `` ``#> Africa Americas Asia-Pacific Europe US `` ``#> 1 3 15 29 7`` `[`head`](https://rdrr.io/r/utils/head.html)`(``indices``[``, `[`c`](https://rdrr.io/r/base/c.html)`(``"label"``, ``"region"``, ``"currency"``, ``"type"``)``]``)`` ``#> label region currency type`` ``#> 1 S&P 500 US USD price`` ``#> 2 Dow Jones US USD price`` ``#> 3 Nasdaq Composite US USD price`` ``#> 4 Nasdaq-100 US USD price`` ``#> 5 NYSE Composite US USD price`` ``#> 6 Russell 2000 US USD price`

The `type` is `"price"` for an index that leaves out the dividends of
its companies, such as the S&P 500, and `"total return"` for one that
reinvests them, such as the DAX. The charts mark the total return
indices (TR). The VIX measures the expected volatility of the S&P 500,
so it has no currency and no type.

## Download the prices

[`get_history()`](https://sedzinfo.github.io/golemstockindices/reference/get_history.md)
downloads the daily prices of one or more indices from a start date on,
a year ago by default. They are in index points, and there is a row per
day on which the exchange traded:

`spx`` ``<-`` `[`get_history`](https://sedzinfo.github.io/golemstockindices/reference/get_history.md)`(``labels ``=`` ``"S&P 500"``, start_date ``=`` `[`as.Date`](https://rdrr.io/r/base/as.Date.html)`(``"1990-01-01"``)``)`` `[`tail`](https://rdrr.io/r/utils/head.html)`(``spx``[``, `[`c`](https://rdrr.io/r/base/c.html)`(``"label"``, ``"timestamp"``, ``"open"``, ``"high"``, ``"low"``, ``"close"``, ``"volume"``)``]``)`` ``#> label timestamp open high low close volume`` ``#> 9300 S&P 500 2026-12-04 7351.69 7372.14 7269.20 7297.07 4973020000`` ``#> 9301 S&P 500 2026-12-07 7259.10 7265.63 7200.67 7222.54 5126310000`` ``#> 9302 S&P 500 2026-12-08 7235.29 7270.10 7204.89 7257.08 4994790000`` ``#> 9303 S&P 500 2026-12-09 7239.39 7287.51 7157.31 7258.07 5412050000`` ``#> 9304 S&P 500 2026-12-10 7206.08 7266.13 7038.67 7046.57 5421020000`` ``#> 9305 S&P 500 2026-12-11 7035.73 7124.74 7029.13 7066.17 6409710000`

Each index’s prices are kept on disk between R sessions. Once they are
more than an hour old, only the last two weeks are downloaded again, so
later calls are fast. The history of the S&P 500 goes back to 1927. This
article starts at 1990, to keep the page light.

## Candlestick chart

[`plot_timeseries()`](https://sedzinfo.github.io/golemstockindices/reference/plot_timeseries.md)
draws the daily open, high, low and close prices of one index as
candles, with a line through the close and its 50- and 200-day moving
averages. The smaller charts underneath show the trading volume and the
drawdown: how far the price is below its all-time high so far.

[`plot_timeseries`](https://sedzinfo.github.io/golemstockindices/reference/plot_timeseries.md)`(``history ``=`` ``spx``)`

Zoom with the range buttons (1 year, 6 months, 7 days, …) or the slider
under the chart. The Linear and Log buttons switch the axis of the
prices, and a click on a legend entry hides or shows that line.

The averages and the drawdown are calculated over the history you pass.
Pass all of it and zoom on the chart, rather than downloading a shorter
history. A history that starts in 1990 has no 200-day average before its
200th day, and its drawdown is measured from the highest close since
1990.

Choose other moving averages with `averages`, or none with
`averages = NULL`. Leave out the drawdown chart with
`show_drawdown = FALSE`. A chart of a long history is large, so this one
is not drawn here, to keep the page light:

[`plot_timeseries`](https://sedzinfo.github.io/golemstockindices/reference/plot_timeseries.md)`(``history ``=`` ``spx``, averages ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``20``, ``100``)``, show_drawdown ``=`` ``FALSE``)`

`bollinger = TRUE` adds the Bollinger bands around the prices: the
20-day average and two standard deviations of the last 20 closes above
and below it. `show_rsi = TRUE` adds a panel under the prices with the
14-day relative strength index, from 0 to 100, with dashed lines at 30
and 70:

[`plot_timeseries`](https://sedzinfo.github.io/golemstockindices/reference/plot_timeseries.md)`(``history ``=`` ``spx``, bollinger ``=`` ``TRUE``, show_rsi ``=`` ``TRUE``)`

[`bollinger_bands()`](https://sedzinfo.github.io/golemstockindices/reference/bollinger_bands.md)
and
[`rsi()`](https://sedzinfo.github.io/golemstockindices/reference/rsi.md)
calculate them, for your own charts or tables:

`indicators`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`` `` date ``=`` ``spx``$``timestamp``, close ``=`` ``spx``$``close``,`` `` `[`bollinger_bands`](https://sedzinfo.github.io/golemstockindices/reference/bollinger_bands.md)`(``close ``=`` ``spx``$``close``)``, rsi ``=`` `[`rsi`](https://sedzinfo.github.io/golemstockindices/reference/rsi.md)`(``close ``=`` ``spx``$``close``)`` ``)`` `[`tail`](https://rdrr.io/r/utils/head.html)`(``indicators``, ``3``)`` ``#> date close middle upper lower rsi`` ``#> 9303 2026-12-09 7258.07 7322.494 7638.814 7006.174 43.64268`` ``#> 9304 2026-12-10 7046.57 7293.854 7601.060 6986.647 35.54976`` ``#> 9305 2026-12-11 7066.17 7267.542 7557.626 6977.458 36.72084`

## Compare indices

To compare several indices, download them together and pass them through
[`normalize_prices()`](https://sedzinfo.github.io/golemstockindices/reference/normalize_prices.md).
It starts every index at 100 on the first date on which all of them have
data, so 150 means the price rose by half since that date:

`history`` ``<-`` `[`get_history`](https://sedzinfo.github.io/golemstockindices/reference/get_history.md)`(``labels ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"S&P 500"``, ``"Euro Stoxx 50"``, ``"Nikkei 225"``)``)`` ``prices`` ``<-`` `[`normalize_prices`](https://sedzinfo.github.io/golemstockindices/reference/normalize_prices.md)`(``history ``=`` ``history``)`` `[`tail`](https://rdrr.io/r/utils/head.html)`(``prices``[``, `[`c`](https://rdrr.io/r/base/c.html)`(``"label"``, ``"timestamp"``, ``"close"``, ``"index"``)``]``)`` ``#> label timestamp close index`` ``#> 738 S&P 500 2026-12-04 7297.07 106.8790`` ``#> 739 S&P 500 2026-12-07 7222.54 105.7874`` ``#> 740 S&P 500 2026-12-08 7257.08 106.2933`` ``#> 741 S&P 500 2026-12-09 7258.07 106.3078`` ``#> 742 S&P 500 2026-12-10 7046.57 103.2100`` ``#> 743 S&P 500 2026-12-11 7066.17 103.4971`` `[`plot_compare`](https://sedzinfo.github.io/golemstockindices/reference/plot_compare.md)`(``prices ``=`` ``prices``)`

The Linear and Log buttons switch the vertical axis. On the log axis
equal distances are equal percentages. The history is the last year,
because that is what
[`get_history()`](https://sedzinfo.github.io/golemstockindices/reference/get_history.md)
downloads when it has no start date.

To see how the indices did against one of them, pass the normalized
prices to
[`relative_prices()`](https://sedzinfo.github.io/golemstockindices/reference/relative_prices.md)
with the label of that index, the base. Each of the other lines is then
its ratio to the base, 100 at the start: above 100 the index did better
than the base since then, below it worse. Tell
[`plot_compare()`](https://sedzinfo.github.io/golemstockindices/reference/plot_compare.md)
the base, for the title and a dashed line at 100:

[`plot_compare`](https://sedzinfo.github.io/golemstockindices/reference/plot_compare.md)`(``prices ``=`` `[`relative_prices`](https://sedzinfo.github.io/golemstockindices/reference/relative_prices.md)`(``prices ``=`` ``prices``, base ``=`` ``"S&P 500"``)``, base ``=`` ``"S&P 500"``)`

## Currency conversion

Each index is in the money of its shares, so a chart of indices from
several countries mixes currencies.
[`convert_prices()`](https://sedzinfo.github.io/golemstockindices/reference/convert_prices.md)
converts the prices to US dollars (`"USD"`) or euros (`"EUR"`);
`"local"`, the default, leaves them as they are. It multiplies each
price by the exchange rate of its day, from Yahoo Finance. Volumes and
the VIX are left as they are.

Pass the converted history to
[`normalize_prices()`](https://sedzinfo.github.io/golemstockindices/reference/normalize_prices.md)
and tell
[`plot_compare()`](https://sedzinfo.github.io/golemstockindices/reference/plot_compare.md)
the currency, for the title:

`euros`` ``<-`` `[`convert_prices`](https://sedzinfo.github.io/golemstockindices/reference/convert_prices.md)`(``history ``=`` ``history``, to ``=`` ``"EUR"``)`` `[`plot_compare`](https://sedzinfo.github.io/golemstockindices/reference/plot_compare.md)`(``prices ``=`` `[`normalize_prices`](https://sedzinfo.github.io/golemstockindices/reference/normalize_prices.md)`(``history ``=`` ``euros``)``, currency ``=`` ``"EUR"``)`

The daily rates are not taken at the close of each exchange, so the
change of a single day mixes in a few hours of the moves of the
currency. Over weeks and months this matters little.

## Monthly returns

[`monthly_returns()`](https://sedzinfo.github.io/golemstockindices/reference/monthly_returns.md)
turns an index’s prices into a matrix of returns in percent, with a row
per year and a column per month.
[`plot_returns_calendar()`](https://sedzinfo.github.io/golemstockindices/reference/plot_returns_calendar.md)
draws it as a heatmap, from red for falls to green for rises:

`returns`` ``<-`` `[`monthly_returns`](https://sedzinfo.github.io/golemstockindices/reference/monthly_returns.md)`(``history ``=`` ``spx``)`` `[`tail`](https://rdrr.io/r/utils/head.html)`(``returns``, ``3``)`` ``#> Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec`` ``#> 2024 1.59 5.17 3.10 -4.16 4.80 3.47 1.13 2.28 2.02 -0.99 5.73 -2.50`` ``#> 2025 2.70 -1.42 -5.75 -0.76 6.15 4.96 2.17 1.91 3.53 2.27 0.13 -0.05`` ``#> 2026 1.37 -0.87 -5.09 10.42 5.15 -1.06 -0.13 2.62 -0.45 -0.93 -3.10 -3.79`` `[`plot_returns_calendar`](https://sedzinfo.github.io/golemstockindices/reference/plot_returns_calendar.md)`(``calendar ``=`` ``returns``, label ``=`` ``"S&P 500"``)`

Each month’s return is its last close relative to the last close of the
month before. The first month and the months still to come are empty.

## Dark mode

Every chart function has a `mode` argument. `mode = "dark"` uses light
text and grid lines on a transparent background, for a page with a dark
background. On this page, which is light, its text would not show, so
the code is not run here:

[`plot_timeseries`](https://sedzinfo.github.io/golemstockindices/reference/plot_timeseries.md)`(``history ``=`` ``spx``, mode ``=`` ``"dark"``)`

## Save or change a chart

The charts are plotly objects, so the functions of the plotly and
htmlwidgets packages work on them. To save a chart as a web page that
opens in any browser:

`chart`` ``<-`` `[`plot_compare`](https://sedzinfo.github.io/golemstockindices/reference/plot_compare.md)`(``prices ``=`` ``prices``)`` ``htmlwidgets``::`[`saveWidget`](https://rdrr.io/pkg/htmlwidgets/man/saveWidget.html)`(``chart``, ``"compare.html"``)`

To change the layout, for example to add a title:

`plotly``::``layout``(``chart``,`` `` title ``=`` ``"The S&P 500, the Euro Stoxx 50 and the Nikkei 225 over the last year"`` ``)`
