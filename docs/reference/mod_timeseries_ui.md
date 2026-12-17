# Build the Timeseries tab

Builds an index picker, boxes that add the Bollinger bands and the RSI,
a download button and a candlestick chart of the daily prices of the
index.

## Usage

``` r
mod_timeseries_ui(id, indices)
```

## Arguments

- id:

  module namespace id

- indices:

  data frame of indices from
  [`get_indices()`](https://sedzinfo.github.io/golemstockindices/reference/get_indices.md),
  whose labels fill the picker.

## Value

`tagList` of Shiny UI elements

## Details

The download button saves the daily prices of the index as CSV. The
trading volume is under the candlesticks.

## Examples

``` r
shiny::fluidPage(golemstockindices:::mod_timeseries_ui(
  id = "timeseries",
  indices = get_indices()
))
#> <div class="container-fluid">
#>   <div class="d-flex flex-wrap align-items-end gap-3">
#>     <div class="form-group shiny-input-container" style="width:14rem;">
#>       <label class="control-label" id="timeseries-index-label" for="timeseries-index">Index</label>
#>       <div>
#>         <select class="shiny-input-select form-control" id="timeseries-index"><optgroup label="US">
#> <option value="S&amp;P 500" selected>S&amp;P 500</option>
#> <option value="Dow Jones">Dow Jones</option>
#> <option value="Nasdaq Composite">Nasdaq Composite</option>
#> <option value="Nasdaq-100">Nasdaq-100</option>
#> <option value="NYSE Composite">NYSE Composite</option>
#> <option value="Russell 2000">Russell 2000</option>
#> <option value="VIX">VIX</option>
#> </optgroup>
#> <optgroup label="Americas">
#> <option value="S&amp;P/TSX Composite">S&amp;P/TSX Composite</option>
#> <option value="Bovespa">Bovespa</option>
#> <option value="IPC Mexico">IPC Mexico</option>
#> </optgroup>
#> <optgroup label="Europe">
#> <option value="STOXX Europe 600">STOXX Europe 600</option>
#> <option value="Euro Stoxx 50">Euro Stoxx 50</option>
#> <option value="FTSE 100">FTSE 100</option>
#> <option value="FTSE 250">FTSE 250</option>
#> <option value="FTSE All-Share">FTSE All-Share</option>
#> <option value="DAX">DAX</option>
#> <option value="MDAX">MDAX</option>
#> <option value="SDAX">SDAX</option>
#> <option value="TecDAX">TecDAX</option>
#> <option value="CAC 40">CAC 40</option>
#> <option value="IBEX 35">IBEX 35</option>
#> <option value="FTSE MIB">FTSE MIB</option>
#> <option value="SMI">SMI</option>
#> <option value="Euronext 100">Euronext 100</option>
#> <option value="Next 150">Next 150</option>
#> <option value="BEL 20">BEL 20</option>
#> <option value="AEX">AEX</option>
#> <option value="ATX">ATX</option>
#> <option value="ISEQ All Share">ISEQ All Share</option>
#> <option value="PSI">PSI</option>
#> <option value="OMX Stockholm 30">OMX Stockholm 30</option>
#> <option value="OMX Copenhagen 25">OMX Copenhagen 25</option>
#> <option value="OMX Helsinki 25">OMX Helsinki 25</option>
#> <option value="OSEBX">OSEBX</option>
#> <option value="OMX Tallinn">OMX Tallinn</option>
#> <option value="OMX Riga">OMX Riga</option>
#> <option value="OMX Vilnius">OMX Vilnius</option>
#> <option value="Athens General">Athens General</option>
#> <option value="BIST 100">BIST 100</option>
#> </optgroup>
#> <option value="FTSE/JSE Top 40">Africa</option>
#> <optgroup label="Asia-Pacific">
#> <option value="Nikkei 225">Nikkei 225</option>
#> <option value="Shanghai Composite">Shanghai Composite</option>
#> <option value="Shenzhen Component">Shenzhen Component</option>
#> <option value="Hang Seng">Hang Seng</option>
#> <option value="Hang Seng China Enterprises">Hang Seng China Enterprises</option>
#> <option value="KOSPI">KOSPI</option>
#> <option value="KOSDAQ">KOSDAQ</option>
#> <option value="Taiwan Weighted">Taiwan Weighted</option>
#> <option value="Sensex">Sensex</option>
#> <option value="Straits Times">Straits Times</option>
#> <option value="ASX 200">ASX 200</option>
#> <option value="All Ordinaries">All Ordinaries</option>
#> <option value="NZX 50">NZX 50</option>
#> <option value="IDX Composite">IDX Composite</option>
#> <option value="FTSE Bursa Malaysia KLCI">FTSE Bursa Malaysia KLCI</option>
#> </optgroup></select>
#>       </div>
#>     </div>
#>     <div id="timeseries-indicators" class="form-group shiny-input-checkboxgroup shiny-input-container shiny-input-container-inline" role="group" aria-labelledby="timeseries-indicators-label">
#>       <label class="control-label" id="timeseries-indicators-label" for="timeseries-indicators">Indicators</label>
#>       <div class="shiny-options-group">
#>         <label class="checkbox-inline">
#>           <input type="checkbox" name="timeseries-indicators" value="bollinger"/>
#>           <span>Bollinger bands</span>
#>         </label>
#>         <label class="checkbox-inline">
#>           <input type="checkbox" name="timeseries-indicators" value="rsi"/>
#>           <span>RSI</span>
#>         </label>
#>       </div>
#>     </div>
#>     <div class="mb-3 csv-beside-inputs">
#>       <a aria-disabled="true" class="btn btn-default shiny-download-link disabled btn-sm" download href="" id="timeseries-csv" tabindex="-1" target="_blank">
#>         <i class="fas fa-download" role="presentation" aria-label="download icon"></i>
#>         CSV
#>       </a>
#>     </div>
#>   </div>
#>   <div data-spinner-id="spinner-8a2fbeb5b990fb1eb4643877b0031db7" class="shiny-spinner-output-container shiny-spinner-hideui">
#>     <div class="load-container shiny-spinner-hidden load1">
#>       <div id="spinner-8a2fbeb5b990fb1eb4643877b0031db7" class="loader">Loading...</div>
#>     </div>
#>     <div style="height:400px" class="shiny-spinner-placeholder"></div>
#>     <div class="plotly html-widget html-widget-output shiny-report-size shiny-report-theme html-fill-item" id="timeseries-plot" style="width:100%;height:calc(100vh - 170px);"></div>
#>   </div>
#> </div>
```
