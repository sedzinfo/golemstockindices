# Run the Compare tab server

Gets the price history of the selected indices from the start date,
converts it to the currency picked with
[`convert_prices()`](https://sedzinfo.github.io/golemstockindices/reference/convert_prices.md)
and renders the closes normalized to 100.

## Usage

``` r
mod_compare_server(id, indices, dark_mode)
```

## Arguments

- id:

  module namespace id, must match the id used in
  [`mod_compare_ui()`](https://sedzinfo.github.io/golemstockindices/reference/mod_compare_ui.md).

- indices:

  data frame of indices from
  [`get_indices()`](https://sedzinfo.github.io/golemstockindices/reference/get_indices.md)

- dark_mode:

  reactive returning `"light"` or `"dark"`, the mode of the app.

## Value

nothing, called for registering the module server

## Details

The CSV file is named like `compare-2026-11-07.csv`, or
`compare-usd-2026-11-07.csv` in US dollars, with the columns `date`,
`label`, `currency`, `close` and `index`. With an index picked under
"Relative to", the chart shows the others relative to it with
[`compute_relative_prices()`](https://sedzinfo.github.io/golemstockindices/reference/compute_relative_prices.md),
and the CSV file, named like `compare-vs-s-p-500-2026-11-07.csv`, adds
`base` and `relative`. The download waits until the selection has not
changed for 1.5 seconds, instead of starting on every click in the
picker. In another currency, a line above the chart says which indices
have no exchange rates, and when the rates, which start between 1996 and
2006, make the comparison start later than the prices would.

## Examples

``` r
if (FALSE) { # interactive()
indices <- get_indices()
shiny::runApp(shiny::shinyApp(
  ui = bslib::page_fluid(
    golemstockindices:::mod_compare_ui(id = "compare", indices = indices)
  ),
  server = function(input, output, session) {
    golemstockindices:::mod_compare_server(
      id = "compare", indices = indices, dark_mode = shiny::reactive("light")
    )
  }
))
}
```
