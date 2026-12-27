# Tabulate where the indices stand

Tabulates a row per index of
[`compute_index_summary()`](https://sedzinfo.github.io/golemstockindices/reference/compute_index_summary.md),
in the order of
[`get_indices()`](https://sedzinfo.github.io/golemstockindices/reference/get_indices.md).

## Usage

``` r
overview_table(summary, indices = get_indices(), history = NULL)
```

## Arguments

- summary:

  result of
  [`compute_index_summary()`](https://sedzinfo.github.io/golemstockindices/reference/compute_index_summary.md)

- indices:

  data frame of indices from
  [`get_indices()`](https://sedzinfo.github.io/golemstockindices/reference/get_indices.md),
  for the regions and currencies

- history:

  the price history the summary was made from, for the lines of the last
  year, or `NULL` for none

## Value

DT datatable

## Details

A row has the region of the index, its last close and its date, the
change on the day, this year and over a year, its current run of rises
or falls, how far it is from its 200-day average and from its 52-week
low and high, how far it is below its all-time high, that high and its
date, the currency of its shares and the first day of its history. The
changes are shaded red for falls and green for rises, each column on its
own scale, as a day's moves are much smaller than a year's, and the
distance from the high red, more strongly the further it is. Given the
history, a column after the close draws the last year of each index as a
small line (see
[`sparkline_svg()`](https://sedzinfo.github.io/golemstockindices/reference/sparkline_svg.md)).

## Examples

``` r
# made-up histories of weekdays, so that the example needs no download
set.seed(1)
days <- Sys.Date() - 1500:0
days <- days[as.POSIXlt(days)$wday %in% 1:5]
history <- do.call(
  rbind,
  lapply(c("S&P 500", "Euro Stoxx 50", "Nikkei 225"), function(label) {
    close <- 100 * exp(cumsum(rnorm(length(days), 0.0003, 0.01)))
    data.frame(
      label = label,
      timestamp = days,
      open = close,
      high = close * 1.01,
      low = close * 0.99,
      close = close,
      volume = 1e6
    )
  })
)
# a made-up exchange rate for each currency
rates <- data.frame(
  currency = rep(c("EUR", "JPY"), each = length(days)),
  timestamp = rep(days, 2),
  per_usd = rep(c(0.92, 145), each = length(days))
)
overview_table(
  summary = compute_index_summary(history = history),
  history = history
)

{"x":{"filter":"none","vertical":false,"data":[["S&amp;P 500","Euro Stoxx 50","Nikkei 225"],["US","Europe","Asia-Pacific"],[119.3505903715,100.743093154699,263.7992442330069],["<svg width=\"110\" height=\"26\" viewBox=\"0 0 110 26\" role=\"img\" aria-label=\"S&amp;P 500 over the last year: +10.1%\"><polyline fill=\"none\" stroke=\"#198754\" stroke-width=\"1.5\" stroke-linejoin=\"round\" points=\"1.0,23.1 2.1,21.2 3.2,23.9 4.3,22.7 5.4,24.0 6.5,22.6 7.5,22.1 8.6,20.9 9.7,22.9 10.8,20.4 11.9,18.8 13.0,17.1 14.1,18.1 15.2,15.0 16.3,14.2 17.4,15.5 18.5,14.2 19.5,18.3 20.6,20.0 21.7,21.7 22.8,20.6 23.9,20.5 25.0,20.7 26.1,18.6 27.2,18.8 28.3,19.6 29.4,17.9 30.5,19.3 31.5,18.4 32.6,15.1 33.7,15.2 34.8,14.9 35.9,14.0 37.0,14.2 38.1,15.7 39.2,17.1 40.3,17.3 41.4,17.3 42.5,17.5 43.5,19.4 44.6,17.2 45.7,17.3 46.8,14.2 47.9,11.0 49.0,12.8 50.1,13.0 51.2,11.6 52.3,13.4 53.4,9.8 54.5,11.7 55.5,12.0 56.6,10.6 57.7,9.1 58.8,6.3 59.9,4.9 61.0,4.0 62.1,2.0 63.2,5.3 64.3,9.2 65.4,9.6 66.5,10.4 67.5,9.3 68.6,9.3 69.7,14.6 70.8,11.1 71.9,10.5 73.0,10.0 74.1,10.1 75.2,9.2 76.3,9.6 77.4,7.5 78.5,8.9 79.5,11.8 80.6,9.1 81.7,9.7 82.8,12.8 83.9,13.0 85.0,15.6 86.1,16.9 87.2,19.0 88.3,18.2 89.4,15.6 90.5,16.6 91.5,18.2 92.6,18.1 93.7,19.6 94.8,18.3 95.9,15.4 97.0,14.5 98.1,14.4 99.2,12.4 100.3,11.4 101.4,12.2 102.5,8.3 103.5,7.8 104.6,6.2 105.7,5.9 106.8,10.5 107.9,12.9 109.0,12.6\"/><\/svg>","<svg width=\"110\" height=\"26\" viewBox=\"0 0 110 26\" role=\"img\" aria-label=\"Euro Stoxx 50 over the last year: −16.3%\"><polyline fill=\"none\" stroke=\"#dc3545\" stroke-width=\"1.5\" stroke-linejoin=\"round\" points=\"1.0,5.2 2.1,4.9 3.2,3.9 4.3,2.0 5.4,2.8 6.5,4.2 7.5,3.3 8.6,5.2 9.7,4.5 10.8,2.8 11.9,7.2 13.0,8.0 14.1,8.9 15.2,10.2 16.3,13.3 17.4,13.5 18.5,13.2 19.5,11.2 20.6,13.3 21.7,14.2 22.8,14.1 23.9,16.4 25.0,11.6 26.1,10.7 27.2,10.7 28.3,13.8 29.4,13.2 30.5,14.0 31.5,17.8 32.6,15.9 33.7,12.0 34.8,13.9 35.9,13.6 37.0,13.3 38.1,12.2 39.2,12.3 40.3,13.9 41.4,11.6 42.5,12.9 43.5,17.3 44.6,18.1 45.7,15.5 46.8,12.2 47.9,12.1 49.0,9.8 50.1,9.8 51.2,12.8 52.3,10.5 53.4,11.0 54.5,13.5 55.5,14.4 56.6,13.8 57.7,13.9 58.8,14.0 59.9,15.6 61.0,13.0 62.1,16.3 63.2,16.2 64.3,17.1 65.4,11.8 66.5,14.2 67.5,13.0 68.6,15.6 69.7,15.0 70.8,11.3 71.9,11.2 73.0,13.1 74.1,17.0 75.2,16.1 76.3,15.4 77.4,16.4 78.5,17.1 79.5,15.1 80.6,15.9 81.7,14.9 82.8,13.5 83.9,12.1 85.0,15.4 86.1,15.9 87.2,16.6 88.3,18.0 89.4,19.8 90.5,18.6 91.5,21.6 92.6,22.9 93.7,19.0 94.8,17.7 95.9,20.0 97.0,17.7 98.1,18.9 99.2,18.1 100.3,19.4 101.4,16.6 102.5,15.2 103.5,16.4 104.6,15.1 105.7,19.4 106.8,18.9 107.9,20.0 109.0,24.0\"/><\/svg>","<svg width=\"110\" height=\"26\" viewBox=\"0 0 110 26\" role=\"img\" aria-label=\"Nikkei 225 over the last year: +45.5%\"><polyline fill=\"none\" stroke=\"#198754\" stroke-width=\"1.5\" stroke-linejoin=\"round\" points=\"1.0,23.2 2.1,23.9 3.2,23.5 4.3,22.5 5.4,21.7 6.5,22.5 7.5,23.8 8.6,23.8 9.7,22.6 10.8,21.8 11.9,21.3 13.0,21.5 14.1,20.8 15.2,22.0 16.3,22.1 17.4,22.0 18.5,23.0 19.5,22.8 20.6,23.0 21.7,22.9 22.8,23.4 23.9,22.1 25.0,20.4 26.1,20.5 27.2,19.2 28.3,21.0 29.4,21.5 30.5,20.3 31.5,21.6 32.6,22.9 33.7,23.4 34.8,24.0 35.9,24.0 37.0,23.4 38.1,22.6 39.2,22.7 40.3,22.2 41.4,21.7 42.5,21.0 43.5,21.3 44.6,21.0 45.7,21.4 46.8,20.7 47.9,21.1 49.0,19.8 50.1,17.2 51.2,16.9 52.3,16.5 53.4,14.3 54.5,15.0 55.5,15.3 56.6,14.2 57.7,13.5 58.8,14.4 59.9,13.0 61.0,14.3 62.1,14.8 63.2,14.5 64.3,14.0 65.4,14.0 66.5,14.0 67.5,12.9 68.6,12.4 69.7,11.9 70.8,11.7 71.9,12.0 73.0,11.8 74.1,11.6 75.2,10.6 76.3,8.8 77.4,8.1 78.5,8.9 79.5,7.0 80.6,9.7 81.7,7.6 82.8,7.4 83.9,8.0 85.0,9.4 86.1,11.0 87.2,10.9 88.3,9.9 89.4,12.1 90.5,10.5 91.5,9.8 92.6,8.9 93.7,10.2 94.8,11.3 95.9,10.8 97.0,9.7 98.1,7.7 99.2,8.3 100.3,7.6 101.4,8.0 102.5,7.1 103.5,5.8 104.6,5.3 105.7,3.1 106.8,3.2 107.9,2.2 109.0,2.0\"/><\/svg>"],["2026-12-25","2026-12-25","2026-12-25"],[0.8894515420931226,-1.809591168773539,1.096309272451856],[10.6754265956827,-16.64028103476921,46.81950775800776],[10.06195025313115,-16.26431843185025,45.48777251654832],[2,-7,2],[0.1799238664081271,-8.349712110016473,20.94848490164323],[11.4326728613126,0,49.23409950400168],[-8.415609187231643,-18.59944857299034,0],[-13.54588169598212,-23.72667806559551,0],[138.0507866054465,132.0816906877855,263.7992442330069],["2024-06-28","2025-11-18","2026-12-25"],["USD","EUR","JPY"],["2022-11-18","2022-11-18","2022-11-18"]],"container":"<table class=\"display\">\n  <thead>\n    <tr>\n      <th>Index<\/th>\n      <th>Region<\/th>\n      <th>Close<\/th>\n      <th>Last year<\/th>\n      <th>Date<\/th>\n      <th>Day<\/th>\n      <th>Year to date<\/th>\n      <th>1 year<\/th>\n      <th>Streak<\/th>\n      <th>From 200-day average<\/th>\n      <th>From 52-week low<\/th>\n      <th>From 52-week high<\/th>\n      <th>From high<\/th>\n      <th>High<\/th>\n      <th>High on<\/th>\n      <th>Currency<\/th>\n      <th>Since<\/th>\n    <\/tr>\n  <\/thead>\n<\/table>","options":{"dom":"t","pageLength":3,"order":[],"columnDefs":[{"targets":9,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 1, 3, \",\", \".\", false, null);\n  }"},{"targets":10,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 1, 3, \",\", \".\", false, null);\n  }"},{"targets":11,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 1, 3, \",\", \".\", false, null);\n  }"},{"targets":12,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 1, 3, \",\", \".\", false, null);\n  }"},{"targets":5,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 2, 3, \",\", \".\", false, null);\n  }"},{"targets":6,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 2, 3, \",\", \".\", false, null);\n  }"},{"targets":7,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 2, 3, \",\", \".\", false, null);\n  }"},{"targets":2,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatRound(data, 2, 3, \",\", \".\", null);\n  }"},{"targets":13,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatRound(data, 2, 3, \",\", \".\", null);\n  }"},{"targets":15,"render":"function(data, type) { return type === 'display' && data === null ? '–' : data; }"},{"targets":8,"render":"function(data, type) { if (type !== 'display' || data === null) return data;\nreturn data > 0 ? data + ' up' : data < 0 ? -data + ' down' : 'flat'; }"},{"targets":[2,8,5,6,7,9,10,11,12,13],"className":"dt-right"},{"targets":3,"orderable":false},{"name":"Index","targets":0},{"name":"Region","targets":1},{"name":"Close","targets":2},{"name":"Last year","targets":3},{"name":"Date","targets":4},{"name":"Day","targets":5},{"name":"Year to date","targets":6},{"name":"1 year","targets":7},{"name":"Streak","targets":8},{"name":"From 200-day average","targets":9},{"name":"From 52-week low","targets":10},{"name":"From 52-week high","targets":11},{"name":"From high","targets":12},{"name":"High","targets":13},{"name":"High on","targets":14},{"name":"Currency","targets":15},{"name":"Since","targets":16}],"autoWidth":false,"orderClasses":false,"lengthMenu":[3,10,25,50,100],"rowCallback":"function(row, data, displayNum, displayIndex, dataIndex) {\nvar value=data[5]; $(this.api().cell(row, 5).node()).css({'background-color':isNaN(parseFloat(value)) ? '' : value <= -1.6286 ? \"rgba(220,53,69,0.750)\" : value <= -1.2667 ? \"rgba(220,53,69,0.600)\" : value <= -0.9048 ? \"rgba(220,53,69,0.450)\" : value <= -0.5429 ? \"rgba(220,53,69,0.300)\" : value <= -0.181 ? \"rgba(220,53,69,0.150)\" : value <= 0.181 ? \"rgba(25,135,84,0.000)\" : value <= 0.5429 ? \"rgba(25,135,84,0.150)\" : value <= 0.9048 ? \"rgba(25,135,84,0.300)\" : value <= 1.2667 ? \"rgba(25,135,84,0.450)\" : value <= 1.6286 ? \"rgba(25,135,84,0.600)\" : \"rgba(25,135,84,0.750)\"});\nvar value=data[6]; $(this.api().cell(row, 6).node()).css({'background-color':isNaN(parseFloat(value)) ? '' : value <= -42.1376 ? \"rgba(220,53,69,0.750)\" : value <= -32.7737 ? \"rgba(220,53,69,0.600)\" : value <= -23.4098 ? \"rgba(220,53,69,0.450)\" : value <= -14.0459 ? \"rgba(220,53,69,0.300)\" : value <= -4.682 ? \"rgba(220,53,69,0.150)\" : value <= 4.682 ? \"rgba(25,135,84,0.000)\" : value <= 14.0459 ? \"rgba(25,135,84,0.150)\" : value <= 23.4098 ? \"rgba(25,135,84,0.300)\" : value <= 32.7737 ? \"rgba(25,135,84,0.450)\" : value <= 42.1376 ? \"rgba(25,135,84,0.600)\" : \"rgba(25,135,84,0.750)\"});\nvar value=data[7]; $(this.api().cell(row, 7).node()).css({'background-color':isNaN(parseFloat(value)) ? '' : value <= -40.939 ? \"rgba(220,53,69,0.750)\" : value <= -31.8414 ? \"rgba(220,53,69,0.600)\" : value <= -22.7439 ? \"rgba(220,53,69,0.450)\" : value <= -13.6463 ? \"rgba(220,53,69,0.300)\" : value <= -4.5488 ? \"rgba(220,53,69,0.150)\" : value <= 4.5488 ? \"rgba(25,135,84,0.000)\" : value <= 13.6463 ? \"rgba(25,135,84,0.150)\" : value <= 22.7439 ? \"rgba(25,135,84,0.300)\" : value <= 31.8414 ? \"rgba(25,135,84,0.450)\" : value <= 40.939 ? \"rgba(25,135,84,0.600)\" : \"rgba(25,135,84,0.750)\"});\nvar value=data[9]; $(this.api().cell(row, 9).node()).css({'background-color':isNaN(parseFloat(value)) ? '' : value <= -18.8536 ? \"rgba(220,53,69,0.750)\" : value <= -14.6639 ? \"rgba(220,53,69,0.600)\" : value <= -10.4742 ? \"rgba(220,53,69,0.450)\" : value <= -6.2845 ? \"rgba(220,53,69,0.300)\" : value <= -2.0948 ? \"rgba(220,53,69,0.150)\" : value <= 2.0948 ? \"rgba(25,135,84,0.000)\" : value <= 6.2845 ? \"rgba(25,135,84,0.150)\" : value <= 10.4742 ? \"rgba(25,135,84,0.300)\" : value <= 14.6639 ? \"rgba(25,135,84,0.450)\" : value <= 18.8536 ? \"rgba(25,135,84,0.600)\" : \"rgba(25,135,84,0.750)\"});\nvar value=data[10]; $(this.api().cell(row, 10).node()).css({'background-color':isNaN(parseFloat(value)) ? '' : value <= -44.3107 ? \"rgba(220,53,69,0.750)\" : value <= -34.4639 ? \"rgba(220,53,69,0.600)\" : value <= -24.617 ? \"rgba(220,53,69,0.450)\" : value <= -14.7702 ? \"rgba(220,53,69,0.300)\" : value <= -4.9234 ? \"rgba(220,53,69,0.150)\" : value <= 4.9234 ? \"rgba(25,135,84,0.000)\" : value <= 14.7702 ? \"rgba(25,135,84,0.150)\" : value <= 24.617 ? \"rgba(25,135,84,0.300)\" : value <= 34.4639 ? \"rgba(25,135,84,0.450)\" : value <= 44.3107 ? \"rgba(25,135,84,0.600)\" : \"rgba(25,135,84,0.750)\"});\nvar value=data[11]; $(this.api().cell(row, 11).node()).css({'background-color':isNaN(parseFloat(value)) ? '' : value <= -16.7395 ? \"rgba(220,53,69,0.750)\" : value <= -13.0196 ? \"rgba(220,53,69,0.600)\" : value <= -9.2997 ? \"rgba(220,53,69,0.450)\" : value <= -5.5798 ? \"rgba(220,53,69,0.300)\" : value <= -1.8599 ? \"rgba(220,53,69,0.150)\" : value <= 1.8599 ? \"rgba(25,135,84,0.000)\" : value <= 5.5798 ? \"rgba(25,135,84,0.150)\" : value <= 9.2997 ? \"rgba(25,135,84,0.300)\" : value <= 13.0196 ? \"rgba(25,135,84,0.450)\" : value <= 16.7395 ? \"rgba(25,135,84,0.600)\" : \"rgba(25,135,84,0.750)\"});\nvar value=data[12]; $(this.api().cell(row, 12).node()).css({'background-color':isNaN(parseFloat(value)) ? '' : value <= -21.354 ? \"rgba(220,53,69,0.750)\" : value <= -16.6087 ? \"rgba(220,53,69,0.600)\" : value <= -11.8633 ? \"rgba(220,53,69,0.450)\" : value <= -7.118 ? \"rgba(220,53,69,0.300)\" : value <= -2.3727 ? \"rgba(220,53,69,0.150)\" : value <= 2.3727 ? \"rgba(25,135,84,0.000)\" : value <= 7.118 ? \"rgba(25,135,84,0.150)\" : value <= 11.8633 ? \"rgba(25,135,84,0.300)\" : value <= 16.6087 ? \"rgba(25,135,84,0.450)\" : value <= 21.354 ? \"rgba(25,135,84,0.600)\" : \"rgba(25,135,84,0.750)\"});\nvar value=data[8]; $(this.api().cell(row, 8).node()).css({'background-color':isNaN(parseFloat(value)) ? '' : value <= -6.3 ? \"rgba(220,53,69,0.750)\" : value <= -4.9 ? \"rgba(220,53,69,0.600)\" : value <= -3.5 ? \"rgba(220,53,69,0.450)\" : value <= -2.1 ? \"rgba(220,53,69,0.300)\" : value <= -0.7 ? \"rgba(220,53,69,0.150)\" : value <= 0.7 ? \"rgba(25,135,84,0.000)\" : value <= 2.1 ? \"rgba(25,135,84,0.150)\" : value <= 3.5 ? \"rgba(25,135,84,0.300)\" : value <= 4.9 ? \"rgba(25,135,84,0.450)\" : value <= 6.3 ? \"rgba(25,135,84,0.600)\" : \"rgba(25,135,84,0.750)\"});\n}"},"selection":{"mode":"none","selected":null,"target":"row","selectable":null}},"evals":["options.columnDefs.0.render","options.columnDefs.1.render","options.columnDefs.2.render","options.columnDefs.3.render","options.columnDefs.4.render","options.columnDefs.5.render","options.columnDefs.6.render","options.columnDefs.7.render","options.columnDefs.8.render","options.columnDefs.9.render","options.columnDefs.10.render","options.rowCallback"],"jsHooks":[]}
```
