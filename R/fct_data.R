##########################################################################################
# CONSTANTS OF THE DOWNLOADS
##########################################################################################
#' @title Minutes before a kept price history is brought up to date
#' @noRd
#' @examples
#' golemstockindices:::history_minutes
history_minutes <- 60
#' @title Address of the daily prices of Yahoo Finance
#' @noRd
#' @examples
#' paste0(golemstockindices:::yahoo_url, "%5EGSPC")
yahoo_url <- "https://query1.finance.yahoo.com/v8/finance/chart/"
#' @title User agent of the downloads
#' @description Yahoo Finance refuses requests that do not look like they
#' come from a browser.
#' @noRd
#' @examples
#' golemstockindices:::user_agent
user_agent <- "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0 Safari/537.36"
#' @title Folder and object of the disk cache, see `get_disk_cache()`
#' @noRd
#' @examples
#' ls(golemstockindices:::disk)
disk <- new.env(parent = emptyenv())
##########################################################################################
# DISK CACHE
##########################################################################################
#' @title Get the disk cache of the downloads
#' @description Gets the cache in which the price histories are kept between R sessions.
#' @details The histories survive R restarts: by default in the cache folder of
#' the package from [tools::R_user_dir()], or in the folder set with
#' `options(stockindices.cache_dir = )`. Delete the folder to start over.
#' @return [cachem::cache_disk()] object
#' @importFrom cachem cache_disk
#' @importFrom tools R_user_dir
#' @keywords internal
#' @examples
#' old <- options(stockindices.cache_dir = tempfile())
#' golemstockindices:::get_disk_cache()$keys()
#' options(old)
get_disk_cache <- function() {
  cache_dir <- getOption("stockindices.cache_dir", tools::R_user_dir("golemstockindices", which = "cache"))
  if (!identical(disk$dir, cache_dir)) {
    disk$cache <- cachem::cache_disk(cache_dir, max_size = 200 * 1024^2)
    disk$dir <- cache_dir
  }
  return(disk$cache)
}
##########################################################################################
# STOCK MARKET INDICES
##########################################################################################
#' @title Get the stock market indices of the app
#' @description Gets the major indices of the US, the rest of the Americas, Europe, Africa and Asia-Pacific, and the VIX, with their symbols on Yahoo Finance.
#' @details The `label` column holds the names, such as "S&P 500", that pick
#' indices in [get_history()]. The VIX is a measure of the expected volatility
#' of the S&P 500, in percent a year, so its currency and type are `NA`. The
#' Bovespa starts in 1995: in the hyperinflation of Brazil before the real, its
#' returns of thousands of percent a year in the money of the time would swamp
#' every analysis.
#' @return data frame with a row per index: `label`, `symbol` on Yahoo Finance, `region` ("US", "Americas", "Europe", "Africa" or "Asia-Pacific"), `currency` of the shares, `type` ("total return" for the performance indices, in which the dividends are reinvested, such as the DAX, or "price" for those that leave them out, such as the S&P 500) and `from`, the first day to keep, or `NA` to keep all of the history
#' @export
#' @examples
#' get_indices()
get_indices <- function() {
  indices <- data.frame(
    label = c(
      "S&P 500", "Dow Jones", "Nasdaq Composite", "Nasdaq-100", "NYSE Composite",
      "Russell 2000", "VIX",
      "S&P/TSX Composite", "Bovespa", "IPC Mexico",
      "STOXX Europe 600", "Euro Stoxx 50", "FTSE 100", "FTSE 250", "FTSE All-Share",
      "DAX", "MDAX", "SDAX", "TecDAX",
      "CAC 40", "IBEX 35", "FTSE MIB", "SMI",
      "Euronext 100", "Next 150", "BEL 20", "AEX", "ATX",
      "ISEQ All Share", "PSI",
      "OMX Stockholm 30", "OMX Copenhagen 25", "OMX Helsinki 25", "OSEBX",
      "OMX Tallinn", "OMX Riga", "OMX Vilnius",
      "Athens General", "BIST 100",
      "FTSE/JSE Top 40",
      "Nikkei 225", "Shanghai Composite", "Shenzhen Component", "Hang Seng", "Hang Seng China Enterprises",
      "KOSPI", "KOSDAQ", "Taiwan Weighted", "Sensex",
      "Straits Times", "ASX 200", "All Ordinaries",
      "NZX 50", "IDX Composite", "FTSE Bursa Malaysia KLCI"
    ),
    symbol = c(
      "^GSPC", "^DJI", "^IXIC", "^NDX", "^NYA",
      "^RUT", "^VIX",
      "^GSPTSE", "^BVSP", "^MXX",
      "^STOXX", "^STOXX50E", "^FTSE", "^FTMC", "^FTAS",
      "^GDAXI", "^MDAXI", "^SDAXI", "^TECDAX",
      "^FCHI", "^IBEX", "FTSEMIB.MI", "^SSMI",
      "^N100", "^N150", "^BFX", "^AEX", "^ATX",
      "^ISEQ", "PSI20.LS",
      "^OMX", "^OMXC25", "^OMXH25", "OSEBX.OL",
      "^OMXTGI", "^OMXRGI", "^OMXVGI",
      "GD.AT", "XU100.IS",
      "^J200.JO",
      "^N225", "000001.SS", "399001.SZ", "^HSI", "^HSCE",
      "^KS11", "^KQ11", "^TWII", "^BSESN",
      "^STI", "^AXJO", "^AORD",
      "^NZ50", "^JKSE", "^KLSE"
    ),
    region = c(
      rep("US", 7),
      rep("Americas", 3),
      rep("Europe", 29),
      rep("Africa", 1),
      rep("Asia-Pacific", 15)
    ),
    currency = c(
      "USD", "USD", "USD", "USD", "USD", "USD", NA,
      "CAD", "BRL", "MXN",
      "EUR", "EUR", "GBP", "GBP", "GBP",
      "EUR", "EUR", "EUR", "EUR",
      "EUR", "EUR", "EUR", "CHF",
      "EUR", "EUR", "EUR", "EUR", "EUR",
      "EUR", "EUR",
      "SEK", "DKK", "EUR", "NOK",
      "EUR", "EUR", "EUR",
      "EUR", "TRY",
      "ZAR",
      "JPY", "CNY", "CNY", "HKD", "HKD",
      "KRW", "KRW", "TWD", "INR",
      "SGD", "AUD", "AUD",
      "NZD", "IDR", "MYR"
    ),
    stringsAsFactors = FALSE
  )

  # the performance indices, in which the dividends of the companies are reinvested: Yahoo
  # Finance names them P (DAX P, MDAX P), GI (gross index) or Gross
  total_return <- c("Bovespa", "DAX", "MDAX", "SDAX", "TecDAX", "OSEBX", "OMX Tallinn", "OMX Riga", "OMX Vilnius", "NZX 50")
  indices$type <- ifelse(is.na(indices$currency), NA, ifelse(indices$label %in% total_return, "total return", "price"))

  indices$from <- as.Date(
    ifelse(indices$label == "Bovespa", "1995-01-01", NA)
  )

  return(indices)
}
# get_indices <- function() {
#   indices <- data.frame(
#     label = c("S&P 500", "Dow Jones", "Nasdaq Composite", "Russell 2000", "S&P/TSX Composite", "Bovespa",
#               "STOXX Europe 600", "Euro Stoxx 50", "FTSE 100", "DAX", "CAC 40", "IBEX 35", "FTSE MIB", "SMI",
#               "Athens General", "Nikkei 225", "Shanghai Composite", "Hang Seng", "KOSPI", "Sensex", "ASX 200",
#               "VIX"),
#     symbol = c("^GSPC", "^DJI", "^IXIC", "^RUT", "^GSPTSE", "^BVSP", "^STOXX", "^STOXX50E", "^FTSE",
#                "^GDAXI", "^FCHI", "^IBEX", "FTSEMIB.MI", "^SSMI", "GD.AT", "^N225", "000001.SS",
#                "^HSI", "^KS11", "^BSESN", "^AXJO",  "^VIX"),
#     region = c(rep("US", 4), rep("Americas", 2), rep("Europe", 9), rep("Asia-Pacific", 6), "US"),
#     currency = c(rep("USD", 4),
#                  "CAD", "BRL",
#                  "EUR", "EUR", "GBP", "EUR", "EUR", "EUR", "EUR", "CHF", "EUR",
#                  "JPY", "CNY", "HKD", "KRW", "INR", "AUD", NA)
#   )
#   indices$from <- as.Date(ifelse(indices$label == "Bovespa", "1995-01-01", NA))
#   indices
# }
##########################################################################################
# PARSE A YAHOO FINANCE ANSWER
##########################################################################################
#' @title Read the daily prices of a Yahoo Finance answer
#' @description Reads the daily prices of the JSON text that Yahoo Finance answers with.
#' @details Days without a close, which Yahoo Finance has for some holidays,
#' are left out, and so is the last day while its market is still open, as its
#' close is not final yet. The dates are those of the exchange. Yahoo Finance
#' keeps the levels with the rounding errors of single precision, such as
#' 4554.97998046875 for 4554.98, so they are rounded to the 7 significant
#' digits single precision holds, and to at least the 2 decimals indices are
#' published with: 4554.98 for an index, and 0.90496 for the euros a dollar
#' buys (see [get_currency_rates()]), which 2 decimals would turn into 0.9. With
#' \eqn{v} a level, it is rounded to
#' \eqn{\min(\max(2, 6 - \lfloor \log_{10} |v| \rfloor), 15)} decimals;
#' the volume is rounded to whole numbers.
#' @param json JSON text of the answer
#' @param index one row of [get_indices()]
#' @param now time to judge whether the market is open, now by default
#' @return data frame with a row per day, sorted by date: `label`, `timestamp` (a Date), `open`, `high`, `low`, `close` and `volume`, or `NULL` when the answer has no days
#' @importFrom jsonlite fromJSON
#' @importFrom utils head tail
#' @keywords internal
#' @examples
#' json <- paste0(
#'   '{"chart":{"result":[{"meta":{"gmtoffset":-18000,',
#'   '"currentTradingPeriod":{"regular":',
#'   '{"start":1704205800,"end":1704229200}}},',
#'   '"timestamp":[1704205800,1704292200],',
#'   '"indicators":{"quote":[{"open":[4745.2,4725.1],',
#'   '"high":[4754.3,4729.3],"low":[4722.7,4699.7],"close":[4742.8,4704.8],',
#'   '"volume":[3743050000,3950760000]}]}}],"error":null}}'
#' )
#' golemstockindices:::parse_chart(
#'   json = json,
#'   index = golemstockindices::get_indices()[1, ]
#' )
parse_chart <- function(json, index, now = Sys.time()) {
  chart <- jsonlite::fromJSON(json)$chart
  if (!is.null(chart$error)) {
    stop(chart$error$description, call. = FALSE)
  }
  result <- chart$result
  timestamp <- unlist(result$timestamp)
  if (length(timestamp) == 0) {
    return(NULL)
  }
  quote <- result$indicators$quote[[1]]
  column <- function(name, digits = NULL) {
    values <- unlist(quote[[name]])
    if (length(values) != length(timestamp)) {
      return(rep(NA_real_, length(timestamp)))
    }
    values <- as.numeric(values)
    # 7 significant digits and at least 2 decimals (at most 15, which a 0 would otherwise exceed)
    if (is.null(digits)) digits <- pmin(pmax(2, 6 - floor(log10(abs(values)))), 15)
    return(round(values, digits))
  }
  meta <- result$meta
  # the time of day of a daily price is the opening of the exchange, in UTC, so its date is
  # the exchange's once its offset from UTC is added
  history <- data.frame(
    label = index$label,
    timestamp = as.Date(as.POSIXct(timestamp + meta$gmtoffset, origin = "1970-01-01", tz = "UTC")),
    open = column("open"),
    high = column("high"),
    low = column("low"),
    close = column("close"),
    volume = column("volume", digits = 0)
  )
  session <- meta$currentTradingPeriod$regular
  if (!is.null(session$end) && as.numeric(now) < session$end && utils::tail(timestamp, 1) >= session$start) {
    history <- utils::head(history, -1)
  }
  history <- history[is.finite(history$close), ]
  history <- history[!duplicated(history$timestamp, fromLast = TRUE), ]
  if (nrow(history) == 0) {
    return(NULL)
  }
  history <- history[order(history$timestamp), ]
  rownames(history) <- NULL
  return(history)
}
##########################################################################################
# DOWNLOADS
##########################################################################################
#' @title Downloads that run at the same time
#' @description How many requests go to Yahoo Finance at once. More finish
#' sooner, but too many in a row can make it answer 429 (too many requests).
#' @noRd
#' @examples
#' golemstockindices:::parallel_downloads
parallel_downloads <- 8
#' @title Fetch several addresses at the same time
#' @description Sends a request to every address at once and waits for all of them.
#' @details At most `parallel_downloads` requests run at a time, so all the
#' indices take about as long as the slowest few instead of the sum of all of
#' them.
#' @param urls character vector of addresses
#' @return list with an element per address, in the same order: a list with the `status_code` and the raw `content` of the answer, or with the `error` message when the request could not be made
#' @importFrom curl new_pool new_handle handle_setheaders curl_fetch_multi multi_run
#' @keywords internal
#' @examples
#' # offline, each element holds the error message
#' answers <- golemstockindices:::fetch_all(
#'   urls = c("https://example.com", "https://example.org")
#' )
#' vapply(answers, function(answer) names(answer)[1], "")
fetch_all <- function(urls) {
  answers <- vector("list", length(urls))
  pool <- curl::new_pool(host_con = parallel_downloads)
  for (i in seq_along(urls)) {
    local({
      j <- i
      handle <- curl::new_handle()
      curl::handle_setheaders(handle, "User-Agent" = user_agent)
      curl::curl_fetch_multi(
        urls[j],
        handle = handle, pool = pool,
        done = function(response) answers[[j]] <<- list(status_code = response$status_code, content = response$content),
        fail = function(message) answers[[j]] <<- list(error = message)
      )
    })
  }
  curl::multi_run(pool = pool)
  return(answers)
}
#' @title Download the daily prices of several indices at the same time
#' @description Asks Yahoo Finance for the daily prices of each index from its start date to now.
#' @details There is one request per index, all sent at once (see
#' [fetch_all()]). A failed download is reported as a message instead of an
#' error, and the other indices are still read.
#' @param indices rows of [get_indices()]
#' @param starts dates, one per row: the first day to download
#' @return list with an element per row: the prices, as described in [parse_chart()], or `NULL` when nothing could be downloaded
#' @importFrom utils URLencode
#' @keywords internal
#' @examples
#' # a failed download gives a message and NULL
#' golemstockindices:::download_histories(
#'   indices = get_indices()[1, ],
#'   starts = Sys.Date() - 7
#' )
download_histories <- function(indices, starts) {
  if (nrow(indices) == 0) {
    return(list())
  }
  urls <- sprintf(
    "%s%s?period1=%.0f&period2=%.0f&interval=1d&includePrePost=false",
    yahoo_url, vapply(indices$symbol, utils::URLencode, "", reserved = TRUE),
    as.numeric(as.POSIXct(as.character(starts), tz = "UTC")), as.numeric(Sys.time()) + 24 * 3600
  )
  answers <- fetch_all(urls = urls)
  return(lapply(seq_len(nrow(indices)), function(i) {
    answer <- answers[[i]]
    return(tryCatch(
      {
        if (!is.null(answer$error)) {
          stop(answer$error, call. = FALSE)
        }
        if (answer$status_code != 200) {
          stop("Yahoo Finance answered with status ", answer$status_code, call. = FALSE)
        }
        parse_chart(json = rawToChar(answer$content), index = indices[i, ])
      },
      error = function(e) {
        message("The download of ", indices$label[i], " failed: ", conditionMessage(e))
        return(NULL)
      }
    ))
  }))
}
#' @title Download the daily prices of an index
#' @description Downloads the daily prices of one index, as [download_histories()] does.
#' @param index one row of [get_indices()]
#' @param start_date first day to download, a Date
#' @return the prices, as described in [parse_chart()], or `NULL` when nothing could be downloaded
#' @keywords internal
#' @examples
#' # a failed download gives a message and NULL
#' golemstockindices:::download_history(
#'   index = get_indices()[1, ],
#'   start_date = Sys.Date() - 7
#' )
download_history <- function(index, start_date) {
  return(download_histories(indices = index, starts = start_date)[[1]])
}
##########################################################################################
# PRICE HISTORIES
##########################################################################################
#' @title Get the whole price histories of indices, kept on disk and brought up to date
#' @description Gets the whole price history of each index, from the disk or from Yahoo Finance.
#' @details For an index not kept yet, the whole history is downloaded, from
#' its `from` day when it has one, and kept on disk (see [get_disk_cache()]). A
#' kept history more than an hour old is brought up to date with its last two
#' weeks, which also replace the kept days of those weeks, in case Yahoo
#' Finance corrected them; when that fails, the kept history is used. The
#' downloads of all the indices run at the same time (see
#' [download_histories()]).
#' @param indices rows of [get_indices()]
#' @return list with an element per row: the whole price history of the index, or `NULL` when it could not be downloaded
#' @importFrom cachem is.key_missing
#' @keywords internal
#' @examples
#' # the Bovespa starts in 1995, so its history is short;
#' # offline the result is NULL
#' old <- options(stockindices.cache_dir = tempfile())
#' indices <- get_indices()
#' histories <- golemstockindices:::get_index_histories(
#'   indices = indices[indices$label == "Bovespa", ]
#' )
#' options(old)
get_index_histories <- function(indices) {
  if (nrow(indices) == 0) {
    return(list())
  }
  keys <- paste0("history_", tolower(gsub("[^A-Za-z0-9]", "", indices$symbol)))
  kept <- lapply(keys, function(key) get_disk_cache()$get(key))
  is_missing <- vapply(kept, cachem::is.key_missing, logical(1))
  is_stale <- !is_missing & vapply(kept, function(entry) !cachem::is.key_missing(entry) && compute_minutes_since(time = entry$time) >= history_minutes, logical(1))
  # what to download: the whole history of the missing ones, the last two weeks of the stale ones
  starts <- rep(as.Date(NA), length(keys))
  for (i in which(is_missing)) {
    starts[i] <- if (length(indices$from[i]) == 1 && !is.na(indices$from[i])) indices$from[i] else as.Date("1900-01-01")
  }
  for (i in which(is_stale)) {
    starts[i] <- max(kept[[i]]$history$timestamp) - 14
  }
  wanted <- which(is_missing | is_stale)
  downloaded <- vector("list", length(keys))
  if (length(wanted) > 0) {
    downloaded[wanted] <- download_histories(indices = indices[wanted, , drop = FALSE], starts = starts[wanted])
  }

  return(lapply(seq_along(keys), function(i) {
    fresh <- downloaded[[i]]
    if (is_missing[i]) {
      if (!is.null(fresh)) get_disk_cache()$set(keys[i], list(history = fresh, time = Sys.time()))
      return(fresh)
    }
    if (is_stale[i] && !is.null(fresh)) {
      older <- kept[[i]]$history[kept[[i]]$history$timestamp < min(fresh$timestamp), ]
      kept[[i]] <- list(history = rbind(older, fresh), time = Sys.time())
      get_disk_cache()$set(keys[i], kept[[i]])
    }
    return(kept[[i]]$history)
  }))
}
#' @title Get the daily price history of indices
#' @description Gets the daily prices of one or more stock market indices from Yahoo Finance, in index points.
#' @details Each index's history is kept on disk between R sessions, and once
#' it is more than an hour old only its last two weeks are downloaded again,
#' so calls are fast. The downloads of several indices run at the same time. An
#' index is priced on the days its exchange trades, so weekends and holidays
#' have no prices.
#' @param labels character vector of index labels, such as "S&P 500", from the `label` column of [get_indices()]
#' @param start_date first day to get, a Date, a year ago by default
#' @param indices data frame of indices from [get_indices()], to look the labels up
#' @return data frame with one row per index and day, sorted by index and date, with the `open`, `high`, `low`, `close` and `volume` columns, `timestamp` as a Date and the `label`; labels that match no index are left out with a message, and `NULL` is returned when no label matches or nothing could be downloaded
#' @export
#' @examples
#' # the history is kept in a temporary folder; offline the result is NULL
#' old <- options(stockindices.cache_dir = tempfile())
#' history <- get_history(labels = "S&P 500", start_date = Sys.Date() - 30)
#' if (!is.null(history)) {
#'   print(head(history))
#'   plot_timeseries(history = history)
#' }
#' options(old)
get_history <- function(labels, start_date = Sys.Date() - 365, indices = get_indices()) {
  unknown <- setdiff(labels, indices$label)
  if (length(unknown) > 0) {
    message("No index is labeled ", paste0("\"", unknown, "\"", collapse = ", "), ", see get_indices()$label")
  }
  matched <- indices[match(unique(labels), indices$label, nomatch = 0), , drop = FALSE]
  history <- do.call(rbind, lapply(get_index_histories(indices = matched), function(one) {
    if (!is.null(one)) one[one$timestamp >= start_date, ]
  }))
  if (is.null(history) || nrow(history) == 0) {
    return(NULL)
  }
  history <- history[order(history$label, history$timestamp), ]
  rownames(history) <- NULL
  return(history)
}
