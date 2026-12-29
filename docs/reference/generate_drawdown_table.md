# Tabulate the falls of an index

Tabulates the falls of
[`compute_drawdown_analysis()`](https://sedzinfo.github.io/golemstockindices/reference/compute_drawdown_analysis.md)
in a sortable table, the deepest first.

## Usage

``` r
generate_drawdown_table(analysis)
```

## Arguments

- analysis:

  result of
  [`compute_drawdown_analysis()`](https://sedzinfo.github.io/golemstockindices/reference/compute_drawdown_analysis.md)

## Value

DT datatable

## Details

The table has the numbers of the chart of
[`plot_drawdowns()`](https://sedzinfo.github.io/golemstockindices/reference/plot_drawdowns.md).
The fall is shaded red, more strongly the deeper it is, and the current
fall, which has not gotten back to its high, is in bold.

## Examples

``` r
# a made-up history of weekdays, so that the example needs no download
set.seed(1)
days <- Sys.Date() - 1500:0
days <- days[as.POSIXlt(days)$wday %in% 1:5]
close <- 100 * exp(cumsum(rnorm(length(days), 0.0003, 0.01)))
history <- data.frame(
  label = "S&P 500", timestamp = days, open = close, high = close * 1.01,
  low = close * 0.99, close = close, volume = 1e6
)
generate_drawdown_table(
  analysis = compute_drawdown_analysis(history = history)
)

{"x":{"filter":"none","vertical":false,"data":[[1],["2024-07-01"],[138.0507866054465],["2025-08-06"],[105.0214168152884],[-23.92552089149414],[401],[null],[null],[911],[true]],"container":"<table class=\"display\">\n  <thead>\n    <tr>\n      <th>#<\/th>\n      <th>Peak<\/th>\n      <th>High<\/th>\n      <th>Trough<\/th>\n      <th>Low<\/th>\n      <th>Fall<\/th>\n      <th>Days to trough<\/th>\n      <th>Back at high<\/th>\n      <th>Days to recover<\/th>\n      <th>Days in all<\/th>\n      <th>ongoing<\/th>\n    <\/tr>\n  <\/thead>\n<\/table>","options":{"dom":"t","pageLength":20,"columnDefs":[{"targets":5,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 1, 3, \",\", \".\", false, null);\n  }"},{"targets":[2,4],"render":"function(data, type) {\n  if (type !== 'display' || data === null) return data;\n  return Number(data).toLocaleString('en-US', {minimumFractionDigits: 2, maximumFractionDigits: 2});\n}"},{"targets":7,"render":"function(data, type) { return type === 'display' && data === null ? 'not yet' : data; }"},{"targets":[6,8,9],"render":"function(data, type) {\n  if (type !== 'display') return data;\n  return data === null ? '\\u2013' : Number(data).toLocaleString('en-US');\n}"},{"targets":10,"visible":false},{"targets":[0,2,4,5,6,8,9],"className":"dt-right"},{"name":"#","targets":0},{"name":"Peak","targets":1},{"name":"High","targets":2},{"name":"Trough","targets":3},{"name":"Low","targets":4},{"name":"Fall","targets":5},{"name":"Days to trough","targets":6},{"name":"Back at high","targets":7},{"name":"Days to recover","targets":8},{"name":"Days in all","targets":9},{"name":"ongoing","targets":10}],"order":[],"autoWidth":false,"orderClasses":false,"lengthMenu":[10,20,25,50,100],"rowCallback":"function(row, data, displayNum, displayIndex, dataIndex) {\nvar value=data[5]; $(this.api().cell(row, 5).node()).css({'background-color':isNaN(parseFloat(value)) ? '' : value <= -90 ? \"rgba(220,53,69,0.750)\" : value <= -80 ? \"rgba(220,53,69,0.675)\" : value <= -70 ? \"rgba(220,53,69,0.600)\" : value <= -60 ? \"rgba(220,53,69,0.525)\" : value <= -50 ? \"rgba(220,53,69,0.450)\" : value <= -40 ? \"rgba(220,53,69,0.375)\" : value <= -30 ? \"rgba(220,53,69,0.300)\" : value <= -20 ? \"rgba(220,53,69,0.225)\" : value <= -10 ? \"rgba(220,53,69,0.150)\" : \"rgba(220,53,69,0.075)\"});\nvar value=data[10]; $(this.api().cell(row, 0).node()).css({'font-weight':value == true ? \"bold\" : null});\nvar value=data[10]; $(this.api().cell(row, 1).node()).css({'font-weight':value == true ? \"bold\" : null});\nvar value=data[10]; $(this.api().cell(row, 2).node()).css({'font-weight':value == true ? \"bold\" : null});\nvar value=data[10]; $(this.api().cell(row, 3).node()).css({'font-weight':value == true ? \"bold\" : null});\nvar value=data[10]; $(this.api().cell(row, 4).node()).css({'font-weight':value == true ? \"bold\" : null});\nvar value=data[10]; $(this.api().cell(row, 5).node()).css({'font-weight':value == true ? \"bold\" : null});\nvar value=data[10]; $(this.api().cell(row, 6).node()).css({'font-weight':value == true ? \"bold\" : null});\nvar value=data[10]; $(this.api().cell(row, 7).node()).css({'font-weight':value == true ? \"bold\" : null});\nvar value=data[10]; $(this.api().cell(row, 8).node()).css({'font-weight':value == true ? \"bold\" : null});\nvar value=data[10]; $(this.api().cell(row, 9).node()).css({'font-weight':value == true ? \"bold\" : null});\nvar value=data[10]; $(this.api().cell(row, 10).node()).css({'font-weight':value == true ? \"bold\" : null});\n}"},"selection":{"mode":"none","selected":null,"target":"row","selectable":null}},"evals":["options.columnDefs.0.render","options.columnDefs.1.render","options.columnDefs.2.render","options.columnDefs.3.render","options.rowCallback"],"jsHooks":[]}
```
