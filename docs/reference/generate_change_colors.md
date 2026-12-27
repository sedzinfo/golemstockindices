# Generate the color of a price change

Generates CSS colors that are red for losses and green for gains, more
opaque the larger the change.

## Usage

``` r
generate_change_colors(strength, gain)
```

## Arguments

- strength:

  numbers from 0, no change, to 1, the largest change

- gain:

  `TRUE` for gains, `FALSE` for losses

## Value

character vector of CSS `rgba()` colors, one per `strength`

## Details

Changes near zero take the color of the page in light and dark mode. The
colors are at most 75% opaque, so the text on top stays readable in both
modes. With \\s\\ the `strength`, the opacity is \\\alpha = 0.75 \\ s\\.

## Examples

``` r
golemstockindices:::generate_change_colors(
  strength = c(0, 0.5, 1),
  gain = TRUE
)
#> [1] "rgba(25,135,84,0.000)" "rgba(25,135,84,0.375)" "rgba(25,135,84,0.750)"
```
