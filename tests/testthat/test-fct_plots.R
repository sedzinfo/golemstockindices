test_that("every plot builds in light and dark mode", {
  alpha <- history[history$label == "Alpha (A)", ]
  for (mode in c("light", "dark")) {
    expect_no_error(plotly::plotly_build(plot_timeseries(alpha, mode)))
    expect_no_error(plotly::plotly_build(plot_compare(compute_normalized_prices(history), mode)))
    expect_no_error(plotly::plotly_build(plot_returns_calendar(compute_monthly_returns(alpha), "Alpha (A)", mode)))
    expect_no_error(plotly::plotly_build(plot_scales(mode)))
  }
})

test_that("the scales example draws the same indices on a linear and a log axis", {
  built <- plotly::plotly_build(plot_scales())$x
  expect_equal(c(built$layout$yaxis$type, built$layout$yaxis2$type), c("linear", "log"))
  expect_length(built$data, 4)
  expect_equal(built$data[[1]]$y, built$data[[3]]$y)
  # both indices end at their growth over 5 years
  expect_equal(c(max(built$data[[1]]$y), max(built$data[[2]]$y)), c(100 * 2^5, 100 * 1.25^5))
})

test_that("the plots default to light mode, and the calendar to a title without an index", {
  alpha <- history[history$label == "Alpha (A)", ]
  compare <- plotly::plotly_build(plot_compare(compute_normalized_prices(history)))$x$layout
  calendar <- plotly::plotly_build(plot_returns_calendar(compute_monthly_returns(alpha)))$x$layout
  expect_equal(compare$font$color, "#212529")
  expect_equal(unname(unlist(calendar$title))[1], "Monthly returns")
})

test_that("plot_timeseries() adds the moving averages and the drawdown, unless asked not to", {
  alpha <- history[history$label == "Alpha (A)", ]
  trace_names <- function(chart) {
    vapply(plotly::plotly_build(chart)$x$data, function(trace) if (is.null(trace$name)) "" else trace$name, "")
  }
  expect_true(all(c("2-day average", "3-day average", "From high") %in% trace_names(plot_timeseries(alpha, averages = 2:3))))
  plain <- trace_names(plot_timeseries(alpha, averages = NULL, show_drawdown = FALSE))
  expect_false(any(grepl("average|From high", plain)))
})

test_that("dark mode dims the grid of every panel and the legend stays centered", {
  alpha <- history[history$label == "Alpha (A)", ]
  layout <- plotly::plotly_build(plot_timeseries(alpha, "dark"))$x$layout
  for (axis in c("xaxis", "yaxis", "yaxis2", "yaxis3")) {
    expect_equal(layout[[axis]]$gridcolor, "rgba(255,255,255,0.1)", label = axis)
  }
  expect_equal(layout$legend$x, 0.5)
})

test_that("the returns calendar has no grid", {
  alpha <- history[history$label == "Alpha (A)", ]
  layout <- plotly::plotly_build(plot_returns_calendar(compute_monthly_returns(alpha), mode = "dark"))$x$layout
  expect_false(layout$xaxis$showgrid)
  expect_false(layout$yaxis$showgrid)
})

test_that("plot_timeseries() refuses a history of several indices", {
  expect_error(plot_timeseries(history), "holds 2 indices")
})

test_that("plot_theme() switches the text color with the mode", {
  point <- plotly::plot_ly(x = 1, y = 1, type = "scatter", mode = "markers")
  layout <- function(mode) plotly::plotly_build(plot_theme(point, mode))$x$layout
  expect_equal(layout("light")$font$color, "#212529")
  expect_equal(layout("dark")$font$color, "#dee2e6")
  # transparent, over white or dark, after which plotly colors its toolbar
  expect_equal(layout("light")$paper_bgcolor, "rgba(255,255,255,0)")
  expect_equal(layout("dark")$paper_bgcolor, "rgba(30,30,30,0)")
})

