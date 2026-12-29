##########################################################################################
# TRADING DAYS
##########################################################################################
#' @title Count the trading days in a year
#' @description Counts the trading days in a year, 252.
#' @details Stock markets trade on weekdays that are not holidays: about 252
#' days a year and 21 a month. Each day of an index history is a trading day,
#' so the windows and the "1 in N days" of the analysis count trading days.
#' @return number of trading days in a year
#' @noRd
#' @examples
#' golemstockindices:::year_days
year_days <- 252
#' @title Count the trading days in a month
#' @description Counts the trading days in a month, 21.
#' @return number of trading days in a month
#' @noRd
#' @examples
#' golemstockindices:::month_days_default
month_days_default <- 21
##########################################################################################
# NEXT WEEKDAYS
##########################################################################################
#' @title Compute the next weekdays after a date
#' @description Computes the days of a forecast: markets are closed at weekends.
#' @details Holidays are not known, so a forecast day can fall on one.
#' @param date a Date
#' @param n number of weekdays
#' @return the `n` weekdays after `date`
#' @importFrom utils head
#' @keywords internal
#' @examples
#' # the Friday 6 November 2026, then the next 3 weekdays
#' golemstockindices:::compute_next_weekdays(
#'   date = as.Date("2026-11-06"),
#'   n = 3
#' )
compute_next_weekdays <- function(date, n) {
  days <- date + seq_len(n * 2 + 7)
  return(utils::head(days[as.POSIXlt(days)$wday %in% 1:5], n))
}
##########################################################################################
# ROLLING WINDOWS
##########################################################################################
#' @title Compute a rolling sum and standard deviation
#' @description Computes the sum and the standard deviation of right-aligned windows.
#' @details The value of day \eqn{t} covers days \eqn{t - w + 1} to \eqn{t},
#' where \eqn{w} is the `width`, and the first `width - 1` days are `NA`.
#' They are computed from cumulative sums, so a long history takes no time:
#' \deqn{S_t = \sum_{k=0}^{w-1} x_{t-k}, \qquad
#' s_t = \sqrt{\frac{1}{w-1} \left( \sum_{k=0}^{w-1} x_{t-k}^2 - w \bar{x}_t^2 \right)}}
#' where \eqn{\bar{x}_t = S_t / w}. The values are centered on their mean
#' first, which leaves \eqn{s_t} as it is and keeps the sums of squares small.
#' @param x numeric vector without `NA`
#' @param width number of days in each window
#' @return numeric vector as long as `x`
#' @importFrom utils head
#' @keywords internal
#' @examples
#' golemstockindices:::compute_rolling_sum(x = 1:5, width = 2)
#' golemstockindices:::compute_rolling_sd(x = c(1, 3, 2, 5, 4), width = 3)
compute_rolling_sum <- function(x, width) {
  if (width > length(x)) {
    return(rep(NA_real_, length(x)))
  }
  total <- cumsum(c(0, x))
  return(c(rep(NA_real_, width - 1), total[-(1:width)] - utils::head(total, -width)))
}
#' @rdname compute_rolling_sum
#' @importFrom stats sd
#' @keywords internal
#' @examples
#' # a flat series has no spread, and a window longer than the data gives NA
#' golemstockindices:::compute_rolling_sd(x = c(5, 5, 5, 5), width = 2)
#' golemstockindices:::compute_rolling_sd(x = c(5, 6), width = 3)
compute_rolling_sd <- function(x, width) {
  # centered first, so the sums of squares stay small and exact enough
  x <- x - mean(x)
  mean_x <- compute_rolling_sum(x = x, width = width) / width
  variance <- (compute_rolling_sum(x = x^2, width = width) - width * mean_x^2) / (width - 1)
  return(sqrt(pmax(variance, 0)))
}
##########################################################################################
# SHIFT
##########################################################################################
#' @title Compute a vector shifted later by some days
#' @description Computes a vector shifted later, so that day \eqn{t} holds the value of day \eqn{t - d}.
#' @param x a vector
#' @param days number of days, \eqn{d}
#' @return `x` without its last `days` values, after `days` `NA`s
#' @importFrom utils head
#' @keywords internal
#' @examples
#' golemstockindices:::compute_lagged_values(x = 1:5, days = 2)
compute_lagged_values <- function(x, days) {
  return(c(rep(NA, days), utils::head(x, -days)))
}
##########################################################################################
# GARCH VARIANCE
##########################################################################################
#' @title Compute the conditional variance of a GARCH(1,1) model
#' @description Computes the variance the model expects for each day, started at `start`.
#' @details Each day's variance depends only on the days before it:
#' \deqn{\sigma_t^2 = \omega + \alpha \, \varepsilon_{t-1}^2 + \beta \, \sigma_{t-1}^2, \quad \sigma_1^2 = \text{start}, \quad \varepsilon_t = r_t - \mu}
#' where \eqn{r_t} is the return of day \eqn{t} and \eqn{\mu} its mean, so
#' that `e` holds \eqn{\varepsilon_t}.
#' @param e numeric vector of the returns minus their mean
#' @param omega,alpha,beta the parameters of the model
#' @param start the variance of the first day
#' @return numeric vector of variances, as long as `e`
#' @importFrom stats filter
#' @importFrom utils head
#' @export
#' @examples
#' compute_garch_variance(
#'   e = c(1, -2, 0.5, 3),
#'   omega = 0.1, alpha = 0.1, beta = 0.8, start = 2
#' )
compute_garch_variance <- function(e, omega, alpha, beta, start) {
  if (length(e) == 1) {
    return(start)
  }
  later <- stats::filter(omega + alpha * utils::head(e, -1)^2, beta, method = "recursive", init = start)
  return(c(start, as.numeric(later)))
}
##########################################################################################
# TAIL PROBABILITY
##########################################################################################
#' @title Compute the probability of a Student-t move
#' @description Computes the probability of a value as low as `z` when `z` is negative, or as
#' high as `z` when it is positive.
#' @details It is for the Student-t distribution scaled to a variance of 1, as in
#' [compute_garch_fit()]. With \eqn{F_\nu} the distribution function of the Student-t
#' distribution with \eqn{\nu} degrees of freedom:
#' \deqn{P = F_\nu \left( -|z| \sqrt{\frac{\nu}{\nu - 2}} \right)}
#' @param z numeric vector of moves in standard deviations
#' @param nu degrees of freedom, above 2
#' @return numeric vector of probabilities
#' @importFrom stats pt
#' @keywords internal
#' @examples
#' golemstockindices:::compute_tail_probability(z = c(-4, 2), nu = 4)
compute_tail_probability <- function(z, nu) {
  return(stats::pt(-abs(z) * sqrt(nu / (nu - 2)), nu))
}
##########################################################################################
# GARCH FIT
##########################################################################################
#' @title Fit a GARCH(1,1) model with Student-t errors
#' @description Fits the model of daily volatility most used in finance by maximum likelihood.
#' @details A day's return is \eqn{r_t = \mu + \sigma_t z_t}, where \eqn{z_t}
#' follows a Student-t distribution scaled to a variance of 1 and
#' \eqn{\sigma_t^2} follows [compute_garch_variance()]:
#' \deqn{z_t \sim t_\nu \sqrt{\frac{\nu - 2}{\nu}}}
#' With \eqn{\varepsilon_t = r_t - \mu}, the log-likelihood to maximize with
#' [stats::optim()] is
#' \deqn{\ell = \sum_t \left[ \ln \Gamma \left( \tfrac{\nu+1}{2} \right) - \ln \Gamma \left( \tfrac{\nu}{2} \right) - \tfrac{1}{2} \ln (\pi (\nu - 2)) - \tfrac{1}{2} \ln \sigma_t^2 - \tfrac{\nu+1}{2} \ln \left( 1 + \frac{\varepsilon_t^2}{\sigma_t^2 (\nu - 2)} \right) \right]}
#' The parameters are fitted in a form that keeps \eqn{\omega} positive,
#' \eqn{\alpha} and \eqn{\beta} positive with \eqn{\alpha + \beta} below 1,
#' and \eqn{\nu} above 2. With the numbers \eqn{p_1} to \eqn{p_5} that the
#' optimizer changes: \eqn{\mu = p_1}, \eqn{\omega = e^{p_2}},
#' \eqn{\alpha + \beta = 0.999 \, \mathrm{logistic}(p_3)},
#' \eqn{\alpha = (\alpha + \beta) \, \mathrm{logistic}(p_4)} and
#' \eqn{\nu = 2.05 + e^{p_5}}, with \eqn{\sigma_1^2 = \mathrm{var}(r)}.
#' @param r numeric vector of daily returns, in percent
#' @return list with `mu`, `omega`, `alpha`, `beta`, `nu` and `start`, the
#'   variance of the first day, or `NULL` when the fit fails
#' @importFrom stats var plogis qlogis optim
#' @export
#' @examples
#' set.seed(1)
#' compute_garch_fit(
#'   r = rnorm(1000, sd = 3)
#' )[c("alpha", "beta", "nu")]
compute_garch_fit <- function(r) {
  start <- stats::var(r)
  unpack_parameters <- function(parameters) {
    total_persistence <- 0.999 * stats::plogis(parameters[3])
    alpha_share <- stats::plogis(parameters[4])
    list(mu = parameters[1], omega = exp(parameters[2]), alpha = total_persistence * alpha_share, beta = total_persistence * (1 - alpha_share), nu = 2.05 + exp(parameters[5]))
  }
  minus_log_likelihood <- function(parameters) {
    model <- unpack_parameters(parameters)
    variance <- compute_garch_variance(e = r - model$mu, omega = model$omega, alpha = model$alpha, beta = model$beta, start = start)
    nu <- model$nu
    minus_ll <- -sum(
      lgamma((nu + 1) / 2) - lgamma(nu / 2) - 0.5 * log(pi * (nu - 2)) - 0.5 * log(variance) -
        (nu + 1) / 2 * log1p((r - model$mu)^2 / (variance * (nu - 2)))
    )
    if (is.finite(minus_ll)) minus_ll else 1e10
  }
  # from a typical fit: persistence 0.95, of which a tenth from the last day's move, nu = 5
  start_values <- c(mean(r), log(start * 0.05), stats::qlogis(0.95 / 0.999), stats::qlogis(0.1), log(5 - 2.05))
  optimum <- tryCatch(stats::optim(start_values, minus_log_likelihood, method = "BFGS", control = list(maxit = 500)), error = function(e) NULL)
  if (is.null(optimum) || optimum$convergence != 0) {
    return(NULL)
  }
  return(c(lapply(unpack_parameters(optimum$par), unname), list(start = start)))
}
##########################################################################################
# DESCRIBE HOW RARE A MOVE IS
##########################################################################################
#' @title Describe how rare a move is
#' @description Describes a move in words, from how often a move this large happens.
#' @details The thresholds are in trading days. With \eqn{N} the trading days
#' between such moves, cut at 21, 252 and \eqn{10 \times 252}, with each
#' lower end included:
#' * normal: \eqn{N < 21}, about every month or more often;
#' * unusual: \eqn{21 \le N < 252}, less often than monthly but more than once
#'   a year;
#' * rare: \eqn{252 \le N < 2520}, once in 1 to 10 years;
#' * very rare: \eqn{N \ge 2520}.
#' @param one_in_days a move this large happens about once in so many trading
#'   days
#' @param up `TRUE` for a rise, `FALSE` for a fall
#' @return character string such as "rare fall", or `NA`
#' @keywords internal
#' @examples
#' golemstockindices:::generate_move_verdict(
#'   one_in_days = c(12, 400, 5000),
#'   up = c(TRUE, FALSE, FALSE)
#' )
generate_move_verdict <- function(one_in_days, up) {
  word <- cut(one_in_days, c(-Inf, month_days_default, year_days, 10 * year_days, Inf), c("normal", "unusual", "rare", "very rare"), right = FALSE)
  return(ifelse(is.na(one_in_days), NA_character_, paste(word, ifelse(up, "rise", "fall"))))
}
##########################################################################################
# DESCRIBE THE LEVEL OF A VOLATILITY
##########################################################################################
#' @title Describe the level of a volatility
#' @description Describes a volatility in words, from its percentile.
#' @details The cut points of the percentile are 60, 85 and 95, with each upper
#' end included: "normal" up to the 60th percentile, "elevated" above it up to
#' the 85th, "high" up to the 95th, and "extreme" above it.
#' @param percentile where the volatility falls among all the index's past
#'   periods of the same length, from 0 to 100
#' @return character vector of "normal", "elevated", "high" or "extreme"
#' @keywords internal
#' @examples
#' golemstockindices:::generate_volatility_level(percentile = c(40, 70, 90, 99))
generate_volatility_level <- function(percentile) {
  return(as.character(cut(percentile, c(-Inf, 60, 85, 95, Inf), c("normal", "elevated", "high", "extreme"))))
}
##########################################################################################
# T QUANTILE
##########################################################################################
#' @title Compute a quantile of the scaled Student-t distribution
#' @description Computes a quantile of the Student-t distribution scaled to a variance of 1.
#' @details With \eqn{t_{\nu,p}} the quantile of the Student-t distribution with
#' \eqn{\nu} degrees of freedom:
#' \deqn{q_p = t_{\nu,p} \sqrt{\frac{\nu - 2}{\nu}}}
#' @param p numeric vector of probabilities
#' @param nu degrees of freedom, above 2
#' @return numeric vector of quantiles, in standard deviations
#' @importFrom stats qt
#' @keywords internal
#' @examples
#' golemstockindices:::compute_t_quantile(p = c(0.025, 0.975), nu = 4)
compute_t_quantile <- function(p, nu) {
  return(stats::qt(p, nu) * sqrt((nu - 2) / nu))
}
##########################################################################################
# FIXED SEED
##########################################################################################
#' @title Run code with a fixed random seed
#' @description Runs code so that its random numbers repeat from one run to the next.
#' @details The random state of the R session is put back afterwards, so the
#' code does not change the random numbers of the user.
#' @param seed an integer for [set.seed()]
#' @param code the code to run
#' @return the value of `code`
#' @keywords internal
#' @examples
#' golemstockindices:::with_seed(seed = 1, code = runif(2))
with_seed <- function(seed, code) {
  had_seed <- exists(".Random.seed", envir = globalenv(), inherits = FALSE)
  if (had_seed) {
    old <- get(".Random.seed", envir = globalenv(), inherits = FALSE)
  }
  on.exit(if (had_seed) assign(".Random.seed", old, envir = globalenv()) else rm(".Random.seed", envir = globalenv()))
  set.seed(seed)
  return(code)
}
##########################################################################################
# GARCH FORECAST
##########################################################################################
#' @title Forecast the variance and returns of a GARCH model
#' @description Forecasts the variance the model expects for each of the next days, and the
#' range of the return from the last close to the end of each day.
#' @details The variance of the next day is known from the last day, and later
#' days fall back to the long-run variance at the rate \eqn{\alpha + \beta} a
#' day:
#' \deqn{\sigma_{T+1}^2 = \omega + \alpha \, \varepsilon_T^2 + \beta \, \sigma_T^2, \qquad \mathrm{E}[\sigma_{T+h}^2] = \bar{\sigma}^2 + (\alpha + \beta)^{h-1} (\sigma_{T+1}^2 - \bar{\sigma}^2), \quad \bar{\sigma}^2 = \frac{\omega}{1 - \alpha - \beta}}
#' where \eqn{T} is the last day, \eqn{\varepsilon_T} is `e_last`, \eqn{\sigma_T^2}
#' is `variance_last`, and `sigma` is \eqn{\sqrt{\mathrm{E}[\sigma_{T+h}^2]}}.
#'
#' The range of the next day is exact, from the Student-t distribution of the
#' model: its quantiles are \eqn{\mu + \sigma_{T+1} \, q_p}, with \eqn{q_p} from
#' [compute_t_quantile()]. The ranges of the later days come from `paths` simulated
#' paths of the model, with a fixed seed so that they do not change from one run
#' to the next. A path has the cumulative return
#' \eqn{R_h = \sum_{j \le h} (\mu + \varepsilon_j)}, with
#' \eqn{\varepsilon_j = \sigma_j z_j}, \eqn{z_j} drawn from the scaled Student-t
#' distribution, and \eqn{\sigma_{j+1}^2 = \omega + \alpha \varepsilon_j^2 + \beta \sigma_j^2}
#' starting from \eqn{\sigma_{T+1}^2}. The quantiles of \eqn{R_h} over the paths
#' are the ranges.
#' @param garch model from [compute_garch_fit()]
#' @param e_last the last day's return minus `mu`, in percent
#' @param variance_last the variance the model expected for the last day
#' @param days number of days to forecast
#' @param level probability of the range, such as 0.95
#' @param paths number of simulated paths
#' @return data frame with a row per day and the columns `day`, `sigma`
#'   (the daily standard deviation the model expects, in percent) and the
#'   quantiles of the log return from the last close, in percent: `low` and
#'   `high` for the range of probability `level`, `low_50` and `high_50` for
#'   the middle half, and `median`
#' @importFrom stats rt quantile
#' @export
#' @examples
#' garch <- list(mu = 0.05, omega = 0.4, alpha = 0.1, beta = 0.85, nu = 4)
#' compute_garch_forecast(
#'   garch = garch, e_last = -5, variance_last = 6, days = 7,
#'   level = 0.95
#' )
compute_garch_forecast <- function(garch, e_last, variance_last, days, level, paths = 50000) {
  outer_prob <- (1 - level) / 2
  probs <- c(outer_prob, 0.25, 0.5, 0.75, 1 - outer_prob)
  scale <- sqrt((garch$nu - 2) / garch$nu)
  variance <- garch$omega + garch$alpha * e_last^2 + garch$beta * variance_last
  total <- with_seed(seed = 1, code = {
    path_variance <- rep(variance, paths)
    cumulative_return <- 0
    total <- matrix(0, paths, days)
    for (day_index in seq_len(days)) {
      shock <- sqrt(path_variance) * stats::rt(paths, garch$nu) * scale
      cumulative_return <- cumulative_return + garch$mu + shock
      total[, day_index] <- cumulative_return
      path_variance <- garch$omega + garch$alpha * shock^2 + garch$beta * path_variance
    }
    total
  })
  return_quantiles <- matrix(apply(total, 2, stats::quantile, probs = probs, names = FALSE), nrow = days, byrow = TRUE)
  # the first day needs no simulation: its return is mu + sigma * z
  return_quantiles[1, ] <- garch$mu + sqrt(variance) * compute_t_quantile(p = probs, nu = garch$nu)
  colnames(return_quantiles) <- c("low", "low_50", "median", "high_50", "high")
  long_run <- garch$omega / (1 - garch$alpha - garch$beta)
  expected <- long_run + (garch$alpha + garch$beta)^(seq_len(days) - 1) * (variance - long_run)
  return(data.frame(day = seq_len(days), sigma = sqrt(expected), return_quantiles))
}
##########################################################################################
# GARCH RISK
##########################################################################################
#' @title Compute the value at risk and expected shortfall of a day
#' @description Computes the loss exceeded with probability `1 - level`, and the average loss
#' beyond it.
#' @details The log return of the day, in percent, is \eqn{\mu + \sigma z} with
#' \eqn{z} from the Student-t distribution scaled to a variance of 1. Both
#' measures are price falls in percent, \eqn{100 (1 - e^{r/100})}, so they
#' cannot exceed 100. With \eqn{L} the `level`, \eqn{q = q_{1-L}} from
#' [compute_t_quantile()], \eqn{s = \sqrt{(\nu - 2) / \nu}} and \eqn{f_\nu} the density
#' of the Student-t distribution:
#' \deqn{\mathrm{VaR} = 100 \left( 1 - e^{(\mu + \sigma q)/100} \right), \qquad \mathrm{ES} = \frac{1}{1-L} \int_{-\infty}^{q} 100 \left( 1 - e^{(\mu + \sigma z)/100} \right) \frac{1}{s} f_\nu \left( \frac{z}{s} \right) dz}
#' @param mu,sigma mean and standard deviation of the log return, in percent
#' @param nu degrees of freedom, above 2
#' @param level probability, such as 0.95 for the worst 5% of days
#' @return list with `var` and `es`, in percent
#' @importFrom stats dt integrate
#' @export
#' @examples
#' compute_garch_risk(
#'   mu = 0,
#'   sigma = 2.5,
#'   nu = 4,
#'   level = 0.95
#' )
compute_garch_risk <- function(mu, sigma, nu, level) {
  tail_share <- 1 - level
  scale <- sqrt((nu - 2) / nu)
  var_quantile <- compute_t_quantile(p = tail_share, nu = nu)
  price_fall <- function(z) 100 * (1 - exp((mu + sigma * z) / 100))
  scaled_density <- function(z) stats::dt(z / scale, nu) / scale
  expected_shortfall <- stats::integrate(function(z) price_fall(z) * scaled_density(z), -Inf, var_quantile)$value / tail_share
  return(list(var = price_fall(var_quantile), es = expected_shortfall))
}
##########################################################################################
# KUPIEC TEST
##########################################################################################
#' @title Test a value at risk with the Kupiec test
#' @description Tests whether the value at risk is exceeded as often as it should be.
#' @details The likelihood ratio test of Kupiec (1995) compares the share of days
#' with a loss beyond the value at risk with the share it promises, such as 5%.
#' With \eqn{x} exceedances in \eqn{N} days:
#' \deqn{LR = 2 \left[ \ln L(x/N) - \ln L(p) \right], \quad \ln L(q) = (N - x) \ln (1 - q) + x \ln q, \quad \text{p-value} = P(\chi^2_1 \ge LR)}
#' A term with a zero factor, \eqn{x = 0} or \eqn{x = N}, is left out.
#' @param exceedances number of days with a loss beyond the value at risk
#' @param days number of days tested
#' @param p the share of days it should be exceeded on, such as 0.05
#' @return numeric vector of the p-values of the test
#' @importFrom stats pchisq
#' @export
#' @examples
#' compute_kupiec_test(
#'   exceedances = c(13, 30),
#'   days = 252,
#'   p = 0.05
#' )
compute_kupiec_test <- function(exceedances, days, p) {
  p_values <- vapply(exceedances, function(hits) {
    hit_rate <- hits / days
    log_likelihood <- function(q) (if (hits < days) (days - hits) * log(1 - q) else 0) + (if (hits > 0) hits * log(q) else 0)
    stats::pchisq(2 * (log_likelihood(hit_rate) - log_likelihood(p)), df = 1, lower.tail = FALSE)
  }, numeric(1))
  return(p_values)
}
##########################################################################################
# VOLUME RATIO
##########################################################################################
#' @title Compute the volume of each day against the days before it
#' @description Computes each day's volume divided by the median volume of the `days` days
#' before it.
#' @details A ratio of 2 is twice the usual volume of the time, 0.5 half of it.
#' The median keeps a single busy day from raising the bar, and the ratio
#' follows the index's volume as it grows over the years. With \eqn{V_t} the
#' volume of day \eqn{t} and \eqn{n} the `days`:
#' \deqn{\rho_t = \frac{V_t}{\mathrm{median}(V_{t-1}, \ldots, V_{t-n})}}
#' Days without volume (0 or missing, as Yahoo Finance has for the earliest
#' days of most indices, and for the VIX) are left out, and a day needs volume
#' on at least \eqn{2n/3} of the \eqn{n} days before it.
#' @param volume numeric vector of daily volumes, sorted by date
#' @param days number of days before each day to compare with
#' @return numeric vector as long as `volume`, `NA` where there is no ratio
#' @importFrom stats embed median
#' @export
#' @examples
#' compute_volume_ratio(
#'   volume = c(rep(100, 30), 300, 50),
#'   days = 30
#' )
compute_volume_ratio <- function(volume, days = 30) {
  volume[!is.finite(volume) | volume <= 0] <- NA
  day_count <- length(volume)
  if (day_count <= days) {
    return(rep(NA_real_, day_count))
  }
  # a row per day from day days + 1: the day, then the days before it, latest first
  volume_windows <- stats::embed(volume, days + 1)
  usual_volume <- apply(volume_windows[, -1, drop = FALSE], 1, function(x) {
    if (sum(!is.na(x)) >= 2 / 3 * days) stats::median(x, na.rm = TRUE) else NA_real_
  })
  return(c(rep(NA_real_, days), volume_windows[, 1] / usual_volume))
}
##########################################################################################
# DESCRIBE HOW RARE A VOLUME IS
##########################################################################################
#' @title Describe how rare a volume is
#' @description Describes a volume in words, from how often a volume this far from usual comes.
#' @details The thresholds are those of [generate_move_verdict()].
#' @param one_in_days a volume this far from usual comes about once in so many
#'   days
#' @return character vector of "normal", "unusual", "rare" or "very rare", or
#'   `NA`
#' @keywords internal
#' @examples
#' golemstockindices:::generate_volume_verdict(
#'   one_in_days = c(10, 100, 1000, 5000)
#' )
generate_volume_verdict <- function(one_in_days) {
  return(as.character(cut(one_in_days, c(-Inf, month_days_default, year_days, 10 * year_days, Inf), c("normal", "unusual", "rare", "very rare"), right = FALSE)))
}
##########################################################################################
# ANALYZE THE VOLATILITY OF AN INDEX
##########################################################################################
#' @title Analyze the volatility of an index
#' @description Analyzes whether the recent volatility of an index is normal, from its daily log
#' returns.
#' @details The daily log returns are
#' \eqn{r_t = \ln (C_t / C_{t-1})}, from the close \eqn{C_t} of one trading day
#' to the next. All the windows count trading days, and a year is 252 of them.
#' With \eqn{m} the `month_days`, \eqn{k} the `recent_days`, \eqn{s_m} the
#' standard deviation (divisor \eqn{m - 1}) of the last \eqn{m} returns and
#' \eqn{\text{pct}(x) = 100 (e^x - 1)}:
#'
#' **The last month** (`month_days` trading days, 21 by default): its
#' volatility against the year before it and against every past period of the
#' same length; an F test of whether its variance is larger than the year
#' before, and the Fligner-Killeen test, which is robust to a few extreme days,
#' of whether it differs; its
#' largest daily move, in standard deviations of the year before; and its return
#' against every past period of the same length.
#' \deqn{\text{volatility} = 100 \sqrt{252} \, s_m, \qquad \text{return} = \text{pct} \left( \sum_{t \in \text{last } m} r_t \right), \qquad \text{variance ratio} = \frac{s_m^2}{s_{\text{year before}}^2}}
#' The percentiles are \eqn{100 \cdot \mathrm{mean}(x_s \le x_T)}, over all
#' the windows \eqn{s} of the history, with \eqn{x_T} the value of the last one.
#' The largest move is \eqn{\max |r_t| / s_{\text{year before}}} over the last
#' month, and `biggest_per_year` is
#' \eqn{252 \cdot \mathrm{mean}(|r_t| / s_{t-1} \ge \text{biggest sigma})} over
#' all the days of the history, with \eqn{s_{t-1}} the standard deviation of the
#' 252 returns up to the day before.
#'
#' **The last days** (`recent_days` days): their return against every past
#' period of as many days; the same, in standard deviations of the year
#' before; a GARCH(1,1) model with Student-t errors (see [compute_garch_fit()]),
#' fitted to the `garch_years` years before them, which judges each day
#' against the volatility the model expected for it given the days before;
#' and each day's volume against the `volume_days` days before it (see
#' [compute_volume_ratio()]), judged by how often the index's volume was as far from
#' usual. The move in standard deviations is
#' \deqn{z = \frac{\sum_{t \in \text{last } k} r_t}{s_{252} \sqrt{k}}}
#' with \eqn{s_{252}} the standard deviation of the 252 returns before the
#' \eqn{k} days. `per_year` is 252 times the share of the windows of \eqn{k}
#' days whose return was at least as far from 0 in the same direction,
#' and `z_per_year` the same for \eqn{z}. With the model, the move is
#' \deqn{z^{\text{garch}} = \frac{\sum \varepsilon_t}{\sqrt{\sum \sigma_t^2}}, \qquad \text{one in days} = \frac{1}{P(z^{\text{garch}})}}
#' over the last \eqn{k} days, with \eqn{P} from [compute_tail_probability()].
#'
#' **The next days** (`forecast_days` days): the same model, with its
#' variance brought up to the last day, forecasts the volatility and the range
#' of the price (see [compute_garch_forecast()]), and gives the value at risk and the
#' expected shortfall of the next day (see [compute_garch_risk()]). The closes of the
#' ranges are \eqn{C_T \, e^{R/100}} for a log return \eqn{R} in percent. The
#' half-life and the long-run volatility of the model are
#' \deqn{\text{half-life} = \frac{\ln 0.5}{\ln (\alpha + \beta)}, \qquad \sigma_{\text{long run}} = \sqrt{\frac{\omega}{1 - \alpha - \beta}}}
#' A Kupiec test (see [compute_kupiec_test()]) checks how often the model's value at
#' risk was exceeded over the last year. The value at risk and expected
#' shortfall of the last year's daily returns are given without the model too:
#' with \eqn{x = \text{pct}(r)} of the last 252 days and \eqn{c} the
#' \eqn{(1 - L)} quantile of \eqn{x}, for the `level` \eqn{L},
#' \eqn{\mathrm{VaR} = -c} and \eqn{\mathrm{ES} = -\mathrm{mean}(x \mid x \le c)}.
#' @param history price history of one index from [get_history()], sorted by
#'   date; the comparisons use the whole history, so pass all of it
#' @param month_days trading days of the volatility window, the "month": 21,
#'   or for example 5 for the last week or 63 for the last quarter
#' @param recent_days trading days in the recent move, such as 1 for the last
#'   day alone
#' @param garch_years years of history to fit the GARCH model to
#' @param forecast_days trading days to forecast, the weekdays after the last
#'   day
#' @param level probability of the forecast ranges, and of the value at risk:
#'   0.95 is the 95% range and the worst 5% of days
#' @param volume_days trading days before each day whose median volume the
#'   day's volume is compared with
#' @return `NULL` when the history is not longer than a year and the longer
#'   of `month_days` and `recent_days`, or the price did not move at all in
#'   the year before the month or the last days, otherwise a list with
#'   * `index`, `first_date` and `last_date`;
#'   * `month`: `from`, the first day of the window; `return_pct` and
#'     `return_percentile`; `volatility` (annualized, in percent),
#'     `volatility_year_before`, `volatility_median` and
#'     `volatility_percentile`; `level` ("normal", "elevated", "high" or
#'     "extreme"); `variance_ratio` against the year before, with the p-values
#'     `p_f` (F test) and `p_fligner` (Fligner-Killeen test); `biggest_date`,
#'     `biggest_pct` and `biggest_sigma`, the largest daily move in standard
#'     deviations of the year before, and `biggest_per_year`, how many days a
#'     year move that far;
#'   * `recent`: `from`; `return_pct`, `percentile` and `per_year`; `z` and
#'     `z_per_year`, the move in standard deviations of the year before;
#'     `garch_z` and `one_in_days`, the move against the volatility the model
#'     expected, and how many trading days it takes to see one that large;
#'     `days`, a data frame with a row per day (`date`, `return_pct`,
#'     `garch_z`, `one_in_days`, `volume`, `volume_ratio` and
#'     `volume_one_in_days`, `NA` where not available);
#'   * `garch`: the fitted model from [compute_garch_fit()], or `NULL` when it could
#'     not be fitted or there are fewer than 500 days before the last days;
#'   * `forecast`: `NULL` without a model, otherwise a list with `days`, a
#'     data frame with a row per day ahead: its `date`, `sigma` (the daily
#'     standard deviation the model expects, in percent) and the closes
#'     `low`, `low_50`, `median`, `high_50` and `high` of the ranges (see
#'     [compute_garch_forecast()]); `sigma` and `sigma_long_run`, the daily standard
#'     deviation expected for the next day and in the long run; `half_life`,
#'     the days for the volatility to get halfway back to the long run;
#'     `var` and `es`, the value at risk and expected shortfall of the next
#'     day; and `backtest`, the `days`, `exceedances` and `p_value` of the
#'     Kupiec test;
#'   * `history_risk`: `var` and `es` of the daily returns of the last
#'     `days` (252) trading days, in percent;
#'   * `series`: a data frame with a row per day and the columns `date`,
#'     `close`, `volume`, `return_pct`, `volume_ratio` (see
#'     [compute_volume_ratio()]), `volatility_month` (of the `month_days` days up
#'     to the day, annualized, in percent), `garch_sigma` (the daily
#'     standard deviation the model expected, in percent), `garch_z` (the
#'     day's move in those standard deviations) and `garch_var` (the model's
#'     value at risk for the day, in percent);
#'   * `settings`: `month_days`, `recent_days`, `garch_years`,
#'     `forecast_days`, `level` and `volume_days`
#' @importFrom stats sd var median var.test fligner.test quantile
#' @importFrom utils tail head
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
#' analysis <- compute_volatility_analysis(history = history)
#' analysis$month$level
#' analysis$recent$days
#' analysis$forecast$days
#' generate_volatility_text(analysis = analysis)
#' # the volatility of the last week, and the move of the last day
#' week <- compute_volatility_analysis(
#'   history = history,
#'   month_days = 5,
#'   recent_days = 1
#' )
#' generate_volatility_text(analysis = week)$month$headline
compute_volatility_analysis <- function(history, month_days = 21, recent_days = 2, garch_years = 4,
                                        forecast_days = 5, level = 0.95, volume_days = 21) {
  check_one(history = history)
  history <- history[is.finite(history$close) & history$close > 0, ]
  log_returns <- diff(log(history$close))
  dates <- history$timestamp[-1]
  return_count <- length(log_returns)
  if (return_count < year_days + max(month_days, recent_days) + 1) {
    return(NULL)
  }
  # a price that did not move in the year before has no standard deviation to compare with
  if (stats::sd(log_returns[(return_count - month_days - year_days + 1):(return_count - month_days)]) == 0 ||
    stats::sd(log_returns[(return_count - recent_days - year_days + 1):(return_count - recent_days)]) == 0) {
    return(NULL)
  }
  pct <- function(log_return) 100 * (exp(log_return) - 1)
  # the standard deviation of the year that ends the day before each day
  year_sd <- compute_lagged_values(x = compute_rolling_sd(x = log_returns, width = year_days), days = 1)

  # ---- the last month --------------------------------------------------------------
  month_length <- month_days
  last_month <- utils::tail(log_returns, month_length)
  year_before <- log_returns[(return_count - month_length - year_days + 1):(return_count - month_length)]
  volatility_month <- compute_rolling_sd(x = log_returns, width = month_length) * sqrt(year_days)
  volatility_now <- stats::sd(last_month) * sqrt(year_days)
  month_return <- compute_rolling_sum(x = log_returns, width = month_length)
  biggest <- which.max(abs(last_month))
  biggest_sigma <- abs(last_month[biggest]) / stats::sd(year_before)
  test_p_value <- function(test) tryCatch(test()$p.value, error = function(condition) NA_real_)
  volatility_percentile <- 100 * mean(volatility_month <= volatility_now, na.rm = TRUE)
  month <- list(
    from = dates[return_count - month_length + 1],
    return_pct = pct(sum(last_month)),
    return_percentile = 100 * mean(month_return <= sum(last_month), na.rm = TRUE),
    volatility = 100 * volatility_now,
    volatility_year_before = 100 * stats::sd(year_before) * sqrt(year_days),
    volatility_median = 100 * stats::median(volatility_month, na.rm = TRUE),
    volatility_percentile = volatility_percentile,
    level = generate_volatility_level(percentile = volatility_percentile),
    variance_ratio = stats::var(last_month) / stats::var(year_before),
    p_f = test_p_value(function() stats::var.test(last_month, year_before, alternative = "greater")),
    p_fligner = test_p_value(function() stats::fligner.test(list(year_before, last_month))),
    biggest_date = dates[return_count - month_length + biggest],
    biggest_pct = pct(last_month[biggest]),
    biggest_sigma = biggest_sigma,
    # how many days a year moved at least as many standard deviations of their year before
    biggest_per_year = year_days * mean(abs(log_returns) / year_sd >= biggest_sigma, na.rm = TRUE)
  )

  # ---- the last days ---------------------------------------------------------------
  recent_length <- recent_days
  last_days <- utils::tail(log_returns, recent_length)
  move <- sum(last_days)
  moves <- compute_rolling_sum(x = log_returns, width = recent_length)
  as_extreme <- function(windows, value) if (value < 0) windows <= value else windows >= value
  z_move <- move / (stats::sd(log_returns[(return_count - recent_length - year_days + 1):(return_count - recent_length)]) * sqrt(recent_length))
  z_moves <- moves / (compute_lagged_values(x = compute_rolling_sd(x = log_returns, width = year_days), days = recent_length) * sqrt(recent_length))
  recent <- list(
    from = dates[return_count - recent_length + 1],
    return_pct = pct(move),
    percentile = 100 * mean(moves <= move, na.rm = TRUE),
    per_year = year_days * mean(as_extreme(moves, move), na.rm = TRUE),
    z = z_move,
    z_per_year = year_days * mean(as_extreme(z_moves, z_move), na.rm = TRUE),
    days = data.frame(
      date = utils::tail(dates, recent_length), return_pct = pct(last_days), garch_z = NA_real_, one_in_days = NA_real_,
      volume = NA_real_, volume_ratio = NA_real_, volume_one_in_days = NA_real_
    ),
    garch_z = NA_real_,
    one_in_days = NA_real_
  )

  # ---- GARCH, fitted to the years before the last days ------------------------------
  window <- max(1, return_count - recent_length - garch_years * year_days + 1):return_count
  train <- 100 * log_returns[utils::head(window, -recent_length)]
  garch <- if (length(train) >= 500) compute_garch_fit(r = train)
  series <- data.frame(
    date = history$timestamp,
    close = history$close,
    volume = if (is.null(history$volume)) NA_real_ else history$volume,
    return_pct = c(NA, pct(log_returns)),
    volume_ratio = if (is.null(history$volume)) NA_real_ else compute_volume_ratio(volume = history$volume, days = volume_days),
    volatility_month = c(NA, 100 * volatility_month),
    garch_sigma = NA_real_,
    garch_z = NA_real_,
    garch_var = NA_real_
  )
  # ---- volume of the last days, against how often the index's volume was as far from usual
  ratios <- series$volume_ratio[is.finite(series$volume_ratio)]
  last_ratio <- utils::tail(series$volume_ratio, recent_length)
  if (length(ratios) > 0 && all(is.finite(last_ratio))) {
    recent$days$volume <- utils::tail(series$volume, recent_length)
    recent$days$volume_ratio <- last_ratio
    recent$days$volume_one_in_days <- 1 / vapply(last_ratio, function(ratio) mean(if (ratio >= 1) ratios >= ratio else ratios <= ratio), numeric(1))
  }

  # ---- value at risk of the last year, without a model --------------------------------
  last_year <- pct(utils::tail(log_returns, year_days))
  cutoff <- stats::quantile(last_year, 1 - level, names = FALSE)
  history_risk <- list(var = -cutoff, es = -mean(last_year[last_year <= cutoff]), days = year_days)

  forecast <- NULL
  if (!is.null(garch)) {
    residuals <- 100 * log_returns[window] - garch$mu
    sigma <- sqrt(compute_garch_variance(e = residuals, omega = garch$omega, alpha = garch$alpha, beta = garch$beta, start = garch$start))
    series$garch_sigma[window + 1] <- sigma
    series$garch_z[window + 1] <- residuals / sigma
    garch_moves <- utils::tail(residuals / sigma, recent_length)
    recent$days$garch_z <- garch_moves
    recent$days$one_in_days <- 1 / compute_tail_probability(z = garch_moves, nu = garch$nu)
    recent$garch_z <- sum(utils::tail(residuals, recent_length)) / sqrt(sum(utils::tail(sigma, recent_length)^2))
    recent$one_in_days <- 1 / compute_tail_probability(z = recent$garch_z, nu = garch$nu)

    # ---- the next days, from the same model brought up to the last day -----------------
    risk_quantile <- compute_t_quantile(p = 1 - level, nu = garch$nu)
    series$garch_var[window + 1] <- 100 * (1 - exp((garch$mu + sigma * risk_quantile) / 100))
    ahead <- compute_garch_forecast(garch = garch, e_last = utils::tail(residuals, 1), variance_last = utils::tail(sigma, 1)^2, days = forecast_days, level = level)
    last_close <- utils::tail(history$close, 1)
    prices <- c("low", "low_50", "median", "high_50", "high")
    ahead[prices] <- last_close * exp(ahead[prices] / 100)
    ahead <- data.frame(date = compute_next_weekdays(date = utils::tail(history$timestamp, 1), n = nrow(ahead)), ahead[c("sigma", prices)])
    risk <- compute_garch_risk(mu = garch$mu, sigma = ahead$sigma[1], nu = garch$nu, level = level)
    # the model's value at risk against the last year's days, the last ones included
    tested <- utils::tail(residuals / sigma, min(year_days, length(sigma)))
    exceedances <- sum(tested < risk_quantile)
    persistence <- garch$alpha + garch$beta
    forecast <- list(
      days = ahead,
      sigma = ahead$sigma[1],
      sigma_long_run = sqrt(garch$omega / (1 - persistence)),
      half_life = log(0.5) / log(persistence),
      var = risk$var,
      es = risk$es,
      backtest = list(days = length(tested), exceedances = exceedances, p_value = compute_kupiec_test(exceedances = exceedances, days = length(tested), p = 1 - level))
    )
  }

  result <- list(
    index = unique(history$label),
    first_date = history$timestamp[1],
    last_date = utils::tail(history$timestamp, 1),
    month = month,
    recent = recent,
    garch = garch,
    forecast = forecast,
    history_risk = history_risk,
    series = series,
    settings = list(
      month_days = month_days, recent_days = recent_days, garch_years = garch_years,
      forecast_days = forecast_days, level = level, volume_days = volume_days
    )
  )
  return(result)
}
##########################################################################################
# VOLATILITY CSV
##########################################################################################
#' @title Compute the daily data of a volatility analysis
#' @description Computes the `series` of [compute_volatility_analysis()] and the days of its forecast in
#' one table, for the CSV button of the Volatility tab.
#' @param analysis result of [compute_volatility_analysis()]
#' @return data frame with a row per day, sorted by date: the columns of
#'   `series`, and the forecast columns `forecast_sigma`, `forecast_low`,
#'   `forecast_low_50`, `forecast_median`, `forecast_high_50` and
#'   `forecast_high`, which are filled on the days ahead only; without a
#'   forecast, `series` alone
#' @keywords internal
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
#' analysis <- compute_volatility_analysis(history = history)
#' utils::tail(
#'   golemstockindices:::compute_volatility_daily(analysis = analysis),
#'   10
#' )
compute_volatility_daily <- function(analysis) {
  if (is.null(analysis$forecast)) {
    return(analysis$series)
  }
  ahead <- analysis$forecast$days
  names(ahead)[-1] <- paste0("forecast_", names(ahead)[-1])
  return(merge(analysis$series, ahead, by = "date", all = TRUE))
}
##########################################################################################
# TEXT FORMATS
##########################################################################################
#' @title Format a number with a thousands separator
#' @description Formats a number with a fixed number of decimals and a comma every three digits.
#' @param x numeric vector
#' @param digits number of decimals
#' @return character vector
#' @noRd
#' @examples
#' golemstockindices:::format_number(x = 1234.567)
#' golemstockindices:::format_number(x = 1234.567, digits = 0)
format_number <- function(x, digits = 1) {
  return(formatC(x, format = "f", digits = digits, big.mark = ","))
}
#' @title Format a number with its sign
#' @description Formats a number with a plus or a minus sign, and nothing for 0.
#' @param x numeric vector
#' @param digits number of decimals
#' @return character vector
#' @noRd
#' @examples
#' golemstockindices:::format_signed(x = c(1.26, -0.5, 0), digits = 1)
format_signed <- function(x, digits = 1) {
  x <- round(x, digits)
  return(paste0(ifelse(x > 0, "+", ifelse(x < 0, "\u2212", "")), format_number(x = abs(x), digits = digits)))
}
#' @title Format numbers as ordinals
#' @description Formats numbers as ordinals, such as 1st, 2nd and 11th.
#' @param x numeric vector, rounded to whole numbers
#' @return character vector
#' @noRd
#' @examples
#' golemstockindices:::format_ordinal(x = c(1, 2, 3, 4, 11, 22))
format_ordinal <- function(x) {
  x <- round(x)
  suffix <- ifelse(x %% 100 %in% 11:13, "th", c("th", "st", "nd", "rd", rep("th", 6))[x %% 10 + 1])
  return(paste0(x, suffix))
}
#' @title Put an article before a word
#' @description Puts "a" or "an" before a word, by its first letter.
#' @param x character vector
#' @return character vector
#' @noRd
#' @examples
#' golemstockindices:::str_with_article(x = c("index", "fall"))
str_with_article <- function(x) {
  return(paste(ifelse(grepl("^[aeiou]", x), "an", "a"), x))
}
#' @title Join words in a list with "and"
#' @description Joins words with commas and "and" before the last one.
#' @param x character vector
#' @return character string
#' @importFrom utils head tail
#' @noRd
#' @examples
#' golemstockindices:::str_and_list(x = c("DAX", "CAC 40", "FTSE 100"))
#' golemstockindices:::str_and_list(x = c("DAX", "CAC 40"))
str_and_list <- function(x) {
  if (length(x) <= 2) {
    listed <- paste(x, collapse = " and ")
  } else {
    listed <- paste0(paste(utils::head(x, -1), collapse = ", "), " and ", utils::tail(x, 1))
  }
  return(listed)
}
##########################################################################################
# WRITE A DATE IN SHORT FORM
##########################################################################################
#' @title Write a date in short form
#' @description Writes a date as the day and the abbreviated month, such as "6 Nov".
#' @param date a Date
#' @return character vector
#' @noRd
#' @examples
#' golemstockindices:::format_short_date(date = as.Date("2026-11-06"))
format_short_date <- function(date) {
  return(paste(as.integer(format(date, "%d")), month.abb[as.integer(format(date, "%m"))]))
}
##########################################################################################
# WRITE A VOLUME IN WORDS
##########################################################################################
#' @title Write a volume in words
#' @description Writes a volume as the shares traded in the stocks of an index, with the unit
#' tn, bn, m or k.
#' @param x numeric vector of volumes
#' @return character vector
#' @noRd
#' @examples
#' golemstockindices:::format_volume(x = c(3.2e6, 1.5e9))
format_volume <- function(x) {
  units <- c(tn = 1e12, bn = 1e9, m = 1e6, k = 1e3)
  volume_words <- vapply(x, function(volume_value) {
    unit_index <- which(volume_value >= units)[1]
    paste(if (is.na(unit_index)) format_number(x = volume_value, digits = 0) else paste0(format_number(x = volume_value / units[unit_index]), names(units)[unit_index]), "shares")
  }, character(1), USE.NAMES = FALSE)
  return(volume_words)
}
##########################################################################################
# WRITE THE LEVEL OF AN INDEX IN POINTS
##########################################################################################
#' @title Write the level of an index in points
#' @description Writes the level of an index with 2 decimals.
#' @param x numeric vector of levels
#' @return character vector
#' @noRd
#' @examples
#' golemstockindices:::format_price(x = 6851.5)
format_price <- function(x) {
  return(format_number(x = x, digits = 2))
}
##########################################################################################
# DESCRIBE HOW OFTEN SOMETHING HAPPENS
##########################################################################################
#' @title Describe how often something happens
#' @description Describes a frequency in words, such as "about 3 times a year" or "about once
#' every 4 years".
#' @param per_year times a year
#' @return character vector
#' @keywords internal
#' @examples
#' golemstockindices:::format_how_often(per_year = c(0, 0.25, 3))
format_how_often <- function(per_year) {
  often <- vapply(per_year, function(times) {
    if (is.na(times)) {
      NA_character_
    } else if (times <= 0) {
      "never before in its history"
    } else if (times >= 1.05) {
      paste("about", format_number(x = times, digits = if (times >= 10) 0 else 1), "times a year")
    } else if (times >= 0.95) {
      "about once a year"
    } else {
      paste("about once every", format_number(x = 1 / times), "years")
    }
  }, character(1))
  return(often)
}
##########################################################################################
# DESCRIBE THE VOLATILITY ANALYSIS IN WORDS
##########################################################################################
#' @title Describe the volatility analysis in words
#' @description Builds sentences from the numbers of [compute_volatility_analysis()], for the Volatility
#' tab.
#' @param analysis result of [compute_volatility_analysis()]
#' @return list with `month`, `recent` and `forecast`, each with a `headline`
#'   and `points`, a character vector of sentences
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
#' generate_volatility_text(
#'   analysis = compute_volatility_analysis(history = history)
#' )
generate_volatility_text <- function(analysis) {
  month_stats <- analysis$month
  since <- format(analysis$first_date, "%Y")
  days <- analysis$settings$month_days
  # the window is a month by default, and a period of the days picked otherwise
  stretch <- if (days == month_days_default) "month" else "period"
  significant <- function(probability) isTRUE(probability < 0.05)
  p_text <- function(probability) if (is.na(probability)) "n/a" else format(signif(probability, 2), scientific = FALSE)
  comparison <- if (significant(month_stats$p_f) && significant(month_stats$p_fligner)) {
    sprintf("Its variance is %s times that of the year before, significant in both tests: the whole %s was rougher.", format_number(x = month_stats$variance_ratio), stretch)
  } else if (significant(month_stats$p_f)) {
    sprintf(
      "Its variance is %s times that of the year before (F test p = %s), but the robust Fligner test finds no difference (p = %s): a few very large days, not a rougher %s overall.",
      format_number(x = month_stats$variance_ratio), p_text(month_stats$p_f), p_text(month_stats$p_fligner), stretch
    )
  } else {
    sprintf("No significant difference from the year before (variance ratio %s, p = %s and %s).", format_number(x = month_stats$variance_ratio, digits = 2), p_text(month_stats$p_f), p_text(month_stats$p_fligner))
  }
  big_word <- if (month_stats$biggest_per_year < 1) "rare" else if (month_stats$biggest_per_year < 3) "unusual" else "common"
  return_word <- if (month_stats$return_percentile < 5 || month_stats$return_percentile > 95) {
    paste0("one of the most extreme ", stretch, "s")
  } else if (month_stats$return_percentile < 15) {
    paste("a weak", stretch)
  } else if (month_stats$return_percentile > 85) {
    paste("a strong", stretch)
  } else {
    paste("an ordinary", stretch)
  }
  month <- list(
    headline = sprintf("Volatility of the last %d trading days: %s", days, month_stats$level),
    points = c(
      sprintf(
        "%s%% a year, against %s%% in the year before and a median of %s%% for all %d-day periods since %s: the %s percentile.",
        format_number(x = month_stats$volatility), format_number(x = month_stats$volatility_year_before), format_number(x = month_stats$volatility_median), days, since, format_ordinal(x = month_stats$volatility_percentile)
      ),
      comparison,
      sprintf(
        "The largest day, %s (%s%%), was %s standard deviations of the year before: %s, as days that large come %s.",
        format_short_date(date = month_stats$biggest_date), format_signed(x = month_stats$biggest_pct, digits = 2), format_number(x = month_stats$biggest_sigma), big_word, format_how_often(per_year = month_stats$biggest_per_year)
      ),
      sprintf(
        "The return of the %d trading days, %s%%, is in the %s percentile of all %d-day periods: %s.",
        days, format_signed(x = month_stats$return_pct), format_ordinal(x = month_stats$return_percentile), days, return_word
      )
    )
  )

  recent_stats <- analysis$recent
  recent_length <- analysis$settings$recent_days
  is_rise <- recent_stats$return_pct > 0
  day_moves <- paste0(format_short_date(date = recent_stats$days$date), " ", format_signed(x = recent_stats$days$return_pct, digits = 2), "%", collapse = ", ")
  # without the model, the rarity comes from the moves in standard deviations of their year before
  days_between <- if (is.na(recent_stats$one_in_days)) year_days / recent_stats$z_per_year else recent_stats$one_in_days
  points <- c(
    if (recent_length > 1) sprintf("Day by day: %s.", day_moves),
    sprintf(
      "Since %s, %s moves this large came %s (the %s percentile).",
      since, if (recent_length == 1) "daily" else paste0(recent_length, "-day"), format_how_often(per_year = recent_stats$per_year), format_ordinal(x = recent_stats$percentile)
    ),
    sprintf(
      "Against the volatility of the year before, the move is %s standard deviations, which came %s.",
      format_signed(x = recent_stats$z), format_how_often(per_year = recent_stats$z_per_year)
    )
  )
  if (!is.na(recent_stats$garch_z)) {
    garch_moves <- recent_stats$days$garch_z
    opposite <- if (length(garch_moves) > 1 && length(unique(sign(garch_moves))) > 1) " The days went opposite ways, so they partly cancel out." else ""
    points <- c(points, sprintf(
      "A GARCH model fitted to the %d years before saw %s standard deviations%s, given the volatility it expected: about 1 in %s trading days.%s",
      analysis$settings$garch_years, str_and_list(x = format_signed(x = garch_moves)), if (recent_length > 1) sprintf(" (%s together)", format_signed(x = recent_stats$garch_z)) else "",
      format_number(x = recent_stats$one_in_days, digits = 0), opposite
    ))
    if (length(garch_moves) > 1) {
      worst <- which.max(abs(garch_moves))
      day_row <- recent_stats$days[worst, ]
      points <- c(points, sprintf(
        "The most extreme single day, %s (%s%%), was %s standard deviations: %s, about 1 in %s trading days (%s).",
        format_short_date(date = day_row$date), format_signed(x = day_row$return_pct, digits = 2), format_signed(x = day_row$garch_z), str_with_article(x = generate_move_verdict(one_in_days = day_row$one_in_days, up = day_row$garch_z > 0)),
        format_number(x = day_row$one_in_days, digits = 0), format_how_often(per_year = year_days / day_row$one_in_days)
      ))
    }
  }
  recent_days <- recent_stats$days
  if (all(is.finite(recent_days$volume_ratio))) {
    day_row <- recent_days[which.max(recent_days$volume_one_in_days), ]
    verdict <- sprintf(
      "%s for the index, as volume that far %s its month came %s.",
      generate_volume_verdict(one_in_days = day_row$volume_one_in_days), if (day_row$volume_ratio >= 1) "above" else "below", format_how_often(per_year = year_days / day_row$volume_one_in_days)
    )
    # a week of volumes and ratios is too long a list: their range and the most unusual day
    points <- c(points, if (recent_length <= 3) {
      sprintf(
        "Volume: %s, %s times the median of the %d trading days before; %s is %s",
        str_and_list(x = paste(format_short_date(date = recent_days$date), format_volume(x = recent_days$volume))),
        str_and_list(x = format_number(x = recent_days$volume_ratio)), analysis$settings$volume_days, format_short_date(date = day_row$date), verdict
      )
    } else {
      sprintf(
        "Volume: %s to %s times the median of the %d trading days before each day; the most unusual, %s (%s, %s times), is %s",
        format_number(x = min(recent_days$volume_ratio)), format_number(x = max(recent_days$volume_ratio)), analysis$settings$volume_days, format_short_date(date = day_row$date),
        format_volume(x = day_row$volume), format_number(x = day_row$volume_ratio), verdict
      )
    })
  }
  recent <- list(
    headline = if (recent_length == 1) {
      sprintf("Last day, %s: %s%%, %s", format_short_date(date = recent_stats$days$date), format_signed(x = recent_stats$return_pct), str_with_article(x = generate_move_verdict(one_in_days = days_between, up = is_rise)))
    } else {
      sprintf("Last %d trading days: %s%% together, %s", recent_length, format_signed(x = recent_stats$return_pct), str_with_article(x = generate_move_verdict(one_in_days = days_between, up = is_rise)))
    },
    points = points
  )

  result <- list(month = month, recent = recent, forecast = generate_forecast_text(analysis = analysis, p_text = p_text))
  return(result)
}
##########################################################################################
# DESCRIBE THE FORECAST AND THE VALUE AT RISK IN WORDS
##########################################################################################
#' @title Describe the forecast and the value at risk in words
#' @description Builds the sentences of the third card of the Volatility tab, see
#' [generate_volatility_text()].
#' @param analysis result of [compute_volatility_analysis()]
#' @param p_text function that formats a p-value
#' @return list with a `headline` and `points`, a character vector of
#'   sentences
#' @importFrom utils tail
#' @keywords internal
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
#' golemstockindices:::generate_forecast_text(
#'   analysis = compute_volatility_analysis(history = history),
#'   p_text = format
#' )
generate_forecast_text <- function(analysis, p_text) {
  level <- round(100 * analysis$settings$level)
  worst <- 100 - level
  history_risk <- analysis$history_risk
  last_year <- sprintf(
    "In the last year, the worst %d%% of trading days lost at least %s%%, and %s%% on average.",
    worst, format_number(x = history_risk$var), format_number(x = history_risk$es)
  )
  forecast <- analysis$forecast
  if (is.null(forecast)) {
    return(list(
      headline = sprintf("Value at risk: the worst %d%% of days lost at least %s%%", worst, format_number(x = history_risk$var)),
      points = c(last_year, "No forecast: the GARCH model needs 500 trading days of history before the last days.")
    ))
  }
  last_close <- utils::tail(analysis$series$close, 1)
  change_from_close <- function(price) 100 * (price / last_close - 1)
  first_day <- forecast$days[1, ]
  last_day <- forecast$days[nrow(forecast$days), ]
  # relative to the model's own long run: with fat tails its standard deviation is larger than
  # the volatility of the window of the first card, so the two numbers side by side would mislead
  ratio <- forecast$sigma / forecast$sigma_long_run
  long_run <- sprintf("its long-run level of the last %d years", analysis$settings$garch_years)
  trend <- if (abs(ratio - 1) < 0.05) {
    sprintf("The model expects the volatility on %s to be close to %s.", format_short_date(date = first_day$date), long_run)
  } else {
    sprintf(
      "The model expects the volatility on %s to be %s%% %s %s: it should %s, halfway in %s trading days.",
      format_short_date(date = first_day$date), format_number(x = 100 * abs(ratio - 1), digits = 0), if (ratio > 1) "above" else "below", long_run,
      if (ratio > 1) "ease" else "rise toward it", format_number(x = forecast$half_life, digits = 0)
    )
  }
  backtest <- forecast$backtest
  rate <- 100 * backtest$exceedances / backtest$days
  calibration <- if (is.na(backtest$p_value) || backtest$p_value >= 0.05) {
    sprintf("in line with the %d%% expected", worst)
  } else if (rate > worst) {
    "more often than expected: the model understates the risk"
  } else {
    "less often than expected: the model overstates the risk"
  }
  result <- list(
    headline = sprintf(
      "Expected move on %s (%d%% range): %s%% to %s%%",
      format_short_date(date = first_day$date), level, format_signed(x = change_from_close(first_day$low)), format_signed(x = change_from_close(first_day$high))
    ),
    points = c(
      sprintf(
        "Over the next %d trading days, to %s (%d%% range): %s%% to %s%%, a close between %s and %s.",
        nrow(forecast$days), format_short_date(date = last_day$date), level, format_signed(x = change_from_close(last_day$low)), format_signed(x = change_from_close(last_day$high)),
        format_price(x = last_day$low), format_price(x = last_day$high)
      ),
      trend,
      sprintf(
        "Value at risk: on 1 day in %d, the loss on %s would exceed %s%%, and average %s%% on those days (the %d%% VaR and expected shortfall).",
        round(100 / worst), format_short_date(date = first_day$date), format_number(x = forecast$var), format_number(x = forecast$es), level
      ),
      last_year,
      sprintf(
        "Check: losses beyond the model's daily VaR came on %d of the last %d trading days (%s%%), %s (Kupiec test p = %s).",
        backtest$exceedances, backtest$days, format_number(x = rate), calibration, p_text(backtest$p_value)
      )
    )
  )
  return(result)
}
