# Stop when a price history holds more than one index

Stops with a clear error when a history of several indices reaches a
function that works on one index at a time.

## Usage

``` r
check_one_index(history)
```

## Arguments

- history:

  price history from
  [`get_history()`](https://sedzinfo.github.io/golemstockindices/reference/get_history.md)

## Value

`history`, invisibly, when it holds at most one index

## Details

Without the check, such a history would give a wrong result.

## Examples

``` r
history <- data.frame(label = c("Alpha (A)", "Beta (B)"))
try(golemstockindices:::check_one_index(history = history))
#> Error : history holds 2 indices, keep one of them first, for example history[history$label == "Alpha (A)", ]
```
