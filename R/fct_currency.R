##########################################################################################
# CURRENCY CHOICES
##########################################################################################
#' @title List the currencies of the Performance and Compare tabs
#' @description Lists the choices of their currency pickers.
#' @noRd
#' @examples
#' golemstockindices:::currency_choices
currency_choices <- c("Local currencies" = "local", "US dollars" = "USD", "Euros" = "EUR")
#' @title Name the currencies of the chart titles
#' @description Names each currency for the titles of the charts.
#' @noRd
#' @examples
#' golemstockindices:::currency_names[["EUR"]]
currency_names <- c(USD = "US dollars", EUR = "euros")
##########################################################################################
# DAYS A RATE STANDS IN
##########################################################################################
#' @title Set the days an exchange rate stands in for the days after it
#' @description Sets how many days back a rate stands in for a day without one.
#' @details A day without a rate of its own, such as a holiday of the currency markets or a day
#' Yahoo Finance lacks, takes the last rate before it, but only from the week before: the rates
#' of Yahoo Finance have gaps of months, such as that of the Brazilian real from September 2004
#' to February 2006, across which the last rate would be far off.
#' @noRd
#' @examples
#' golemstockindices:::rate_days
rate_days <- 7
##########################################################################################
# WILD RATES
##########################################################################################
#' @title Compute which exchange rates are far from the rates around them
#' @description Computes which rate is more than 15% from the median of the 21 trading days around it,
#' and then, of the rest, one more than 8% from the median of 7 days.
#' @details The daily rates of Yahoo Finance have errors on a few days, some of them wild, such
#' as a Taiwan dollar worth 16 times as much on 24 October 2011, or a run of days of late 2013
#' that put the rupiah 18% off. A real jump, such as that of the Swiss franc when its cap on the
#' euro ended in January 2015, takes the median with it, so it stays. The first and last days of
#' the history, which have no days on both sides, are kept.
#'
#' A rate \eqn{q_t} is left out when
#'
#' \deqn{\left| \ln \frac{q_t}{\tilde{q}^{(w)}_t} \right| > \ln (1 + a)}
#'
#' where \eqn{\tilde{q}^{(w)}_t} is the running median of \eqn{w} days centered on day
#' \eqn{t}. The first pass has \eqn{w = 21} and \eqn{a = 0.15}. The second pass has
#' \eqn{w = 7} and \eqn{a = 0.08}, and works on the rates that are left. A history shorter than
#' \eqn{w} has no rate left out in that pass.
#' @param rate numeric vector of the daily rates of a currency, sorted by date, without `NA`
#' @return logical vector as long as `rate`, `TRUE` for the rates to leave out
#' @importFrom stats runmed
#' @export
#' @examples
#' rate <- c(rep(1.02, 15), rep(0.86, 15))
#' rate[22] <- 0.086
#' which(compute_bad_rates(rate = rate))
compute_bad_rates <- function(rate) {
  away <- function(rate, days, limit) {
    if (length(rate) < days) {
      return(rep(FALSE, length(rate)))
    }
    abs(log(rate / stats::runmed(rate, days, endrule = "keep"))) > log(1 + limit)
  }
  bad <- away(rate = rate, days = 21, limit = 0.15)
  bad[!bad] <- away(rate = rate[!bad], days = 7, limit = 0.08)
  return(bad)
}
##########################################################################################
# EXCHANGE RATES
##########################################################################################
#' @title Get daily exchange rates against the US dollar
#' @description Gets the daily rates of Yahoo Finance, such as `EUR=X`, the euros a US dollar
#' buys.
#' @details The rates go back as far as Yahoo Finance has them: 1996 for the yen, 2001 to 2006
#' for the other currencies. They are downloaded, kept on disk and brought up to date like the
#' prices of the indices (see [get_index_histories()]). The rates of weekends, when the currency
#' markets are closed and Yahoo Finance has a few stray ones, are left out, and so are those far
#' from the rates around them (see [compute_bad_rates()]).
#' @param currencies character vector of currency codes, such as "EUR": the US dollar, which
#'   needs no rate, and `NA` are left out
#' @return data frame with a row per currency and day: `currency`, `timestamp` (a Date) and
#'   `per_usd`, the units of the currency a US dollar buys; a currency whose rates cannot be
#'   downloaded has no rows
#' @export
#' @examples
#' # downloads from Yahoo Finance, kept in a temporary folder;
#' # no rows when offline
#' old <- options(stockindices.cache_dir = tempfile())
#' head(get_currency_rates(currencies = "EUR"))
#' options(old)
get_currency_rates <- function(currencies) {
  no_rates <- data.frame(currency = character(), timestamp = as.Date(character()), per_usd = numeric())
  currencies <- setdiff(unique(currencies[!is.na(currencies)]), "USD")
  if (length(currencies) == 0) {
    return(no_rates)
  }
  symbols <- data.frame(
    label = currencies,
    symbol = paste0(currencies, "=X"),
    from = rep(as.Date(NA), length(currencies))
  )
  histories <- get_index_histories(indices = symbols)
  rates <- lapply(seq_along(currencies), function(i) {
    currency_history <- histories[[i]]
    if (is.null(currency_history)) {
      return(NULL)
    }
    currency_history <- currency_history[
      as.POSIXlt(currency_history$timestamp)$wday %in% 1:5 & currency_history$close > 0,
    ]
    currency_history <- currency_history[!compute_bad_rates(rate = currency_history$close), ]
    data.frame(
      currency = rep(currencies[i], nrow(currency_history)),
      timestamp = currency_history$timestamp,
      per_usd = currency_history$close
    )
  })
  rates <- do.call(rbind, rates)
  if (is.null(rates)) {
    return(no_rates)
  }
  rownames(rates) <- NULL
  return(rates)
}
##########################################################################################
# PRICE CONVERSION
##########################################################################################
#' @title Convert the prices of indices to one currency
#' @description Converts the open, high, low and close of each index to US dollars or euros.
#' @details Each price, in the money of the shares of its index, is multiplied by the rate of
#' its day, the units of the new currency that a unit of that money buys, worked out through
#' the US dollar from the rates of Yahoo Finance (see [get_currency_rates()]). For the open, high,
#' low and close
#'
#' \deqn{P^{\text{to}}_t = P_t \, \frac{q^{\text{to}}_t}{q^{\text{from}}_t}}
#'
#' where \eqn{q^c_t} is the units of currency \eqn{c} that a US dollar buys on day \eqn{t}, and
#' \eqn{q^{\text{USD}}_t = 1}. A price in yen, for example, becomes euros with the euros per
#' dollar over the yen per dollar.
#'
#' A day without a rate of its own takes the last rate of the week before it; the days without
#' one, as before the rates start, between 1996 and 2006 depending on the currency, are left
#' out. The volume, the VIX, which is not in the money of any shares, and the indices already
#' in the currency are left as they are. The daily rates are not taken at the close of each
#' exchange, so the change of a single day mixes in a few hours of the moves of the currency;
#' over weeks and months this matters little.
#' @param history price history from [get_history()]
#' @param to `"local"` to leave every index in the money of its shares, `"USD"` for US dollars
#'   or `"EUR"` for euros
#' @param indices data frame of indices from [get_indices()], for the currency of each
#' @param rates exchange rates from [get_currency_rates()], downloaded when `NULL`
#' @return `history`, with `open`, `high`, `low` and `close` in the currency, without the days
#'   that have no rate
#' @export
#' @examples
#' history <- data.frame(
#'   label = "Nikkei 225",
#'   timestamp = as.Date(c("2024-01-04", "2024-01-05")),
#'   open = 33000,
#'   high = 33500,
#'   low = 32800,
#'   close = c(33288, 33377),
#'   volume = 0
#' )
#' rates <- data.frame(
#'   currency = c("JPY", "JPY", "EUR", "EUR"),
#'   timestamp = as.Date(
#'     c("2024-01-04", "2024-01-05", "2024-01-04", "2024-01-05")
#'   ),
#'   per_usd = c(144.6, 144.6, 0.913, 0.915)
#' )
#' convert_prices(history = history, to = "USD", rates = rates)
#' convert_prices(history = history, to = "EUR", rates = rates)
#' # downloads from Yahoo Finance, kept in a temporary folder
#' # the S&P 500 and the DAX in euros, each starting at 100
#' options(stockindices.cache_dir = tempfile())
#' history <- get_history(
#'   labels = c("S&P 500", "DAX"),
#'   start_date = as.Date("2020-01-01")
#' )
#' if (!is.null(history)) {
#'   euros <- convert_prices(history = history, to = "EUR")
#'   if (nrow(euros) > 0) {
#'     plot_compare(
#'       prices = compute_normalized_prices(history = euros),
#'       currency = "EUR"
#'     )
#'   }
#' }
convert_prices <- function(history, to = c("local", "USD", "EUR"), indices = get_indices(), rates = NULL) {
  to <- match.arg(to)
  if (to == "local" || is.null(history) || nrow(history) == 0) {
    return(history)
  }
  from <- indices$currency[match(history$label, indices$label)]
  convert <- !is.na(from) & from != to
  if (!any(convert)) {
    return(history)
  }
  if (is.null(rates)) {
    rates <- get_currency_rates(currencies = c(from[convert], to))
  }
  # the units of a currency a dollar buys on each day, from the last rate of the week before at most
  per_usd <- function(currency, dates) {
    if (currency == "USD") {
      return(rep(1, length(dates)))
    }
    rates_of_currency <- rates[rates$currency == currency, ]
    rates_of_currency <- rates_of_currency[order(rates_of_currency$timestamp), ]
    last_rate <- findInterval(as.numeric(dates), as.numeric(rates_of_currency$timestamp))
    found <- last_rate > 0
    found[found] <- as.numeric(dates[found] - rates_of_currency$timestamp[last_rate[found]]) <= rate_days
    rate <- rep(NA_real_, length(dates))
    rate[found] <- rates_of_currency$per_usd[last_rate[found]]
    return(rate)
  }
  conversion_factor <- rep(1, nrow(history))
  for (currency in unique(from[convert])) {
    rows <- which(convert & from == currency)
    dates <- as.Date(history$timestamp[rows])
    conversion_factor[rows] <- per_usd(currency = to, dates = dates) / per_usd(currency = currency, dates = dates)
  }
  for (column in intersect(c("open", "high", "low", "close"), names(history))) {
    history[[column]] <- history[[column]] * conversion_factor
  }
  history <- history[!is.na(conversion_factor), ]
  rownames(history) <- NULL
  return(history)
}
##########################################################################################
# WRITE THE INDICES A CONVERSION LEFT OUT
##########################################################################################
#' @title Write the indices a conversion left out
#' @description Writes the sentence above the charts that names the indices
#' [convert_prices()] left out.
#' @details The line sits above the charts of the Performance and Compare tabs:
#' [convert_prices()] leaves out an index whose exchange rates cannot be downloaded.
#' @param labels labels of the indices before the conversion
#' @param converted labels of the indices after it
#' @return character string, or `NULL` when no index was left out
#' @noRd
#' @examples
#' golemstockindices:::generate_missing_rates_text(
#'   labels = c("DAX", "Bovespa", "DAX"),
#'   converted = "DAX"
#' )
#' # NULL when nothing was left out
#' golemstockindices:::generate_missing_rates_text(
#'   labels = "DAX",
#'   converted = "DAX"
#' )
generate_missing_rates_text <- function(labels, converted) {
  left_out <- setdiff(unique(labels), unique(converted))
  if (length(left_out) == 0) {
    return(NULL)
  }
  result <- sprintf(
    "No exchange rates for %s right now, so %s left out.",
    str_and_list(x = left_out), if (length(left_out) == 1) "it is" else "they are"
  )
  return(result)
}
