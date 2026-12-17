# Build the Drawdowns tab

Builds cards that say how far the index selected in the Timeseries tab
is below its all-time high, a choice of the smallest fall to list, a
download button, the drawdown chart and the table of the falls.

## Usage

``` r
mod_drawdowns_ui(id)
```

## Arguments

- id:

  module namespace id

## Value

`tagList` of Shiny UI elements

## Details

The two cards say in words how far the index is below its all-time high
and how that compares with its earlier falls. The download button saves
the falls as CSV.

## Examples

``` r
shiny::fluidPage(golemstockindices:::mod_drawdowns_ui(id = "drawdowns"))
#> <div class="container-fluid">
#>   <div class="fill-page two-panels">
#>     <div class="d-flex flex-wrap align-items-center gap-3 inline-controls">
#>       <span class="help-block">Index selected in the Timeseries tab</span>
#>       <div class="d-flex align-items-center gap-2">
#>         <label for="drawdowns-min_depth" class="form-label mb-0">Falls of</label>
#>         <div class="form-group shiny-input-container" style="width:9rem;">
#>           <label class="control-label shiny-label-null" for="drawdowns-min_depth" id="drawdowns-min_depth-label"></label>
#>           <div>
#>             <select class="shiny-input-select form-control" id="drawdowns-min_depth"><option value="10">10% or more</option>
#> <option value="20" selected>20% or more</option>
#> <option value="30">30% or more</option>
#> <option value="40">40% or more</option>
#> <option value="50">50% or more</option></select>
#>           </div>
#>         </div>
#>       </div>
#>       <a aria-disabled="true" class="btn btn-default shiny-download-link disabled btn-sm" download href="" id="drawdowns-csv" tabindex="-1" target="_blank">
#>         <i class="fas fa-download" role="presentation" aria-label="download icon"></i>
#>         CSV
#>       </a>
#>     </div>
#>     <div data-spinner-id="spinner-f6e19d4c8d17ea22a718c1e8144f5349" class="shiny-spinner-output-container shiny-spinner-hideui">
#>       <div class="load-container shiny-spinner-hidden load1">
#>         <div id="spinner-f6e19d4c8d17ea22a718c1e8144f5349" class="loader">Loading...</div>
#>       </div>
#>       <div class="plotly html-widget html-widget-output shiny-report-size shiny-report-theme html-fill-item" id="drawdowns-plot" style="width:100%;height:100%;"></div>
#>     </div>
#>   </div>
#>   <div class="mt-3 mb-4">
#>     <div class="datatables html-widget html-widget-output shiny-report-size html-fill-item" id="drawdowns-table" style="width:100%;height:auto;"></div>
#>   </div>
#>   <div class="mt-3 mb-4">
#>     <div id="drawdowns-summary" class="shiny-html-output"></div>
#>   </div>
#> </div>
```
