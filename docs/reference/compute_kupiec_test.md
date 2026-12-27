# Test a value at risk with the Kupiec test

Tests whether the value at risk is exceeded as often as it should be.

## Usage

``` r
compute_kupiec_test(exceedances, days, p)
```

## Arguments

- exceedances:

  number of days with a loss beyond the value at risk

- days:

  number of days tested

- p:

  the share of days it should be exceeded on, such as 0.05

## Value

numeric vector of the p-values of the test

## Details

The likelihood ratio test of Kupiec (1995) compares the share of days
with a loss beyond the value at risk with the share it promises, such as
5%. With \\x\\ exceedances in \\N\\ days: \$\$LR = 2 \left\[ \ln
L(x/N) - \ln L(p) \right\], \quad \ln L(q) = (N - x) \ln (1 - q) + x \ln
q, \quad \text{p-value} = P(\chi^2_1 \ge LR)\$\$ A term with a zero
factor, \\x = 0\\ or \\x = N\\, is left out.

## Examples

``` r
golemstockindices:::compute_kupiec_test(
  exceedances = c(13, 30),
  days = 252,
  p = 0.05
)
#> [1] 9.084112e-01 1.658095e-05
```
