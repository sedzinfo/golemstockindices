# Build the Overview tab

Builds the strip of the exchanges that are open, the table of all the
indices from
[`generate_overview_table()`](https://sedzinfo.github.io/golemstockindices/reference/generate_overview_table.md)
and the table of the exchanges from
[`generate_market_table()`](https://sedzinfo.github.io/golemstockindices/reference/generate_market_table.md).

## Usage

``` r
mod_overview_ui(id)
```

## Arguments

- id:

  module namespace id

## Value

`tagList` of Shiny UI elements

## Details

Above the table are a line with the date of the last closes and a button
that downloads the table as CSV. The table of the exchanges and their
trading hours is at the bottom. The chart of the performance of the
indices is in the Performance tab.

## Examples

``` r
shiny::fluidPage(golemstockindices:::mod_overview_ui(id = "overview"))
#> <div class="container-fluid">
#>   <div id="overview-markets" class="shiny-html-output"></div>
#>   <div class="d-flex align-items-center gap-3">
#>     <span class="help-block">
#>       <span id="overview-updated" class="shiny-text-output"></span>
#>     </span>
#>     <a aria-disabled="true" class="btn btn-default shiny-download-link disabled btn-sm" download href="" id="overview-csv" tabindex="-1" target="_blank">
#>       <i class="fas fa-download" role="presentation" aria-label="download icon"></i>
#>       CSV
#>     </a>
#>   </div>
#>   <div data-spinner-id="spinner-2aa562acdeb89a32deb9aebb4c35b20b" class="shiny-spinner-output-container shiny-spinner-hideui">
#>     <div class="load-container shiny-spinner-hidden load1">
#>       <div id="spinner-2aa562acdeb89a32deb9aebb4c35b20b" class="loader">Loading...</div>
#>     </div>
#>     <div style="height:400px" class="shiny-spinner-placeholder"></div>
#>     <div class="datatables html-widget html-widget-output shiny-report-size html-fill-item" id="overview-table" style="width:100%;height:auto;"></div>
#>   </div>
#>   <div id="overview-exchanges" class="mt-4 mb-4">
#>     <h2 class="h5">Exchanges</h2>
#>     <span class="help-block">Local times. Only the regular weekday sessions are known: on a holiday an exchange shows as open.</span>
#>     <div id="overview-exchange_table" class="shiny-html-output"></div>
#>   </div>
#> </div>
```
