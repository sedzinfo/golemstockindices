##########################################################################################
# DRAWDOWN EPISODES
##########################################################################################
#' @title Find the falls of the price from its all-time high
#' @description Splits a price history into its falls from the all-time high, the drawdown
#' episodes.
#' @details A fall starts on the last close at an all-time high, the peak, goes down to its
#' lowest close, the trough, and ends on the first close back at or above the peak. A close is
#' in a fall while it is below the highest close so far, \eqn{c_t < \max_{s \le t} c_s}. The
#' last fall is still going on when the price has not gotten back to its high. The highs are
#' those of the history given: for an index whose history starts after its real all-time high,
#' the first fall starts on the first day.
#'
#' The depth of a fall, in percent, is
#'
#' \deqn{D = \left( \frac{c_{\text{trough}}}{c_{\text{peak}}} - 1 \right) \times 100}
#'
#' and a fall is kept when \eqn{D \le -d}, with \eqn{d} the `min_depth`.
#' @param close numeric vector of close prices, sorted by date
#' @param date dates of the closes
#' @param min_depth smallest fall to keep, in percent below the peak: 20 keeps the falls that
#'   went at least 20% down, and the default, 0, keeps them all
#' @return data frame with a row per fall, the deepest first: `peak_date` and `peak_price`,
#'   `trough_date` and `trough_price`, `depth_pct` (from -100 to 0), `days_to_trough` (from the
#'   peak), `recovery_date` (`NA` while the fall goes on), `days_to_recover` (from the trough),
#'   `days_total` (from the peak to the recovery, or to the last date while the fall goes on)
#'   and `ongoing`
#' @export
#' @examples
#' compute_drawdown_episodes(
#'   close = c(100, 120, 90, 130, 65, 70),
#'   date = as.Date("2026-01-01") + 0:5
#' )
#' # only the falls of at least 40%
#' compute_drawdown_episodes(
#'   close = c(100, 120, 90, 130, 65, 70),
#'   date = as.Date("2026-01-01") + 0:5,
#'   min_depth = 40
#' )
compute_drawdown_episodes <- function(close, date, min_depth = 0) {
  n <- length(close)
  date <- as.Date(date)
  runs <- rle(close < cummax(close))
  ends <- cumsum(runs$lengths)[runs$values]
  starts <- ends - runs$lengths[runs$values] + 1L
  peak <- starts - 1L
  trough <- peak + vapply(seq_along(starts), function(i) which.min(close[starts[i]:ends[i]]), integer(1))
  ongoing <- ends == n
  recovery <- ifelse(ongoing, NA_integer_, ends + 1L)
  last <- ifelse(ongoing, n, recovery)
  days <- function(from, to) as.numeric(date[to] - date[from])
  episodes <- data.frame(
    peak_date = date[peak],
    peak_price = close[peak],
    trough_date = date[trough],
    trough_price = close[trough],
    depth_pct = (close[trough] / close[peak] - 1) * 100,
    days_to_trough = days(from = peak, to = trough),
    recovery_date = date[recovery],
    days_to_recover = days(from = trough, to = recovery),
    days_total = days(from = peak, to = last),
    ongoing = ongoing
  )
  episodes <- episodes[episodes$depth_pct <= -min_depth, ]
  episodes <- episodes[order(episodes$depth_pct, episodes$peak_date), ]
  rownames(episodes) <- NULL
  return(episodes)
}
##########################################################################################
# ANALYZE THE DRAWDOWNS OF AN INDEX
##########################################################################################
#' @title Analyze the drawdowns of an index
#' @description Computes how far the index is below its all-time high and how that compares
#' with its earlier falls.
#' @details See [compute_drawdown_episodes()] for how the falls are found.
#'
#' **Now**: the last close against the all-time high, the lowest close since that high, the
#' rise the price needs to get back to it, and the earlier falls that went at least as deep as
#' the current one has so far: how many days they took to get back to their high.
#'
#' **The history**: the falls of at least `min_depth` percent, the deepest first, the share of
#' days that closed that far below the high, and the days that closed at a new all-time high.
#'
#' With \eqn{c_t} the close of day \eqn{t}, \eqn{h_t = \max_{s \le t} c_s} the all-time high
#' so far and \eqn{n} the number of days, the distance from the high is
#'
#' \deqn{D_t = \left( \frac{c_t}{h_t} - 1 \right) \times 100}
#'
#' the rise needed to get back to the last high, \eqn{h_n}, is
#'
#' \deqn{R = \left( \frac{h_n}{c_n} - 1 \right) \times 100}
#'
#' and, with \eqn{d} the `min_depth`, the share of days that closed that far below the high is
#'
#' \deqn{\text{share} = \frac{100}{n} \sum_{t=1}^{n} [D_t \le -d]}
#'
#' where \eqn{[\cdot]} is 1 when the condition holds and 0 when it does not. The days at a new
#' high are \eqn{\sum_{t=2}^{n} [c_t > h_{t-1}]}. The `rank` of the current fall is 1 plus the
#' number of earlier falls that were deeper than it.
#' @param history price history of one index from [get_history()], with all of it: the highs
#'   are those of the history given
#' @param min_depth smallest fall of the history to list, in percent below the high
#' @return `NULL` when there are fewer than 2 prices, or a list with:
#'   \describe{
#'     \item{index, first_date, last_date, min_depth}{what was analyzed}
#'     \item{now}{`date` and `close` of the last day, `drawdown_pct`, `high_date`
#'       and `high_price` of the all-time high, `days_since_high`, and
#'       `rise_needed_pct` to get back to it. While the price is below the
#'       high also `low_date` and `low_price`, the lowest close since the
#'       high, `deepest_pct` how far that is below it, `rank` of the current
#'       fall among all the falls of the history by that depth, 1 for the
#'       deepest, and `earlier`, the earlier falls at least as deep, as rows of
#'       [compute_drawdown_episodes()]. At the high, `previous` holds the last fall of
#'       at least `min_depth` percent, or no rows.}
#'     \item{episodes}{the falls of at least `min_depth` percent from
#'       [compute_drawdown_episodes()], with their `rank` in front, 1 for the
#'       deepest}
#'     \item{series}{a row per day: `date`, `close`, `high` (the all-time
#'       high so far) and `drawdown_pct` (see [compute_drawdown()])}
#'     \item{share_under}{percent of the days that closed at least
#'       `min_depth` percent below the high}
#'     \item{new_highs}{days that closed at a new all-time high, the first
#'       day of the history left out}
#'   }
#' @importFrom utils head
#' @export
#' @examples
#' history <- data.frame(
#'   label = "Alpha (A)",
#'   timestamp = as.Date("2026-01-01") + 0:10,
#'   close = c(100, 120, 90, 130, 65, 70, 140, 100, 150, 110, 105)
#' )
#' analysis <- compute_drawdown_analysis(history = history)
#' analysis$now$drawdown_pct
#' analysis$episodes
#' generate_drawdown_text(analysis = analysis)
compute_drawdown_analysis <- function(history, min_depth = 20) {
  check_one(history = history)
  history <- history[is.finite(history$close) & history$close > 0, ]
  history <- history[order(history$timestamp), ]
  n <- nrow(history)
  if (n < 2) {
    return(NULL)
  }
  close <- history$close
  date <- as.Date(history$timestamp)
  high <- cummax(close)
  from_high <- compute_drawdown(close = close)
  all_episodes <- compute_drawdown_episodes(close = close, date = date)
  at_high <- max(which(close >= high))
  now <- list(
    date = date[n],
    close = close[n],
    drawdown_pct = from_high[n],
    high_date = date[at_high],
    high_price = close[at_high],
    days_since_high = as.numeric(date[n] - date[at_high]),
    rise_needed_pct = (close[at_high] / close[n] - 1) * 100
  )
  episodes <- all_episodes[all_episodes$depth_pct <= -min_depth, ]
  episodes <- data.frame(rank = seq_len(nrow(episodes)), episodes)
  if (any(all_episodes$ongoing)) {
    current <- all_episodes[all_episodes$ongoing, ]
    past <- all_episodes[!all_episodes$ongoing, ]
    now$low_date <- current$trough_date
    now$low_price <- current$trough_price
    now$deepest_pct <- current$depth_pct
    now$rank <- sum(past$depth_pct < current$depth_pct) + 1
    now$earlier <- past[past$depth_pct <= current$depth_pct, ]
  } else {
    now$previous <- utils::head(episodes[order(episodes$peak_date, decreasing = TRUE), ], 1)
  }
  result <- list(
    index = unique(history$label),
    first_date = date[1],
    last_date = date[n],
    min_depth = min_depth,
    now = now,
    episodes = episodes,
    series = data.frame(date = date, close = close, high = high, drawdown_pct = from_high),
    share_under = mean(from_high <= -min_depth) * 100,
    new_highs = sum(close[-1] > high[-n])
  )
  return(result)
}
##########################################################################################
# WRITE A DATE WITH ITS YEAR
##########################################################################################
#' @title Write a date with its year
#' @description Writes a date such as "6 Nov 2026" for the drawdown text.
#' @param date dates
#' @return character vector, a date as day, month and year
#' @noRd
#' @examples
#' golemstockindices:::format_long_date(date = as.Date("2026-11-06"))
format_long_date <- function(date) {
  result <- paste(format_short_date(date = date), format(date, "%Y"))
  return(result)
}
##########################################################################################
# WRITE A NUMBER OF DAYS
##########################################################################################
#' @title Write a number of days
#' @description Writes a number of days with its unit, such as "1 day" or "1,234 days".
#' @param days numbers of days
#' @return character vector, each number followed by "day" or "days"
#' @noRd
#' @examples
#' golemstockindices:::format_days(days = c(1, 1234))
format_days <- function(days) {
  result <- paste(format_number(x = days, digits = 0), ifelse(!is.na(days) & days == 1, "day", "days"))
  return(result)
}
##########################################################################################
# WRITE A SPREAD OF DAYS
##########################################################################################
#' @title Write a spread of days
#' @description Writes one number of days, or the range and median of several.
#' @param days numbers of days
#' @return character string, such as "3 days" or "10 to 30 days (median 20)"
#' @importFrom stats median
#' @noRd
#' @examples
#' golemstockindices:::format_spread(days = c(10, 20, 30))
#' golemstockindices:::format_spread(days = 5)
format_spread <- function(days) {
  if (length(days) == 1) {
    result <- format_days(days = days)
  } else {
    result <- sprintf(
      "%s to %s days (median %s)",
      format_number(x = min(days), digits = 0), format_number(x = max(days), digits = 0), format_number(x = stats::median(days), digits = 0)
    )
  }
  return(result)
}
##########################################################################################
# WRITE A NUMBER OF FALLS
##########################################################################################
#' @title Write a number of falls
#' @description Writes a number of falls with its unit, such as "1 fall" or "1,234 falls".
#' @param count number of falls
#' @return character string, the number followed by "fall" or "falls"
#' @noRd
#' @examples
#' golemstockindices:::format_falls(count = 1)
#' golemstockindices:::format_falls(count = 1234)
format_falls <- function(count) {
  result <- if (count == 1) "1 fall" else paste(format_number(x = count, digits = 0), "falls")
  return(result)
}
##########################################################################################
# WRITE THE DRAWDOWN ANALYSIS IN WORDS
##########################################################################################
#' @title Write the drawdown analysis in words
#' @description Writes sentences from the numbers of [compute_drawdown_analysis()] for the Drawdowns
#' tab.
#' @param analysis result of [compute_drawdown_analysis()]
#' @return list with `now` and `history`, each with a `headline` and `points`, a character
#'   vector of sentences
#' @export
#' @examples
#' history <- data.frame(
#'   label = "Alpha (A)",
#'   timestamp = as.Date("2026-01-01") + 0:10,
#'   close = c(100, 120, 90, 130, 65, 70, 140, 100, 150, 110, 105)
#' )
#' generate_drawdown_text(
#'   analysis = compute_drawdown_analysis(history = history)
#' )
generate_drawdown_text <- function(analysis) {
  result <- list(now = generate_drawdown_now_text(analysis = analysis), history = generate_drawdown_history_text(analysis = analysis))
  return(result)
}
##########################################################################################
# WRITE THE CURRENT FALL IN WORDS
##########################################################################################
#' @title Write the current fall in words
#' @description Writes the headline and the sentences of the card on the current fall.
#' @param analysis result of [compute_drawdown_analysis()]
#' @return list with a `headline` and `points`
#' @keywords internal
#' @examples
#' history <- data.frame(
#'   label = "Alpha (A)",
#'   timestamp = as.Date("2026-01-01") + 0:10,
#'   close = c(100, 120, 90, 130, 65, 70, 140, 100, 150, 110, 105)
#' )
#' golemstockindices:::generate_drawdown_now_text(
#'   analysis = compute_drawdown_analysis(history = history)
#' )
generate_drawdown_now_text <- function(analysis) {
  now <- analysis$now
  depth <- analysis$min_depth
  if (now$drawdown_pct == 0) {
    previous <- now$previous
    points <- c(
      sprintf(
        "The last close, %s on %s, is the highest in the index's history.",
        format_price(x = now$close), format_long_date(date = now$date)
      ),
      if (nrow(previous) == 0) {
        sprintf("It has had no fall of %d%% or more from a high.", depth)
      } else {
        sprintf(
          "The last fall of %d%% or more went %s%% from the high of %s, down to %s on %s; the index was back at the high on %s, %s after the peak.",
          depth, format_signed(x = previous$depth_pct), format_long_date(date = previous$peak_date),
          format_price(x = previous$trough_price), format_long_date(date = previous$trough_date),
          format_long_date(date = previous$recovery_date), format_days(days = previous$days_total)
        )
      }
    )
    return(list(headline = "Now: at an all-time high", points = points))
  }
  earlier <- now$earlier
  rank_text <- if (now$rank == 1) "its deepest fall ever" else paste("its", format_ordinal(x = now$rank), "deepest fall")
  points <- c(
    sprintf(
      "The all-time high: %s on %s, %s ago. The lowest close since: %s on %s, %s%%.",
      format_price(x = now$high_price), format_long_date(date = now$high_date), format_days(days = now$days_since_high),
      format_price(x = now$low_price), format_long_date(date = now$low_date), format_signed(x = now$deepest_pct)
    ),
    sprintf(
      "Back to the high takes a rise of %s%% from the last close of %s.",
      format_signed(x = now$rise_needed_pct), format_price(x = now$close)
    ),
    if (nrow(earlier) == 0) {
      sprintf("No earlier fall went as deep as %s%%.", format_signed(x = now$deepest_pct))
    } else {
      sprintf(
        "Earlier falls as deep as %s%% or deeper: %d. They got back to their high %s after the peak, and %s after the trough. This fall has lasted %s so far.",
        format_signed(x = now$deepest_pct), nrow(earlier), format_spread(days = earlier$days_total),
        format_spread(days = earlier$days_to_recover), format_days(days = now$days_since_high)
      )
    }
  )
  result <- list(
    headline = sprintf("Now: %s%% from the all-time high, in %s", format_signed(x = now$drawdown_pct), rank_text),
    points = points
  )
  return(result)
}
##########################################################################################
# WRITE THE FALLS OF THE HISTORY IN WORDS
##########################################################################################
#' @title Write the falls of the history in words
#' @description Writes the headline and the sentences of the card on the falls of the history.
#' @param analysis result of [compute_drawdown_analysis()]
#' @return list with a `headline` and `points`
#' @importFrom stats median
#' @keywords internal
#' @examples
#' history <- data.frame(
#'   label = "Alpha (A)",
#'   timestamp = as.Date("2026-01-01") + 0:10,
#'   close = c(100, 120, 90, 130, 65, 70, 140, 100, 150, 110, 105)
#' )
#' golemstockindices:::generate_drawdown_history_text(
#'   analysis = compute_drawdown_analysis(history = history)
#' )
generate_drawdown_history_text <- function(analysis) {
  episodes <- analysis$episodes
  depth <- analysis$min_depth
  since <- format_long_date(date = analysis$first_date)
  trading_days <- nrow(analysis$series)
  highs <- sprintf(
    "Of its %s trading days, %s%% closed %d%% or more below the high so far, and %s set a new all-time high.",
    format_number(x = trading_days, digits = 0), format_number(x = analysis$share_under, digits = 0), depth,
    if (analysis$new_highs == 0) "none" else format_number(x = analysis$new_highs, digits = 0)
  )
  if (nrow(episodes) == 0) {
    return(list(headline = sprintf("Since %s: no fall of %d%% or more", since, depth), points = highs))
  }
  deepest <- episodes[1, ]
  recovery_text <- if (deepest$ongoing) {
    "it has not gotten back to the high yet"
  } else {
    sprintf(
      "the index was back at the high on %s, %s after the peak",
      format_long_date(date = deepest$recovery_date), format_days(days = deepest$days_total)
    )
  }
  ended <- episodes[!episodes$ongoing, ]
  typical <- if (nrow(episodes) >= 3 && nrow(ended) >= 2) {
    sprintf(
      "The median fall: %s%%, with the trough %s after the peak; the falls that ended got back to the high a median of %s after it.",
      format_signed(x = stats::median(episodes$depth_pct)), format_days(days = stats::median(episodes$days_to_trough)),
      format_days(days = stats::median(ended$days_total))
    )
  }
  result <- list(
    headline = sprintf("Since %s: %s of %d%% or more", since, format_falls(count = nrow(episodes)), depth),
    points = c(
      sprintf(
        "The deepest: %s%%, from %s on %s to %s on %s; %s.",
        format_signed(x = deepest$depth_pct), format_price(x = deepest$peak_price), format_long_date(date = deepest$peak_date),
        format_price(x = deepest$trough_price), format_long_date(date = deepest$trough_date), recovery_text
      ),
      typical,
      highs
    )
  )
  return(result)
}
##########################################################################################
# DRAWDOWN CSV
##########################################################################################
#' @title Compute the falls of a drawdown analysis as one table
#' @description Computes the table behind the CSV button of the Drawdowns tab.
#' @param analysis result of [compute_drawdown_analysis()]
#' @return the `episodes` of the analysis, with the depth renamed `fall_pct`
#' @keywords internal
#' @examples
#' history <- data.frame(
#'   label = "Alpha (A)",
#'   timestamp = as.Date("2026-01-01") + 0:10,
#'   close = c(100, 120, 90, 130, 65, 70, 140, 100, 150, 110, 105)
#' )
#' golemstockindices:::compute_drawdown_falls(
#'   analysis = compute_drawdown_analysis(history = history)
#' )
compute_drawdown_falls <- function(analysis) {
  episodes <- analysis$episodes
  names(episodes)[names(episodes) == "depth_pct"] <- "fall_pct"
  return(episodes)
}
