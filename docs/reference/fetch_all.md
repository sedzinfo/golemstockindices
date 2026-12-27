# Fetch several addresses at the same time

Sends a request to every address at once and waits for all of them.

## Usage

``` r
fetch_all(urls)
```

## Arguments

- urls:

  character vector of addresses

## Value

list with an element per address, in the same order: a list with the
`status_code` and the raw `content` of the answer, or with the `error`
message when the request could not be made

## Details

At most `parallel_downloads` requests run at a time, so all the indices
take about as long as the slowest few instead of the sum of all of them.

## Examples

``` r
# offline, each element holds the error message
answers <- golemstockindices:::fetch_all(
  urls = c("https://example.com", "https://example.org")
)
vapply(answers, function(answer) names(answer)[1], "")
#> [1] "status_code" "status_code"
```
