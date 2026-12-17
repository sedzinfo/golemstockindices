# Run the About tab server

Draws the example of the linear and log axes in the light or dark mode
of the app.

## Usage

``` r
mod_about_server(id, dark_mode)
```

## Arguments

- id:

  module namespace id, must match the id used in
  [`mod_about_ui()`](https://sedzinfo.github.io/golemstockindices/reference/mod_about_ui.md).

- dark_mode:

  reactive returning `"light"` or `"dark"`, the mode of the app.

## Value

nothing, called for registering the module server

## Examples

``` r
shiny::testServer(
  golemstockindices:::mod_about_server,
  args = list(dark_mode = shiny::reactiveVal("light")),
  session$flushReact()
)
#> Loading required package: shiny
```
