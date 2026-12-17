# Compute the returns of the complete periods of an index

Computes the return of each complete period of an index, in percent,
from its last close and the last close of the period before.

## Usage

``` r
compute_seasonal_returns(
  history,
  period = c("day", "week", "month", "year", "turn", "holiday", "santa", "half")
)
```

## Arguments

- history:

  price history of one index from
  [`get_history()`](https://sedzinfo.github.io/golemstockindices/reference/get_history.md),
  with `timestamp` and `close` columns

- period:

  `"day"`, `"week"`, `"month"` or `"year"`, or a calendar effect:
  `"turn"`, `"holiday"`, `"santa"` or `"half"`

## Value

data frame with a row per complete period, the oldest first: `start` and
`end`, the first and last day of the period, `group`, a factor with the
groups in their natural order, and `return_pct`

## Details

A period's return is as in
[`compute_monthly_returns()`](https://sedzinfo.github.io/golemstockindices/reference/compute_monthly_returns.md).
With \\C_p\\ the last close of period \\p\\, a day, an ISO 8601 week, a
month, a year or a half of the year, and \\p - 1\\ the period just
before it,

\$\$r_p = \left( \frac{C_p}{C\_{p-1}} - 1 \right) \times 100\$\$

Markets close at weekends and on holidays, so a day's return runs from
the close of the trading day before, as long as it is at most 4 calendar
days earlier: a weekend or a long weekend, but not a gap in the data.
Only complete periods count: the period must have ended, either because
the history goes on after it or because its last close is on its last
weekday, and the period before must be the one just before it. So the
first period, which has none before it, and the current one, which has
not ended, are left out.

Each return is put in a group: the day of the week for days, the ISO
8601 week of the year for weeks (Monday to Sunday), the month for
months, and the year of the 4-year US presidential cycle for years. The
elections come in years divisible by 4, such as 2024, so 2025 was a
post-election year, 2026 a midterm year and 2027 a pre-election year.

The calendar effects put the returns in two groups: `"turn"`,
`"holiday"` and `"santa"` split the returns of the days into those in
and out of the turn of the month, the day before a holiday or the Santa
rally (see
[`compute_effect_days()`](https://sedzinfo.github.io/golemstockindices/reference/compute_effect_days.md)),
and `"half"` splits them into the halves of the year, May to October and
November to April, of "Sell in May and go away".

## Examples

``` r
# the weekdays of 2024 to the end of April
days <- as.Date("2024-01-01") + 0:120
days <- days[as.POSIXlt(days)$wday %in% 1:5]
history <- data.frame(timestamp = days, close = 100 * 1.001^seq_along(days))
compute_seasonal_returns(history = history, period = "month")
#>        start        end group return_pct
#> 1 2024-02-01 2024-02-29   Feb   2.121134
#> 2 2024-03-01 2024-03-31   Mar   2.121134
#> 3 2024-04-01 2024-04-30   Apr   2.223255
head(compute_seasonal_returns(history = history, period = "day"))
#>        start        end     group return_pct
#> 1 2024-01-02 2024-01-02   Tuesday        0.1
#> 2 2024-01-03 2024-01-03 Wednesday        0.1
#> 3 2024-01-04 2024-01-04  Thursday        0.1
#> 4 2024-01-05 2024-01-05    Friday        0.1
#> 5 2024-01-08 2024-01-08    Monday        0.1
#> 6 2024-01-09 2024-01-09   Tuesday        0.1
```
