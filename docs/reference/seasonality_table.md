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
seasonality_table(analysis = compute_seasonality_analysis(
  history = history,
  period = "month"
))

{"x":{"filter":"none","vertical":false,"data":[["Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"],[4,4,4,4,4,4,4,4,4,4,4,4],[3.635250846526891,2.510203876065553,2.95901803794214,-2.189877558144579,-1.040121915841272,-1.500252451189602,1.462794963594083,-1.707637284348029,0.4598437010148809,-1.443365357451845,1.257689427764924,0.9506719079910879],[3.32940462436826,1.695294287172544,2.757491124131772,-1.933955050740127,-1.214122798816542,-1.591871379117182,-0.5968163284917949,-0.8456821830286454,0.06436581114127593,-1.926808121423884,1.880300099458976,2.597163128565239],[75,75,100,25,50,50,50,25,50,25,75,75],[8.051053887848258,7.03199097605729,5.462745297245175,2.398598872248048,5.304250992608051,3.982492407855998,10.05652642289519,2.185757749471828,5.188003065067925,2.961564470987743,6.468178082466136,3.161938776843742],[-0.1688597504772127,-0.381764046140165,0.8583446062598421,-7.290199003346109,-7.036493058340055,-6.799759454380039,-3.011713911535263,-7.324942520806655,-3.477359883290954,-4.881409657947355,-5.198020570324391,-4.553577402009868]],"container":"<table class=\"display\">\n  <thead>\n    <tr>\n      <th>Month<\/th>\n      <th>Returns<\/th>\n      <th>Mean<\/th>\n      <th>Median<\/th>\n      <th>Up<\/th>\n      <th>Best<\/th>\n      <th>Worst<\/th>\n    <\/tr>\n  <\/thead>\n<\/table>","options":{"dom":"t","pageLength":12,"order":[],"columnDefs":[{"targets":4,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 0, 3, \",\", \".\", false, null);\n  }"},{"targets":2,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 1, 3, \",\", \".\", false, null);\n  }"},{"targets":3,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 1, 3, \",\", \".\", false, null);\n  }"},{"targets":5,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 1, 3, \",\", \".\", false, null);\n  }"},{"targets":6,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 1, 3, \",\", \".\", false, null);\n  }"},{"targets":[1,2,3,4,5,6],"className":"dt-right"},{"name":"Month","targets":0},{"name":"Returns","targets":1},{"name":"Mean","targets":2},{"name":"Median","targets":3},{"name":"Up","targets":4},{"name":"Best","targets":5},{"name":"Worst","targets":6}],"autoWidth":false,"orderClasses":false,"lengthMenu":[10,12,25,50,100],"rowCallback":"function(row, data, displayNum, displayIndex, dataIndex) {\nvar value=data[2]; $(this.api().cell(row, 2).node()).css({'background-color':isNaN(parseFloat(value)) ? '' : value <= -3.2717 ? \"rgba(220,53,69,0.750)\" : value <= -2.5447 ? \"rgba(220,53,69,0.600)\" : value <= -1.8176 ? \"rgba(220,53,69,0.450)\" : value <= -1.0906 ? \"rgba(220,53,69,0.300)\" : value <= -0.3635 ? \"rgba(220,53,69,0.150)\" : value <= 0.3635 ? \"rgba(25,135,84,0.000)\" : value <= 1.0906 ? \"rgba(25,135,84,0.150)\" : value <= 1.8176 ? \"rgba(25,135,84,0.300)\" : value <= 2.5447 ? \"rgba(25,135,84,0.450)\" : value <= 3.2717 ? \"rgba(25,135,84,0.600)\" : \"rgba(25,135,84,0.750)\"});\nvar value=data[3]; $(this.api().cell(row, 3).node()).css({'background-color':isNaN(parseFloat(value)) ? '' : value <= -3.2717 ? \"rgba(220,53,69,0.750)\" : value <= -2.5447 ? \"rgba(220,53,69,0.600)\" : value <= -1.8176 ? \"rgba(220,53,69,0.450)\" : value <= -1.0906 ? \"rgba(220,53,69,0.300)\" : value <= -0.3635 ? \"rgba(220,53,69,0.150)\" : value <= 0.3635 ? \"rgba(25,135,84,0.000)\" : value <= 1.0906 ? \"rgba(25,135,84,0.150)\" : value <= 1.8176 ? \"rgba(25,135,84,0.300)\" : value <= 2.5447 ? \"rgba(25,135,84,0.450)\" : value <= 3.2717 ? \"rgba(25,135,84,0.600)\" : \"rgba(25,135,84,0.750)\"});\nvar value=data[4]; $(this.api().cell(row, 4).node()).css({'background-color':isNaN(parseFloat(value)) ? '' : value <= 5 ? \"rgba(220,53,69,0.750)\" : value <= 15 ? \"rgba(220,53,69,0.600)\" : value <= 25 ? \"rgba(220,53,69,0.450)\" : value <= 35 ? \"rgba(220,53,69,0.300)\" : value <= 45 ? \"rgba(220,53,69,0.150)\" : value <= 55 ? \"rgba(25,135,84,0.000)\" : value <= 65 ? \"rgba(25,135,84,0.150)\" : value <= 75 ? \"rgba(25,135,84,0.300)\" : value <= 85 ? \"rgba(25,135,84,0.450)\" : value <= 95 ? \"rgba(25,135,84,0.600)\" : \"rgba(25,135,84,0.750)\"});\n}"},"selection":{"mode":"none","selected":null,"target":"row","selectable":null}},"evals":["options.columnDefs.0.render","options.columnDefs.1.render","options.columnDefs.2.render","options.columnDefs.3.render","options.columnDefs.4.render","options.rowCallback"],"jsHooks":[]}
```
