# Load Google Analytics for the public deployment

Loads the cookie banner shared with the sites of sedzinfo.github.io and
the script that reports the tabs and the CSV downloads of the app.

## Usage

``` r
analytics_resources()
```

## Value

`tagList` for the head of the page

## Details

The banner loads Google Analytics only after the visitor accepts, and
gives the banner the navy of those sites. The script is shared by the
apps and reports the tabs and the CSV downloads as pages and downloads
(`https://sedzinfo.github.io/shiny/analytics.js`).

## Examples

``` r
golemstockindices:::analytics_resources()
#> <script src="https://sedzinfo.github.io/consent.js" defer></script>
#> <script src="https://sedzinfo.github.io/shiny/analytics.js"></script>
```
