# Compute which exchange rates are far from the rates around them

Computes which rate is more than 15% from the median of the 21 trading
days around it, and then, of the rest, one more than 8% from the median
of 7 days.

## Usage

``` r
compute_bad_rates(rate)
```

## Arguments

- rate:

  numeric vector of the daily rates of a currency, sorted by date,
  without `NA`

## Value

logical vector as long as `rate`, `TRUE` for the rates to leave out

## Details

The daily rates of Yahoo Finance have errors on a few days, some of them
wild, such as a Taiwan dollar worth 16 times as much on 24 October 2011,
or a run of days of late 2013 that put the rupiah 18% off. A real jump,
such as that of the Swiss franc when its cap on the euro ended in
January 2015, takes the median with it, so it stays. The first and last
days of the history, which have no days on both sides, are kept.

A rate \\q_t\\ is left out when

\$\$\left\| \ln \frac{q_t}{\tilde{q}^{(w)}\_t} \right\| \> \ln (1 +
a)\$\$

where \\\tilde{q}^{(w)}\_t\\ is the running median of \\w\\ days
centered on day \\t\\. The first pass has \\w = 21\\ and \\a = 0.15\\.
The second pass has \\w = 7\\ and \\a = 0.08\\, and works on the rates
that are left. A history shorter than \\w\\ has no rate left out in that
pass.

## Examples

``` r
rate <- c(rep(1.02, 15), rep(0.86, 15))
rate[22] <- 0.086
which(golemstockindices:::compute_bad_rates(rate = rate))
#> [1] 22
```