test_that("plot_timeseries() leaves out the volume panel of an index without volume, such as the VIX", {
  alpha <- history[history$label == "Alpha (A)", ]
  with_volume <- plotly::plotly_build(plot_timeseries(alpha))$x
  alpha$volume <- 0
  without <- plotly::plotly_build(plot_timeseries(alpha))$x
  trace_names <- function(built) vapply(built$data, function(trace) if (is.null(trace$name)) "" else trace$name, "")
  expect_true("Volume" %in% trace_names(with_volume))
  expect_false("Volume" %in% trace_names(without))
  expect_null(without$layout$yaxis3)
  expect_equal(unname(unlist(with_volume$layout$yaxis$title))[1], "Points")
})

test_that("price changes are shaded with see-through colors that suit both modes", {
  expect_equal(generate_change_colors(c(0, 1), gain = TRUE), c("rgba(25,135,84,0.000)", "rgba(25,135,84,0.750)"))
  styles <- as.character(generate_overview_table(compute_index_summary(history), indices)$x$options$rowCallback)
  expect_match(styles, "rgba(220,53,69,", fixed = TRUE)
  expect_match(styles, "rgba(25,135,84,", fixed = TRUE)
  expect_no_match(styles, "black")
})

test_that("generate_overview_table() lists the indices in their order, with their region and currency", {
  overview_data <- generate_overview_table(compute_index_summary(history[order(history$label, decreasing = TRUE), ]), indices)$x$data
  expect_equal(names(overview_data), c(
    "Index", "Region", "Close", "Date", "Day", "Year to date", "1 year", "Streak", "From 200-day average",
    "From 52-week low", "From 52-week high", "From high", "High", "High on", "Currency", "Since"
  ))
  expect_equal(overview_data$Index, c("Alpha (A)", "Beta (B)"))
  expect_equal(overview_data$Region, c("US", "Europe"))
  expect_equal(overview_data$Currency, c("USD", NA))
})

test_that("the seasonality chart and table have a bar and a row per group, in their natural order", {
  analysis <- compute_seasonality_analysis(garch_history(800), "week")
  for (mode in c("light", "dark")) {
    expect_no_error(plotly::plotly_build(plot_seasonality(analysis, mode)))
  }
  built <- plotly::plotly_build(plot_seasonality(analysis))$x
  expect_equal(built$layout$xaxis$type, "category")
  expect_equal(as.character(built$data[[1]]$x), as.character(analysis$groups$group))
  expect_equal(built$layout$shapes[[1]]$y0, 50)
  seasonality_data <- generate_seasonality_table(analysis)$x$data
  expect_equal(names(seasonality_data), c("Week of the year", "Returns", "Mean", "Median", "Up", "Best", "Worst"))
  expect_equal(seasonality_data[[1]], seq_len(nrow(analysis$groups)))
})

test_that("the timeseries chart switches between a linear and a log axis and fits its axes to the days in view", {
  alpha <- history[history$label == "Alpha (A)", ]
  chart <- plot_timeseries(alpha)
  buttons <- chart$x$layout$updatemenus[[1]]$buttons
  expect_equal(vapply(buttons, function(button) button$label, ""), c("Linear", "Log"))
  expect_equal(buttons[[2]]$args, list("yaxis.type", "log"))
  hook <- paste(unlist(chart$jsHooks$render), collapse = "\n")
  expect_match(hook, "plotly_relayout", fixed = TRUE)
  expect_match(hook, "candlestick", fixed = TRUE)
})

