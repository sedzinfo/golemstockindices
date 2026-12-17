# Build the Performance tab

Builds a choice of the period and of the currency, a download button and
the chart of the performance of the indices from
[`plot_performance()`](https://sedzinfo.github.io/golemstockindices/reference/plot_performance.md),
the best at the top.

## Usage

``` r
mod_performance_ui(id)
```

## Arguments

- id:

  module namespace id

## Value

`tagList` of Shiny UI elements

## Details

The download button saves the changes as CSV. A line above the chart
names the indices without exchange rates, when there are any.

## Examples

``` r
shiny::fluidPage(golemstockindices:::mod_performance_ui(id = "performance"))
#> <div class="container-fluid">
#>   <div class="d-flex flex-wrap align-items-center gap-3 inline-controls">
#>     <label for="performance-period" class="form-label mb-0">Performance over</label>
#>     <div id="performance-period" class="form-group shiny-input-radiogroup shiny-input-container shiny-input-container-inline" role="radiogroup" aria-labelledby="performance-period-label">
#>       <label class="control-label shiny-label-null" for="performance-period" id="performance-period-label"></label>
#>       <div class="shiny-options-group">
#>         <label class="radio-inline">
#>           <input type="radio" name="performance-period" value="day"/>
#>           <span>day</span>
#>         </label>
#>         <label class="radio-inline">
#>           <input type="radio" name="performance-period" value="week"/>
#>           <span>week</span>
#>         </label>
#>         <label class="radio-inline">
#>           <input type="radio" name="performance-period" value="month"/>
#>           <span>month</span>
#>         </label>
#>         <label class="radio-inline">
#>           <input type="radio" name="performance-period" value="month3"/>
#>           <span>3 months</span>
#>         </label>
#>         <label class="radio-inline">
#>           <input type="radio" name="performance-period" value="month6"/>
#>           <span>6 months</span>
#>         </label>
#>         <label class="radio-inline">
#>           <input type="radio" name="performance-period" value="month9"/>
#>           <span>9 months</span>
#>         </label>
#>         <label class="radio-inline">
#>           <input type="radio" name="performance-period" value="ytd" checked="checked"/>
#>           <span>this year</span>
#>         </label>
#>         <label class="radio-inline">
#>           <input type="radio" name="performance-period" value="year"/>
#>           <span>a year</span>
#>         </label>
#>       </div>
#>     </div>
#>     <div class="d-flex align-items-center gap-2">
#>       <label for="performance-currency" class="form-label mb-0">in</label>
#>       <div class="form-group shiny-input-container" style="width:11rem;">
#>         <label class="control-label shiny-label-null" for="performance-currency" id="performance-currency-label"></label>
#>         <div>
#>           <select class="shiny-input-select form-control" id="performance-currency"><option value="local" selected>Local currencies</option>
#> <option value="USD">US dollars</option>
#> <option value="EUR">Euros</option></select>
#>         </div>
#>       </div>
#>     </div>
#>     <a aria-disabled="true" class="btn btn-default shiny-download-link disabled btn-sm" download href="" id="performance-csv" tabindex="-1" target="_blank">
#>       <i class="fas fa-download" role="presentation" aria-label="download icon"></i>
#>       CSV
#>     </a>
#>   </div>
#>   <div id="performance-note" class="shiny-html-output"></div>
#>   <div data-spinner-id="spinner-6fd068793b171d85e2dc250832e6b647" class="shiny-spinner-output-container shiny-spinner-hideui">
#>     <div class="load-container shiny-spinner-hidden load1">
#>       <div id="spinner-6fd068793b171d85e2dc250832e6b647" class="loader">Loading...</div>
#>     </div>
#>     <div style="height:400px" class="shiny-spinner-placeholder"></div>
#>     <div class="plotly html-widget html-widget-output shiny-report-size shiny-report-theme html-fill-item" id="performance-plot" style="width:100%;height:calc(100vh - 130px);"></div>
#>   </div>
#> </div>
```
