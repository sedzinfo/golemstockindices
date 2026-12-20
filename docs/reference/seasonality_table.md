# Tabulate the seasonality of an index

Tabulates a row per group of
[`compute_seasonality_analysis()`](https://sedzinfo.github.io/golemstockindices/reference/compute_seasonality_analysis.md),
in their natural order.

## Usage

``` r
seasonality_table(analysis)
```

## Arguments

- analysis:

  result of
  [`compute_seasonality_analysis()`](https://sedzinfo.github.io/golemstockindices/reference/compute_seasonality_analysis.md)

## Value

DT datatable

## Details

The table has the numbers of the chart of
[`plot_seasonality()`](https://sedzinfo.github.io/golemstockindices/reference/plot_seasonality.md).
The mean and the median are shaded red below 0 and green above it, and
the share up red below 50% and green above it, more strongly the further
they are from the middle.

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
seasonality_table(analysis = compute_seasonality_analysis(history = history, period = "month"))

{"x":{"filter":"none","vertical":false,"data":[["Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"],[4,4,4,4,4,4,4,4,4,4,4,4],[4.429436900343584,1.193521031115174,0.3336219738898138,0.9845686501758238,-1.698162593921157,0.8423842421004663,-0.7205634151100565,0.4705342761581993,-2.457132851101362,-0.8036954282443581,4.291208298155491,-0.5501392647034586],[5.224824780577054,2.778400508879242,0.3737446384734333,1.132079079111348,-1.536531109281958,1.34006606817903,-1.587277079391741,0.5285663645783645,-2.75303770182565,-0.9878908817892162,3.031795753021405,0.8125137237118718],[75,75,50,75,50,50,25,50,25,25,100,75],[8.227652715099065,3.649603517313693,2.094199356607884,3.036158094106578,4.031527502609134,5.631410383322133,7.110202297584478,2.390889692554321,2.099282539055713,2.565769408543872,9.975963815876021,2.576366715062606],[-0.9595546748788375,-4.432320410611479,-1.507200737995495,-1.362041651625978,-7.751115659729846,-4.942005551278328,-6.817901799241222,-1.565885317078253,-6.421738539809862,-3.804769357942872,1.125277870703134,-6.401951221300184]],"container":"<table class=\"display\">\n  <thead>\n    <tr>\n      <th>Month<\/th>\n      <th>Returns<\/th>\n      <th>Mean<\/th>\n      <th>Median<\/th>\n      <th>Up<\/th>\n      <th>Best<\/th>\n      <th>Worst<\/th>\n    <\/tr>\n  <\/thead>\n<\/table>","options":{"dom":"t","pageLength":12,"order":[],"columnDefs":[{"targets":4,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 0, 3, \",\", \".\", false, null);\n  }"},{"targets":2,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 1, 3, \",\", \".\", false, null);\n  }"},{"targets":3,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 1, 3, \",\", \".\", false, null);\n  }"},{"targets":5,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 1, 3, \",\", \".\", false, null);\n  }"},{"targets":6,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 1, 3, \",\", \".\", false, null);\n  }"},{"targets":[1,2,3,4,5,6],"className":"dt-right"},{"name":"Month","targets":0},{"name":"Returns","targets":1},{"name":"Mean","targets":2},{"name":"Median","targets":3},{"name":"Up","targets":4},{"name":"Best","targets":5},{"name":"Worst","targets":6}],"autoWidth":false,"orderClasses":false,"lengthMenu":[10,12,25,50,100],"rowCallback":"function(row, data, displayNum, displayIndex, dataIndex) {\nvar value=data[2]; $(this.api().cell(row, 2).node()).css({'background-color':isNaN(parseFloat(value)) ? '' : value <= -4.7023 ? \"rgba(220,53,69,0.750)\" : value <= -3.6574 ? \"rgba(220,53,69,0.600)\" : value <= -2.6124 ? \"rgba(220,53,69,0.450)\" : value <= -1.5674 ? \"rgba(220,53,69,0.300)\" : value <= -0.5225 ? \"rgba(220,53,69,0.150)\" : value <= 0.5225 ? \"rgba(25,135,84,0.000)\" : value <= 1.5674 ? \"rgba(25,135,84,0.150)\" : value <= 2.6124 ? \"rgba(25,135,84,0.300)\" : value <= 3.6574 ? \"rgba(25,135,84,0.450)\" : value <= 4.7023 ? \"rgba(25,135,84,0.600)\" : \"rgba(25,135,84,0.750)\"});\nvar value=data[3]; $(this.api().cell(row, 3).node()).css({'background-color':isNaN(parseFloat(value)) ? '' : value <= -4.7023 ? \"rgba(220,53,69,0.750)\" : value <= -3.6574 ? \"rgba(220,53,69,0.600)\" : value <= -2.6124 ? \"rgba(220,53,69,0.450)\" : value <= -1.5674 ? \"rgba(220,53,69,0.300)\" : value <= -0.5225 ? \"rgba(220,53,69,0.150)\" : value <= 0.5225 ? \"rgba(25,135,84,0.000)\" : value <= 1.5674 ? \"rgba(25,135,84,0.150)\" : value <= 2.6124 ? \"rgba(25,135,84,0.300)\" : value <= 3.6574 ? \"rgba(25,135,84,0.450)\" : value <= 4.7023 ? \"rgba(25,135,84,0.600)\" : \"rgba(25,135,84,0.750)\"});\nvar value=data[4]; $(this.api().cell(row, 4).node()).css({'background-color':isNaN(parseFloat(value)) ? '' : value <= 5 ? \"rgba(220,53,69,0.750)\" : value <= 15 ? \"rgba(220,53,69,0.600)\" : value <= 25 ? \"rgba(220,53,69,0.450)\" : value <= 35 ? \"rgba(220,53,69,0.300)\" : value <= 45 ? \"rgba(220,53,69,0.150)\" : value <= 55 ? \"rgba(25,135,84,0.000)\" : value <= 65 ? \"rgba(25,135,84,0.150)\" : value <= 75 ? \"rgba(25,135,84,0.300)\" : value <= 85 ? \"rgba(25,135,84,0.450)\" : value <= 95 ? \"rgba(25,135,84,0.600)\" : \"rgba(25,135,84,0.750)\"});\n}"},"selection":{"mode":"none","selected":null,"target":"row","selectable":null}},"evals":["options.columnDefs.0.render","options.columnDefs.1.render","options.columnDefs.2.render","options.columnDefs.3.render","options.columnDefs.4.render","options.rowCallback"],"jsHooks":[]}
```
