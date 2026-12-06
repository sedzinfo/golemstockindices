# Overview module - server

Gets the whole history of every index, sums it up with
[`index_summary()`](https://sedzinfo.github.io/golemstockindices/reference/index_summary.md)
and shows it as a table, with a small line of each index's last year.
The histories are brought up to date when they are more than an hour
old, and the table follows while the page stays open; the strip and the
table of the exchanges follow the clock every minute. The CSV file,
named like `overview-2026-11-07.csv`, holds the summary unrounded.

## Usage

``` r
mod_overview_server(id, indices, dark_mode)
```

## Arguments

- id:

  Character. Module namespace id, must match the id used in
  [`mod_overview_ui()`](https://sedzinfo.github.io/golemstockindices/reference/mod_overview_ui.md).

- indices:

  Data frame of indices from
  [`get_indices()`](https://sedzinfo.github.io/golemstockindices/reference/get_indices.md).

- dark_mode:

  Reactive returning `"light"` or `"dark"`, the mode of the app.

## Value

A list of two reactives, for
[`mod_performance_server()`](https://sedzinfo.github.io/golemstockindices/reference/mod_performance_server.md):
`summary`, the
[`index_summary()`](https://sedzinfo.github.io/golemstockindices/reference/index_summary.md)
of every index, and `history`, their whole price histories.

## Examples

``` r
if (FALSE) { # \dontrun{
# inside app_server():
function(input, output, session) {
  overview <- mod_overview_server(id = "overview", indices = get_indices(),
                                  dark_mode = reactive(input$dark_mode))
}
} # }
```