test_that("the title, the buttons and the legend stay apart on a phone, at any height of the chart", {
  alpha <- history[history$label == "Alpha (A)", ]
  relative <- compute_relative_prices(compute_normalized_prices(history), "Beta (B)")
  timeseries <- plotly::plotly_build(plot_timeseries(alpha))$x$layout
  compare <- plotly::plotly_build(plot_compare(compute_normalized_prices(history), indices = indices))$x$layout
  with_note <- plotly::plotly_build(plot_compare(relative, indices = indices, base = "Beta (B)"))$x$layout
  for (layout in list(timeseries, compare, with_note)) {
    expect_equal(layout$title[c("y", "yanchor", "yref")], list(y = 1, yanchor = "top", yref = "container"))
    expect_equal(layout$legend[c("y", "yanchor", "yref")], list(y = 0, yanchor = "bottom", yref = "container"))
    expect_equal(layout$updatemenus[[1]][c("y", "yanchor")], list(y = 1, yanchor = "bottom"))
    # under plotly's toolbar, 26 pixels high, which a phone always shows
    expect_gt(layout$title$pad$t, 26)
  }
  # the toolbar of Timeseries fits one row of the narrowest phones without the tools that select points
  tools <- plot_timeseries(alpha)$x$config$modeBarButtonsToRemove
  expect_equal(unlist(tools), c("select2d", "lasso2d"))
  # the Linear and Log buttons are above the range buttons, whose labels are short
  expect_gt(timeseries$updatemenus[[1]]$pad$b, 20)
  # the title is above the Linear and Log buttons, which are 33 pixels high: in the middle of their
  # row, a long name would run under them on a phone
  buttons_top <- timeseries$margin$t - timeseries$updatemenus[[1]]$pad$b - 33
  expect_gt(buttons_top, timeseries$title$pad$t + 17)
  labels <- vapply(range_buttons, function(button) if (is.null(button$label)) button$step else button$label, "")
  expect_equal(labels, c("1y", "YTD", "6m", "3m", "1m", "7d", "all"))
  # a line under the title has a height of its own
  expect_gt(with_note$margin$t, compare$margin$t)
})

test_that("every chart has its title in the middle, between plotly's toolbar and the chart", {
  alpha <- history[history$label == "Alpha (A)", ]
  long <- garch_history(600)
  volatility <- compute_volatility_analysis(long)
  charts <- list(
    performance = plot_performance(compute_index_summary(long), indices, "ytd"),
    timeseries = plot_timeseries(alpha),
    compare = plot_compare(compute_normalized_prices(history), indices = indices),
    calendar = plot_returns_calendar(compute_monthly_returns(alpha)),
    seasonality = plot_seasonality(compute_seasonality_analysis(long, "month")),
    volatility = plot_volatility(volatility),
    volatility_without_garch = plot_volatility(replace(volatility, "garch", list(NULL))),
    drawdowns = plot_drawdowns(compute_drawdown_analysis(long))
  )
  for (chart in names(charts)) {
    layout <- plotly::plotly_build(charts[[chart]])$x$layout
    expect_true(nzchar(layout$title$text), label = chart)
    # plotly puts a title without an x in the middle
    expect_false(any(c("x", "xanchor") %in% names(layout$title)), label = chart)
    # under the toolbar, 26 pixels high, which a phone always shows, and above the chart: a title of
    # one line ends 17 pixels lower
    expect_equal(layout$title[c("y", "yanchor", "yref")], list(y = 1, yanchor = "top", yref = "container"), label = chart)
    expect_gt(layout$title$pad$t, 26, label = chart)
    expect_gt(layout$margin$t, layout$title$pad$t + 17, label = chart)
  }
})

test_that("the hover text of the charts of a whole history names the day, also with years in view", {
  alpha <- history[history$label == "Alpha (A)", ]
  long <- garch_history(600)
  charts <- list(
    plot_timeseries(alpha), plot_compare(compute_normalized_prices(history), indices = indices),
    plot_drawdowns(compute_drawdown_analysis(long)), plot_volatility(compute_volatility_analysis(long))
  )
  for (chart in charts) {
    expect_equal(plotly::plotly_build(chart)$x$layout$xaxis$hoverformat, "%Y-%m-%d")
  }
})

