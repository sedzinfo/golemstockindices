# Tabulate the seasonality of an index

Tabulates a row per group of
[`compute_seasonality_analysis()`](https://sedzinfo.github.io/golemstockindices/reference/compute_seasonality_analysis.md),
in their natural order.

## Usage

``` r
generate_seasonality_table(analysis)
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
generate_seasonality_table(analysis = compute_seasonality_analysis(
  history = history,
  period = "month"
))

{"x":{"filter":"none","vertical":false,"data":[["Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"],[4,4,4,4,4,4,4,4,4,4,4,4],[2.525674684922141,2.94363133762921,2.536295664654109,-1.243881428843047,-1.916471482544266,-1.51444700951496,1.950448841939318,-1.14304697199695,-0.1327107951319045,-1.004418413421171,1.186252394587081,1.154772371819898],[2.005745361837274,2.000850654916952,3.329830071336337,-1.130889657524203,-1.725613424818007,-0.9338225601966341,0.4019461900183985,0.09540844269080306,-1.56446723541937,-1.176383318325092,2.101834672414338,1.915537159008551],[75,100,75,50,50,50,50,50,25,50,75,75],[8.338487396162918,6.743814244236801,4.485949797583877,3.885884926244398,4.027014764148285,3.608177136309187,9.44325091683902,2.028962001914847,5.65825698091833,2.476629042106859,5.665297139231695,3.08441770663932],[-2.247279380148903,1.029009796446134,-1.000427281640115,-6.599631326568178,-8.241673844689334,-7.79832005397576,-2.445347929118546,-6.791966775284253,-3.060165690607208,-4.14153605914136,-5.123956905712046,-2.296402537376829]],"container":"<table class=\"display\">\n  <thead>\n    <tr>\n      <th>Month<\/th>\n      <th>Returns<\/th>\n      <th>Mean<\/th>\n      <th>Median<\/th>\n      <th>Up<\/th>\n      <th>Best<\/th>\n      <th>Worst<\/th>\n    <\/tr>\n  <\/thead>\n<\/table>","options":{"dom":"t","pageLength":12,"order":[],"columnDefs":[{"targets":4,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 0, 3, \",\", \".\", false, null);\n  }"},{"targets":2,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 1, 3, \",\", \".\", false, null);\n  }"},{"targets":3,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 1, 3, \",\", \".\", false, null);\n  }"},{"targets":5,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 1, 3, \",\", \".\", false, null);\n  }"},{"targets":6,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 1, 3, \",\", \".\", false, null);\n  }"},{"targets":[1,2,3,4,5,6],"className":"dt-right"},{"name":"Month","targets":0},{"name":"Returns","targets":1},{"name":"Mean","targets":2},{"name":"Median","targets":3},{"name":"Up","targets":4},{"name":"Best","targets":5},{"name":"Worst","targets":6}],"autoWidth":false,"orderClasses":false,"lengthMenu":[10,12,25,50,100],"rowCallback":"function(row, data, displayNum, displayIndex, dataIndex) {\nvar value=data[2]; $(this.api().cell(row, 2).node()).css({'background-color':isNaN(parseFloat(value)) ? '' : value <= -2.9968 ? \"rgba(220,53,69,0.750)\" : value <= -2.3309 ? \"rgba(220,53,69,0.600)\" : value <= -1.6649 ? \"rgba(220,53,69,0.450)\" : value <= -0.9989 ? \"rgba(220,53,69,0.300)\" : value <= -0.333 ? \"rgba(220,53,69,0.150)\" : value <= 0.333 ? \"rgba(25,135,84,0.000)\" : value <= 0.9989 ? \"rgba(25,135,84,0.150)\" : value <= 1.6649 ? \"rgba(25,135,84,0.300)\" : value <= 2.3309 ? \"rgba(25,135,84,0.450)\" : value <= 2.9968 ? \"rgba(25,135,84,0.600)\" : \"rgba(25,135,84,0.750)\"});\nvar value=data[3]; $(this.api().cell(row, 3).node()).css({'background-color':isNaN(parseFloat(value)) ? '' : value <= -2.9968 ? \"rgba(220,53,69,0.750)\" : value <= -2.3309 ? \"rgba(220,53,69,0.600)\" : value <= -1.6649 ? \"rgba(220,53,69,0.450)\" : value <= -0.9989 ? \"rgba(220,53,69,0.300)\" : value <= -0.333 ? \"rgba(220,53,69,0.150)\" : value <= 0.333 ? \"rgba(25,135,84,0.000)\" : value <= 0.9989 ? \"rgba(25,135,84,0.150)\" : value <= 1.6649 ? \"rgba(25,135,84,0.300)\" : value <= 2.3309 ? \"rgba(25,135,84,0.450)\" : value <= 2.9968 ? \"rgba(25,135,84,0.600)\" : \"rgba(25,135,84,0.750)\"});\nvar value=data[4]; $(this.api().cell(row, 4).node()).css({'background-color':isNaN(parseFloat(value)) ? '' : value <= 5 ? \"rgba(220,53,69,0.750)\" : value <= 15 ? \"rgba(220,53,69,0.600)\" : value <= 25 ? \"rgba(220,53,69,0.450)\" : value <= 35 ? \"rgba(220,53,69,0.300)\" : value <= 45 ? \"rgba(220,53,69,0.150)\" : value <= 55 ? \"rgba(25,135,84,0.000)\" : value <= 65 ? \"rgba(25,135,84,0.150)\" : value <= 75 ? \"rgba(25,135,84,0.300)\" : value <= 85 ? \"rgba(25,135,84,0.450)\" : value <= 95 ? \"rgba(25,135,84,0.600)\" : \"rgba(25,135,84,0.750)\"});\n}"},"selection":{"mode":"none","selected":null,"target":"row","selectable":null}},"evals":["options.columnDefs.0.render","options.columnDefs.1.render","options.columnDefs.2.render","options.columnDefs.3.render","options.columnDefs.4.render","options.rowCallback"],"jsHooks":[]}
```
