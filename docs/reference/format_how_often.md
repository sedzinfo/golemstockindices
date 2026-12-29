# Describe how often something happens

Describes a frequency in words, such as "about 3 times a year" or "about
once every 4 years".

## Usage

``` r
format_how_often(per_year)
```

## Arguments

- per_year:

  times a year

## Value

character vector

## Examples

``` r
golemstockindices:::format_how_often(per_year = c(0, 0.25, 3))
#> [1] "never before in its history" "about once every 4.0 years"  "about 3.0 times a year"     
```