test_that("the performance chart sorts the indices, best at the top, and leaves the VIX out", {
  index_changes <- data.frame(
    label = c("Alpha (A)", "Beta (B)", "Gamma (C)", "VIX"), date = as.Date("2024-03-28"), close = 100,
    day_pct = c(1, -2, 0.5, 9), week_pct = 1, month_pct = 1, month3_pct = c(2, 4, NA, 1), month6_pct = 1,
    month9_pct = 1, ytd_pct = c(5, NA, -3, 70), year_pct = 1
  )
  indices_with_extras <- rbind(indices, data.frame(label = c("Gamma (C)", "VIX"), symbol = c("C", "^VIX"), region = "US", currency = c("EUR", NA), type = c("price", NA)))
  # in the shared test data Beta has no currency, for the dash of the overview table
  indices_with_extras$currency[indices_with_extras$label == "Beta (B)"] <- "EUR"
  built <- plotly::plotly_build(plot_performance(index_changes, indices_with_extras, "day"))$x
  expect_equal(as.character(built$data[[1]]$y), c("Beta (B)", "Gamma (C)", "Alpha (A)"))
  expect_equal(unname(unlist(built$layout$title))[1], "Change on the day")
  # an index without the change, such as one younger than the period, is left out too
  ytd <- plotly::plotly_build(plot_performance(index_changes, indices_with_extras, "ytd", "dark"))$x
  expect_equal(as.character(ytd$data[[1]]$y), c("Gamma (C)", "Alpha (A)"))
  expect_equal(as.character(ytd$data[[1]]$text), c("-3.00%", "+5.00%"))
  months <- plotly::plotly_build(plot_performance(index_changes, indices_with_extras, "month3"))$x
  expect_equal(as.character(months$data[[1]]$y), c("Alpha (A)", "Beta (B)"))
  expect_equal(unname(unlist(months$layout$title))[1], "Change over the last 3 months")
  # the same rows, best first, are the data of the CSV file
  performance <- compute_performance(index_changes, indices_with_extras, "ytd")
  expect_equal(names(performance), c("label", "region", "currency", "type", "date", "close", "change_pct"))
  expect_equal(performance$label, c("Alpha (A)", "Gamma (C)"))
  expect_equal(performance$change_pct, c(5, -3))
})

test_that("the performance and compare charts mark the total return indices, and name the currency", {
  index_changes <- data.frame(
    label = c("Alpha (A)", "Gamma (C)"), date = as.Date("2024-03-28"), close = 100, day_pct = c(1, 2),
    week_pct = 1, month_pct = 1, month3_pct = 1, month6_pct = 1, month9_pct = 1, ytd_pct = 1, year_pct = 1
  )
  indices_with_extras <- rbind(indices, data.frame(label = "Gamma (C)", symbol = "C", region = "Europe", currency = "EUR", type = "total return"))
  built <- plotly::plotly_build(plot_performance(index_changes, indices_with_extras, "day", currency = "USD"))$x
  expect_equal(as.character(built$data[[1]]$y), c("Alpha (A)", "Gamma (C) (TR)"))
  expect_match(unname(unlist(built$layout$title))[1], "^Change on the day in US dollars<br><sup>\\(TR\\) total return")
  # the CSV keeps the label as it is, and gives the type and the currency
  performance <- compute_performance(index_changes, indices_with_extras, "day", "USD")
  expect_equal(performance$label, c("Gamma (C)", "Alpha (A)"))
  expect_equal(performance$type, c("total return", "price"))
  expect_equal(performance$currency, c("USD", "USD"))
  # the compare chart marks it in the legend, and names the currency in the title
  prices <- compute_normalized_prices(data.frame(
    label = rep(c("Alpha (A)", "Gamma (C)"), each = 2),
    timestamp = rep(as.Date(c("2024-01-02", "2024-01-03")), 2),
    close = c(10, 11, 20, 22)
  ))
  compare <- plotly::plotly_build(plot_compare(prices, indices = indices_with_extras, currency = "EUR"))$x
  expect_setequal(vapply(compare$data, function(trace) trace$name, ""), c("Alpha (A)", "Gamma (C) (TR)"))
  expect_equal(
    unname(unlist(compare$layout$title))[1],
    "Normalized close (2024-01-02 = 100)<br><sup>In euros · (TR) with dividends reinvested</sup>"
  )
  # without a total return index, nothing to explain
  local <- plotly::plotly_build(plot_compare(prices[prices$label == "Alpha (A)", ], indices = indices_with_extras))$x
  expect_equal(unname(unlist(local$layout$title))[1], "Normalized close (2024-01-02 = 100)")
})

