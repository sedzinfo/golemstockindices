# Generate the text color of the light or dark mode

Generates the body text color of Bootstrap in the mode of the app.

## Usage

``` r
generate_text_color(mode)
```

## Arguments

- mode:

  `"light"` or `"dark"`, the mode of the app

## Value

CSS color, the body text color of Bootstrap in that mode

## Examples

``` r
golemstockindices:::generate_text_color(mode = "dark")
#> [1] "#dee2e6"
```
