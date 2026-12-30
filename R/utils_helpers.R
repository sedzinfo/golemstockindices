##########################################################################################
# CHANGE COLORS
##########################################################################################
#' @title Generate the color of a price change
#' @description Generates CSS colors that are red for losses and green for gains, more opaque
#' the larger the change.
#' @details Changes near zero take the color of the page in light and dark mode. The colors are
#' at most 75% opaque, so the text on top stays readable in both modes. With \eqn{s} the
#' `strength`, the opacity is \eqn{\alpha = 0.75 \, s}.
#' @param strength numbers from 0, no change, to 1, the largest change
#' @param gain `TRUE` for gains, `FALSE` for losses
#' @return character vector of CSS `rgba()` colors, one per `strength`
#' @keywords internal
#' @examples
#' golemstockindices:::generate_change_colors(
#'   strength = c(0, 0.5, 1),
#'   gain = TRUE
#' )
generate_change_colors <- function(strength, gain) {
  rgb_values <- if (gain) "25,135,84" else "220,53,69"
  result <- sprintf("rgba(%s,%.3f)", rgb_values, 0.75 * strength)
  return(result)
}
##########################################################################################
# TABLE SHADES
##########################################################################################
#' @title Generate the shades of a table column around a middle
#' @description Generates 5 shades of red below the middle and 5 of green above it, for
#' [DT::formatStyle()].
#' @details The shades go up to the largest distance from the middle, and there is no color
#' near it. With \eqn{m} the `middle` and \eqn{L = \max_i |v_i - m|} the largest distance of the
#' `values`, the 10 cuts between the shades are
#'
#' \deqn{b_j = m + L \, (-0.9 + 0.2 \, (j - 1)), \quad j = 1, \ldots, 10}
#'
#' so that the 11 intervals are 5 reds, the interval around the middle with no color, and 5
#' greens.
#' @param values numbers of the column, or of the columns that share the scale
#' @param middle value that gets no color, such as 0 for changes or 50 for a share in percent
#' @return JavaScript of [DT::styleInterval()]
#' @importFrom DT styleInterval
#' @keywords internal
#' @examples
#' golemstockindices:::generate_shade_interval(
#'   values = c(-3, 1, 2.5),
#'   middle = 0
#' )
generate_shade_interval <- function(values, middle) {
  limit <- max(abs(values - middle), 1e-9, na.rm = TRUE)
  steps <- c(1, 0.8, 0.6, 0.4, 0.2)
  result <- DT::styleInterval(
    middle + limit * seq(-0.9, 0.9, by = 0.2),
    c(
      generate_change_colors(strength = steps, gain = FALSE),
      generate_change_colors(strength = 0, gain = TRUE),
      generate_change_colors(strength = rev(steps), gain = TRUE)
    )
  )
  return(result)
}
##########################################################################################
# PLOTLY SIZE
##########################################################################################
#' @title Shrink a long plotly chart for the browser
#' @description Builds a plotly chart and drops the repeated hover text and the second copy of
#' its data.
#' @details plotly repeats a hover template or text that is the same for every point once per
#' point, and keeps the attributes the chart was built from, a second copy of its data. For the
#' 25,000 days of the S&P 500 that adds megabytes to the page and seconds to the drawing. The
#' chart is built, each such hover attribute keeps its one value once, and the second copy is
#' dropped.
#' @param p plotly object
#' @return the built plotly object
#' @importFrom plotly plotly_build
#' @keywords internal
#' @examples
#' chart <- plotly::plot_ly(
#'   x = 1:3,
#'   y = 1:3,
#'   type = "scatter",
#'   mode = "lines",
#'   hovertemplate = "%{y}"
#' )
#' golemstockindices:::compact_traces(p = chart)$x$data[[1]]$hovertemplate
compact_traces <- function(p) {
  built <- plotly::plotly_build(p)
  built$x$data <- lapply(built$x$data, function(trace) {
    for (name in c("hovertemplate", "text", "hovertext")) {
      value <- trace[[name]]
      if (length(value) > 1 && length(unique(value)) == 1) trace[[name]] <- value[[1]]
    }
    return(trace)
  })
  # the attributes the traces were built from, a second copy of all the data
  built$x$attrs <- NULL
  return(built)
}
##########################################################################################
# PLOTLY COLORS
##########################################################################################
#' @title Define the color scale for price changes
#' @description Defines the plotly version of `generate_change_colors()`: losses below the middle, gains
#' above it and no color in the middle.
#' @noRd
#' @examples
#' golemstockindices:::colorscale_change
colorscale_change <- list(
  c(0, generate_change_colors(strength = 1, gain = FALSE)),
  c(0.5, generate_change_colors(strength = 0, gain = FALSE)),
  c(0.5, generate_change_colors(strength = 0, gain = TRUE)),
  c(1, generate_change_colors(strength = 1, gain = TRUE))
)
#' @title Generate the text color of the light or dark mode
#' @description Generates the body text color of Bootstrap in the mode of the app.
#' @param mode `"light"` or `"dark"`, the mode of the app
#' @return CSS color, the body text color of Bootstrap in that mode
#' @keywords internal
#' @examples
#' golemstockindices:::generate_text_color(mode = "dark")
generate_text_color <- function(mode) {
  result <- if (identical(mode, "dark")) "#dee2e6" else "#212529"
  return(result)
}
#' @title Match a plotly chart to the light or dark mode of the app
#' @description Makes the backgrounds of a plotly chart transparent and switches the colors of
#' its text, grid and toolbar to suit the mode.
#' @details plotly ignores the Bootstrap theme. The colors are set on every axis of a chart
#' with several panels.
#' @param p plotly object
#' @param mode `"light"` or `"dark"`, the value of the dark mode toggle
#' @return the plotly object `p`, with its layout changed
#' @importFrom plotly layout
#' @importFrom stats setNames
#' @keywords internal
#' @examples
#' chart <- plotly::plot_ly(
#'   x = 1:3,
#'   y = c(2, 1, 3),
#'   type = "scatter",
#'   mode = "lines"
#' )
#' golemstockindices:::plot_theme(p = chart, mode = "dark")
plot_theme <- function(p, mode) {
  grid_style <- list(gridcolor = if (identical(mode, "dark")) "rgba(255,255,255,0.1)" else "rgba(0,0,0,0.1)")
  # a chart made with subplot() has an axis per panel: yaxis2, yaxis3, ...
  axes <- union(c("xaxis", "yaxis"), grep("^[xy]axis[0-9]*$", names(p$x$layout), value = TRUE))
  # white or dark, and transparent: plotly colors its toolbar, which a phone always shows, after the
  # background, and a transparent black gives a half-black box
  background <- if (identical(mode, "dark")) "rgba(30,30,30,0)" else "rgba(255,255,255,0)"
  result <- do.call(plotly::layout, c(
    list(p,
      paper_bgcolor = background,
      plot_bgcolor = background,
      font = list(color = generate_text_color(mode = mode))
    ),
    stats::setNames(rep(list(grid_style), length(axes)), axes)
  ))
  return(result)
}
#' @title Generate the background colors of plotly buttons for the light or dark mode
#' @description Generates the colors of plotly buttons, which default to a light background that
#' hides the light text of the dark mode.
#' @param mode `"light"` or `"dark"`, the mode of the app
#' @return list with the `bgcolor` and `activecolor` of the buttons, as used by a plotly
#'   `rangeselector`
#' @keywords internal
#' @examples
#' golemstockindices:::generate_button_colors(mode = "dark")
generate_button_colors <- function(mode) {
  if (identical(mode, "dark")) {
    result <- list(bgcolor = "#343a40", activecolor = "#6c757d")
  } else {
    result <- list(bgcolor = "#eeeeee", activecolor = "#d4d4d4")
  }
  return(result)
}
##########################################################################################
# GENERATE THE TITLE OF A CHART
##########################################################################################
#' @title Generate the title of a chart
#' @description Generates the title of a plotly chart, in the middle of the chart and under
#' plotly's toolbar.
#' @details Phones and tablets always show the toolbar, so the title has a row of its own under
#' it. The distance to the top is in pixels, so the titles of all the charts are at the same
#' height. A chart needs a top margin of 60 pixels for a title of one line, and of 20 more for
#' each further line.
#' @param text text of the title, in which `<br>` starts a new line
#' @return list for the `title` of [plotly::layout()]
#' @noRd
#' @examples
#' golemstockindices:::generate_chart_title(text = "S&P 500: volatility")
generate_chart_title <- function(text) {
  # plotly draws a title of several lines 12 pixels higher
  top <- if (any(grepl("<br>", text, fixed = TRUE))) 44 else 32
  # plotly puts a title without an x in the middle
  result <- list(text = text, y = 1, yanchor = "top", yref = "container", pad = list(t = top))
  return(result)
}
##########################################################################################
# STOP WHEN A PRICE HISTORY HOLDS MORE THAN ONE INDEX
##########################################################################################
#' @title Stop when a price history holds more than one index
#' @description Stops with a clear error when a history of several indices reaches a function
#' that works on one index at a time.
#' @details Without the check, such a history would give a wrong result.
#' @param history price history from [get_history()]
#' @return `history`, invisibly, when it holds at most one index
#' @keywords internal
#' @examples
#' history <- data.frame(label = c("Alpha (A)", "Beta (B)"))
#' try(golemstockindices:::check_one(history = history))
check_one <- function(history) {
  indices <- unique(history$label)
  if (length(indices) > 1) {
    stop(
      "history holds ", length(indices), " indices, keep one of them first, for example ",
      "history[history$label == \"", indices[1], "\", ]",
      call. = FALSE
    )
  }
  return(invisible(history))
}
##########################################################################################
# MINUTES
##########################################################################################
#' @title Compute the minutes since a time
#' @description Computes the minutes from a time until now.
#' @details With \eqn{t} the `time` and \eqn{t_0} the time now, in seconds, the result is
#' \eqn{(t_0 - t) / 60}.
#' @param time POSIXct time
#' @return number of minutes from `time` until now
#' @keywords internal
#' @examples
#' golemstockindices:::compute_minutes_since(time = Sys.time() - 90)
compute_minutes_since <- function(time) {
  result <- as.numeric(difftime(Sys.time(), time, units = "mins"))
  return(result)
}
##########################################################################################
# SUMMARY CARD
##########################################################################################
#' @title Build one card of a summary in words
#' @description Builds a card of the Volatility and Drawdowns tabs: a headline and a list of
#' sentences.
#' @param part list with a `headline` and `points`, as in the results of [generate_volatility_text()]
#'   and [generate_drawdown_text()]
#' @return [bslib::card()]
#' @importFrom bslib card card_header card_body
#' @keywords internal
#' @examples
#' golemstockindices:::summary_card(part = list(
#'   headline = "Last 2 days: +1.0% together, a normal rise",
#'   points = c("Day by day: 4 Nov +0.4%, 5 Nov +0.6%.", "...")
#' ))
summary_card <- function(part) {
  result <- bslib::card(
    bslib::card_header(tags$strong(part$headline)),
    bslib::card_body(tags$ul(class = "mb-0", lapply(part$points, tags$li)))
  )
  return(result)
}
