# Build the Volatility tab

Builds a choice of the days of the volatility window and of the recent
move, a download button, the volatility chart and three cards for the
index selected in the Timeseries tab.

## Usage

``` r
mod_volatility_ui(id)
```

## Arguments

- id:

  module namespace id

## Value

`tagList` of Shiny UI elements

## Details

The download button saves the daily data behind the chart as CSV. The
cards under the chart say in words whether the volatility of the window
and the recent move are normal, and what the next days may bring.

## Examples

``` r
shiny::fluidPage(golemstockindices:::mod_volatility_ui(id = "volatility"))
#> <div class="container-fluid">
#>   <div class="fill-page">
#>     <div class="d-flex flex-wrap align-items-center gap-3 inline-controls">
#>       <span class="help-block">Index selected in the Timeseries tab</span>
#>       <div class="d-flex align-items-center gap-2">
#>         <label for="volatility-month_days" class="form-label mb-0">Volatility over</label>
#>         <div class="form-group shiny-input-container" style="width:8rem;">
#>           <label class="control-label shiny-label-null" for="volatility-month_days" id="volatility-month_days-label"></label>
#>           <div>
#>             <select class="shiny-input-select form-control" id="volatility-month_days"><option value="5">1 week</option>
#> <option value="10">2 weeks</option>
#> <option value="21" selected>1 month</option>
#> <option value="42">2 months</option>
#> <option value="63">3 months</option></select>
#>           </div>
#>         </div>
#>       </div>
#>       <div class="d-flex align-items-center gap-2">
#>         <label for="volatility-recent_days" class="form-label mb-0">Recent move</label>
#>         <div class="form-group shiny-input-container" style="width:8rem;">
#>           <label class="control-label shiny-label-null" for="volatility-recent_days" id="volatility-recent_days-label"></label>
#>           <div>
#>             <select class="shiny-input-select form-control" id="volatility-recent_days"><option value="1">1 day</option>
#> <option value="2" selected>2 days</option>
#> <option value="3">3 days</option>
#> <option value="5">1 week</option></select>
#>           </div>
#>         </div>
#>       </div>
#>       <a aria-disabled="true" class="btn btn-default shiny-download-link disabled btn-sm" download href="" id="volatility-csv" tabindex="-1" target="_blank">
#>         <i class="fas fa-download" role="presentation" aria-label="download icon"></i>
#>         CSV
#>       </a>
#>     </div>
#>     <div data-spinner-id="spinner-c52c008f253e7a343d465635f6eac054" class="shiny-spinner-output-container shiny-spinner-hideui">
#>       <div class="load-container shiny-spinner-hidden load1">
#>         <div id="spinner-c52c008f253e7a343d465635f6eac054" class="loader">Loading...</div>
#>       </div>
#>       <div class="plotly html-widget html-widget-output shiny-report-size shiny-report-theme html-fill-item" id="volatility-plot" style="width:100%;height:100%;"></div>
#>     </div>
#>   </div>
#>   <div class="mt-3 mb-4">
#>     <div id="volatility-summary" class="shiny-html-output"></div>
#>   </div>
#> </div>
```
