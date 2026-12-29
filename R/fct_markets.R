##########################################################################################
# EXCHANGES
##########################################################################################
#' @title List the exchanges of the indices and their trading hours
#' @description Lists the regular sessions of each exchange in its own time zone and the
#' indices that follow it, from west to east.
#' @details The lunch breaks of Jakarta, Kuala Lumpur, Shanghai, Shenzhen, Hong Kong and Tokyo
#' are two sessions. The Euro Stoxx 50 and the STOXX Europe 600 are computed while the exchanges
#' of Europe trade, so they go with Frankfurt, the Euronext 100, of the shares of several
#' Euronext exchanges, with Paris, and the VIX with New York. The exchanges of Tallinn, Riga and
#' Vilnius trade as one market, on the same hours, so they share a label. Mexico City and
#' São Paulo move their hours with daylight saving time in the US: `sessions_us_summer`
#' while New York is on it. Holidays, and the longer Friday lunch of Jakarta, are not known.
#' @noRd
#' @examples
#' vapply(golemstockindices:::exchanges, function(exchange) exchange$name, character(1))
exchanges <- list(
  list(
    name = "Mexico City", tz = "America/Mexico_City", sessions = "08:30-15:00", sessions_us_summer = "07:30-14:00",
    indices = "IPC Mexico"
  ),
  list(name = "Toronto", tz = "America/Toronto", sessions = "09:30-16:00", indices = "S&P/TSX Composite"),
  list(
    name = "New York", tz = "America/New_York", sessions = "09:30-16:00",
    indices = c("S&P 500", "Dow Jones", "Nasdaq Composite", "Nasdaq-100", "NYSE Composite", "Russell 2000", "VIX")
  ),
  list(
    name = "S\u00e3o Paulo", tz = "America/Sao_Paulo", sessions = "10:00-18:00", sessions_us_summer = "10:00-17:00",
    indices = "Bovespa"
  ),
  list(name = "Lisbon", tz = "Europe/Lisbon", sessions = "08:00-16:30", indices = "PSI"),
  list(name = "Dublin", tz = "Europe/Dublin", sessions = "08:00-16:30", indices = "ISEQ All Share"),
  list(name = "London", tz = "Europe/London", sessions = "08:00-16:30", indices = c("FTSE 100", "FTSE 250", "FTSE All-Share")),
  list(name = "Frankfurt", tz = "Europe/Berlin", sessions = "09:00-17:30", indices = c("DAX", "MDAX", "SDAX", "TecDAX", "Euro Stoxx 50", "STOXX Europe 600")),
  list(name = "Paris", tz = "Europe/Paris", sessions = "09:00-17:30", indices = c("CAC 40", "Euronext 100", "Next 150")),
  list(name = "Brussels", tz = "Europe/Brussels", sessions = "09:00-17:30", indices = "BEL 20"),
  list(name = "Amsterdam", tz = "Europe/Amsterdam", sessions = "09:00-17:30", indices = "AEX"),
  list(name = "Madrid", tz = "Europe/Madrid", sessions = "09:00-17:30", indices = "IBEX 35"),
  list(name = "Milan", tz = "Europe/Rome", sessions = "09:00-17:30", indices = "FTSE MIB"),
  list(name = "Zurich", tz = "Europe/Zurich", sessions = "09:00-17:30", indices = "SMI"),
  list(name = "Oslo", tz = "Europe/Oslo", sessions = "09:00-16:20", indices = "OSEBX"),
  list(name = "Copenhagen", tz = "Europe/Copenhagen", sessions = "09:00-17:00", indices = "OMX Copenhagen 25"),
  list(name = "Vienna", tz = "Europe/Vienna", sessions = "09:00-17:30", indices = "ATX"),
  list(name = "Stockholm", tz = "Europe/Stockholm", sessions = "09:00-17:30", indices = "OMX Stockholm 30"),
  list(name = "Baltics", tz = "Europe/Riga", sessions = "10:00-16:00", indices = c("OMX Tallinn", "OMX Riga", "OMX Vilnius")),
  list(name = "Helsinki", tz = "Europe/Helsinki", sessions = "10:00-18:30", indices = "OMX Helsinki 25"),
  list(name = "Athens", tz = "Europe/Athens", sessions = "10:00-17:20", indices = "Athens General"),
  list(name = "Johannesburg", tz = "Africa/Johannesburg", sessions = "09:00-17:00", indices = "FTSE/JSE Top 40"),
  list(name = "Istanbul", tz = "Europe/Istanbul", sessions = "10:00-18:00", indices = "BIST 100"),
  list(name = "Mumbai", tz = "Asia/Kolkata", sessions = "09:15-15:30", indices = "Sensex"),
  list(name = "Jakarta", tz = "Asia/Jakarta", sessions = c("09:00-12:00", "13:30-15:50"), indices = "IDX Composite"),
  list(
    name = "Kuala Lumpur", tz = "Asia/Kuala_Lumpur", sessions = c("09:00-12:30", "14:30-17:00"),
    indices = "FTSE Bursa Malaysia KLCI"
  ),
  list(name = "Singapore", tz = "Asia/Singapore", sessions = "09:00-17:00", indices = "Straits Times"),
  list(name = "Shanghai", tz = "Asia/Shanghai", sessions = c("09:30-11:30", "13:00-15:00"), indices = "Shanghai Composite"),
  list(name = "Shenzhen", tz = "Asia/Shanghai", sessions = c("09:30-11:30", "13:00-15:00"), indices = "Shenzhen Component"),
  list(
    name = "Hong Kong", tz = "Asia/Hong_Kong", sessions = c("09:30-12:00", "13:00-16:00"),
    indices = c("Hang Seng", "Hang Seng China Enterprises")
  ),
  list(name = "Taipei", tz = "Asia/Taipei", sessions = "09:00-13:30", indices = "Taiwan Weighted"),
  list(name = "Seoul", tz = "Asia/Seoul", sessions = "09:00-15:30", indices = c("KOSPI", "KOSDAQ")),
  list(name = "Tokyo", tz = "Asia/Tokyo", sessions = c("09:00-11:30", "12:30-15:30"), indices = "Nikkei 225"),
  list(name = "Sydney", tz = "Australia/Sydney", sessions = "10:00-16:00", indices = c("ASX 200", "All Ordinaries")),
  list(name = "Wellington", tz = "Pacific/Auckland", sessions = "10:00-16:45", indices = "NZX 50")
)
##########################################################################################
# MARKET STATUS
##########################################################################################
#' @title Compute which exchanges are open
#' @description Computes for each exchange whether it is open, at lunch or closed, and when that
#' changes.
#' @details The check uses the regular sessions of the exchange on weekdays, and its local
#' time. Holidays are not known, so on a holiday an exchange shows as open.
#' @param now time to judge, now by default
#' @return data frame with a row per exchange, from west to east: `exchange`, `local_time`
#'   (such as "10:42"), `state` ("open", "lunch" or "closed"), `text`, when that changes (such
#'   as "closes 16:00", "reopens 12:30" or "opens Mon 09:30"), `hours`, the regular sessions of
#'   the day (such as "09:00–11:30, 12:30–15:30"), `time_zone` and `indices`, the
#'   labels of its indices joined by commas
#' @export
#' @examples
#' compute_market_status()
#' # a Monday at 15:00 UTC: New York, London and the euro area are open
#' compute_market_status(now = as.POSIXct("2026-11-09 15:00", tz = "UTC"))
compute_market_status <- function(now = Sys.time()) {
  minutes <- function(hhmm) {
    parts <- as.integer(strsplit(hhmm, ":")[[1]])
    return(parts[1] * 60 + parts[2])
  }
  clock <- function(total_minutes) {
    return(sprintf("%02d:%02d", total_minutes %/% 60, total_minutes %% 60))
  }
  rows <- lapply(exchanges, function(exchange) {
    exchange_time <- as.POSIXlt(now, tz = exchange$tz)
    minute <- exchange_time$hour * 60 + exchange_time$min
    weekday <- exchange_time$wday %in% 1:5
    hours <- exchange$sessions
    if (!is.null(exchange$sessions_us_summer) && isTRUE(as.POSIXlt(now, tz = "America/New_York")$isdst > 0)) {
      hours <- exchange$sessions_us_summer
    }
    sessions <- t(vapply(strsplit(hours, "-"), function(s) c(minutes(hhmm = s[1]), minutes(hhmm = s[2])), numeric(2)))
    is_open <- weekday & minute >= sessions[, 1] & minute < sessions[, 2]
    if (any(is_open)) {
      state <- "open"
      text <- paste("closes", clock(total_minutes = sessions[which(is_open), 2]))
    } else if (weekday && minute >= sessions[1, 1] && minute < sessions[nrow(sessions), 2]) {
      state <- "lunch"
      text <- paste("reopens", clock(total_minutes = sessions[which(sessions[, 1] > minute)[1], 1]))
    } else {
      state <- "closed"
      # the next weekday that opens: today before the first session, or a later day
      days <- if (weekday && minute < sessions[1, 1]) 0 else 1
      while (!((exchange_time$wday + days) %% 7 %in% 1:5)) days <- days + 1
      text <- if (days == 0) {
        paste("opens", clock(total_minutes = sessions[1, 1]))
      } else {
        paste(
          "opens", c("Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat")[(exchange_time$wday + days) %% 7 + 1],
          clock(total_minutes = sessions[1, 1])
        )
      }
    }
    data.frame(
      exchange = exchange$name, local_time = clock(total_minutes = minute), state = state, text = text,
      hours = paste(sub("-", "\u2013", hours, fixed = TRUE), collapse = ", "), time_zone = exchange$tz,
      indices = paste(exchange$indices, collapse = ", ")
    )
  })
  result <- do.call(rbind, rows)
  return(result)
}
##########################################################################################
# BUILD THE STRIP OF THE EXCHANGES THAT ARE OPEN
##########################################################################################
#' @title Build the strip of the exchanges that are open
#' @description Builds a row of small labels, one per exchange, with a green dot when it is
#' open, an amber one at lunch and a gray one when it is closed.
#' @details Hovering over a label gives its local time, when that changes and its indices; the
#' table of [generate_market_table()] has them all.
#' @param status result of [compute_market_status()]
#' @param table_id id of that table on the page, for a link to it, or `NULL` for none
#' @return `div` of Shiny UI elements
#' @keywords internal
#' @examples
#' golemstockindices:::generate_market_strip(status = compute_market_status())
generate_market_strip <- function(status, table_id = NULL) {
  result <- div(
    class = "market-strip",
    lapply(seq_len(nrow(status)), function(i) {
      row <- status[i, ]
      span(
        class = paste("market", row$state),
        title = paste0(row$local_time, " local time, ", row$text, " \u00b7 ", row$indices),
        span(class = "market-dot", `aria-hidden` = "true"),
        row$exchange
      )
    }),
    if (!is.null(table_id)) tags$a(class = "market-note", href = paste0("#", table_id), "Trading hours \u2193")
  )
  return(result)
}
##########################################################################################
# BUILD THE TABLE OF THE EXCHANGES AND THEIR TRADING HOURS
##########################################################################################
#' @title Build the table of the exchanges and their trading hours
#' @description Builds a row per exchange, from west to east, with its indices, local time,
#' state, regular sessions and time zone.
#' @details The state is open, at lunch or closed, with the dot of the strip of
#' [generate_market_strip()], and when that changes.
#' @param status result of [compute_market_status()]
#' @return `table` of Shiny UI elements
#' @keywords internal
#' @examples
#' golemstockindices:::generate_market_table(status = compute_market_status())
generate_market_table <- function(status) {
  states <- c(open = "Open", lunch = "Lunch break", closed = "Closed")
  result <- tags$table(
    class = "table table-sm align-middle market-table",
    # every column but the indices on one line: on a phone the table scrolls sideways instead
    tags$thead(tags$tr(lapply(
      c("Exchange", "Indices", "Local time", "Now", "Next", "Regular hours", "Time zone"),
      function(name) tags$th(class = if (name != "Indices") "text-nowrap", name)
    ))),
    tags$tbody(lapply(seq_len(nrow(status)), function(i) {
      row <- status[i, ]
      tags$tr(
        tags$td(class = "text-nowrap", tags$strong(row$exchange)),
        tags$td(class = "market-indices", row$indices),
        tags$td(class = "market-time", row$local_time),
        tags$td(span(class = paste("market-state", row$state), span(class = "market-dot", `aria-hidden` = "true"), states[[row$state]])),
        tags$td(class = "text-nowrap", row$text),
        tags$td(class = "market-time", row$hours),
        tags$td(class = "text-body-secondary text-nowrap", row$time_zone)
      )
    }))
  )
  return(result)
}
##########################################################################################
# BUILD A SMALL LINE OF THE LAST YEAR OF CLOSES
##########################################################################################
#' @title Build a small line of the last year of closes
#' @description Builds an inline SVG for a table cell from the closes of the last 365 days.
#' @details The closes are thinned to at most 100 points. The line is green when the year ended
#' higher than it started and red when lower. For the \eqn{m} closes \eqn{c_k} that are kept,
#' on a canvas \eqn{w} pixels wide and \eqn{h} pixels high, the points are
#'
#' \deqn{x_k = 1 + \frac{k - 1}{m - 1} (w - 2)}
#'
#' \deqn{y_k = (h - 2) - \frac{c_k - \min c}{\max c - \min c} (h - 4)}
#'
#' and the line is at \eqn{y_k = h / 2} when all the closes are equal. The color is green when
#' \eqn{(c_m / c_1 - 1) \times 100 \ge 0}.
#' @param date dates of the closes, sorted
#' @param close the closes
#' @param label name of the index, for screen readers
#' @param width,height size in pixels
#' @return character string, the SVG
#' @importFrom utils tail
#' @keywords internal
#' @examples
#' golemstockindices:::generate_sparkline_svg(
#'   date = Sys.Date() - 300:0, close = cumsum(rnorm(301)) + 100,
#'   label = "Alpha"
#' )
generate_sparkline_svg <- function(date, close, label, width = 110, height = 26) {
  keep <- date >= max(date) - 365
  closes <- close[keep]
  if (length(closes) < 2) {
    return("")
  }
  if (length(closes) > 100) closes <- closes[unique(c(round(seq(1, length(closes), length.out = 100))))]
  close_range <- max(closes) - min(closes)
  x_px <- (seq_along(closes) - 1) / (length(closes) - 1) * (width - 2) + 1
  y_px <- if (close_range > 0) {
    (height - 2) - (closes - min(closes)) / close_range * (height - 4)
  } else {
    rep(height / 2, length(closes))
  }
  change <- (utils::tail(closes, 1) / closes[1] - 1) * 100
  result <- sprintf(
    paste0(
      '<svg width="%d" height="%d" viewBox="0 0 %d %d" role="img" aria-label="%s over the last year: %s%%">',
      '<polyline fill="none" stroke="%s" stroke-width="1.5" stroke-linejoin="round" points="%s"/></svg>'
    ),
    width, height, width, height, gsub("&", "&amp;", label, fixed = TRUE), format_signed(x = change),
    if (change >= 0) "#198754" else "#dc3545",
    paste(sprintf("%.1f,%.1f", x_px, y_px), collapse = " ")
  )
  return(result)
}
