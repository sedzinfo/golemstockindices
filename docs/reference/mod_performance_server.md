# Run the Performance tab server

Shows the change of every index over the period picked, in the money of
each index or in US dollars or euros.

## Usage

``` r
mod_performance_server(id, summary, history, indices, dark_mode)
```

## Arguments

- id:

  module namespace id, must match the id used in
  [`mod_performance_ui()`](https://sedzinfo.github.io/golemstockindices/reference/mod_performance_ui.md).

- summary:

  reactive returning the
  [`compute_index_summary()`](https://sedzinfo.github.io/golemstockindices/reference/compute_index_summary.md)
  of every index, as
  [`mod_overview_server()`](https://sedzinfo.github.io/golemstockindices/reference/mod_overview_server.md)
  returns it.

- history:

  reactive returning the whole price history of every index, as
  [`mod_overview_server()`](https://sedzinfo.github.io/golemstockindices/reference/mod_overview_server.md)
  returns it, to convert.

- indices:

  data frame of indices from
  [`get_indices()`](https://sedzinfo.github.io/golemstockindices/reference/get_indices.md)

- dark_mode:

  reactive returning `"light"` or `"dark"`, the mode of the app.

## Value

nothing, called for registering the module server

## Details

The money of each index comes from the summary of the Overview tab. US
dollars and euros come from its price histories, converted with
[`convert_prices()`](https://sedzinfo.github.io/golemstockindices/reference/convert_prices.md),
so the histories are downloaded once for both tabs. The CSV file is
named like `performance-ytd-2026-11-07.csv`, or
`performance-ytd-usd-2026-11-07.csv` in US dollars, and holds the
changes of the chart from
[`compute_performance()`](https://sedzinfo.github.io/golemstockindices/reference/compute_performance.md),
unrounded.

## Examples

``` r
if (FALSE) { # interactive()
indices <- get_indices()
shiny::runApp(shiny::shinyApp(
  ui = bslib::page_fluid(
    golemstockindices:::mod_overview_ui(id = "overview"),
    golemstockindices:::mod_performance_ui(id = "performance")
  ),
  server = function(input, output, session) {
    dark_mode <- shiny::reactive("light")
    overview <- golemstockindices:::mod_overview_server(
      id = "overview", indices = indices, dark_mode = dark_mode
    )
    golemstockindices:::mod_performance_server(
      id = "performance",
      summary = overview$summary,
      history = overview$history,
      indices = indices,
      dark_mode = dark_mode
    )
  }
))
}
```
