# Run the Volatility tab server

Analyzes the price history of the index selected in the Timeseries tab
with
[`compute_volatility_analysis()`](https://sedzinfo.github.io/golemstockindices/reference/compute_volatility_analysis.md),
and shows it in words and as a chart.

## Usage

``` r
mod_volatility_server(id, history, dark_mode)
```

## Arguments

- id:

  module namespace id, must match the id used in
  [`mod_volatility_ui()`](https://sedzinfo.github.io/golemstockindices/reference/mod_volatility_ui.md).

- history:

  reactive returning the price history of the selected index, from
  [`mod_timeseries_server()`](https://sedzinfo.github.io/golemstockindices/reference/mod_timeseries_server.md).

- dark_mode:

  reactive returning `"light"` or `"dark"`, the mode of the app.

## Value

nothing, called for registering the module server

## Details

The days of the volatility window and of the recent move are chosen
above the cards. The CSV file is named like
`s-p-500-volatility-2026-11-06.csv` and holds
[`compute_volatility_daily()`](https://sedzinfo.github.io/golemstockindices/reference/compute_volatility_daily.md):
a row per day, the days of the forecast included.

## Examples

``` r
if (FALSE) { # interactive()
days <- seq(Sys.Date() - 800, Sys.Date(), by = "day")
days <- days[as.integer(format(days, "%u")) < 6]
close <- 100 * cumprod(1 + 0.01 * sin(seq_along(days) * 1.7))
history <- data.frame(
  timestamp = days, label = "S&P 500", open = close, high = close * 1.01,
  low = close * 0.99, close = close, volume = 1e6
)
shiny::runApp(shiny::shinyApp(
  ui = bslib::page_fluid(
    golemstockindices:::mod_volatility_ui(id = "volatility")
  ),
  server = function(input, output, session) {
    golemstockindices:::mod_volatility_server(
      id = "volatility", history = shiny::reactive(history),
      dark_mode = shiny::reactive("light")
    )
  }
))
}
```
