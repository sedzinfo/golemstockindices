##########################################################################################
# NORMALIZE PRICES
##########################################################################################
#' @title Normalize close prices to 100
#' @description Divides the close of each index by its first close on or after the date by which all of them have started, times 100.
#' @details Every index starts at 100 on its first close in that period, so their lines can be
#' compared directly: 150 means the price rose by half since then. With
#' \eqn{C_{i,t}} the close of index \eqn{i} on day \eqn{t}, the `index`
#' column is
#'
#' \deqn{I_{i,t} = 100 \, \frac{C_{i,t}}{C_{i,t_i}}, \quad t \ge t_i = \min \{ t \ge t_0 : C_{i,t} \text{ exists} \}, \quad t_0 = \max_i \min \{ t : C_{i,t} \text{ exists} \}}
#'
#' where \eqn{t_0} is the date by which all indices have started, and
#' \eqn{t_i} the first day of index \eqn{i} from then on: later than \eqn{t_0}
#' when index \eqn{i} has no close on \eqn{t_0}, such as on a holiday of its market.
#' @param history price history from [get_history()], with `label`, `timestamp` and `close` columns, sorted by index and date
#' @return `history` from the first common date on, with an `index` column
#' @importFrom stats ave
#' @export
#' @examples
#' history <- data.frame(
#'   label = rep(c("Alpha (A)", "Beta (B)"), each = 3),
#'   timestamp = rep(as.Date("2024-01-01") + 0:2, 2),
#'   close = c(10, 11, 12, 200, 180, 220)
#' )
#' compute_normalized_prices(history = history)
compute_normalized_prices <- function(history) {
  first_date <- as.Date(
    max(tapply(as.numeric(history$timestamp), history$label, min)),
    origin = "1970-01-01"
  )
  prices <- history[history$timestamp >= first_date, ]
  prices$index <- stats::ave(prices$close, prices$label, FUN = function(x) x / x[1] * 100)
  return(prices)
}
##########################################################################################
# RELATIVE PRICES
##########################################################################################
#' @title Compute prices relative to one index
#' @description Divides the normalized price of each index by that of a base index, times 100.
#' @details This is the relative strength of each index against the base,
#' 100 on the first common date, as in [compute_normalized_prices()]. A line that rises
#' did better than the base, one that falls did worse, and 120 means 20%
#' better since the start. The exchanges have holidays of their own, so on a
#' day the base has no close, its last close before stands in. With
#' \eqn{I} the normalized prices and \eqn{b} the base, the `index` column is
#'
#' \deqn{R_{i,t} = 100 \, \frac{I_{i,t}}{I_{b,s(t)}}, \quad s(t) = \max \{ s \le t : \text{the base has a close on } s \}}
#'
#' and `base_index` is \eqn{I_{b,s(t)}}. A row with no such day \eqn{s} is left out.
#' @param prices prices from [compute_normalized_prices()]
#' @param base label of the index to divide by, one of those of `prices`
#' @return the rows of `prices` of the other indices, with `index` the ratio to the base times 100, the base's own `index` in `base_index`, and `base`
#' @export
#' @examples
#' history <- data.frame(
#'   label = rep(c("Alpha (A)", "Beta (B)"), each = 3),
#'   timestamp = rep(as.Date("2024-01-01") + 0:2, 2),
#'   close = c(10, 11, 12, 200, 180, 220)
#' )
#' compute_relative_prices(
#'   prices = compute_normalized_prices(history = history),
#'   base = "Beta (B)"
#' )
compute_relative_prices <- function(prices, base) {
  if (!base %in% prices$label) stop("base must be one of the indices of prices", call. = FALSE)
  base_prices <- prices[prices$label == base, ]
  base_prices <- base_prices[order(base_prices$timestamp), ]
  others <- prices[prices$label != base, ]
  # the base's last close on or before each day
  base_row <- findInterval(as.numeric(others$timestamp), as.numeric(base_prices$timestamp))
  others <- others[base_row > 0, ]
  base_index <- base_prices$index[base_row[base_row > 0]]
  others$base_index <- base_index
  others$index <- others$index / base_index * 100
  others$base <- rep(base, nrow(others))
  rownames(others) <- NULL
  return(others)
}
##########################################################################################
# COMPUTE MONTHLY RETURNS OF AN INDEX
##########################################################################################
#' @title Compute monthly returns of an index
#' @description Computes the return of each month, in percent, from its last close and the last close of the month before.
#' @details The first month, and the months still to come, are `NA`. With
#' \eqn{C_m} the last close of month \eqn{m}, the return is
#'
#' \deqn{r_m = \left( \frac{C_m}{C_{m-1}} - 1 \right) \times 100}
#'
#' rounded to 2 decimals.
#' @param history price history of one index from [get_history()], with `timestamp` and `close` columns, sorted by date
#' @return year by month matrix of returns in percent, rounded to 2 decimals, with the years as row names and `month.abb` as column names
#' @importFrom utils head
#' @export
#' @examples
#' history <- data.frame(
#'   timestamp = as.Date(c("2024-01-31", "2024-02-29", "2024-03-31")),
#'   close = c(100, 110, 121)
#' )
#' compute_monthly_returns(history = history)
compute_monthly_returns <- function(history) {
  check_one(history = history)
  month_close <- tapply(history$close, format(history$timestamp, "%Y-%m"), function(x) x[length(x)])
  month_return <- round((month_close / c(NA, utils::head(month_close, -1)) - 1) * 100, 2)
  months <- names(month_close)
  calendar <- tapply(
    month_return,
    list(substr(months, 1, 4), factor(as.integer(substr(months, 6, 7)), levels = 1:12)),
    sum
  )
  colnames(calendar) <- month.abb
  return(calendar)
}
##########################################################################################
# MOVING AVERAGE
##########################################################################################
#' @title Compute the moving average of prices
#' @description Computes the mean of the last `days` closes, that day included, for each day.
#' @details This is the simple moving average, so the first `days - 1` days
#' have none. With \eqn{C_t} the close of day \eqn{t} and \eqn{n} the number
#' of `days`,
#'
#' \deqn{\mathrm{SMA}_t = \frac{1}{n} \sum_{k=0}^{n-1} C_{t-k}, \quad t \ge n}
#' @param close numeric vector of close prices, sorted by date
#' @param days number of days to average, such as 50 or 200
#' @return numeric vector as long as `close`, `NA` for the first `days - 1` days, and all `NA` when there are fewer than `days` closes, as for an index younger than the average
#' @importFrom stats filter
#' @export
#' @examples
#' compute_moving_average(close = c(1, 2, 3, 4, 5), days = 3)
compute_moving_average <- function(close, days) {
  if (days > length(close)) {
    return(rep(NA_real_, length(close)))
  }
  return(as.numeric(stats::filter(close, rep(1 / days, days), sides = 1)))
}
##########################################################################################
# BOLLINGER BANDS
##########################################################################################
#' @title Compute the Bollinger bands of prices
#' @description Computes the moving average of the last `days` closes and the bands `width` standard deviations above and below it.
#' @details These are John Bollinger's bands. They widen when the index swings
#' and narrow when it is calm; a close outside them is far from its recent
#' level. The moving average is that of [compute_moving_average()]. The standard
#' deviation is that of the closes in the window, divided by `days` and not
#' `days - 1`, as Bollinger defined it. With \eqn{n} the `days` and \eqn{w}
#' the `width`,
#'
#' \deqn{M_t = \mathrm{SMA}_t, \quad s_t = \sqrt{\frac{1}{n} \sum_{k=0}^{n-1} (C_{t-k} - M_t)^2}, \quad U_t = M_t + w \, s_t, \quad L_t = M_t - w \, s_t}
#' @param close numeric vector of close prices, sorted by date
#' @param days number of days of the average, 20 by default
#' @param width number of standard deviations from the average to the bands, 2 by default
#' @return data frame as long as `close` with `middle`, `upper` and `lower`, `NA` for the first `days - 1` days
#' @importFrom stats embed
#' @export
#' @examples
#' compute_bollinger_bands(close = c(10, 11, 12, 11, 10, 12, 14), days = 3)
compute_bollinger_bands <- function(close, days = 20, width = 2) {
  middle <- compute_moving_average(close = close, days = days)
  n <- length(close)
  variance <- rep(NA_real_, n)
  if (n >= days) {
    # the closes of each window, a row per day: the squared distances from the window's own
    # average, which the mean of the squares less the square of the mean would lose in rounding
    windows <- stats::embed(close, days)
    variance[days:n] <- rowMeans((windows - middle[days:n])^2)
  }
  spread <- width * sqrt(variance)
  return(data.frame(middle = middle, upper = middle + spread, lower = middle - spread))
}
##########################################################################################
# RELATIVE STRENGTH INDEX
##########################################################################################
#' @title Compute the relative strength index of prices
#' @description Computes J. Welles Wilder's relative strength index, from 0 to 100, from the average daily rise and fall.
#' @details The index is the share of the average daily rise in the average
#' daily move. The first averages are the means of the rises and the falls of
#' the first `days` days; after that each day counts for `1 / days` of the
#' average and the day before for the rest, as Wilder smoothed them. Traders
#' read above 70 as overbought, a run up that may pause, and below 30 as
#' oversold. With \eqn{n} the `days`, \eqn{u_k = \max(C_{k+1} - C_k, 0)} the
#' rise and \eqn{d_k = \max(C_k - C_{k+1}, 0)} the fall of day \eqn{k + 1},
#' the averages are
#'
#' \deqn{\bar{u}_n = \frac{1}{n} \sum_{k=1}^{n} u_k, \quad \bar{u}_k = \frac{n-1}{n} \bar{u}_{k-1} + \frac{1}{n} u_k, \quad k > n}
#'
#' and the same for \eqn{\bar{d}_k}. The index of day \eqn{k + 1} is
#'
#' \deqn{\mathrm{RSI}_{k+1} = 100 - \frac{100}{1 + \bar{u}_k / \bar{d}_k}}
#'
#' It is 100 when \eqn{\bar{d}_k = 0} and \eqn{\bar{u}_k > 0}, and 50 when both
#' are 0. The first value is that of day \eqn{n + 1}.
#' @param close numeric vector of close prices, sorted by date
#' @param days number of days of the averages, 14 by default
#' @return numeric vector as long as `close`, `NA` for the first `days` days, 100 when the index only rose and 50 when it did not move
#' @importFrom stats filter
#' @export
#' @examples
#' compute_rsi(close = c(100, 101, 102, 101, 103, 104, 103, 105), days = 3)
compute_rsi <- function(close, days = 14) {
  n <- length(close)
  result <- rep(NA_real_, n)
  if (n <= days) {
    return(result)
  }
  change <- diff(close)
  rise <- pmax(change, 0)
  fall <- pmax(-change, 0)
  smooth <- function(x) {
    first <- mean(x[seq_len(days)])
    rest <- x[-seq_len(days)]
    if (length(rest) == 0) {
      return(first)
    }
    return(c(first, as.numeric(stats::filter(rest / days, (days - 1) / days, method = "recursive", init = first))))
  }
  up <- smooth(rise)
  down <- smooth(fall)
  value <- ifelse(down == 0, ifelse(up == 0, 50, 100), 100 - 100 / (1 + up / down))
  result[(days + 1):n] <- value
  return(result)
}
##########################################################################################
# DRAWDOWN
##########################################################################################
#' @title Compute the drawdown of prices
#' @description Computes how far each close is below the highest close up to that day, in percent.
#' @details The highest close up to a day is the all-time high so far: the
#' drawdown is 0 on a new high and -50 at half of it.
#'
#' \deqn{D_t = \left( \frac{C_t}{\max_{s \le t} C_s} - 1 \right) \times 100}
#' @param close numeric vector of close prices, sorted by date
#' @return numeric vector as long as `close`, from -100 to 0
#' @export
#' @examples
#' compute_drawdown(close = c(100, 120, 90, 130, 65))
compute_drawdown <- function(close) {
  return((close / cummax(close) - 1) * 100)
}
##########################################################################################
# MONTHS BACK
##########################################################################################
#' @title Compute dates moved back by months
#' @description Computes each date moved back `n` months, to the same day of the month or the last day of a shorter month.
#' @details A month before 31 March is 28 February (29 in a leap year), where
#' [seq()] would overflow to 3 March, and a year before 29 February is 28
#' February.
#' @param date dates
#' @param n number of months back, 12 for a year
#' @return dates, as many as `date`
#' @export
#' @examples
#' compute_months_back(
#'   date = as.Date(c("2025-03-31", "2025-05-15")),
#'   n = 1
#' )
#' compute_months_back(
#'   date = as.Date("2024-02-29"),
#'   n = 12
#' )
compute_months_back <- function(date, n) {
  day <- as.POSIXlt(date)
  # months since January 1900, the origin of the years of POSIXlt
  month <- day$year * 12 + day$mon - n
  first_day <- function(month) as.Date(ISOdate(month %/% 12 + 1900, month %% 12 + 1, 1))
  start <- first_day(month)
  return(start + pmin(day$mday, as.numeric(first_day(month + 1) - start)) - 1)
}
##########################################################################################
# CURRENT STREAK
##########################################################################################
#' @title Compute the current run of rises or falls
#' @description Computes how many closes in a row, up to the last one, rose or fell from the close before.
#' @details A close equal to the one before ends a run.
#' @param close numeric vector of close prices, sorted by date
#' @return integer: positive for rises, such as 3 for three rises in a row, negative for falls, and 0 when the last close did not move or there is only one
#' @export
#' @examples
#' compute_streak(close = c(100, 99, 101, 102, 103))
#' compute_streak(close = c(100, 101, 99, 98))
compute_streak <- function(close) {
  moves <- sign(diff(close))
  n <- length(moves)
  if (n == 0 || is.na(moves[n]) || moves[n] == 0) {
    return(0L)
  }
  # the first move back from the last one that is not the same, a missing close included
  broken <- which(is.na(rev(moves)) | rev(moves) != moves[n])
  run <- if (length(broken) == 0) n else broken[1] - 1
  return(as.integer(run * moves[n]))
}
##########################################################################################
# INDEX SUMMARY
##########################################################################################
#' @title Compute where each index stands
#' @description Computes, for each index of a price history, its last close, its changes since earlier days, its trend of the last year and its distance from its highs.
#' @details For each index: its last close, and the change in percent since the
#' close before, since the last close at least a week and 1, 3, 6 and 9 months
#' before, since the last close of the year before (year to date) and since
#' the last close at least a year before, and how far it is below its highest
#' close. Pass the whole history, as the highest close is that of the history
#' given. The months are counted with [compute_months_back()]: a month before 31 March
#' is the last day of February, and a year before 29 February is 28 February.
#'
#' It also gives the trend of the last year: the current run of rises or falls
#' (see [compute_streak()]), how far the last close is from its 200-day average (see
#' [compute_moving_average()]), and from the lowest and the highest close of the last
#' 52 weeks, the closes after the day a year before.
#'
#' With \eqn{C_T} the last close, on day \eqn{T}, and \eqn{t_k} the last day at
#' or before the reference day of each change, which is the day before (`day_pct`),
#' \eqn{T} less 7 days (`week_pct`), \eqn{T} less \eqn{n} months for 1, 3, 6, 9
#' and 12 months (`month_pct`, `month3_pct`, `month6_pct`, `month9_pct` and
#' `year_pct`), and for `ytd_pct` the last close before 1 January of the year of
#' \eqn{T}, a change is
#'
#' \deqn{\Delta_k = \left( \frac{C_T}{C_{t_k}} - 1 \right) \times 100}
#'
#' The distance from the highest close of the history is
#' \eqn{(C_T / \max C - 1) \times 100} (`from_high_pct`), and from the average
#'
#' \deqn{\mathrm{from\_average200} = \left( \frac{C_T}{\mathrm{SMA}_{200,T}} - 1 \right) \times 100}
#'
#' With \eqn{L} and \eqn{H} the lowest and the highest close after the day a
#' year before \eqn{T}, `from_low52_pct` is \eqn{(C_T / L - 1) \times 100} and
#' `from_high52_pct` is \eqn{(C_T / H - 1) \times 100}.
#' @param history price history from [get_history()], with `label`, `timestamp` and `close` columns
#' @return data frame with a row per index, in the order of their first rows in `history`: `label`, `date` and `close` of the last day, `day_pct`, `week_pct`, `month_pct`, `month3_pct`, `month6_pct`, `month9_pct`, `ytd_pct`, `year_pct`, `high` and `high_date` of the highest close, `from_high_pct` (from -100 to 0), `first_date`, the first day of the history, `streak`, `average200` and `from_average200_pct`, `low52` and `from_low52_pct` (0 or more), and `high52` and `from_high52_pct` (from -100 to 0); a change is `NA` when the history does not go back far enough, and the average when it has fewer than 200 closes
#' @importFrom utils tail
#' @export
#' @examples
#' history <- data.frame(
#'   label = "Alpha",
#'   timestamp = as.Date(
#'     c("2024-12-31", "2025-06-30", "2025-12-31", "2026-01-02", "2026-01-05")
#'   ),
#'   close = c(100, 150, 120, 126, 132)
#' )
#' compute_index_summary(history = history)
compute_index_summary <- function(history) {
  rows <- lapply(unique(history$label), function(label) {
    index_history <- history[history$label == label, ]
    index_history <- index_history[order(index_history$timestamp), ]
    n <- nrow(index_history)
    last <- index_history$close[n]
    date <- index_history$timestamp[n]
    change <- function(before) if (length(before) == 0) NA_real_ else (last / utils::tail(before, 1) - 1) * 100
    months_change <- function(months) {
      return(change(index_history$close[index_history$timestamp <= compute_months_back(date = date, n = months)]))
    }
    high <- which.max(index_history$close)
    last_year <- index_history$close[index_history$timestamp > compute_months_back(date = date, n = 12)]
    average200 <- utils::tail(compute_moving_average(close = index_history$close, days = 200), 1)
    return(data.frame(
      label = label,
      date = date,
      close = last,
      day_pct = change(index_history$close[-n]),
      week_pct = change(index_history$close[index_history$timestamp <= date - 7]),
      month_pct = months_change(1),
      month3_pct = months_change(3),
      month6_pct = months_change(6),
      month9_pct = months_change(9),
      ytd_pct = change(index_history$close[index_history$timestamp < as.Date(format(date, "%Y-01-01"))]),
      year_pct = months_change(12),
      high = index_history$close[high],
      high_date = index_history$timestamp[high],
      from_high_pct = (last / index_history$close[high] - 1) * 100,
      first_date = index_history$timestamp[1],
      streak = compute_streak(close = index_history$close),
      average200 = average200,
      from_average200_pct = (last / average200 - 1) * 100,
      low52 = min(last_year),
      from_low52_pct = (last / min(last_year) - 1) * 100,
      high52 = max(last_year),
      from_high52_pct = (last / max(last_year) - 1) * 100
    ))
  })
  return(do.call(rbind, rows))
}
##########################################################################################
# PERFORMANCE PERIODS
##########################################################################################
#' @title List the periods of the Performance tab
#' @description Lists the periods of [compute_index_summary()] that [compute_performance()] and [plot_performance()] take, shortest first.
#' @details The period "ytd", this year, comes before the year.
#' @noRd
#' @examples
#' golemstockindices:::performance_periods
performance_periods <- c("day", "week", "month", "month3", "month6", "month9", "ytd", "year")
##########################################################################################
# PERFORMANCE DATA
##########################################################################################
#' @title Compute the change of each index over a period
#' @description Computes the data of the Performance tab: the change of each index over a period, the best first.
#' @details The data are those of the chart of [plot_performance()] and of its
#' CSV file. The indices without a currency, the VIX, are left out, as it
#' measures the fear in the market rather than the value of shares, and so are
#' the indices without the change, such as those younger than the period.
#' @param summary result of [compute_index_summary()]
#' @param indices data frame of indices from [get_indices()]
#' @param period `"day"`, `"week"`, `"month"`, `"month3"`, `"month6"`, `"month9"` (3, 6 and 9 months), `"ytd"` (year to date) or `"year"`
#' @param currency `"local"` for a summary of the prices in the money of each index, or the currency they were converted to with [convert_prices()], `"USD"` or `"EUR"`, which then fills the `currency` column
#' @return data frame with a row per index, the best first: `label`, `region`, `currency`, `type` ("total return" or "price", see [get_indices()]), `date` and `close` of the last day, and `change_pct`, the change over the period in percent
#' @keywords internal
#' @examples
#' index_changes <- data.frame(
#'   label = c("S&P 500", "DAX", "VIX"),
#'   date = as.Date("2026-11-06"),
#'   close = c(6700, 23500, 19),
#'   day_pct = c(0.4, -0.8, 5),
#'   week_pct = 1,
#'   month_pct = 2,
#'   month3_pct = 4,
#'   month6_pct = 8,
#'   month9_pct = 12,
#'   ytd_pct = c(14, 18, -10),
#'   year_pct = 15
#' )
#' golemstockindices:::compute_performance(
#'   summary = index_changes,
#'   indices = get_indices(),
#'   period = "day"
#' )
compute_performance <- function(summary, indices, period = performance_periods, currency = "local") {
  period <- match.arg(period)
  shares <- indices[!is.na(indices$currency), c("label", "region", "currency", "type")]
  changes <- merge(summary[c("label", "date", "close", paste0(period, "_pct"))], shares, by = "label")
  names(changes)[names(changes) == paste0(period, "_pct")] <- "change_pct"
  if (currency != "local") changes$currency <- rep(currency, nrow(changes))
  changes <- changes[!is.na(changes$change_pct), c("label", "region", "currency", "type", "date", "close", "change_pct")]
  changes <- changes[order(-changes$change_pct), ]
  rownames(changes) <- NULL
  return(changes)
}
##########################################################################################
# WRITE THE LINE ABOVE THE OVERVIEW TABLE
##########################################################################################
#' @title Write the line above the overview table
#' @description Writes the day most indices last closed on and the indices whose last close is of another day.
#' @details The indices of another day come by day, newest first. The exchanges
#' of Asia-Pacific close hours before those of Europe and the Americas, a
#' holiday leaves an index a day behind, and a special session, such as the
#' hour of trading of Mumbai on the evening of Diwali, can put one ahead, even
#' on a weekend. A region whose indices all share a day is named as a region,
#' a few indices by their labels, and more by their number, as the Date column
#' of the table has the day of each.
#' @param summary result of [compute_index_summary()]
#' @param indices data frame of indices from [get_indices()], for the regions
#' @return string, such as "Daily closes from Yahoo Finance, up to 6 Nov 2026; 8 Nov 2026 for Sensex"
#' @noRd
#' @examples
#' last_days <- data.frame(
#'   label = c("S&P 500", "Nikkei 225", "DAX"),
#'   date = as.Date(c("2026-11-06", "2026-11-06", "2026-11-05"))
#' )
#' indices <- data.frame(
#'   label = last_days$label,
#'   region = c("US", "Asia-Pacific", "Europe")
#' )
#' # the index a day behind is named
#' golemstockindices:::generate_closes_text(
#'   summary = last_days,
#'   indices = indices
#' )
generate_closes_text <- function(summary, indices) {
  dates <- summary$date
  counts <- table(format(dates))
  # the day most indices share, the newest of a tie
  main <- max(as.Date(names(counts)[counts == max(counts)]))
  text <- paste0("Daily closes from Yahoo Finance, up to ", format_long_date(date = main))
  others <- sort(unique(dates[dates != main]), decreasing = TRUE)
  if (length(others) == 0) {
    return(text)
  }
  regions <- c(
    US = "the US indices", Americas = "the other indices of the Americas",
    Europe = "the European indices", "Asia-Pacific" = "the Asia-Pacific indices"
  )
  known <- indices[indices$label %in% summary$label, ]
  parts <- character(length(others))
  for (i in seq_along(others)) {
    labels <- summary$label[dates == others[i]]
    whole <- Filter(function(region) {
      members <- known$label[known$region == region]
      return(length(members) > 0 && all(members %in% labels))
    }, names(regions))
    rest <- setdiff(labels, known$label[known$region %in% whole])
    who <- if (length(rest) > 4) {
      c(regions[whole], paste(length(rest), if (length(whole) > 0) "other indices" else "indices"))
    } else {
      c(regions[whole], rest)
    }
    parts[i] <- paste(format_long_date(date = others[i]), "for", str_and_list(x = unname(who)))
  }
  return(paste0(text, "; ", paste(parts, collapse = "; ")))
}
