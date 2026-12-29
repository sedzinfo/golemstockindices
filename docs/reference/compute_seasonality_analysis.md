# Analyze the seasonality of an index

Analyzes whether some days of the week, weeks of the year, months or
years of the US presidential cycle bring better returns than others.

## Usage

``` r
compute_seasonality_analysis(
  history,
  period = c("day", "week", "month", "year", "turn", "holiday", "santa", "half")
)
```

## Arguments

- history:

  price history of one index from
  [`get_history()`](https://sedzinfo.github.io/golemstockindices/reference/get_history.md),
  with all of it

- period:

  `"day"`, `"week"`, `"month"` or `"year"`, or a calendar effect:
  `"turn"` (the turn of the month), `"holiday"` (the day before a
  holiday), `"santa"` (the Santa rally) or `"half"` (Sell in May)

## Value

`NULL` when the history has no complete period with one before it, or a
list with `index` and `period` (what was analyzed), `returns` (the
returns of
[`compute_seasonal_returns()`](https://sedzinfo.github.io/golemstockindices/reference/compute_seasonal_returns.md)),
`groups` (a row per group that has returns, in their natural order:
`group`, `returns` (how many), `mean_pct`, `median_pct`, `up_pct` (the
share of the returns above 0), `best_pct` and `worst_pct`), `all` (the
same numbers for all the returns together, as a list) and `p_value` (of
the Kruskal-Wallis test, `NA` when fewer than two groups have returns,
or no group has two)

## Details

The returns of the complete periods (see
[`compute_seasonal_returns()`](https://sedzinfo.github.io/golemstockindices/reference/compute_seasonal_returns.md))
are summed up by group, and a Kruskal-Wallis test asks whether the
differences between the groups are larger than chance would give. The
test compares the ranks of the returns, so a few extreme months do not
decide it, but it takes the returns as independent, which market returns
are only roughly: calm and wild stretches come in runs.

The calendar effects (`"turn"`, `"holiday"`, `"santa"` and `"half"`, see
[`compute_seasonal_returns()`](https://sedzinfo.github.io/golemstockindices/reference/compute_seasonal_returns.md))
have two groups, the returns in the effect and the rest, for which the
test is the same as a Wilcoxon rank-sum test.

For each group \\g\\ with \\n_g\\ returns \\r\\, the share of the
returns above 0 is

\$\$\mathrm{up} = 100 \cdot \frac{\\\\ r \> 0 \\}{n_g}\$\$

and the mean, the median, the best and the worst return are those of the
group. With \\G\\ groups, \\N\\ returns in all and \\R_g\\ the sum of
the ranks of the returns of group \\g\\, the Kruskal-Wallis statistic
and its p-value are

\$\$H = \frac{\frac{12}{N(N+1)} \sum\_{g} \frac{R_g^2}{n_g} -
3(N+1)}{1 - \sum_j (t_j^3 - t_j) / (N^3 - N)}, \qquad p =
P(\chi^2\_{G-1} \ge H)\$\$

where \\t_j\\ are the sizes of the groups of tied returns, as
[`stats::kruskal.test()`](https://rdrr.io/r/stats/kruskal.test.html) has
it. The p-value is 1 when all returns are equal.

## Examples

``` r
# a made-up history of weekdays, so that the example needs no download
set.seed(1)
days <- as.Date("2018-01-01") + 0:2500
days <- days[as.POSIXlt(days)$wday %in% 1:5]
close <- 100 * exp(cumsum(rnorm(length(days), 0.0003, 0.01)))
history <- data.frame(
  label = "Alpha", timestamp = days, open = close, high = close * 1.01,
  low = close * 0.99, close = close, volume = 1e6
)
analysis <- compute_seasonality_analysis(history = history, period = "month")
analysis$groups
#>    group returns   mean_pct median_pct   up_pct  best_pct  worst_pct
#> 1    Jan       6  0.8596173  1.1528875 66.66667  4.379040  -3.724482
#> 2    Feb       7 -1.9642148 -1.9944501 28.57143  4.341243  -5.978319
#> 3    Mar       7  2.1773751  5.6474091 71.42857  8.072319 -11.420921
#> 4    Apr       7 -1.5010353 -0.5421868 42.85714  2.690436  -6.346280
#> 5    May       7  0.2661798  1.6820307 57.14286  5.540236  -6.955510
#> 6    Jun       7 -0.4201573 -2.2573957 42.85714 15.117840  -9.510071
#> 7    Jul       7  0.2128481 -2.4404627 42.85714  7.720453  -8.375828
#> 8    Aug       7  0.9240349  0.1672250 57.14286  8.591063  -4.951897
#> 9    Sep       7 -0.4818390  0.5936925 57.14286  4.599183  -6.871081
#> 10   Oct       7  1.2342345  1.2354123 71.42857  4.918247  -5.479325
#> 11   Nov       6 -0.1593762 -0.1684605 50.00000  6.638951  -5.740030
#> 12   Dec       6  3.5596427  2.4003432 83.33333 14.393888  -3.873274
analysis$p_value
#> [1] 0.7324122
generate_seasonality_text(analysis = analysis)
#> $groups
#> $groups$headline
#> [1] "Best month: December, mean +3.6%; worst: February, −2.0%"
#> 
#> $groups$points
#> [1] "December: mean +3.6%, median +2.4%, up 5 of 6 times (83%)."            "February: mean −2.0%, median −2.0%, up 2 of 7 times (29%)."           
#> [3] "All 81 months together: mean +0.4%, median +0.6%, up 56% of the time."
#> 
#> 
#> $chance
#> $chance$headline
#> [1] "The differences between the months could well be chance (p = 0.73)"
#> 
#> $chance$points
#> [1] "A Kruskal-Wallis test asks whether the returns of the months could all come from the same distribution: p = 0.73, so differences as large as these would turn up in about 73% of histories in which they did not matter."
#> [2] "The returns run from 1 Feb 2018 to 31 Oct 2024: 81 months, 6 to 7 per group."                                                                                                                                            
#> [3] "With 12 months to pick from, the best one looks good partly by luck, and a pattern of the past need not hold: markets change, and a pattern that traders know about tends to fade."                                      
#> 
#> 
```
