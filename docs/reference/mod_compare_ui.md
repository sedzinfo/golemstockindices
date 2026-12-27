# Build the Compare tab

Builds a picker for up to 10 indices, a start date, a currency, an index
to show the others relative to, a download button and the chart of the
closes normalized to 100.

## Usage

``` r
mod_compare_ui(
  id,
  indices,
  selected = c("S&P 500", "Euro Stoxx 50", "Nikkei 225")
)
```

## Arguments

- id:

  module namespace id

- indices:

  data frame of indices from
  [`get_indices()`](https://sedzinfo.github.io/golemstockindices/reference/get_indices.md),
  whose labels fill the picker.

- selected:

  indices selected at start: the S&P 500, the Euro Stoxx 50 and the
  Nikkei 225, one for each region.

## Value

`tagList` of Shiny UI elements

## Details

The download button saves the normalized closes as CSV. A line above the
chart says what the conversion to another currency changed, when it
changed something.

## Examples

``` r
shiny::fluidPage(
  golemstockindices:::mod_compare_ui(id = "compare", indices = get_indices())
)
#> <div class="container-fluid">
#>   <div class="d-flex flex-wrap align-items-end gap-3">
#>     <div class="form-group shiny-input-container" style="width:28rem;">
#>       <label class="control-label" id="compare-indices-label" for="compare-indices">Indices</label>
#>       <div>
#>         <select class="shiny-input-select form-control" id="compare-indices" multiple="multiple"><optgroup label="US">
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
#> <option value="Euro Stoxx 50" selected>Euro Stoxx 50</option>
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
#> <option value="Nikkei 225" selected>Nikkei 225</option>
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
#>         <script type="application/json" data-for="compare-indices">{"maxItems":10,"plugins":["remove_button","selectize-plugin-a11y"]}</script>
#>       </div>
#>     </div>
#>     <div id="compare-start" class="shiny-date-input form-group shiny-input-container">
#>       <label class="control-label" id="compare-start-label" for="compare-start">Start date</label>
#>       <input type="text" class="form-control" aria-labelledby="compare-start-label" title="Date format: yyyy-mm-dd" data-date-language="en" data-date-week-start="0" data-date-format="yyyy-mm-dd" data-date-start-view="month" data-max-date="2026-12-26" data-initial-date="2025-12-27" data-date-autoclose="true" data-date-days-of-week-disabled="null"/>
#>     </div>
#>     <div class="form-group shiny-input-container" style="width:11rem;">
#>       <label class="control-label" id="compare-currency-label" for="compare-currency">Currency</label>
#>       <div>
#>         <select class="shiny-input-select form-control" id="compare-currency"><option value="local" selected>Local currencies</option>
#> <option value="USD">US dollars</option>
#> <option value="EUR">Euros</option></select>
#>       </div>
#>     </div>
#>     <div class="form-group shiny-input-container" style="width:14rem;">
#>       <label class="control-label" id="compare-base-label" for="compare-base">Relative to</label>
#>       <div>
#>         <select class="shiny-input-select form-control" id="compare-base"><option value="" selected>None</option></select>
#>       </div>
#>     </div>
#>     <div class="mb-3 csv-beside-inputs">
#>       <a aria-disabled="true" class="btn btn-default shiny-download-link disabled btn-sm" download href="" id="compare-csv" tabindex="-1" target="_blank">
#>         <i class="fas fa-download" role="presentation" aria-label="download icon"></i>
#>         CSV
#>       </a>
#>     </div>
#>   </div>
#>   <div id="compare-note" class="shiny-html-output"></div>
#>   <div data-spinner-id="spinner-a86463b308452a3bd6bef40a14c3c7eb" class="shiny-spinner-output-container shiny-spinner-hideui">
#>     <div class="load-container shiny-spinner-hidden load1">
#>       <div id="spinner-a86463b308452a3bd6bef40a14c3c7eb" class="loader">Loading...</div>
#>     </div>
#>     <div style="height:400px" class="shiny-spinner-placeholder"></div>
#>     <div class="plotly html-widget html-widget-output shiny-report-size shiny-report-theme html-fill-item" id="compare-plot" style="width:100%;height:calc(100vh - 170px);"></div>
#>   </div>
#> </div>
```
