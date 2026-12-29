##########################################################################################
# PERIODS AND NAMES
##########################################################################################
#' @title The periods of the seasonality analysis
#' @description For each period: the name of its groups, in the chart, the
#' table and the CSV file, and the words of the text.
#' @noRd
#' @examples
#' names(golemstockindices:::seasonality_periods)
#' golemstockindices:::seasonality_periods$month$groups
seasonality_periods <- list(
  day = list(group = "Day of the week", unit = "day", units = "days", groups = "days of the week", title = "returns by day of the week", digits = 2),
  week = list(group = "Week of the year", unit = "week", units = "weeks", groups = "weeks of the year", title = "returns by week of the year", digits = 1),
  month = list(group = "Month", unit = "month", units = "months", groups = "months", title = "returns by month", digits = 1),
  year = list(group = "Year of the cycle", unit = "year", units = "years", groups = "years of the cycle", title = "returns by year of the cycle", digits = 1),
  turn = list(
    group = "Days", unit = "day", units = "days", groups = "turn of the month and the rest of the month",
    title = "the turn of the month", digits = 2, effect = TRUE, per = "a day",
    about = "The turn of the month is the last trading day of a month and the first 3 of the next, when salaries and pension contributions tend to be invested."
  ),
  holiday = list(
    group = "Days", unit = "day", units = "days", groups = "days before a holiday and the other days",
    title = "the days before a holiday", digits = 2, effect = TRUE, per = "a day",
    about = "A day before a holiday is a trading day after which the exchange stays shut on a weekday, such as the day before Good Friday or Christmas. A closure of more than 5 calendar days, which only a gap in the data or a crisis leaves, does not count."
  ),
  santa = list(
    group = "Days", unit = "day", units = "days", groups = "days of the Santa rally and the other days",
    title = "the Santa rally", digits = 2, effect = TRUE, per = "a day",
    about = "The Santa rally is the last 5 trading days of December and the first 2 of January, as Yale Hirsch defined it in 1972."
  ),
  half = list(
    group = "Half of the year", unit = "half-year", units = "half-years", groups = "two halves of the year",
    title = "Sell in May, May to October against November to April", digits = 1, effect = TRUE, per = "a half-year",
    about = "\"Sell in May and go away\": May to October runs from the last close of April to the last close of October, and November to April from there to the last close of the next April."
  )
)
#' @title The periods of the seasonality analysis that compare a calendar effect with the rest
#' @description The effects of single days, whose returns are those of the
#' days, put in two groups by [compute_effect_days()].
#' @noRd
#' @examples
#' golemstockindices:::effect_day_periods
effect_day_periods <- c("turn", "holiday", "santa")
#' @title The weekdays of the day groups, in order
#' @noRd
#' @examples
#' golemstockindices:::weekday_names
weekday_names <- c("Monday", "Tuesday", "Wednesday", "Thursday", "Friday")
#' @title The years of the US presidential cycle, in the order of a term
#' @description An election year is divisible by 4, so the year %% 4 picks
#' the name from `cycle_years`.
#' @noRd
#' @examples
#' golemstockindices:::cycle_names
cycle_names <- c("Post-election", "Midterm", "Pre-election", "Election year")
#' @title The years of the US presidential cycle, by the remainder of the year divided by 4
#' @noRd
#' @examples
#' # position 1 is the election year, as year %% 4 is 0
#' golemstockindices:::cycle_years[2026 %% 4 + 1]
cycle_years <- c("Election year", "Post-election", "Midterm", "Pre-election")
##########################################################################################
# DATES AND CALENDAR EFFECTS
##########################################################################################
#' @title Compute the first and last day of periods
#' @description Computes the first and the last day of the period of each date.
#' @details Weeks run from Monday to Sunday, as in ISO 8601. Weekdays are
#' worked out from the date itself, not from the names of the locale.
#' @param date dates
#' @param period `"day"`, `"week"`, `"month"`, `"year"` or `"half"`, the halves of the year from May to October and from November to April
#' @return list with the `start` and the `end` of the period of each date
#' @keywords internal
#' @examples
#' golemstockindices:::compute_period_bounds(
#'   date = as.Date(c("2024-02-14", "2024-12-31")),
#'   period = "week"
#' )
compute_period_bounds <- function(date, period) {
  date <- as.Date(date)
  year <- as.POSIXlt(date)$year + 1900
  month <- as.POSIXlt(date)$mon + 1
  start <- switch(period,
    day = date,
    week = date - (as.POSIXlt(date)$wday + 6) %% 7,
    month = as.Date(format(date, "%Y-%m-01")),
    year = as.Date(format(date, "%Y-01-01")),
    half = as.Date(ifelse(month %in% 5:10, paste0(year, "-05-01"), paste0(year - (month <= 4), "-11-01")))
  )
  end <- switch(period,
    day = date,
    week = start + 6,
    # the first of the next month, less a day
    month = as.Date(format(start + 31, "%Y-%m-01")) - 1,
    year = as.Date(format(date, "%Y-12-31")),
    half = {
      start_year <- as.POSIXlt(start)$year + 1900
      as.Date(ifelse(as.POSIXlt(start)$mon == 4, paste0(start_year, "-10-31"), paste0(start_year + 1, "-04-30")))
    }
  )
  return(list(start = start, end = end))
}
#' @title Compute the ISO 8601 week number of dates
#' @description Computes the ISO 8601 week of the year of each date.
#' @details Week 1 is the week, Monday to Sunday, with the first Thursday of
#' the year, so the last days of December can be in week 1 and the first days
#' of January in week 52 or 53 of the year before. With \eqn{d_T} the day of
#' the year of the Thursday of the week, counted from 0 on 1 January, the
#' week is
#'
#' \deqn{w = \left\lfloor \frac{d_T}{7} \right\rfloor + 1}
#' @param date dates
#' @return integers from 1 to 53
#' @keywords internal
#' @examples
#' golemstockindices:::compute_iso_week(
#'   date = as.Date(c("2021-01-03", "2024-01-01", "2024-12-30"))
#' )
compute_iso_week <- function(date) {
  date <- as.Date(date)
  thursday <- date - (as.POSIXlt(date)$wday + 6) %% 7 + 3
  return(as.integer(as.POSIXlt(thursday)$yday %/% 7 + 1))
}
#' @title Compute the weekdays from a Monday of 1970
#' @description Computes the weekdays from a Monday of 1970 up to each date.
#' @details For counting the weekdays between two dates: the difference of
#' their counts. With \eqn{d} the days since Monday 5 January 1970, the count is
#'
#' \deqn{5 \left\lfloor \frac{d}{7} \right\rfloor + \min(d \bmod 7 + 1, 5)}
#' @param date dates, before 1970 too
#' @return numbers, as many as `date`
#' @noRd
#' @examples
#' # 5 weekdays a week: Monday 6 Jan 1970 to Monday 13 Jan 1970
#' golemstockindices:::compute_weekday_count(date = as.Date("1970-01-13")) -
#'   golemstockindices:::compute_weekday_count(date = as.Date("1970-01-06"))
compute_weekday_count <- function(date) {
  # days since Monday 5 January 1970; %/% and %% round down, before 1970 too
  days <- as.numeric(as.Date(date) - as.Date("1970-01-05"))
  return(5 * (days %/% 7) + pmin(days %% 7 + 1, 5))
}
#' @title Compute the trading days of a calendar effect
#' @description Computes whether each trading day of an index is in or out of a calendar effect, counting the trading days of the index itself, so its own holidays.
#' @details The effects are:
#' \describe{
#'   \item{turn}{The turn of the month: the last trading day of a month and
#'     the first 3 of the next.}
#'   \item{holiday}{The day before a holiday: a trading day after which the
#'     exchange stays shut on at least one weekday, for at most 5 calendar
#'     days; a longer closure is a gap in the data or a crisis.}
#'   \item{santa}{The Santa rally: the last 5 trading days of December and
#'     the first 2 of January.}
#' }
#' For the day before a holiday, the weekdays the exchange stays shut are
#' counted from the weekdays between the day and the next trading day,
#' \eqn{W(\mathrm{next} - 1) - W(\mathrm{day})}, with \eqn{W} the count of weekdays of
#' `compute_weekday_count()`, and a day is before a holiday when this is above 0
#' and the next trading day is at most 5 calendar days later.
#'
#' The first and the last month of the history, which may be cut short, have
#' no group for the turn of the month and the Santa rally, as the place of a
#' day in its month is not known, and the last day has none before a holiday,
#' as the next trading day is not known.
#' @param date trading days, sorted
#' @param period `"turn"`, `"holiday"` or `"santa"`
#' @return factor as long as `date`, the days in the effect first, `NA` for a day whose group is not known
#' @importFrom stats ave
#' @keywords internal
#' @examples
#' days <- as.Date("2024-03-25") + 0:14
#' days <- days[as.POSIXlt(days)$wday %in% 1:5 & days != as.Date("2024-03-29")]
#' data.frame(
#'   days,
#'   group = golemstockindices:::compute_effect_days(
#'     date = days,
#'     period = "holiday"
#'   )
#' )
compute_effect_days <- function(date, period = c("turn", "holiday", "santa")) {
  period <- match.arg(period)
  date <- as.Date(date)
  n <- length(date)
  if (period == "holiday") {
    after <- c(date[-1], NA)
    gap <- as.numeric(after - date)
    shut <- compute_weekday_count(date = after - 1) - compute_weekday_count(date = date)
    group <- ifelse(shut == 0, "Other days", ifelse(gap <= 5, "Before a holiday", NA))
    return(factor(group, levels = c("Before a holiday", "Other days")))
  }
  month <- format(date, "%Y-%m")
  from_start <- stats::ave(seq_len(n), month, FUN = seq_along)
  from_end <- stats::ave(seq_len(n), month, FUN = function(i) rev(seq_along(i)))
  calendar_month <- as.POSIXlt(date)$mon + 1
  group_levels <- switch(period,
    turn = c("Turn of the month", "Rest of the month"),
    santa = c("Santa rally", "Other days")
  )
  inside <- switch(period,
    turn = from_start <= 3 | from_end == 1,
    santa = (calendar_month == 12 & from_end <= 5) | (calendar_month == 1 & from_start <= 2)
  )
  group <- ifelse(inside, group_levels[1], group_levels[2])
  group[month == month[1] | month == month[n]] <- NA
  return(factor(group, levels = group_levels))
}
##########################################################################################
# COMPUTE THE RETURNS OF THE COMPLETE PERIODS OF AN INDEX
##########################################################################################
#' @title Compute the returns of the complete periods of an index
#' @description Computes the return of each complete period of an index, in percent, from its last close and the last close of the period before.
#' @details A period's return is as in [compute_monthly_returns()]. With \eqn{C_p} the
#' last close of period \eqn{p}, a day, an ISO 8601 week, a month, a year or a
#' half of the year, and \eqn{p - 1} the period just before it,
#'
#' \deqn{r_p = \left( \frac{C_p}{C_{p-1}} - 1 \right) \times 100}
#'
#' Markets close at weekends and on holidays, so a day's return runs from the
#' close of the trading day before, as long as it is at most 4 calendar days
#' earlier: a weekend or a long weekend, but not a gap in the data. Only
#' complete periods count: the period must have ended, either because the
#' history goes on after it or because its last close is on its last weekday,
#' and the period before must be the one just before it. So the first period,
#' which has none before it, and the current one, which has not ended, are
#' left out.
#'
#' Each return is put in a group: the day of the week for days, the ISO 8601
#' week of the year for weeks (Monday to Sunday), the month for months, and the
#' year of the 4-year US presidential cycle for years. The elections come in
#' years divisible by 4, such as 2024, so 2025 was a post-election year, 2026 a
#' midterm year and 2027 a pre-election year.
#'
#' The calendar effects put the returns in two groups: `"turn"`,
#' `"holiday"` and `"santa"` split the returns of the days into those in and
#' out of the turn of the month, the day before a holiday or the Santa rally
#' (see [compute_effect_days()]), and `"half"` splits them into the halves of the year,
#' May to October and November to April, of "Sell in May and go away".
#' @param history price history of one index from [get_history()], with `timestamp` and `close` columns
#' @param period `"day"`, `"week"`, `"month"` or `"year"`, or a calendar effect: `"turn"`, `"holiday"`, `"santa"` or `"half"`
#' @return data frame with a row per complete period, the oldest first: `start` and `end`, the first and last day of the period, `group`, a factor with the groups in their natural order, and `return_pct`
#' @export
#' @examples
#' # the weekdays of 2024 to the end of April
#' days <- as.Date("2024-01-01") + 0:120
#' days <- days[as.POSIXlt(days)$wday %in% 1:5]
#' history <- data.frame(timestamp = days, close = 100 * 1.001^seq_along(days))
#' compute_seasonal_returns(history = history, period = "month")
#' head(compute_seasonal_returns(history = history, period = "day"))
compute_seasonal_returns <- function(history, period = c("day", "week", "month", "year", "turn", "holiday", "santa", "half")) {
  period <- match.arg(period)
  check_one(history = history)
  history <- history[is.finite(history$close) & history$close > 0, ]
  history <- history[order(history$timestamp), ]
  if (period %in% effect_day_periods) {
    returns <- compute_seasonal_returns(history = history, period = "day")
    date <- as.Date(history$timestamp)
    returns$group <- compute_effect_days(date = date, period = period)[match(returns$start, date)]
    returns <- returns[!is.na(returns$group), ]
    rownames(returns) <- NULL
    return(returns)
  }
  date <- as.Date(history$timestamp)
  bounds <- compute_period_bounds(date = date, period = period)
  # the last close of each period
  last <- !duplicated(bounds$start, fromLast = TRUE)
  start <- bounds$start[last]
  end <- bounds$end[last]
  last_date <- date[last]
  close <- history$close[last]
  n <- length(close)
  if (n < 2) {
    return(data.frame(start = as.Date(character()), end = as.Date(character()), group = factor(), return_pct = numeric()))
  }
  previous <- c(NA, seq_len(n - 1))
  # the last weekday of each period: a period whose last close is on it has ended, and
  # every period but the last one has ended, as the history goes on after it
  last_weekday <- end - c(2, 0, 0, 0, 0, 0, 1)[as.POSIXlt(end)$wday + 1]
  ended <- c(rep(TRUE, n - 1), last_date[n] >= last_weekday[n])
  follows <- if (period == "day") {
    c(FALSE, as.numeric(start[-1] - last_date[-n]) <= 4)
  } else {
    previous_start <- switch(period,
      week = start - 7,
      month = as.Date(format(start - 1, "%Y-%m-01")),
      year = as.Date(paste0(as.integer(format(start, "%Y")) - 1, "-01-01")),
      half = compute_period_bounds(date = start - 1, period = "half")$start
    )
    c(FALSE, start[-n] == previous_start[-1])
  }
  returns <- data.frame(
    start = start,
    end = end,
    return_pct = (close / close[previous] - 1) * 100
  )[ended & follows, ]
  returns$group <- switch(period,
    day = factor(weekday_names[(as.POSIXlt(returns$start)$wday + 6) %% 7 + 1], levels = weekday_names),
    week = factor(compute_iso_week(date = returns$start), levels = 1:53),
    month = factor(month.abb[as.POSIXlt(returns$start)$mon + 1], levels = month.abb),
    year = factor(cycle_years[(as.POSIXlt(returns$start)$year + 1900) %% 4 + 1], levels = cycle_names),
    half = factor(ifelse(as.POSIXlt(returns$start)$mon == 4, "May to October", "November to April"),
      levels = c("May to October", "November to April")
    )
  )
  # a price on a weekend, which some old histories have, belongs to no weekday
  returns <- returns[!is.na(returns$group), ]
  rownames(returns) <- NULL
  return(returns[c("start", "end", "group", "return_pct")])
}
##########################################################################################
# SEASONALITY ANALYSIS
##########################################################################################
#' @title Analyze the seasonality of an index
#' @description Analyzes whether some days of the week, weeks of the year, months or years of the US presidential cycle bring better returns than others.
#' @details The returns of the complete periods (see [compute_seasonal_returns()]) are
#' summed up by group, and a Kruskal-Wallis test asks whether the differences
#' between the groups are larger than chance would give. The test compares the
#' ranks of the returns, so a few extreme months do not decide it, but it takes
#' the returns as independent, which market returns are only roughly: calm and
#' wild stretches come in runs.
#'
#' The calendar effects (`"turn"`, `"holiday"`, `"santa"` and `"half"`,
#' see [compute_seasonal_returns()]) have two groups, the returns in the effect and the
#' rest, for which the test is the same as a Wilcoxon rank-sum test.
#'
#' For each group \eqn{g} with \eqn{n_g} returns \eqn{r}, the share of the
#' returns above 0 is
#'
#' \deqn{\mathrm{up} = 100 \cdot \frac{\#\{ r > 0 \}}{n_g}}
#'
#' and the mean, the median, the best and the worst return are those of the
#' group. With \eqn{G} groups, \eqn{N} returns in all and \eqn{R_g} the sum of
#' the ranks of the returns of group \eqn{g}, the Kruskal-Wallis statistic and
#' its p-value are
#'
#' \deqn{H = \frac{\frac{12}{N(N+1)} \sum_{g} \frac{R_g^2}{n_g} - 3(N+1)}{1 - \sum_j (t_j^3 - t_j) / (N^3 - N)}, \qquad p = P(\chi^2_{G-1} \ge H)}
#'
#' where \eqn{t_j} are the sizes of the groups of tied returns, as
#' [stats::kruskal.test()] has it. The p-value is 1 when all returns are equal.
#' @param history price history of one index from [get_history()], with all of it
#' @param period `"day"`, `"week"`, `"month"` or `"year"`, or a calendar effect: `"turn"` (the turn of the month), `"holiday"` (the day before a holiday), `"santa"` (the Santa rally) or `"half"` (Sell in May)
#' @return `NULL` when the history has no complete period with one before it, or a list with `index` and `period` (what was analyzed), `returns` (the returns of [compute_seasonal_returns()]), `groups` (a row per group that has returns, in their natural order: `group`, `returns` (how many), `mean_pct`, `median_pct`, `up_pct` (the share of the returns above 0), `best_pct` and `worst_pct`), `all` (the same numbers for all the returns together, as a list) and `p_value` (of the Kruskal-Wallis test, `NA` when fewer than two groups have returns, or no group has two)
#' @importFrom stats median kruskal.test
#' @export
#' @examples
#' # a made-up history of weekdays, so that the example needs no download
#' set.seed(1)
#' days <- as.Date("2018-01-01") + 0:2500
#' days <- days[as.POSIXlt(days)$wday %in% 1:5]
#' close <- 100 * exp(cumsum(rnorm(length(days), 0.0003, 0.01)))
#' history <- data.frame(
#'   label = "Alpha", timestamp = days, open = close, high = close * 1.01,
#'   low = close * 0.99, close = close, volume = 1e6
#' )
#' analysis <- compute_seasonality_analysis(history = history, period = "month")
#' analysis$groups
#' analysis$p_value
#' generate_seasonality_text(analysis = analysis)
compute_seasonality_analysis <- function(history, period = c("day", "week", "month", "year", "turn", "holiday", "santa", "half")) {
  period <- match.arg(period)
  returns <- compute_seasonal_returns(history = history, period = period)
  if (nrow(returns) == 0) {
    return(NULL)
  }
  summarize_returns <- function(x) {
    return(list(
      returns = length(x), mean_pct = mean(x), median_pct = stats::median(x), up_pct = mean(x > 0) * 100,
      best_pct = max(x), worst_pct = min(x)
    ))
  }
  groups <- droplevels(returns$group)
  rows <- lapply(split(returns$return_pct, groups), function(x) as.data.frame(summarize_returns(x)))
  group_summary <- data.frame(group = factor(levels(groups), levels = levels(groups)), do.call(rbind, rows), row.names = NULL)
  p_value <- if (nlevels(groups) >= 2 && any(group_summary$returns >= 2)) {
    tryCatch(stats::kruskal.test(returns$return_pct, groups)$p.value, error = function(e) NA_real_)
  } else {
    NA_real_
  }
  # returns that are all the same give no statistic, and no difference between the groups
  if (is.nan(p_value)) p_value <- 1
  return(list(
    index = unique(history$label),
    period = period,
    returns = returns,
    groups = group_summary,
    all = summarize_returns(returns$return_pct),
    p_value = p_value
  ))
}
##########################################################################################
# WRITE A P-VALUE
##########################################################################################
#' @title Write a p-value
#' @description Writes a p-value as text, such as "p = 0.035", or "p < 0.001" when it is smaller.
#' @param p p-value
#' @return string
#' @noRd
#' @examples
#' golemstockindices:::format_p_value(p = 0.0004)
#' golemstockindices:::format_p_value(p = 0.0345)
format_p_value <- function(p) {
  return(if (p < 0.001) "p < 0.001" else paste("p =", format(signif(p, 2), scientific = FALSE)))
}
##########################################################################################
# COMPUTE THE DECIMALS OF THE RETURNS OF A PERIOD
##########################################################################################
#' @title Compute the decimals of the returns of a period
#' @description Computes the number of decimals the text shows the returns of a period with.
#' @param period period of [compute_seasonal_returns()]
#' @return number of decimals
#' @noRd
#' @examples
#' golemstockindices:::compute_return_digits(period = "week")
compute_return_digits <- function(period) {
  return(seasonality_periods[[period]]$digits)
}
##########################################################################################
# WRITE THE NAME OF A GROUP
##########################################################################################
#' @title Write the name of a group
#' @description Writes the name of a group as the text shows it, such as "week 7" or "March".
#' @param group name of the group, such as "Mar", or its number for a week
#' @param period period of [compute_seasonal_returns()]
#' @return character vector as long as `group`
#' @noRd
#' @examples
#' golemstockindices:::generate_group_label(group = "Mar", period = "month")
#' golemstockindices:::generate_group_label(group = 7, period = "week")
generate_group_label <- function(group, period) {
  return(switch(period,
    week = paste("week", group),
    month = month.name[match(as.character(group), month.abb)],
    as.character(group)
  ))
}
##########################################################################################
# WRITE THE LINE OF A GROUP
##########################################################################################
#' @title Write the line of a group
#' @description Writes the mean, the median and how often the returns of a group were up.
#' @param row one row of the `groups` of [compute_seasonality_analysis()]
#' @param period period of [compute_seasonal_returns()]
#' @return string
#' @noRd
#' @examples
#' row <- data.frame(
#'   group = "Mar", mean_pct = 1.2, median_pct = 1.5, up_pct = 60, returns = 30
#' )
#' golemstockindices:::generate_group_line(row = row, period = "month")
generate_group_line <- function(row, period) {
  digits <- compute_return_digits(period = period)
  label <- generate_group_label(group = row$group, period = period)
  return(sprintf(
    "%s: mean %s%%, median %s%%, up %s of %s times (%s%%).",
    paste0(toupper(substr(label, 1, 1)), substring(label, 2)), format_signed(x = row$mean_pct, digits = digits), format_signed(x = row$median_pct, digits = digits),
    format_number(x = round(row$up_pct * row$returns / 100), digits = 0), format_number(x = row$returns, digits = 0), format_number(x = row$up_pct, digits = 0)
  ))
}
##########################################################################################
# WRITE THE SEASONALITY ANALYSIS IN WORDS
##########################################################################################
#' @title Write the seasonality analysis in words
#' @description Writes sentences from the numbers of [compute_seasonality_analysis()], for the Seasonality tab.
#' @details The sentences are the best and the worst group, or for a calendar
#' effect its two groups, and whether the differences between the groups could
#' be chance.
#' @param analysis result of [compute_seasonality_analysis()]
#' @return list with `groups` and `chance`, each with a `headline` and `points`, a character vector of sentences
#' @export
#' @examples
#' # a made-up history of weekdays, so that the example needs no download
#' set.seed(1)
#' days <- as.Date("2018-01-01") + 0:2500
#' days <- days[as.POSIXlt(days)$wday %in% 1:5]
#' close <- 100 * exp(cumsum(rnorm(length(days), 0.0003, 0.01)))
#' history <- data.frame(
#'   label = "Alpha", timestamp = days, open = close, high = close * 1.01,
#'   low = close * 0.99, close = close, volume = 1e6
#' )
#' generate_seasonality_text(
#'   analysis = compute_seasonality_analysis(history = history, period = "day")
#' )
generate_seasonality_text <- function(analysis) {
  result <- list(groups = generate_seasonality_groups_text(analysis = analysis), chance = generate_seasonality_chance_text(analysis = analysis))
  return(result)
}
##########################################################################################
# WRITE THE BEST AND THE WORST GROUP IN WORDS
##########################################################################################
#' @title Write the best and the worst group in words
#' @description Writes the best and the worst group of an analysis by the mean return.
#' @details The groups compared are those with at least half the returns of the
#' largest group: week 53, which only some years have, would otherwise often
#' come first or last by luck. With \eqn{n_g} the returns of group \eqn{g}, a
#' group is left out when \eqn{n_g < \max_h n_h / 2}. A calendar effect gives
#' both of its groups, however few the returns of the effect, and how the
#' effect is defined.
#' @param analysis result of [compute_seasonality_analysis()]
#' @return list with a `headline` and `points`
#' @keywords internal
#' @examples
#' # a made-up history of weekdays, so that the example needs no download
#' set.seed(1)
#' days <- as.Date("2018-01-01") + 0:2500
#' days <- days[as.POSIXlt(days)$wday %in% 1:5]
#' close <- 100 * exp(cumsum(rnorm(length(days), 0.0003, 0.01)))
#' history <- data.frame(
#'   label = "Alpha", timestamp = days, open = close, high = close * 1.01,
#'   low = close * 0.99, close = close, volume = 1e6
#' )
#' analysis <- compute_seasonality_analysis(history = history, period = "month")
#' golemstockindices:::generate_seasonality_groups_text(analysis = analysis)
generate_seasonality_groups_text <- function(analysis) {
  words <- seasonality_periods[[analysis$period]]
  digits <- compute_return_digits(period = analysis$period)
  groups <- analysis$groups
  label <- function(group) generate_group_label(group = group, period = analysis$period)
  all_returns <- analysis$all
  together <- sprintf(
    "All %s %s together: mean %s%%, median %s%%, up %s%% of the time.",
    format_number(x = all_returns$returns, digits = 0), words$units, format_signed(x = all_returns$mean_pct, digits = digits),
    format_signed(x = all_returns$median_pct, digits = digits), format_number(x = all_returns$up_pct, digits = 0)
  )
  if (isTRUE(words$effect)) {
    # "rest of the month" in the middle of a sentence, but "November to April"
    lower <- function(text) if (analysis$period == "half") text else tolower(text)
    # the effect against the rest: both groups, however few the returns of the effect
    points <- c(vapply(seq_len(nrow(groups)), function(i) generate_group_line(row = groups[i, ], period = analysis$period), ""), together, words$about)
    headline <- if (nrow(groups) == 2) {
      sprintf(
        "%s: mean %s%% %s; %s: %s%%",
        label(groups$group[1]), format_signed(x = groups$mean_pct[1], digits = digits), words$per,
        lower(label(groups$group[2])), format_signed(x = groups$mean_pct[2], digits = digits)
      )
    } else {
      sprintf("Only %s so far: mean %s%% %s", lower(label(groups$group[1])), format_signed(x = groups$mean_pct[1], digits = digits), words$per)
    }
    return(list(headline = headline, points = points))
  }
  # a group with few returns, such as week 53, which only some years have, owes its rank to luck
  few <- groups$returns < max(groups$returns) / 2
  ranked <- groups[!few, ]
  best <- ranked[which.max(ranked$mean_pct), ]
  worst <- ranked[which.min(ranked$mean_pct), ]
  points <- c(
    generate_group_line(row = best, period = analysis$period),
    if (nrow(ranked) > 1) generate_group_line(row = worst, period = analysis$period),
    if (any(few)) {
      sprintf(
        "Left out of the best and the worst, with fewer than half the returns of the others: %s.",
        paste0(label(groups$group[few]), " (", groups$returns[few], ")", collapse = ", ")
      )
    },
    together,
    if (analysis$period == "year") {
      "The cycle follows the US presidential elections, held in years divisible by 4 such as 2016, 2020 and 2024: the year after is post-election (2017, 2021, 2025), then midterm (2018, 2022, 2026) and pre-election (2019, 2023, 2027)."
    }
  )
  headline <- if (nrow(ranked) > 1) {
    sprintf(
      "Best %s: %s, mean %s%%; worst: %s, %s%%",
      if (analysis$period == "year") "year of the cycle" else words$unit,
      label(best$group), format_signed(x = best$mean_pct, digits = digits), label(worst$group), format_signed(x = worst$mean_pct, digits = digits)
    )
  } else {
    sprintf("Only %s so far: mean %s%%", label(best$group), format_signed(x = best$mean_pct, digits = digits))
  }
  return(list(headline = headline, points = points))
}
##########################################################################################
# WRITE WHETHER THE DIFFERENCES COULD BE CHANCE
##########################################################################################
#' @title Write whether the differences could be chance
#' @description Writes the p-value of the Kruskal-Wallis test of an analysis and what it says about chance.
#' @param analysis result of [compute_seasonality_analysis()]
#' @return list with a `headline` and `points`
#' @keywords internal
#' @examples
#' # a made-up history of weekdays, so that the example needs no download
#' set.seed(1)
#' days <- as.Date("2018-01-01") + 0:2500
#' days <- days[as.POSIXlt(days)$wday %in% 1:5]
#' close <- 100 * exp(cumsum(rnorm(length(days), 0.0003, 0.01)))
#' history <- data.frame(
#'   label = "Alpha", timestamp = days, open = close, high = close * 1.01,
#'   low = close * 0.99, close = close, volume = 1e6
#' )
#' analysis <- compute_seasonality_analysis(history = history, period = "month")
#' golemstockindices:::generate_seasonality_chance_text(analysis = analysis)
generate_seasonality_chance_text <- function(analysis) {
  words <- seasonality_periods[[analysis$period]]
  groups <- analysis$groups
  returns <- analysis$returns
  p_value <- analysis$p_value
  span <- sprintf(
    "The returns run from %s to %s: %s %s, %s per group.",
    format_long_date(date = min(returns$start)), format_long_date(date = max(returns$end)), format_number(x = nrow(returns), digits = 0), words$units,
    if (min(groups$returns) == max(groups$returns)) format_number(x = min(groups$returns), digits = 0) else paste(format_number(x = min(groups$returns), digits = 0), "to", format_number(x = max(groups$returns), digits = 0))
  )
  if (is.na(p_value)) {
    return(list(
      headline = paste("Too few", words$units, "to test"),
      points = c(span, sprintf("Testing whether the %s differ takes returns in at least two of them, and two in one.", words$groups))
    ))
  }
  luck <- if (isTRUE(words$effect)) {
    "The effect got its name because traders saw it in past prices, so the same prices tend to confirm it, and a pattern of the past need not hold: markets change, and a pattern that traders know about tends to fade."
  } else {
    sprintf(
      "With %d %s to pick from, the best one looks good partly by luck, and a pattern of the past need not hold: markets change, and a pattern that traders know about tends to fade.",
      nrow(groups), words$groups
    )
  }
  test <- sprintf(
    "A Kruskal-Wallis test asks whether the returns of the %s could all come from the same distribution: %s, so differences as large as these would turn up %s.",
    words$groups, format_p_value(p = p_value),
    if (p_value < 0.001) "less than once in 1,000 histories in which they did not matter" else sprintf("in about %s%% of histories in which they did not matter", format_number(x = p_value * 100, digits = if (p_value < 0.01) 1 else 0))
  )
  return(list(
    headline = if (p_value < 0.05) {
      sprintf("The %s differ by more than chance usually gives (%s)", words$groups, format_p_value(p = p_value))
    } else {
      sprintf("The differences between the %s could well be chance (%s)", words$groups, format_p_value(p = p_value))
    },
    points = c(test, span, luck)
  ))
}
##########################################################################################
# SEASONALITY TABLE
##########################################################################################
#' @title Compute the groups of a seasonality analysis as one table
#' @description Computes the groups of an analysis as the table behind the CSV button of the Seasonality tab.
#' @param analysis result of [compute_seasonality_analysis()]
#' @return the `groups` of the analysis, with the period in front and the group column named after the period, such as `month`
#' @keywords internal
#' @examples
#' # a made-up history of weekdays, so that the example needs no download
#' set.seed(1)
#' days <- as.Date("2018-01-01") + 0:2500
#' days <- days[as.POSIXlt(days)$wday %in% 1:5]
#' close <- 100 * exp(cumsum(rnorm(length(days), 0.0003, 0.01)))
#' history <- data.frame(
#'   label = "Alpha", timestamp = days, open = close, high = close * 1.01,
#'   low = close * 0.99, close = close, volume = 1e6
#' )
#' analysis <- compute_seasonality_analysis(history = history, period = "month")
#' golemstockindices:::compute_seasonality_groups(analysis = analysis)
compute_seasonality_groups <- function(analysis) {
  groups <- analysis$groups
  names(groups)[1] <- gsub(" ", "_", tolower(seasonality_periods[[analysis$period]]$group))
  return(groups)
}
