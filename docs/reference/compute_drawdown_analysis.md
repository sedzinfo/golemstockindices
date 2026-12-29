# Analyze the drawdowns of an index

Computes how far the index is below its all-time high and how that
compares with its earlier falls.

## Usage

``` r
compute_drawdown_analysis(history, min_depth = 20)
```

## Arguments

- history:

  price history of one index from
  [`get_history()`](https://sedzinfo.github.io/golemstockindices/reference/get_history.md),
  with all of it: the highs are those of the history given

- min_depth:

  smallest fall of the history to list, in percent below the high

## Value

`NULL` when there are fewer than 2 prices, or a list with:

- index, first_date, last_date, min_depth:

  what was analyzed

- now:

  `date` and `close` of the last day, `drawdown_pct`, `high_date` and
  `high_price` of the all-time high, `days_since_high`, and
  `rise_needed_pct` to get back to it. While the price is below the high
  also `low_date` and `low_price`, the lowest close since the high,
  `deepest_pct` how far that is below it, `rank` of the current fall
  among all the falls of the history by that depth, 1 for the deepest,
  and `earlier`, the earlier falls at least as deep, as rows of
  [`compute_drawdown_episodes()`](https://sedzinfo.github.io/golemstockindices/reference/compute_drawdown_episodes.md).
  At the high, `previous` holds the last fall of at least `min_depth`
  percent, or no rows.

- episodes:

  the falls of at least `min_depth` percent from
  [`compute_drawdown_episodes()`](https://sedzinfo.github.io/golemstockindices/reference/compute_drawdown_episodes.md),
  with their `rank` in front, 1 for the deepest

- series:

  a row per day: `date`, `close`, `high` (the all-time high so far) and
  `drawdown_pct` (see
  [`compute_drawdown()`](https://sedzinfo.github.io/golemstockindices/reference/compute_drawdown.md))

- share_under:

  percent of the days that closed at least `min_depth` percent below the
  high

- new_highs:

  days that closed at a new all-time high, the first day of the history
  left out

## Details

See
[`compute_drawdown_episodes()`](https://sedzinfo.github.io/golemstockindices/reference/compute_drawdown_episodes.md)
for how the falls are found.

**Now**: the last close against the all-time high, the lowest close
since that high, the rise the price needs to get back to it, and the
earlier falls that went at least as deep as the current one has so far:
how many days they took to get back to their high.

**The history**: the falls of at least `min_depth` percent, the deepest
first, the share of days that closed that far below the high, and the
days that closed at a new all-time high.

With \\c_t\\ the close of day \\t\\, \\h_t = \max\_{s \le t} c_s\\ the
all-time high so far and \\n\\ the number of days, the distance from the
high is

\$\$D_t = \left( \frac{c_t}{h_t} - 1 \right) \times 100\$\$

the rise needed to get back to the last high, \\h_n\\, is

\$\$R = \left( \frac{h_n}{c_n} - 1 \right) \times 100\$\$

and, with \\d\\ the `min_depth`, the share of days that closed that far
below the high is

\$\$\text{share} = \frac{100}{n} \sum\_{t=1}^{n} \[D_t \le -d\]\$\$

where \\\[\cdot\]\\ is 1 when the condition holds and 0 when it does
not. The days at a new high are \\\sum\_{t=2}^{n} \[c_t \> h\_{t-1}\]\\.
The `rank` of the current fall is 1 plus the number of earlier falls
that were deeper than it.

## Examples

``` r
history <- data.frame(
  label = "Alpha (A)",
  timestamp = as.Date("2026-01-01") + 0:10,
  close = c(100, 120, 90, 130, 65, 70, 140, 100, 150, 110, 105)
)
analysis <- compute_drawdown_analysis(history = history)
analysis$now$drawdown_pct
#> [1] -30
analysis$episodes
#>   rank  peak_date peak_price trough_date trough_price depth_pct days_to_trough recovery_date days_to_recover days_total ongoing
#> 1    1 2026-01-04        130  2026-01-05           65 -50.00000              1    2026-01-07               2          3   FALSE
#> 2    2 2026-01-09        150  2026-01-11          105 -30.00000              2          <NA>              NA          2    TRUE
#> 3    3 2026-01-07        140  2026-01-08          100 -28.57143              1    2026-01-09               1          2   FALSE
#> 4    4 2026-01-02        120  2026-01-03           90 -25.00000              1    2026-01-04               1          2   FALSE
generate_drawdown_text(analysis = analysis)
#> $now
#> $now$headline
#> [1] "Now: −30.0% from the all-time high, in its 2nd deepest fall"
#> 
#> $now$points
#> [1] "The all-time high: 150.00 on 9 Jan 2026, 2 days ago. The lowest close since: 105.00 on 11 Jan 2026, −30.0%."                                                      
#> [2] "Back to the high takes a rise of +42.9% from the last close of 105.00."                                                                                           
#> [3] "Earlier falls as deep as −30.0% or deeper: 1. They got back to their high 3 days after the peak, and 2 days after the trough. This fall has lasted 2 days so far."
#> 
#> 
#> $history
#> $history$headline
#> [1] "Since 1 Jan 2026: 4 falls of 20% or more"
#> 
#> $history$points
#> [1] "The deepest: −50.0%, from 130.00 on 4 Jan 2026 to 65.00 on 5 Jan 2026; the index was back at the high on 7 Jan 2026, 3 days after the peak."
#> [2] "The median fall: −29.3%, with the trough 1 day after the peak; the falls that ended got back to the high a median of 2 days after it."      
#> [3] "Of its 11 trading days, 55% closed 20% or more below the high so far, and 4 set a new all-time high."                                       
#> 
#> 
```
