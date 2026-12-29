# Describe how rare a move is

Describes a move in words, from how often a move this large happens.

## Usage

``` r
generate_move_verdict(one_in_days, up)
```

## Arguments

- one_in_days:

  a move this large happens about once in so many trading days

- up:

  `TRUE` for a rise, `FALSE` for a fall

## Value

character string such as "rare fall", or `NA`

## Details

The thresholds are in trading days. With \\N\\ the trading days between
such moves, cut at 21, 252 and \\10 \times 252\\, with each lower end
included:

- normal: \\N \< 21\\, about every month or more often;

- unusual: \\21 \le N \< 252\\, less often than monthly but more than
  once a year;

- rare: \\252 \le N \< 2520\\, once in 1 to 10 years;

- very rare: \\N \ge 2520\\.

## Examples

``` r
golemstockindices:::generate_move_verdict(
  one_in_days = c(12, 400, 5000),
  up = c(TRUE, FALSE, FALSE)
)
#> [1] "normal rise"    "rare fall"      "very rare fall"
```
