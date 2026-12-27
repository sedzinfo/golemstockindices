# Build the Returns calendar tab

Builds a download button and a heatmap of the monthly returns of the
index selected in the Timeseries tab.

## Usage

``` r
mod_returns_calendar_ui(id)
```

## Arguments

- id:

  module namespace id

## Value

`tagList` of Shiny UI elements

## Details

The download button saves the monthly returns as CSV.

## Examples

``` r
shiny::fluidPage(
  golemstockindices:::mod_returns_calendar_ui(id = "returns_calendar")
)
#> <div class="container-fluid">
#>   <div class="d-flex align-items-center gap-3">
#>     <span class="help-block">Index selected in the Timeseries tab</span>
#>     <a aria-disabled="true" class="btn btn-default shiny-download-link disabled btn-sm" download href="" id="returns_calendar-csv" tabindex="-1" target="_blank">
#>       <i class="fas fa-download" role="presentation" aria-label="download icon"></i>
#>       CSV
#>     </a>
#>   </div>
#>   <div data-spinner-id="spinner-b77da22bb82102690094f1c8f570558d" class="shiny-spinner-output-container shiny-spinner-hideui">
#>     <div class="load-container shiny-spinner-hidden load1">
#>       <div id="spinner-b77da22bb82102690094f1c8f570558d" class="loader">Loading...</div>
#>     </div>
#>     <div style="height:400px" class="shiny-spinner-placeholder"></div>
#>     <div class="plotly html-widget html-widget-output shiny-report-size shiny-report-theme html-fill-item" id="returns_calendar-plot" style="width:100%;height:calc(100vh - 130px);"></div>
#>   </div>
#> </div>
```
