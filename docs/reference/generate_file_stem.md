# Generate a file name stem from a label

Generates a stem from a label in lower case, with every run of
characters other than letters and digits replaced by a hyphen.

## Usage

``` r
generate_file_stem(label)
```

## Arguments

- label:

  character string, such as an index label

## Value

character string that can be used in a file name

## Details

For example "S&P 500" becomes "s-p-500".

## Examples

``` r
golemstockindices:::generate_file_stem(label = "S&P 500")
#> [1] "s-p-500"
```
