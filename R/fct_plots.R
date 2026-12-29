##########################################################################################
# RANGE BUTTONS
##########################################################################################
#' @title List the date range buttons of the timeseries chart
#' @description Lists the buttons of the range selector of [plot_timeseries()].
#' @details The buttons are 1 year, year to date, 6, 3 and 1 months, 7 days and all. Their labels
#' are short, so that the row fits the width of a phone.
#' @return list with a list for each button, as plotly takes them
#' @noRd
#' @examples
#' vapply(golemstockindices:::range_buttons, function(button) button$step, character(1))
range_buttons <- list(
  list(count = 1, label = "1y", step = "year", stepmode = "backward"),
  list(count = 1, label = "YTD", step = "year", stepmode = "todate"),
  list(count = 6, label = "6m", step = "month", stepmode = "backward"),
  list(count = 3, label = "3m", step = "month", stepmode = "backward"),
  list(count = 1, label = "1m", step = "month", stepmode = "backward"),
  list(count = 7, label = "7d", step = "day", stepmode = "backward"),
  list(step = "all")
)
##########################################################################################
# AVERAGE COLORS
##########################################################################################
#' @title List the colors of the moving average lines
#' @description Lists the colors in the order of the averages.
#' @details Blue and purple come first. They stand out from the orange close
#' line, the green and red candles and the green volume, in light and dark mode.
#' @return character vector of four hex colors
#' @noRd
#' @examples
#' golemstockindices:::average_colors
average_colors <- c("#3b82f6", "#a855f7", "#14b8a6", "#eab308")
##########################################################################################
# PLOT AN INDEX AS CANDLESTICKS
##########################################################################################
#' @title Plot an index as candlesticks
#' @description Plots the daily open, high, low and close of an index, in index points, with a
#' line through the close, its moving averages, date range buttons and a range
#' slider.
#' @details Underneath, smaller charts show the trading volume, when the
#' history has any, and the drawdown: how far the index is below its all-time
#' high so far. A click on a legend entry hides or shows that line.
#' On request, the Bollinger bands are drawn around the prices, and a panel
#' of the relative strength index, whose axis always runs from 0 to 100,
#' right under them.
#'
#' The vertical axes follow the days in view: zoomed in, each runs from the
#' lowest to the highest value of those days, so a week's candles fill the
#' chart instead of lying flat on an axis that reaches back to the start of
#' the history. The Linear and Log buttons switch the axis of the prices; on
#' the log axis equal distances are equal percentages, which suits the whole
#' history.
#' @param history price history of one index from [get_history()]; the
#'   averages and the drawdown use the whole history, so pass all of it and
#'   zoom with the range buttons
#' @param mode `"light"` (the default) or `"dark"`, to suit a light or dark
#'   page
#' @param averages days of the moving averages to draw (see
#'   [compute_moving_average()]), or `NULL` for none
#' @param show_drawdown `TRUE` to add the drawdown chart (see [compute_drawdown()])
#' @param bollinger `TRUE` to add the 20-day Bollinger bands to the prices
#'   (see [compute_bollinger_bands()])
#' @param show_rsi `TRUE` to add a chart of the 14-day relative strength
#'   index under the prices (see [compute_rsi()]), with dashed lines at 30 and 70
#' @return plotly object
#' @importFrom plotly plot_ly add_lines layout subplot config
#' @importFrom htmlwidgets onRender
#' @export
#' @examples
#' # a made-up history of weekdays, so that the example needs no download
#' set.seed(1)
#' days <- Sys.Date() - 1500:0
#' days <- days[as.POSIXlt(days)$wday %in% 1:5]
#' close <- 100 * exp(cumsum(rnorm(length(days), 0.0003, 0.01)))
#' history <- data.frame(
#'   label = "S&P 500", timestamp = days, open = close, high = close * 1.01,
#'   low = close * 0.99, close = close, volume = 1e6
#' )
#' plot_timeseries(history = history)
#' # shorter averages, and no drawdown chart
#' plot_timeseries(
#'   history = history,
#'   averages = c(20, 100),
#'   show_drawdown = FALSE
#' )
#' # with the Bollinger bands and the RSI
#' plot_timeseries(history = history, bollinger = TRUE, show_rsi = TRUE)
plot_timeseries <- function(history, mode = "light", averages = c(50, 200), show_drawdown = TRUE,
                            bollinger = FALSE, show_rsi = FALSE) {
  check_one(history = history)
  # the candles show their open, high, low and close on hover by themselves
  price_panel <- plotly::plot_ly(history,
    x = history$timestamp,
    open = history$open,
    high = history$high,
    low = history$low,
    close = history$close,
    yaxis = "y",
    name = "Range",
    type = "candlestick"
  ) %>%
    plotly::add_lines(
      x = history$timestamp,
      y = history$close,
      line = list(width = 1, color = "#ff7f0e"),
      inherit = FALSE,
      name = "close",
      hovertemplate = "%{x}<br>Close: %{y:,.2f}<extra></extra>"
    )
  for (average_index in seq_along(averages)) {
    price_panel <- plotly::add_lines(price_panel,
      x = history$timestamp,
      y = round(compute_moving_average(close = history$close, days = averages[average_index]), 2),
      line = list(width = 1.5, color = average_colors[(average_index - 1) %% length(average_colors) + 1]),
      inherit = FALSE,
      name = paste0(averages[average_index], "-day average"),
      hovertemplate = paste0("%{x}<br>", averages[average_index], "-day average: %{y:,.2f}<extra></extra>")
    )
  }
  if (bollinger) {
    bands <- round(compute_bollinger_bands(close = history$close), 2)
    band_line <- list(width = 1, color = "#64748b")
    # one legend entry for the three lines, which hide and show together; the lower band fills up
    # to the upper one
    price_panel <- price_panel %>%
      plotly::add_lines(
        x = history$timestamp, y = bands$upper, line = band_line, inherit = FALSE,
        name = "Bollinger bands", legendgroup = "bollinger",
        hovertemplate = "%{x}<br>Upper band: %{y:,.2f}<extra></extra>"
      ) %>%
      plotly::add_lines(
        x = history$timestamp, y = bands$lower, line = band_line, inherit = FALSE,
        fill = "tonexty", fillcolor = "rgba(100,116,139,0.12)",
        name = "Bollinger bands", legendgroup = "bollinger", showlegend = FALSE,
        hovertemplate = "%{x}<br>Lower band: %{y:,.2f}<extra></extra>"
      ) %>%
      plotly::add_lines(
        x = history$timestamp, y = bands$middle, line = c(band_line, list(dash = "dot")), inherit = FALSE,
        name = "Bollinger bands", legendgroup = "bollinger", showlegend = FALSE,
        hovertemplate = "%{x}<br>20-day average: %{y:,.2f}<extra></extra>"
      )
  }
  price_panel <- price_panel %>%
    plotly::layout(
      yaxis = list(title = "Points"),
      xaxis = list(
        title = "Date",
        # the day in full on hover: with years in view plotly shows only the month
        hoverformat = "%Y-%m-%d",
        rangeslider = list(type = "date", visible = TRUE),
        rangeselector = c(generate_button_colors(mode = mode), list(buttons = range_buttons, y = 1.01, yanchor = "bottom"))
      )
    )
  volume_panel <- plotly::plot_ly(
    x = history$timestamp,
    y = history$volume,
    type = "scatter",
    mode = "lines",
    line = list(color = "#2ca02c"),
    name = "Volume"
  ) %>%
    # no axis title: the legend names the panel, and on a short panel the titles run into each other
    plotly::layout(yaxis = list(title = ""))
  # the VIX has no volume, and the other indices none for their first years
  has_volume <- any(history$volume > 0, na.rm = TRUE)
  panels <- if (has_volume) list(price_panel, volume_panel) else list(price_panel)
  heights <- if (has_volume) c(0.8, 0.2) else 1
  if (show_drawdown) {
    drawdown_panel <- plotly::plot_ly(
      x = history$timestamp,
      y = round(compute_drawdown(close = history$close), 2),
      type = "scatter",
      mode = "lines",
      fill = "tozeroy",
      line = list(width = 1, color = generate_change_colors(strength = 1, gain = FALSE)),
      fillcolor = generate_change_colors(strength = 0.2, gain = FALSE),
      name = "From high",
      hovertemplate = "%{x}<br>From high: %{y:.1f}%<extra></extra>"
    ) %>%
      plotly::layout(yaxis = list(title = "", ticksuffix = "%"))
    panels <- c(panels, list(drawdown_panel))
    heights <- if (has_volume) c(0.65, 0.15, 0.2) else c(0.75, 0.25)
  }
  if (show_rsi) {
    rsi_panel <- plotly::plot_ly(
      x = history$timestamp,
      y = round(compute_rsi(close = history$close), 1),
      type = "scatter",
      mode = "lines",
      line = list(width = 1, color = average_colors[3]),
      name = "RSI (14 days)",
      hovertemplate = "%{x}<br>RSI: %{y:.1f}<extra></extra>"
    ) %>%
      # always 0 to 100: fit_y_axes.js leaves an axis of a fixed range alone
      plotly::layout(yaxis = list(title = "", range = c(0, 100), fixedrange = TRUE, tickvals = c(30, 70)))
    # under the prices, from their share of the height
    panels <- c(panels[1], list(rsi_panel), panels[-1])
    heights <- c(heights[1] - 0.18, 0.18, heights[-1])
  }
  stacked_chart <- plotly::subplot(panels, heights = heights, nrows = length(panels), shareX = TRUE, titleY = TRUE)
  if (show_rsi) {
    # overbought above 70 and oversold below 30; set directly, as layout() drops a list of shapes
    # without names
    stacked_chart$x$layout$shapes <- lapply(c(30, 70), function(rsi_level) {
      list(
        type = "line", xref = "paper", x0 = 0, x1 = 1, yref = "y2", y0 = rsi_level, y1 = rsi_level,
        line = list(width = 1, dash = "dash", color = generate_text_color(mode = mode))
      )
    })
  }
  timeseries_chart <- stacked_chart %>%
    plotly::layout(
      # three rows above the chart, at distances in pixels, so that they fit a phone and stay apart
      # at any height of the chart: plotly's toolbar, which a phone always shows, the title with the
      # Linear and Log buttons at its right, and the range buttons
      title = list(
        text = unique(history$label), x = 0.01, xanchor = "left",
        y = 1, yanchor = "top", yref = "container", pad = list(t = 45)
      ),
      # the legend makes its own room under the slider
      margin = list(t = 94, b = 0),
      legend = list(orientation = "h", x = 0.5, xanchor = "center", y = 0, yanchor = "bottom", yref = "container"),
      updatemenus = list(list(
        type = "buttons",
        direction = "right",
        # above the range buttons, which take the width of a phone
        x = 1,
        xanchor = "right",
        y = 1,
        yanchor = "bottom",
        pad = list(b = 28),
        # the colors of the range buttons; the text takes the mode's from plot_theme(). plotly
        # paints the active button its own light color, which apps.css darkens in dark mode
        bgcolor = generate_button_colors(mode = mode)$bgcolor,
        buttons = list(
          list(label = "Linear", method = "relayout", args = list("yaxis.type", "linear")),
          list(label = "Log", method = "relayout", args = list("yaxis.type", "log"))
        )
      ))
    ) %>%
    # without the tools that select points, which do nothing here, the toolbar fits the narrowest phones
    plotly::config(modeBarButtonsToRemove = c("select2d", "lasso2d")) %>%
    plot_theme(mode = mode) %>%
    compact_traces() %>%
    htmlwidgets::onRender(paste(readLines(app_sys("js/fit_y_axes.js"), warn = FALSE), collapse = "\n"))
  return(timeseries_chart)
}
##########################################################################################
# COMPARE CHART
##########################################################################################
#' @title Plot normalized close prices
#' @description Plots one line per index, with buttons that switch the y axis between a linear
#' and a log scale.
#' @details The performance indices, whose closes include the dividends that
#' the others leave out, are marked (TR), for total return.
#' @param prices prices from [compute_normalized_prices()]
#' @param indices data frame of indices from [get_indices()], for the indices
#'   to mark (TR)
#' @param currency `"local"` for prices in the money of each index, or the
#'   currency they were converted to with [convert_prices()], `"USD"` or
#'   `"EUR"`, for the title
#' @param base `NULL` for the normalized prices, or the label of the index
#'   that `prices`, from [compute_relative_prices()], are relative to, for the title
#'   and a dashed line at 100, where an index did as well as the base
#' @inheritParams plot_timeseries
#' @return plotly object
#' @importFrom plotly plot_ly layout
#' @export
#' @examples
#' # made-up histories of weekdays, so that the example needs no download
#' set.seed(1)
#' days <- Sys.Date() - 1500:0
#' days <- days[as.POSIXlt(days)$wday %in% 1:5]
#' history <- do.call(
#'   rbind,
#'   lapply(c("S&P 500", "Euro Stoxx 50", "Nikkei 225"), function(label) {
#'     close <- 100 * exp(cumsum(rnorm(length(days), 0.0003, 0.01)))
#'     data.frame(
#'       label = label,
#'       timestamp = days,
#'       open = close,
#'       high = close * 1.01,
#'       low = close * 0.99,
#'       close = close,
#'       volume = 1e6
#'     )
#'   })
#' )
#' # a made-up exchange rate for each currency
#' rates <- data.frame(
#'   currency = rep(c("EUR", "JPY"), each = length(days)),
#'   timestamp = rep(days, 2),
#'   per_usd = rep(c(0.92, 145), each = length(days))
#' )
#' plot_compare(prices = compute_normalized_prices(history = history))
#' # in US dollars
#' plot_compare(
#'   prices = compute_normalized_prices(
#'     history = convert_prices(history = history, to = "USD", rates = rates)
#'   ),
#'   currency = "USD"
#' )
#' # against the S&P 500
#' relative <- compute_relative_prices(
#'   prices = compute_normalized_prices(history = history),
#'   base = "S&P 500"
#' )
#' plot_compare(prices = relative, base = "S&P 500")
plot_compare <- function(prices, mode = "light", indices = get_indices(), currency = "local", base = NULL) {
  is_total_return <- indices$type[match(prices$label, indices$label)] %in% "total return"
  prices$name <- prices$label
  prices$name[is_total_return] <- paste(prices$label[is_total_return], "(TR)")
  # the currency and the meaning of (TR) go in a small line under the title, and what a chart
  # relative to a base shows in another: a longer title would run off a phone, and plotly lays a
  # legend with a title over the axis
  title_notes <- c(
    if (currency != "local") paste("In", currency_names[[currency]]),
    if (any(is_total_return)) "(TR) with dividends reinvested"
  )
  if (length(title_notes) > 0) title_notes <- paste(title_notes, collapse = paste0(" ", intToUtf8(183), " "))
  start_date <- min(prices$timestamp)
  if (is.null(base)) {
    chart_title <- paste0("Normalized close (", start_date, " = 100)")
  } else {
    chart_title <- paste("Relative to", base)
    title_notes <- c(paste("Above 100: better than the base since", start_date), title_notes)
  }
  chart_title <- paste(c(chart_title, sprintf("<br><sup>%s</sup>", title_notes)), collapse = "")
  lines_chart <- plotly::plot_ly(prices,
    x = ~timestamp,
    y = ~index,
    color = ~name,
    type = "scatter",
    mode = "lines",
    hovertemplate = "%{x}<br>%{y:.2f}"
  ) %>%
    plotly::layout(
      # three rows above the chart, at distances in pixels, so that they fit a phone and stay apart
      # at any height of the chart: plotly's toolbar, which a phone always shows, the title with its
      # notes, and the buttons
      title = list(
        text = chart_title, x = 0.01, xanchor = "left",
        # plotly draws a title of several lines 12 pixels higher
        y = 1, yanchor = "top", yref = "container", pad = list(t = if (length(title_notes) > 0) 44 else 32)
      ),
      margin = list(t = 90 + 20 * length(title_notes)),
      legend = list(orientation = "h", x = 0.5, xanchor = "center", y = 0, yanchor = "bottom", yref = "container"),
      # the day in full on hover: with years in view plotly shows only the month
      xaxis = list(title = "Date", hoverformat = "%Y-%m-%d"),
      yaxis = list(title = if (is.null(base)) "Index" else paste("Relative to", base)),
      updatemenus = list(list(
        type = "buttons",
        direction = "right",
        x = 0,
        xanchor = "left",
        y = 1,
        yanchor = "bottom",
        pad = list(b = 6),
        # the colors of the range buttons of Timeseries; the text takes the mode's from
        # plot_theme(). plotly paints the active button its own light color, which apps.css
        # darkens in dark mode
        bgcolor = generate_button_colors(mode = mode)$bgcolor,
        buttons = list(
          list(label = "Linear", method = "relayout", args = list("yaxis.type", "linear")),
          list(label = "Log", method = "relayout", args = list("yaxis.type", "log"))
        )
      ))
    )
  if (!is.null(base)) {
    # set directly: layout() merges with modifyList(), which drops a list of shapes without names
    lines_chart$x$layout$shapes <- list(list(
      type = "line", xref = "paper", x0 = 0, x1 = 1, y0 = 100, y1 = 100,
      line = list(width = 1, dash = "dash", color = generate_text_color(mode = mode))
    ))
  }
  compare_chart <- lines_chart %>%
    plot_theme(mode = mode) %>%
    compact_traces()
  return(compare_chart)
}
##########################################################################################
# SCALES CHART
##########################################################################################
#' @title Plot linear and log axes side by side
#' @description Plots two made-up indices on a linear axis and on a log axis, as an example for
#' the About tab.
#' @details The indices grow at steady rates, one doubling every year and one
#' by 25% a year. On the log axis both are straight lines, and the steeper
#' line is the faster growth.
#' @inheritParams plot_timeseries
#' @return plotly object
#' @importFrom plotly plot_ly add_lines layout subplot config
#' @keywords internal
#' @examples
#' golemstockindices:::plot_scales(mode = "light")
plot_scales <- function(mode = "light") {
  years <- seq(0, 5, by = 1 / 12)
  growth <- list("Doubles every year" = 100 * 2^years, "+25% a year" = 100 * 1.25^years)
  panel <- function(type) {
    panel_chart <- plotly::plot_ly()
    for (index_number in seq_along(growth)) {
      panel_chart <- plotly::add_lines(panel_chart,
        x = years,
        y = growth[[index_number]],
        name = names(growth)[index_number],
        legendgroup = names(growth)[index_number],
        # one legend entry per index for both panels
        showlegend = type == "linear",
        line = list(color = average_colors[index_number]),
        hovertemplate = "Year %{x:.1f}<br>Index %{y:,.0f}<extra></extra>"
      )
    }
    yaxis <- list(type = type, title = if (type == "linear") "Index" else "")
    # a gridline at every doubling, equally far apart on the log axis
    if (type == "log") yaxis$tickvals <- 100 * 2^(0:5)
    plotly::layout(panel_chart, xaxis = list(title = "Years"), yaxis = yaxis)
  }
  panel_title <- function(text, x) {
    list(text = text, x = x, y = 1, xref = "paper", yref = "paper", xanchor = "center", yanchor = "bottom", showarrow = FALSE)
  }
  scales_chart <- plotly::subplot(panel("linear"), panel("log"), titleX = TRUE, titleY = TRUE, margin = 0.07) %>%
    plotly::layout(
      # above the panel titles, clear of the axis titles under the panels
      legend = list(orientation = "h", x = 0.5, xanchor = "center", y = 1.12, yanchor = "bottom"),
      annotations = list(panel_title("Linear axis", 0.215), panel_title("Log axis", 0.785)),
      margin = list(t = 80)
    ) %>%
    # an illustration: no zoom or download buttons, which would cover the panel titles
    plotly::config(displayModeBar = FALSE) %>%
    plot_theme(mode = mode)
  return(scales_chart)
}
##########################################################################################
# RETURNS CALENDAR
##########################################################################################
#' @title Plot monthly returns by year
#' @description Plots a heatmap with a month in each cell, colored from red to green by its
#' return.
#' @details The color limit is the 95th percentile of the absolute returns, so
#' a few extreme months do not wash out the rest. With \eqn{r_{y,m}} the
#' return of month \eqn{m} of year \eqn{y}, the color scale runs from
#' \eqn{-c} to \eqn{c}, where
#' \deqn{c = Q_{0.95}(|r_{y,m}|)}
#' and \eqn{Q_{0.95}} is the 95th percentile of the months that have a return.
#' @param calendar matrix from [compute_monthly_returns()]
#' @param label label of the index for the title, or `NULL` for none
#' @inheritParams plot_timeseries
#' @return plotly object
#' @importFrom plotly plot_ly layout
#' @importFrom stats quantile
#' @export
#' @examples
#' # a made-up history of weekdays, so that the example needs no download
#' set.seed(1)
#' days <- Sys.Date() - 1500:0
#' days <- days[as.POSIXlt(days)$wday %in% 1:5]
#' close <- 100 * exp(cumsum(rnorm(length(days), 0.0003, 0.01)))
#' history <- data.frame(
#'   label = "S&P 500", timestamp = days, open = close, high = close * 1.01,
#'   low = close * 0.99, close = close, volume = 1e6
#' )
#' plot_returns_calendar(
#'   calendar = compute_monthly_returns(history = history),
#'   label = "S&P 500"
#' )
plot_returns_calendar <- function(calendar, label = NULL, mode = "light") {
  limit <- unname(stats::quantile(abs(calendar), 0.95, na.rm = TRUE))
  calendar_chart <- plotly::plot_ly(
    x = colnames(calendar),
    y = rownames(calendar),
    z = calendar,
    type = "heatmap",
    zmin = -limit,
    zmax = limit,
    colorscale = colorscale_change,
    hovertemplate = "%{x} %{y}<br>%{z:.2f}%<extra></extra>"
  ) %>%
    plotly::layout(
      title = paste(c("Monthly returns", label), collapse = ": "),
      # the grid would show through the faint and the empty months
      xaxis = list(title = "", showgrid = FALSE),
      yaxis = list(title = "", type = "category", showgrid = FALSE)
    ) %>%
    plot_theme(mode = mode)
  return(calendar_chart)
}
##########################################################################################
# VOLATILITY CHART
##########################################################################################
#' @title Plot the volatility of an index
#' @description Plots three panels: the volatility over the whole history, the last daily moves
#' in GARCH standard deviations, and the forecast of the next days.
#' @details The upper panel is the volatility of every `month_days`-day period
#' over the whole history, annualized, with its median and 95th percentile:
#' where the line is now shows how rough the last month was. The middle panel
#' shows each of the last `days` days as a bar of its move in the standard
#' deviations the GARCH model expected for it, red for falls and green for
#' rises, with lines at 2 and 4 standard deviations. The lower panel shows
#' the last `context_days` closes and the forecast of the next days: the
#' median close, and the ranges of the middle half and of probability `level`
#' (see [compute_volatility_analysis()]). Without a GARCH model only the upper panel
#' is drawn.
#' @param analysis result of [compute_volatility_analysis()]
#' @param days days of the middle panel
#' @param context_days closes before the forecast in the lower panel, 21 by
#'   default
#' @inheritParams plot_timeseries
#' @return plotly object
#' @importFrom plotly plot_ly add_lines layout subplot
#' @importFrom stats quantile
#' @importFrom utils tail
#' @export
#' @examples
#' # a made-up history of weekdays, so that the example needs no download
#' set.seed(1)
#' days <- Sys.Date() - 1500:0
#' days <- days[as.POSIXlt(days)$wday %in% 1:5]
#' close <- 100 * exp(cumsum(rnorm(length(days), 0.0003, 0.01)))
#' history <- data.frame(
#'   label = "S&P 500", timestamp = days, open = close, high = close * 1.01,
#'   low = close * 0.99, close = close, volume = 1e6
#' )
#' plot_volatility(analysis = compute_volatility_analysis(history = history))
plot_volatility <- function(analysis, mode = "light", days = 63, context_days = 21) {
  series <- analysis$series
  month <- analysis$settings$month_days
  history_volatility <- series[!is.na(series$volatility_month), ]
  level_line <- function(probability, name, dash) {
    value <- stats::quantile(history_volatility$volatility_month, probability)
    list(
      x = range(history_volatility$date), y = rep(value, 2), name = name,
      line = list(width = 1, dash = dash, color = average_colors[2]),
      hovertemplate = paste0(name, ": %{y:.1f}%<extra></extra>")
    )
  }
  volatility_panel <- plotly::plot_ly(
    x = history_volatility$date,
    y = round(history_volatility$volatility_month, 2),
    type = "scatter",
    mode = "lines",
    line = list(width = 1, color = "#ff7f0e"),
    name = paste0(month, "-day volatility"),
    hovertemplate = paste0("%{x}<br>", month, "-day volatility: %{y:.1f}% a year<extra></extra>")
  )
  for (level_trace in list(level_line(0.5, "Median", "dash"), level_line(0.95, "95th percentile", "dot"))) {
    volatility_panel <- do.call(plotly::add_lines, c(list(volatility_panel, inherit = FALSE), level_trace))
  }
  # the day in full on hover: with years in view plotly shows only the month
  volatility_panel <- plotly::layout(volatility_panel, yaxis = list(title = "% a year", ticksuffix = "%"), xaxis = list(title = "", hoverformat = "%Y-%m-%d"))
  chart_title <- paste0(analysis$index, ": volatility")
  if (is.null(analysis$garch)) {
    return(plotly::layout(volatility_panel, title = list(text = chart_title, x = 0.01, xanchor = "left"), legend = list(orientation = "h", x = 0.5, xanchor = "center")) %>%
      plot_theme(mode = mode) %>%
      compact_traces())
  }
  recent <- utils::tail(series[!is.na(series$garch_z), ], days)
  move_panel <- plotly::plot_ly(
    x = recent$date,
    y = recent$garch_z,
    type = "bar",
    marker = list(color = ifelse(recent$garch_z < 0, generate_change_colors(strength = 1, gain = FALSE), generate_change_colors(strength = 1, gain = TRUE))),
    customdata = recent$return_pct,
    name = "Daily move in GARCH standard deviations",
    hovertemplate = "%{x}<br>%{customdata:+.2f}%, %{y:+.1f} standard deviations<extra></extra>"
  )
  for (sd_level in c(-4, -2, 2, 4)) {
    move_panel <- plotly::add_lines(move_panel,
      x = range(recent$date), y = c(sd_level, sd_level), inherit = FALSE, showlegend = FALSE, hoverinfo = "skip",
      line = list(width = 1, dash = if (abs(sd_level) == 2) "dash" else "dot", color = generate_text_color(mode = mode))
    )
  }
  move_panel <- plotly::layout(move_panel, yaxis = list(title = paste("Last", days, "days, sd")), xaxis = list(title = ""))
  forecast_panel <- plot_forecast(analysis = analysis, mode = mode, context_days = context_days)
  volatility_chart <- plotly::subplot(volatility_panel, move_panel, forecast_panel, nrows = 3, heights = c(0.38, 0.31, 0.31), titleY = TRUE, margin = 0.05) %>%
    plotly::layout(
      title = list(text = chart_title, x = 0.01, xanchor = "left"),
      # below the dates of the lower panel, which plotly would otherwise draw it over
      legend = list(orientation = "h", x = 0.5, xanchor = "center", y = 0, yanchor = "bottom", yref = "container"),
      margin = list(b = 90),
      bargap = 0.2
    ) %>%
    plot_theme(mode = mode) %>%
    compact_traces()
  return(volatility_chart)
}
##########################################################################################
# FORECAST CHART
##########################################################################################
#' @title Plot the forecast of an index
#' @description Plots the last closes of an index and the forecast of its next days from the
#' GARCH model of [compute_volatility_analysis()].
#' @details The forecast is the median close, and the ranges of the middle half
#' and of probability `level`, which start from the last close. Hover over the
#' median line for the ranges of a day. The chart is like the lower panel of
#' [plot_volatility()], but it shows the last 30 closes by default, not 21.
#' @param analysis result of [compute_volatility_analysis()], with a forecast: there is
#'   none when the GARCH model could not be fitted
#' @param context_days closes before the forecast, 30 by default
#' @inheritParams plot_timeseries
#' @return plotly object
#' @importFrom plotly plot_ly add_ribbons add_lines layout
#' @importFrom utils tail
#' @export
#' @examples
#' # a made-up history of weekdays, so that the example needs no download
#' set.seed(1)
#' days <- Sys.Date() - 1500:0
#' days <- days[as.POSIXlt(days)$wday %in% 1:5]
#' close <- 100 * exp(cumsum(rnorm(length(days), 0.0003, 0.01)))
#' history <- data.frame(
#'   label = "S&P 500", timestamp = days, open = close, high = close * 1.01,
#'   low = close * 0.99, close = close, volume = 1e6
#' )
#' plot_forecast(analysis = compute_volatility_analysis(history = history))
#' # the next 14 days after the last 60 closes
#' plot_forecast(
#'   analysis = compute_volatility_analysis(
#'     history = history,
#'     forecast_days = 14
#'   ),
#'   context_days = 60
#' )
plot_forecast <- function(analysis, mode = "light", context_days = 30) {
  if (is.null(analysis$forecast)) {
    stop("The analysis has no forecast, as the GARCH model could not be fitted: see compute_volatility_analysis().", call. = FALSE)
  }
  level_pct <- round(100 * analysis$settings$level)
  recent_closes <- utils::tail(analysis$series, context_days)
  last_row <- utils::tail(recent_closes, 1)
  # the ranges start from the last close
  range_columns <- c("low", "low_50", "median", "high_50", "high")
  last_close_row <- data.frame(date = last_row$date, matrix(last_row$close, 1, 5, dimnames = list(NULL, range_columns)))
  forecast_cone <- rbind(last_close_row, analysis$forecast$days[c("date", range_columns)])
  line_color <- average_colors[1]
  band_color <- function(alpha) sprintf("rgba(59,130,246,%s)", alpha)
  forecast_chart <- plotly::plot_ly(
    x = recent_closes$date,
    y = recent_closes$close,
    type = "scatter",
    mode = "lines",
    line = list(width = 1.5, color = line_color),
    name = "Close",
    hovertemplate = "%{x}<br>Close: %{y:,.2f}<extra></extra>"
  ) %>%
    plotly::add_ribbons(
      x = forecast_cone$date, ymin = forecast_cone$low, ymax = forecast_cone$high, inherit = FALSE,
      name = paste0(level_pct, "% range"), fillcolor = band_color(0.15), line = list(width = 0), hoverinfo = "skip"
    ) %>%
    plotly::add_ribbons(
      x = forecast_cone$date, ymin = forecast_cone$low_50, ymax = forecast_cone$high_50, inherit = FALSE,
      name = "50% range", fillcolor = band_color(0.3), line = list(width = 0), hoverinfo = "skip"
    ) %>%
    plotly::add_lines(
      x = forecast_cone$date, y = forecast_cone$median, inherit = FALSE, name = "Forecast median",
      line = list(width = 1.5, dash = "dash", color = line_color),
      customdata = lapply(seq_len(nrow(forecast_cone)), function(i) unname(unlist(forecast_cone[i, c("low", "low_50", "high_50", "high")]))),
      hovertemplate = paste0(
        "%{x}<br>Median: %{y:,.2f}<br>50%: %{customdata[1]:,.2f} to %{customdata[2]:,.2f}<br>",
        level_pct, "%: %{customdata[0]:,.2f} to %{customdata[3]:,.2f}<extra></extra>"
      )
    ) %>%
    plotly::layout(
      yaxis = list(title = "Next days, points"),
      xaxis = list(title = ""),
      # under the chart: beside it, the legend would take half the width of a phone
      legend = list(orientation = "h", x = 0.5, xanchor = "center", y = 0, yanchor = "bottom", yref = "container"),
      margin = list(b = 80)
    ) %>%
    plot_theme(mode = mode)
  return(forecast_chart)
}
##########################################################################################
# DRAWDOWN CHART
##########################################################################################
#' @title Plot the falls of an index
#' @description Plots two panels over the whole history: the close with its all-time high so
#' far, and the drawdown.
#' @details The upper panel is the close on a log scale with the all-time high
#' so far; the lower one is the drawdown, how far each close is below that high
#' (see [compute_drawdown()]), with a dashed line at `min_depth` percent. The falls of
#' the analysis are shaded from their peak to their recovery, the current one
#' in amber, and their troughs carry their rank, as in [generate_drawdown_table()];
#' hover over a trough for its dates.
#' @param analysis result of [compute_drawdown_analysis()]
#' @inheritParams plot_timeseries
#' @return plotly object
#' @importFrom plotly plot_ly add_lines add_trace layout subplot
#' @export
#' @examples
#' # a made-up history of weekdays, so that the example needs no download
#' set.seed(1)
#' days <- Sys.Date() - 1500:0
#' days <- days[as.POSIXlt(days)$wday %in% 1:5]
#' close <- 100 * exp(cumsum(rnorm(length(days), 0.0003, 0.01)))
#' history <- data.frame(
#'   label = "S&P 500", timestamp = days, open = close, high = close * 1.01,
#'   low = close * 0.99, close = close, volume = 1e6
#' )
#' plot_drawdowns(analysis = compute_drawdown_analysis(history = history))
plot_drawdowns <- function(analysis, mode = "light") {
  series <- analysis$series
  episodes <- analysis$episodes
  current_format <- "rgba(245,158,11,%s)"
  price_panel <- plotly::plot_ly(
    x = series$date,
    y = series$close,
    type = "scatter",
    mode = "lines",
    line = list(width = 1, color = "#ff7f0e"),
    name = "close",
    hovertemplate = "%{x}<br>Close: %{y:,.2f}<extra></extra>"
  ) %>%
    plotly::add_lines(
      x = series$date,
      y = series$high,
      inherit = FALSE,
      line = list(width = 1, dash = "dot", color = generate_text_color(mode = mode)),
      name = "All-time high so far",
      hovertemplate = "%{x}<br>All-time high so far: %{y:,.2f}<extra></extra>"
    ) %>%
    plotly::layout(yaxis = list(title = "Points, log scale", type = "log"))
  drawdown_panel <- plotly::plot_ly(
    x = series$date,
    y = round(series$drawdown_pct, 2),
    type = "scatter",
    mode = "lines",
    fill = "tozeroy",
    line = list(width = 1, color = generate_change_colors(strength = 1, gain = FALSE)),
    fillcolor = generate_change_colors(strength = 0.2, gain = FALSE),
    name = "From high",
    hovertemplate = "%{x}<br>From high: %{y:.1f}%<extra></extra>"
  ) %>%
    plotly::add_lines(
      x = range(series$date), y = rep(-analysis$min_depth, 2), inherit = FALSE, showlegend = FALSE, hoverinfo = "skip",
      line = list(width = 1, dash = "dash", color = generate_text_color(mode = mode))
    )
  fall_shapes <- list()
  if (nrow(episodes) > 0) {
    fall_end <- ifelse(episodes$ongoing, as.character(analysis$last_date), as.character(episodes$recovery_date))
    back_text <- ifelse(
      episodes$ongoing,
      paste0("not back at the high yet, ", format_number(x = episodes$days_total, digits = 0), " days so far"),
      paste0("back at the high ", episodes$recovery_date, ", ", format_number(x = episodes$days_total, digits = 0), " days after the peak")
    )
    drawdown_panel <- plotly::add_trace(drawdown_panel,
      x = episodes$trough_date,
      y = episodes$depth_pct,
      type = "scatter",
      mode = "markers+text",
      inherit = FALSE,
      text = episodes$rank,
      textposition = "bottom center",
      textfont = list(color = generate_text_color(mode = mode), size = 11),
      marker = list(size = 7, color = ifelse(episodes$ongoing, sprintf(current_format, 1), generate_change_colors(strength = 1, gain = FALSE))),
      name = paste0("Falls of ", analysis$min_depth, "% or more"),
      customdata = paste0(
        "#", episodes$rank, ": ", sprintf("%.1f", episodes$depth_pct), "%<br>",
        "peak ", episodes$peak_date, ", trough ", episodes$trough_date, "<br>", back_text
      ),
      hovertemplate = "%{customdata}<extra></extra>"
    )
    fall_shapes <- lapply(seq_len(nrow(episodes)), function(fall_index) {
      list(
        type = "rect", xref = "x", yref = "paper", x0 = as.character(episodes$peak_date[fall_index]), x1 = fall_end[fall_index], y0 = 0, y1 = 1,
        fillcolor = if (episodes$ongoing[fall_index]) sprintf(current_format, 0.15) else generate_change_colors(strength = 0.12, gain = FALSE),
        line = list(width = 0), layer = "below"
      )
    })
  }
  drawdown_panel <- plotly::layout(drawdown_panel, yaxis = list(title = "From high", ticksuffix = "%"))
  stacked_chart <- plotly::subplot(price_panel, drawdown_panel, nrows = 2, heights = c(0.55, 0.45), shareX = TRUE, titleY = TRUE, margin = 0.03)
  # set directly: layout() merges with modifyList(), which drops a list of shapes without names
  stacked_chart$x$layout$shapes <- fall_shapes
  drawdowns_chart <- stacked_chart %>%
    plotly::layout(
      title = list(text = paste0(analysis$index, ": falls from the all-time high"), x = 0.01, xanchor = "left"),
      legend = list(orientation = "h", x = 0.5, xanchor = "center", y = 0, yanchor = "bottom", yref = "container"),
      margin = list(b = 60),
      # the day in full on hover: with years in view plotly shows only the month
      xaxis = list(title = "", hoverformat = "%Y-%m-%d")
    ) %>%
    plot_theme(mode = mode) %>%
    compact_traces()
  return(drawdowns_chart)
}
##########################################################################################
# TABULATE THE FALLS OF AN INDEX
##########################################################################################
#' @title Tabulate the falls of an index
#' @description Tabulates the falls of [compute_drawdown_analysis()] in a sortable table, the deepest
#' first.
#' @details The table has the numbers of the chart of [plot_drawdowns()]. The
#' fall is shaded red, more strongly the deeper it is, and the current fall,
#' which has not gotten back to its high, is in bold.
#' @param analysis result of [compute_drawdown_analysis()]
#' @return DT datatable
#' @importFrom DT datatable JS formatCurrency formatStyle styleInterval styleEqual
#' @export
#' @examples
#' # a made-up history of weekdays, so that the example needs no download
#' set.seed(1)
#' days <- Sys.Date() - 1500:0
#' days <- days[as.POSIXlt(days)$wday %in% 1:5]
#' close <- 100 * exp(cumsum(rnorm(length(days), 0.0003, 0.01)))
#' history <- data.frame(
#'   label = "S&P 500", timestamp = days, open = close, high = close * 1.01,
#'   low = close * 0.99, close = close, volume = 1e6
#' )
#' generate_drawdown_table(
#'   analysis = compute_drawdown_analysis(history = history)
#' )
generate_drawdown_table <- function(analysis) {
  episodes <- analysis$episodes
  falls <- data.frame(
    episodes$rank, episodes$peak_date, episodes$peak_price, episodes$trough_date, episodes$trough_price,
    episodes$depth_pct, episodes$days_to_trough, episodes$recovery_date, episodes$days_to_recover, episodes$days_total,
    episodes$ongoing
  )
  names(falls) <- c(
    "#", "Peak", "High", "Trough", "Low", "Fall", "Days to trough", "Back at high", "Days to recover", "Days in all", "ongoing"
  )
  # index points with 2 decimals, as in the text of the cards
  price_render <- DT::JS(
    "function(data, type) {",
    "  if (type !== 'display' || data === null) return data;",
    "  return Number(data).toLocaleString('en-US', {minimumFractionDigits: 2, maximumFractionDigits: 2});",
    "}"
  )
  # the dates and days a fall that goes on does not have yet
  missing_render <- function(text) DT::JS(sprintf("function(data, type) { return type === 'display' && data === null ? '%s' : data; }", text))
  days_render <- DT::JS(
    "function(data, type) {",
    "  if (type !== 'display') return data;",
    "  return data === null ? '\\u2013' : Number(data).toLocaleString('en-US');",
    "}"
  )
  falls_table <- DT::datatable(falls,
    rownames = FALSE,
    selection = "none",
    options = list(
      dom = if (nrow(falls) > 20) "tp" else "t",
      pageLength = 20,
      columnDefs = list(
        list(targets = c(2, 4), render = price_render),
        list(targets = 7, render = missing_render("not yet")),
        list(targets = c(6, 8, 9), render = days_render),
        list(targets = 10, visible = FALSE),
        list(targets = c(0, 2, 4:6, 8:9), className = "dt-right")
      )
    )
  ) %>%
    DT::formatCurrency("Fall", currency = "%", before = FALSE, digits = 1) %>%
    DT::formatStyle("Fall", backgroundColor = DT::styleInterval(
      seq(-90, -10, by = 10), generate_change_colors(strength = seq(1, 0.1, length.out = 10), gain = FALSE)
    )) %>%
    DT::formatStyle(names(falls), valueColumns = "ongoing", fontWeight = DT::styleEqual(TRUE, "bold"))
  return(falls_table)
}
##########################################################################################
# SEASONALITY CHART
##########################################################################################
#' @title Plot the seasonality of an index
#' @description Plots two panels with a bar per group of [compute_seasonality_analysis()].
#' @details The upper panel shows the mean return, green above 0 and red below,
#' with the median as a diamond; the lower panel shows the share of the returns
#' above 0, with a dashed line at 50%. Hover over a bar for all the numbers of
#' its group.
#' @param analysis result of [compute_seasonality_analysis()]
#' @inheritParams plot_timeseries
#' @return plotly object
#' @importFrom plotly plot_ly add_trace layout subplot
#' @export
#' @examples
#' # a made-up history of weekdays, so that the example needs no download
#' set.seed(1)
#' days <- Sys.Date() - 1500:0
#' days <- days[as.POSIXlt(days)$wday %in% 1:5]
#' close <- 100 * exp(cumsum(rnorm(length(days), 0.0003, 0.01)))
#' history <- data.frame(
#'   label = "S&P 500", timestamp = days, open = close, high = close * 1.01,
#'   low = close * 0.99, close = close, volume = 1e6
#' )
#' plot_seasonality(analysis = compute_seasonality_analysis(
#'   history = history,
#'   period = "month"
#' ))
#' plot_seasonality(
#'   analysis = compute_seasonality_analysis(history = history, period = "day"),
#'   mode = "dark"
#' )
plot_seasonality <- function(analysis, mode = "light") {
  groups <- analysis$groups
  words <- seasonality_periods[[analysis$period]]
  digits <- compute_return_digits(period = analysis$period)
  # plotly reads week numbers as numbers, so the groups are text on a category axis
  group_names <- as.character(groups$group)
  format_return <- function(value) sprintf(paste0("%+.", digits, "f%%"), value)
  hover <- paste0(
    words$group, ": ", group_names, "<br>",
    "Mean: ", format_return(groups$mean_pct), "<br>",
    "Median: ", format_return(groups$median_pct), "<br>",
    "Up: ", round(groups$up_pct * groups$returns / 100), " of ", groups$returns, " (", sprintf("%.0f", groups$up_pct), "%)<br>",
    "Best: ", format_return(groups$best_pct), ", worst: ", format_return(groups$worst_pct)
  )
  mean_panel <- plotly::plot_ly(
    x = group_names,
    y = groups$mean_pct,
    type = "bar",
    marker = list(color = ifelse(groups$mean_pct >= 0, generate_change_colors(strength = 1, gain = TRUE), generate_change_colors(strength = 1, gain = FALSE))),
    name = "Mean",
    customdata = hover,
    hovertemplate = "%{customdata}<extra></extra>"
  ) %>%
    plotly::add_trace(
      x = group_names,
      y = groups$median_pct,
      type = "scatter",
      mode = "markers",
      inherit = FALSE,
      marker = list(symbol = "diamond", size = 8, color = generate_text_color(mode = mode)),
      name = "Median",
      customdata = hover,
      hovertemplate = "%{customdata}<extra></extra>"
    ) %>%
    plotly::layout(yaxis = list(title = "Return", ticksuffix = "%"))
  share_panel <- plotly::plot_ly(
    x = group_names,
    y = groups$up_pct,
    type = "bar",
    marker = list(color = ifelse(groups$up_pct >= 50, generate_change_colors(strength = 0.5, gain = TRUE), generate_change_colors(strength = 0.5, gain = FALSE))),
    name = "Share up",
    customdata = hover,
    hovertemplate = "%{customdata}<extra></extra>"
  ) %>%
    plotly::layout(yaxis = list(title = "Up", ticksuffix = "%", range = c(0, 100)))
  stacked_chart <- plotly::subplot(mean_panel, share_panel, nrows = 2, heights = c(0.6, 0.4), shareX = TRUE, titleY = TRUE, margin = 0.03)
  # set directly: layout() merges with modifyList(), which drops a list of shapes without names
  stacked_chart$x$layout$shapes <- list(list(
    type = "line", xref = "paper", x0 = 0, x1 = 1, yref = "y2", y0 = 50, y1 = 50,
    line = list(width = 1, dash = "dash", color = generate_text_color(mode = mode))
  ))
  seasonality_chart <- stacked_chart %>%
    plotly::layout(
      title = list(text = paste0(analysis$index, ": ", words$title), x = 0.01, xanchor = "left"),
      legend = list(orientation = "h", x = 0.5, xanchor = "center", y = 0, yanchor = "bottom", yref = "container"),
      margin = list(b = 60),
      xaxis = list(title = "", type = "category", categoryorder = "array", categoryarray = group_names)
    ) %>%
    plot_theme(mode = mode)
  return(seasonality_chart)
}
##########################################################################################
# TABULATE THE SEASONALITY OF AN INDEX
##########################################################################################
#' @title Tabulate the seasonality of an index
#' @description Tabulates a row per group of [compute_seasonality_analysis()], in their natural order.
#' @details The table has the numbers of the chart of [plot_seasonality()]. The
#' mean and the median are shaded red below 0 and green above it, and the share
#' up red below 50% and green above it, more strongly the further they are from
#' the middle.
#' @param analysis result of [compute_seasonality_analysis()]
#' @return DT datatable
#' @importFrom DT datatable formatCurrency formatStyle
#' @export
#' @examples
#' # a made-up history of weekdays, so that the example needs no download
#' set.seed(1)
#' days <- Sys.Date() - 1500:0
#' days <- days[as.POSIXlt(days)$wday %in% 1:5]
#' close <- 100 * exp(cumsum(rnorm(length(days), 0.0003, 0.01)))
#' history <- data.frame(
#'   label = "S&P 500", timestamp = days, open = close, high = close * 1.01,
#'   low = close * 0.99, close = close, volume = 1e6
#' )
#' generate_seasonality_table(analysis = compute_seasonality_analysis(
#'   history = history,
#'   period = "month"
#' ))
generate_seasonality_table <- function(analysis) {
  groups <- analysis$groups
  digits <- compute_return_digits(period = analysis$period)
  # week numbers sort as numbers when a header is clicked
  group_column <- if (analysis$period == "week") as.integer(as.character(groups$group)) else as.character(groups$group)
  seasonality_rows <- data.frame(group_column, groups$returns, groups$mean_pct, groups$median_pct, groups$up_pct, groups$best_pct, groups$worst_pct)
  names(seasonality_rows) <- c(seasonality_periods[[analysis$period]]$group, "Returns", "Mean", "Median", "Up", "Best", "Worst")
  seasonality_datatable <- DT::datatable(seasonality_rows,
    rownames = FALSE,
    selection = "none",
    options = list(
      dom = "t",
      pageLength = nrow(seasonality_rows),
      # the natural order of the groups, not the alphabetical one
      order = list(),
      columnDefs = list(list(targets = 1:6, className = "dt-right"))
    )
  ) %>%
    DT::formatCurrency(c("Mean", "Median", "Best", "Worst"), currency = "%", before = FALSE, digits = digits) %>%
    DT::formatCurrency("Up", currency = "%", before = FALSE, digits = 0) %>%
    DT::formatStyle(c("Mean", "Median"), backgroundColor = generate_shade_interval(values = c(groups$mean_pct, groups$median_pct), middle = 0)) %>%
    DT::formatStyle("Up", backgroundColor = generate_shade_interval(values = groups$up_pct, middle = 50))
  return(seasonality_datatable)
}
##########################################################################################
# TABULATE WHERE THE INDICES STAND
##########################################################################################
#' @title Tabulate where the indices stand
#' @description Tabulates a row per index of [compute_index_summary()], in the order of [get_indices()].
#' @details A row has the region of the index, its last close and its date, the
#' change on the day, this year and over a year, its current run of rises or
#' falls, how far it is from its 200-day average and from its 52-week low and
#' high, how far it is below its all-time high, that high and its date, the
#' currency of its shares and the first day of its history. The changes are
#' shaded red for falls and green for rises, each column on its own scale, as
#' a day's moves are much smaller than a year's, and the distance from the
#' high red, more strongly the further it is. Given the history, a column
#' after the close draws the last year of each index as a small line (see
#' [generate_sparkline_svg()]).
#' @param summary result of [compute_index_summary()]
#' @param indices data frame of indices from [get_indices()], for the regions
#'   and currencies
#' @param history the price history the summary was made from, for the lines
#'   of the last year, or `NULL` for none
#' @return DT datatable
#' @importFrom DT datatable JS formatRound formatCurrency formatStyle
#' @export
#' @examples
#' # made-up histories of weekdays, so that the example needs no download
#' set.seed(1)
#' days <- Sys.Date() - 1500:0
#' days <- days[as.POSIXlt(days)$wday %in% 1:5]
#' history <- do.call(
#'   rbind,
#'   lapply(c("S&P 500", "Euro Stoxx 50", "Nikkei 225"), function(label) {
#'     close <- 100 * exp(cumsum(rnorm(length(days), 0.0003, 0.01)))
#'     data.frame(
#'       label = label,
#'       timestamp = days,
#'       open = close,
#'       high = close * 1.01,
#'       low = close * 0.99,
#'       close = close,
#'       volume = 1e6
#'     )
#'   })
#' )
#' # a made-up exchange rate for each currency
#' rates <- data.frame(
#'   currency = rep(c("EUR", "JPY"), each = length(days)),
#'   timestamp = rep(days, 2),
#'   per_usd = rep(c(0.92, 145), each = length(days))
#' )
#' generate_overview_table(
#'   summary = compute_index_summary(history = history),
#'   history = history
#' )
generate_overview_table <- function(summary, indices = get_indices(), history = NULL) {
  index_info <- indices[match(summary$label, indices$label), ]
  overview <- data.frame(
    summary$label, index_info$region, summary$close, summary$date, summary$day_pct, summary$ytd_pct, summary$year_pct,
    summary$streak, summary$from_average200_pct, summary$from_low52_pct, summary$from_high52_pct,
    summary$from_high_pct, summary$high, summary$high_date, index_info$currency, summary$first_date
  )
  names(overview) <- c(
    "Index", "Region", "Close", "Date", "Day", "Year to date", "1 year", "Streak", "From 200-day average",
    "From 52-week low", "From 52-week high", "From high", "High", "High on", "Currency", "Since"
  )
  if (!is.null(history)) {
    sparklines <- vapply(summary$label, function(label) {
      index_history <- history[history$label == label, ]
      generate_sparkline_svg(date = index_history$timestamp, close = index_history$close, label = label)
    }, character(1))
    overview <- data.frame(overview[1:3], "Last year" = sparklines, overview[-(1:3)], check.names = FALSE)
  }
  overview <- overview[order(match(overview$Index, indices$label)), ]
  # DT counts the columns from 0
  column_number <- function(names) match(names, names(overview)) - 1
  # the VIX is in percent a year, not in the money of any shares
  dash_render <- DT::JS("function(data, type) { return type === 'display' && data === null ? '\u2013' : data; }")
  # 3 up, 2 down or flat, sorted as numbers
  streak_render <- DT::JS(
    "function(data, type) { if (type !== 'display' || data === null) return data;",
    "return data > 0 ? data + ' up' : data < 0 ? -data + ' down' : 'flat'; }"
  )
  changes <- c("Day", "Year to date", "1 year", "From 200-day average", "From 52-week low", "From 52-week high", "From high")
  column_defs <- list(
    list(targets = column_number("Currency"), render = dash_render),
    list(targets = column_number("Streak"), render = streak_render),
    list(targets = column_number(c("Close", "Streak", changes, "High")), className = "dt-right")
  )
  if (!is.null(history)) column_defs <- c(column_defs, list(list(targets = column_number("Last year"), orderable = FALSE)))
  styled_table <- DT::datatable(overview,
    rownames = FALSE,
    selection = "none",
    # the lines are SVG, the other columns text
    escape = setdiff(names(overview), "Last year"),
    options = list(dom = "t", pageLength = nrow(overview), order = list(), columnDefs = column_defs)
  ) %>%
    DT::formatRound(c("Close", "High"), digits = 2) %>%
    DT::formatCurrency(c("Day", "Year to date", "1 year"), currency = "%", before = FALSE, digits = 2) %>%
    DT::formatCurrency(c("From 200-day average", "From 52-week low", "From 52-week high", "From high"),
      currency = "%", before = FALSE, digits = 1
    )
  for (change_column in c(changes, "Streak")) {
    styled_table <- DT::formatStyle(styled_table, change_column, backgroundColor = generate_shade_interval(values = overview[[change_column]], middle = 0))
  }
  return(styled_table)
}
##########################################################################################
# PERFORMANCE CHART
##########################################################################################
#' @title Plot the performance of the indices over a period
#' @description Plots one horizontal bar per index, its change over the period in percent, from
#' [compute_performance()].
#' @details The bars are green for rises and red for falls, the best at the top.
#' The VIX is left out: it measures the fear in the market rather than the
#' value of shares, and its swings of tens of percent would squeeze the others.
#' The performance indices, whose changes include the dividends that the
#' others leave out, are marked (TR), for total return.
#' @param summary result of [compute_index_summary()]
#' @param indices data frame of indices from [get_indices()]; the indices
#'   without a currency, the VIX, are left out
#' @param period `"day"`, `"week"`, `"month"`, `"month3"`, `"month6"`,
#'   `"month9"` (3, 6 and 9 months), `"ytd"` (year to date) or `"year"`
#' @param currency `"local"` for a summary of the prices in the money of each
#'   index, or the currency they were converted to with [convert_prices()],
#'   `"USD"` or `"EUR"`, for the title
#' @inheritParams plot_timeseries
#' @return plotly object
#' @importFrom plotly plot_ly layout
#' @export
#' @examples
#' # made-up histories of weekdays, so that the example needs no download
#' set.seed(1)
#' days <- Sys.Date() - 1500:0
#' days <- days[as.POSIXlt(days)$wday %in% 1:5]
#' history <- do.call(
#'   rbind,
#'   lapply(c("S&P 500", "Euro Stoxx 50", "Nikkei 225"), function(label) {
#'     close <- 100 * exp(cumsum(rnorm(length(days), 0.0003, 0.01)))
#'     data.frame(
#'       label = label,
#'       timestamp = days,
#'       open = close,
#'       high = close * 1.01,
#'       low = close * 0.99,
#'       close = close,
#'       volume = 1e6
#'     )
#'   })
#' )
#' # a made-up exchange rate for each currency
#' rates <- data.frame(
#'   currency = rep(c("EUR", "JPY"), each = length(days)),
#'   timestamp = rep(days, 2),
#'   per_usd = rep(c(0.92, 145), each = length(days))
#' )
#' plot_performance(
#'   summary = compute_index_summary(history = history),
#'   period = "ytd"
#' )
#' # in US dollars
#' dollars <- convert_prices(history = history, to = "USD", rates = rates)
#' plot_performance(
#'   summary = compute_index_summary(history = dollars),
#'   period = "ytd", currency = "USD"
#' )
plot_performance <- function(summary, indices = get_indices(), period = performance_periods, mode = "light", currency = "local") {
  period <- match.arg(period)
  period_titles <- c(
    day = "Change on the day", week = "Change over the last week", month = "Change over the last month",
    month3 = "Change over the last 3 months", month6 = "Change over the last 6 months",
    month9 = "Change over the last 9 months", ytd = "Change this year", year = "Change over the last year"
  )
  # plotly draws the first category at the bottom, so the best comes last
  performance <- compute_performance(summary = summary, indices = indices, period = period, currency = currency)
  performance <- performance[rev(seq_len(nrow(performance))), ]
  # the performance indices are marked, as their dividends give them a head start
  is_total_return <- performance$type %in% "total return"
  labels <- performance$label
  labels[is_total_return] <- paste(labels[is_total_return], "(TR)")
  change_pct <- performance$change_pct
  chart_title <- period_titles[[period]]
  if (currency != "local") chart_title <- paste(chart_title, "in", currency_names[[currency]])
  if (any(is_total_return)) chart_title <- paste0(chart_title, "<br><sup>(TR) total return: with the dividends, which the other indices leave out</sup>")
  # room beyond the longest bars on both sides, for their labels, which would otherwise run into the
  # names of the indices on a narrow screen
  change_span <- max(c(change_pct, 0)) - min(c(change_pct, 0))
  spare_right <- 0.35 * (if (change_span > 0) change_span else 1)
  # more on the left, where a label of a fall sits next to the names
  spare_left <- 0.45 * (if (change_span > 0) change_span else 1)
  performance_chart <- plotly::plot_ly(
    x = change_pct,
    y = labels,
    type = "bar",
    orientation = "h",
    marker = list(color = ifelse(change_pct >= 0, generate_change_colors(strength = 1, gain = TRUE), generate_change_colors(strength = 1, gain = FALSE))),
    text = sprintf("%+.2f%%", change_pct),
    textposition = "outside",
    cliponaxis = FALSE,
    textfont = list(color = generate_text_color(mode = mode)),
    hovertemplate = "%{y}: %{x:+.2f}%<extra></extra>"
  ) %>%
    plotly::layout(
      title = list(text = chart_title, x = 0.01, xanchor = "left"),
      xaxis = list(
        title = "", ticksuffix = "%", zeroline = TRUE,
        range = c(min(c(change_pct, 0)) - if (any(change_pct < 0)) spare_left else 0, max(c(change_pct, 0)) + if (any(change_pct > 0)) spare_right else 0)
      ),
      yaxis = list(title = "", type = "category", categoryorder = "array", categoryarray = labels, automargin = TRUE),
      # room for the line under the title that explains (TR)
      margin = list(t = if (any(is_total_return)) 70 else 50)
    ) %>%
    plot_theme(mode = mode)
  return(performance_chart)
}
