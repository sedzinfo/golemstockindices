# Run the Timeseries tab server

Gets the whole price history of the selected index and renders its
candlestick chart, with the Bollinger bands and the RSI when their boxes
are ticked.

## Usage

``` r
mod_timeseries_server(id, indices, dark_mode)
```

## Arguments

- id:

  module namespace id, must match the id used in
  [`mod_timeseries_ui()`](https://sedzinfo.github.io/golemstockindices/reference/mod_timeseries_ui.md).

- indices:

  data frame of indices from
  [`get_indices()`](https://sedzinfo.github.io/golemstockindices/reference/get_indices.md)

- dark_mode:

  reactive returning `"light"` or `"dark"`, the mode of the app.

## Value

reactive returning the price history of the selected index, from
[`get_history()`](https://sedzinfo.github.io/golemstockindices/reference/get_history.md),
which the Returns calendar, Seasonality, Volatility and Drawdowns tabs
reuse.

## Details

The CSV file is named like `s-p-500-history-2026-11-07.csv` and has the
columns `date`, `label`, `open`, `high`, `low`, `close` and `volume`.

## Examples

``` r
if (FALSE) { # interactive()
indices <- get_indices()
shiny::runApp(shiny::shinyApp(
  ui = bslib::page_fluid(golemstockindices:::mod_timeseries_ui(
    id = "timeseries",
    indices = indices
  )),
  server = function(input, output, session) {
    history <- golemstockindices:::mod_timeseries_server(
      id = "timeseries",
      indices = indices,
      dark_mode = shiny::reactive("light")
    )
  }
))
}
```
