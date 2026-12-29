# Build a small line of the last year of closes

Builds an inline SVG for a table cell from the closes of the last 365
days.

## Usage

``` r
generate_sparkline_svg(date, close, label, width = 110, height = 26)
```

## Arguments

- date:

  dates of the closes, sorted

- close:

  the closes

- label:

  name of the index, for screen readers

- width, height:

  size in pixels

## Value

character string, the SVG

## Details

The closes are thinned to at most 100 points. The line is green when the
year ended higher than it started and red when lower. For the \\m\\
closes \\c_k\\ that are kept, on a canvas \\w\\ pixels wide and \\h\\
pixels high, the points are

\$\$x_k = 1 + \frac{k - 1}{m - 1} (w - 2)\$\$

\$\$y_k = (h - 2) - \frac{c_k - \min c}{\max c - \min c} (h - 4)\$\$

and the line is at \\y_k = h / 2\\ when all the closes are equal. The
color is green when \\(c_m / c_1 - 1) \times 100 \ge 0\\.

## Examples

``` r
golemstockindices:::generate_sparkline_svg(
  date = Sys.Date() - 300:0, close = cumsum(rnorm(301)) + 100,
  label = "Alpha"
)
#> [1] "<svg width=\"110\" height=\"26\" viewBox=\"0 0 110 26\" role=\"img\" aria-label=\"Alpha over the last year: −6.3%\"><polyline fill=\"none\" stroke=\"#dc3545\" stroke-width=\"1.5\" stroke-linejoin=\"round\" points=\"1.0,18.1 2.1,20.0 3.2,22.4 4.3,22.3 5.4,20.7 6.5,19.7 7.5,16.9 8.6,17.3 9.7,17.2 10.8,16.4 11.9,15.0 13.0,15.2 14.1,12.8 15.2,10.9 16.3,10.5 17.4,13.0 18.5,11.4 19.5,9.8 20.6,7.2 21.7,4.8 22.8,4.5 23.9,2.0 25.0,2.6 26.1,5.0 27.2,5.2 28.3,6.2 29.4,4.6 30.5,5.3 31.5,7.2 32.6,7.7 33.7,10.4 34.8,9.9 35.9,9.1 37.0,7.9 38.1,8.2 39.2,8.9 40.3,8.4 41.4,9.2 42.5,8.4 43.5,10.5 44.6,12.1 45.7,12.3 46.8,14.0 47.9,16.6 49.0,16.8 50.1,15.3 51.2,16.9 52.3,18.5 53.4,16.9 54.5,19.6 55.5,14.9 56.6,15.5 57.7,16.5 58.8,17.4 59.9,18.1 61.0,21.2 62.1,19.1 63.2,16.9 64.3,17.4 65.4,18.9 66.5,17.1 67.5,17.2 68.6,18.6 69.7,16.8 70.8,19.1 71.9,22.9 73.0,20.8 74.1,18.4 75.2,17.6 76.3,15.9 77.4,16.0 78.5,17.0 79.5,16.0 80.6,18.9 81.7,20.3 82.8,19.5 83.9,19.7 85.0,19.8 86.1,20.8 87.2,19.5 88.3,21.2 89.4,22.6 90.5,20.2 91.5,19.6 92.6,20.1 93.7,21.1 94.8,19.1 95.9,18.4 97.0,20.0 98.1,23.2 99.2,21.4 100.3,22.4 101.4,24.0 102.5,23.1 103.5,22.7 104.6,21.9 105.7,20.9 106.8,22.2 107.9,22.1 109.0,23.5\"/></svg>"
```
