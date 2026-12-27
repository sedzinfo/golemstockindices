# Compute the volume of each day against the days before it

Computes each day's volume divided by the median volume of the `days`
days before it.

## Usage

``` r
compute_volume_ratio(volume, days = 30)
```

## Arguments

- volume:

  numeric vector of daily volumes, sorted by date

- days:

  number of days before each day to compare with

## Value

numeric vector as long as `volume`, `NA` where there is no ratio

## Details

A ratio of 2 is twice the usual volume of the time, 0.5 half of it. The
median keeps a single busy day from raising the bar, and the ratio
follows the index's volume as it grows over the years. With \\V_t\\ the
volume of day \\t\\ and \\n\\ the `days`: \$\$\rho_t =
\frac{V_t}{\mathrm{median}(V\_{t-1}, \ldots, V\_{t-n})}\$\$ Days without
volume (0 or missing, as Yahoo Finance has for the earliest days of most
indices, and for the VIX) are left out, and a day needs volume on at
least \\2n/3\\ of the \\n\\ days before it.

## Examples

``` r
golemstockindices:::compute_volume_ratio(
  volume = c(rep(100, 30), 300, 50),
  days = 30
)
#>  [1]  NA  NA  NA  NA  NA  NA  NA  NA  NA  NA  NA  NA  NA  NA  NA  NA  NA  NA  NA  NA  NA  NA  NA  NA  NA  NA  NA  NA  NA  NA 3.0 0.5
```
