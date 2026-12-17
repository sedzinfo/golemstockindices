# Run code with a fixed random seed

Runs code so that its random numbers repeat from one run to the next.

## Usage

``` r
with_seed(seed, code)
```

## Arguments

- seed:

  an integer for [`set.seed()`](https://rdrr.io/r/base/Random.html)

- code:

  the code to run

## Value

the value of `code`

## Details

The random state of the R session is put back afterwards, so the code
does not change the random numbers of the user.

## Examples

``` r
golemstockindices:::with_seed(seed = 1, code = runif(2))
#> [1] 0.2655087 0.3721239
```