test_that("the overview table draws the last year of each index when it has the history", {
  overview_data <- generate_overview_table(compute_index_summary(history), indices, history)$x$data
  expect_equal(names(overview_data)[1:5], c("Index", "Region", "Close", "Last year", "Date"))
  expect_match(overview_data[["Last year"]][1], "^<svg")
})

test_that("plot_timeseries() adds the Bollinger bands and an RSI panel of a fixed range when asked", {
  alpha <- garch_history(300)
  alpha$open <- alpha$close
  alpha$high <- alpha$close
  alpha$low <- alpha$close
  alpha$volume <- 1000
  plain <- plotly::plotly_build(plot_timeseries(alpha))$x
  built <- plotly::plotly_build(plot_timeseries(alpha, bollinger = TRUE, show_rsi = TRUE))$x
  names <- vapply(built$data, function(trace) if (is.null(trace$name)) "" else trace$name, "")
  expect_equal(sum(names == "Bollinger bands"), 3)
  expect_false(any(grepl("Bollinger|RSI", vapply(plain$data, function(trace) trace$name, ""))))
  # the RSI right under the prices, from 0 to 100, with lines at 30 and 70
  rsi_trace <- built$data[[which(names == "RSI (14 days)")]]
  expect_equal(rsi_trace$yaxis, "y2")
  expect_equal(built$data[[which(names == "Volume")]]$yaxis, "y3")
  expect_equal(built$layout$yaxis2$range, c(0, 100))
  expect_true(built$layout$yaxis2$fixedrange)
  expect_equal(vapply(built$layout$shapes, function(shape) shape$y0, 0), c(30, 70))
  expect_match(paste(unlist(plot_timeseries(alpha, show_rsi = TRUE)$jsHooks$render), collapse = "\n"), "fixedrange", fixed = TRUE)
})

test_that("plot_compare() shows the indices relative to a base, with a line at 100", {
  relative <- compute_relative_prices(compute_normalized_prices(history), "Beta (B)")
  built <- plotly::plotly_build(plot_compare(relative, indices = indices, base = "Beta (B)"))$x
  expect_length(built$data, 1)
  # the date the comparison starts on, and the currency, are in lines of their own
  note <- "Relative to Beta (B)<br><sup>Above 100: better than the base since 2024-02-29</sup>"
  expect_equal(unname(unlist(built$layout$title))[1], note)
  in_euros <- plotly::plotly_build(plot_compare(relative, indices = indices, currency = "EUR", base = "Beta (B)"))$x
  expect_equal(unname(unlist(in_euros$layout$title))[1], paste0(note, "<br><sup>In euros</sup>"))
  expect_equal(built$layout$shapes[[1]]$y0, 100)
  expect_null(plotly::plotly_build(plot_compare(compute_normalized_prices(history), indices = indices))$x$layout$shapes)
})

test_that("generate_overview_table() shows the streak in words and keeps it a number", {
  overview_table_widget <- generate_overview_table(compute_index_summary(history), indices)
  expect_equal(overview_table_widget$x$data$Streak, c(1L, -1L))
  expect_match(paste(unlist(overview_table_widget$x$options$columnDefs), collapse = " "), "' down'", fixed = TRUE)
})
