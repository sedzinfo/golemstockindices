# Run the Overview tab server

Gets the whole history of every index, sums it up with
[`compute_index_summary()`](https://sedzinfo.github.io/golemstockindices/reference/compute_index_summary.md)
and shows it as a table, with a small line of each index's last year.

## Usage

``` r
mod_overview_server(id, indices, dark_mode)
```

## Arguments

- id:

  module namespace id, must match the id used in
  [`mod_overview_ui()`](https://sedzinfo.github.io/golemstockindices/reference/mod_overview_ui.md).

- indices:

  data frame of indices from
  [`get_indices()`](https://sedzinfo.github.io/golemstockindices/reference/get_indices.md)

- dark_mode:

  reactive returning `"light"` or `"dark"`, the mode of the app.

## Value

list of two reactives, for
[`mod_performance_server()`](https://sedzinfo.github.io/golemstockindices/reference/mod_performance_server.md):
`summary`, the
[`compute_index_summary()`](https://sedzinfo.github.io/golemstockindices/reference/compute_index_summary.md)
of every index, and `history`, their whole price histories.

## Details

The histories are brought up to date when they are more than an hour
old, and the table follows while the page stays open. The strip and the
table of the exchanges follow the clock every minute. The CSV file is
named like `overview-2026-11-07.csv` and holds the summary unrounded.

## Examples

``` r
if (FALSE) { # interactive()
indices <- get_indices()
shiny::runApp(shiny::shinyApp(
  ui = bslib::page_fluid(
    golemstockindices:::mod_overview_ui(id = "overview")
  ),
  server = function(input, output, session) {
    golemstockindices:::mod_overview_server(
      id = "overview",
      indices = indices,
      dark_mode = shiny::reactive("light")
    )
  }
))
}
```
