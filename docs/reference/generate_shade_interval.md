# Generate the shades of a table column around a middle

Generates 5 shades of red below the middle and 5 of green above it, for
[`DT::formatStyle()`](https://rdrr.io/pkg/DT/man/formatCurrency.html).

## Usage

``` r
generate_shade_interval(values, middle)
```

## Arguments

- values:

  numbers of the column, or of the columns that share the scale

- middle:

  value that gets no color, such as 0 for changes or 50 for a share in
  percent

## Value

JavaScript of
[`DT::styleInterval()`](https://rdrr.io/pkg/DT/man/styleInterval.html)

## Details

The shades go up to the largest distance from the middle, and there is
no color near it. With \\m\\ the `middle` and \\L = \max_i \|v_i - m\|\\
the largest distance of the `values`, the 10 cuts between the shades are

\$\$b_j = m + L \\ (-0.9 + 0.2 \\ (j - 1)), \quad j = 1, \ldots, 10\$\$

so that the 11 intervals are 5 reds, the interval around the middle with
no color, and 5 greens.

## Examples

``` r
golemstockindices:::generate_shade_interval(
  values = c(-3, 1, 2.5),
  middle = 0
)
#> [1] "isNaN(parseFloat(value)) ? '' : value <= -2.7 ? \"rgba(220,53,69,0.750)\" : value <= -2.1 ? \"rgba(220,53,69,0.600)\" : value <= -1.5 ? \"rgba(220,53,69,0.450)\" : value <= -0.9 ? \"rgba(220,53,69,0.300)\" : value <= -0.3 ? \"rgba(220,53,69,0.150)\" : value <= 0.3 ? \"rgba(25,135,84,0.000)\" : value <= 0.9 ? \"rgba(25,135,84,0.150)\" : value <= 1.5 ? \"rgba(25,135,84,0.300)\" : value <= 2.1 ? \"rgba(25,135,84,0.450)\" : value <= 2.7 ? \"rgba(25,135,84,0.600)\" : \"rgba(25,135,84,0.750)\""
#> attr(,"class")
#> [1] "JS_EVAL"
```
