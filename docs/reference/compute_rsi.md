# Compute the relative strength index of prices

Computes J. Welles Wilder's relative strength index, from 0 to 100, from
the average daily rise and fall.

## Usage

``` r
compute_rsi(close, days = 14)
```

## Arguments

- close:

  numeric vector of close prices, sorted by date

- days:

  number of days of the averages, 14 by default

## Value

numeric vector as long as `close`, `NA` for the first `days` days, 100
when the index only rose and 50 when it did not move

## Details

The index is the share of the average daily rise in the average daily
move. The first averages are the means of the rises and the falls of the
first `days` days; after that each day counts for `1 / days` of the
average and the day before for the rest, as Wilder smoothed them.
Traders read above 70 as overbought, a run up that may pause, and below
30 as oversold. With \\n\\ the `days`, \\u_k = \max(C\_{k+1} - C_k, 0)\\
the rise and \\d_k = \max(C_k - C\_{k+1}, 0)\\ the fall of day \\k +
1\\, the averages are

\$\$\bar{u}\_n = \frac{1}{n} \sum\_{k=1}^{n} u_k, \quad \bar{u}\_k =
\frac{n-1}{n} \bar{u}\_{k-1} + \frac{1}{n} u_k, \quad k \> n\$\$

and the same for \\\bar{d}\_k\\. The index of day \\k + 1\\ is

\$\$\mathrm{RSI}\_{k+1} = 100 - \frac{100}{1 + \bar{u}\_k /
\bar{d}\_k}\$\$

It is 100 when \\\bar{d}\_k = 0\\ and \\\bar{u}\_k \> 0\\, and 50 when
both are 0. The first value is that of day \\n + 1\\.

## Examples

``` r
compute_rsi(close = c(100, 101, 102, 101, 103, 104, 103, 105), days = 3)
#> [1]       NA       NA       NA 66.66667 83.33333 87.87879 62.36559 79.88506
```
