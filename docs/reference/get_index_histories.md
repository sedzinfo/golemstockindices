# Get the whole price histories of indices, kept on disk and brought up to date

Gets the whole price history of each index, from the disk or from Yahoo
Finance.

## Usage

``` r
get_index_histories(indices)
```

## Arguments

- indices:

  rows of
  [`get_indices()`](https://sedzinfo.github.io/golemstockindices/reference/get_indices.md)

## Value

list with an element per row: the whole price history of the index, or
`NULL` when it could not be downloaded

## Details

For an index not kept yet, the whole history is downloaded, from its
`from` day when it has one, and kept on disk (see
[`get_disk_cache()`](https://sedzinfo.github.io/golemstockindices/reference/get_disk_cache.md)).
A kept history more than an hour old is brought up to date with its last
two weeks, which also replace the kept days of those weeks, in case
Yahoo Finance corrected them; when that fails, the kept history is used.
The downloads of all the indices run at the same time (see
[`download_histories()`](https://sedzinfo.github.io/golemstockindices/reference/download_histories.md)).

## Examples

``` r
# the Bovespa starts in 1995, so its history is short;
# offline the result is NULL
old <- options(stockindices.cache_dir = tempfile())
indices <- get_indices()
histories <- golemstockindices:::get_index_histories(
  indices = indices[indices$label == "Bovespa", ]
)
options(old)
```
