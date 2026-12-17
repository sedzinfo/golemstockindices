# Get the disk cache of the downloads

Gets the cache in which the price histories are kept between R sessions.

## Usage

``` r
get_disk_cache()
```

## Value

[`cachem::cache_disk()`](https://cachem.r-lib.org/reference/cache_disk.html)
object

## Details

The histories survive R restarts: by default in the cache folder of the
package from
[`tools::R_user_dir()`](https://rdrr.io/r/tools/userdir.html), or in the
folder set with `options(stockindices.cache_dir = )`. Delete the folder
to start over.

## Examples

``` r
old <- options(stockindices.cache_dir = tempfile())
golemstockindices:::get_disk_cache()$keys()
#> character(0)
options(old)
```
