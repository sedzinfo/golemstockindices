# Build the footer with the links of the cookie banner

Builds the footer whose "Cookie settings" link opens the banner again.

## Usage

``` r
analytics_footer()
```

## Value

`div` for the bottom of the page

## Details

Visitors can change their choice at any time, as the privacy note
promises.

## Examples

``` r
golemstockindices:::analytics_footer()
#> <div class="text-center small py-3">
#>   <a href="#cookie-settings">Cookie settings</a>
#>    &middot; 
#>   <a href="https://sedzinfo.github.io/privacy.html">Privacy</a>
#> </div>
```
