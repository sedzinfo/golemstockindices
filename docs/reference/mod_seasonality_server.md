# Run the Seasonality tab server

Analyzes the returns of the index selected in the Timeseries tab with
[`compute_seasonality_analysis()`](https://sedzinfo.github.io/golemstockindices/reference/compute_seasonality_analysis.md),
and shows them in words, as a chart and as a table.

## Usage

``` r
mod_seasonality_server(id, history, dark_mode)
```

## Arguments

- id:

  module namespace id, must match the id used in
  [`mod_seasonality_ui()`](https://sedzinfo.github.io/golemstockindices/reference/mod_seasonality_ui.md).

- history:

  reactive returning the price history of the selected index, from
  [`mod_timeseries_server()`](https://sedzinfo.github.io/golemstockindices/reference/mod_timeseries_server.md).

- dark_mode:

  reactive returning `"light"` or `"dark"`, the mode of the app.

## Value

nothing, called for registering the module server

## Details

The returns are grouped by day of the week, week of the year, month or
year of the US presidential cycle, or by a calendar effect. The CSV file
is named like `s-p-500-seasonality-month-2026-11-07.csv` and holds
[`compute_seasonality_groups()`](https://sedzinfo.github.io/golemstockindices/reference/compute_seasonality_groups.md):
a row per group.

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
    golemstockindices:::mod_seasonality_ui(id = "seasonality")
  ),
  server = function(input, output, session) {
    golemstockindices:::mod_seasonality_server(
      id = "seasonality", history = shiny::reactive(history),
      dark_mode = shiny::reactive("light")
    )
  }
))
}
```
