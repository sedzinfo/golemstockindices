# Tabulate where the indices stand

Tabulates a row per index of
[`compute_index_summary()`](https://sedzinfo.github.io/golemstockindices/reference/compute_index_summary.md),
in the order of
[`get_indices()`](https://sedzinfo.github.io/golemstockindices/reference/get_indices.md).

## Usage

``` r
generate_overview_table(summary, indices = get_indices(), history = NULL)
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
[`generate_sparkline_svg()`](https://sedzinfo.github.io/golemstockindices/reference/generate_sparkline_svg.md)).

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
generate_overview_table(
  summary = compute_index_summary(history = history),
  history = history
)

{"x":{"filter":"none","vertical":false,"data":[["S&amp;P 500","Euro Stoxx 50","Nikkei 225"],["US","Europe","Asia-Pacific"],[118.4114789166598,104.6576944746432,250.2444651764331],["<svg width=\"110\" height=\"26\" viewBox=\"0 0 110 26\" role=\"img\" aria-label=\"S&amp;P 500 over the last year: +8.8%\"><polyline fill=\"none\" stroke=\"#198754\" stroke-width=\"1.5\" stroke-linejoin=\"round\" points=\"1.0,22.3 2.1,23.3 3.2,21.4 4.3,24.0 5.4,22.6 6.5,22.1 7.5,23.0 8.6,21.9 9.7,20.5 10.8,19.7 11.9,15.9 13.0,17.7 14.1,14.3 15.2,15.0 16.3,13.3 17.4,14.5 18.5,14.9 19.5,18.8 20.6,20.6 21.7,20.4 22.8,20.5 23.9,18.5 25.0,20.0 26.1,17.8 27.2,18.9 28.3,18.9 29.4,17.9 30.5,18.1 31.5,16.7 32.6,15.7 33.7,14.4 34.8,12.8 35.9,12.7 37.0,12.3 38.1,16.9 39.2,16.4 40.3,17.9 41.4,16.0 42.5,16.9 43.5,18.8 44.6,17.5 45.7,16.8 46.8,11.0 47.9,11.8 49.0,13.5 50.1,12.1 51.2,10.0 52.3,12.0 53.4,10.9 54.5,12.3 55.5,10.4 56.6,11.2 57.7,5.8 58.8,4.3 59.9,3.7 61.0,3.3 62.1,2.0 63.2,5.7 64.3,6.0 65.4,7.3 66.5,9.0 67.5,7.7 68.6,9.6 69.7,13.7 70.8,10.6 71.9,9.8 73.0,8.9 74.1,9.6 75.2,7.8 76.3,8.5 77.4,7.3 78.5,8.8 79.5,10.0 80.6,9.6 81.7,11.1 82.8,13.7 83.9,13.1 85.0,16.8 86.1,17.1 87.2,19.7 88.3,16.9 89.4,14.7 90.5,17.2 91.5,17.1 92.6,18.1 93.7,18.2 94.8,16.8 95.9,14.9 97.0,15.1 98.1,12.8 99.2,11.7 100.3,10.8 101.4,8.8 102.5,8.1 103.5,5.2 104.6,8.4 105.7,6.2 106.8,10.3 107.9,13.3 109.0,13.0\"/><\/svg>","<svg width=\"110\" height=\"26\" viewBox=\"0 0 110 26\" role=\"img\" aria-label=\"Euro Stoxx 50 over the last year: −15.6%\"><polyline fill=\"none\" stroke=\"#dc3545\" stroke-width=\"1.5\" stroke-linejoin=\"round\" points=\"1.0,2.0 2.1,3.4 3.2,2.4 4.3,2.7 5.4,3.7 6.5,2.7 7.5,4.8 8.6,4.5 9.7,2.4 10.8,7.0 11.9,7.7 13.0,7.8 14.1,10.2 15.2,13.5 16.3,14.8 17.4,13.5 18.5,11.7 19.5,13.6 20.6,15.8 21.7,13.4 22.8,17.0 23.9,12.9 25.0,11.2 26.1,10.7 27.2,12.5 28.3,13.5 29.4,14.4 30.5,16.5 31.5,16.4 32.6,13.8 33.7,12.1 34.8,13.9 35.9,14.9 37.0,12.4 38.1,12.5 39.2,13.2 40.3,12.4 41.4,13.1 42.5,16.4 43.5,18.8 44.6,16.7 45.7,13.4 46.8,12.2 47.9,11.1 49.0,9.5 50.1,13.1 51.2,10.5 52.3,9.5 53.4,13.8 54.5,15.3 55.5,14.1 56.6,13.3 57.7,12.3 58.8,16.1 59.9,12.8 61.0,15.7 62.1,16.8 63.2,17.6 64.3,14.3 65.4,14.6 66.5,13.6 67.5,16.1 68.6,15.2 69.7,12.3 70.8,11.3 71.9,12.4 73.0,16.1 74.1,16.6 75.2,15.4 76.3,17.3 77.4,17.7 78.5,17.0 79.5,16.4 80.6,17.1 81.7,14.3 82.8,12.3 83.9,14.7 85.0,16.3 86.1,17.2 87.2,19.0 88.3,20.3 89.4,19.3 90.5,21.3 91.5,24.0 92.6,20.0 93.7,18.2 94.8,20.8 95.9,19.6 97.0,19.5 98.1,18.8 99.2,19.4 100.3,17.8 101.4,15.6 102.5,15.3 103.5,15.5 104.6,19.8 105.7,18.1 106.8,20.9 107.9,23.3 109.0,22.0\"/><\/svg>","<svg width=\"110\" height=\"26\" viewBox=\"0 0 110 26\" role=\"img\" aria-label=\"Nikkei 225 over the last year: +44.2%\"><polyline fill=\"none\" stroke=\"#198754\" stroke-width=\"1.5\" stroke-linejoin=\"round\" points=\"1.0,23.7 2.1,23.1 3.2,22.4 4.3,21.6 5.4,23.3 6.5,23.6 7.5,22.7 8.6,22.4 9.7,21.7 10.8,22.0 11.9,21.3 13.0,20.6 14.1,21.5 15.2,21.9 16.3,21.8 17.4,22.4 18.5,22.6 19.5,23.3 20.6,22.8 21.7,23.2 22.8,21.9 23.9,20.2 25.0,20.4 26.1,19.1 27.2,20.8 28.3,21.4 29.4,21.0 30.5,21.4 31.5,23.4 32.6,23.2 33.7,23.8 34.8,24.0 35.9,23.3 37.0,22.5 38.1,22.6 39.2,22.1 40.3,21.5 41.4,20.6 42.5,21.2 43.5,21.5 44.6,21.2 45.7,20.6 46.8,20.4 47.9,19.6 49.0,17.1 50.1,16.8 51.2,16.4 52.3,14.3 53.4,14.9 54.5,15.2 55.5,14.6 56.6,13.5 57.7,14.3 58.8,12.6 59.9,14.2 61.0,14.7 62.1,13.8 63.2,13.9 64.3,13.9 65.4,13.5 66.5,12.8 67.5,11.5 68.6,11.8 69.7,11.7 70.8,11.7 71.9,11.8 73.0,11.5 74.1,9.5 75.2,8.7 76.3,8.1 77.4,9.1 78.5,7.0 79.5,9.1 80.6,7.5 81.7,7.4 82.8,8.2 83.9,9.4 85.0,11.0 86.1,10.3 87.2,9.8 88.3,12.1 89.4,10.5 90.5,9.8 91.5,9.5 92.6,10.1 93.7,11.3 94.8,10.9 95.9,9.7 97.0,7.7 98.1,7.7 99.2,7.6 100.3,8.0 101.4,6.7 102.5,5.8 103.5,5.4 104.6,3.1 105.7,3.2 106.8,2.9 107.9,2.0 109.0,3.5\"/><\/svg>"],["2026-12-29","2026-12-29","2026-12-29"],[-0.7868511181361115,0.3087223043534371,-2.260448084343758],[7.206730238243253,-14.08255415428543,42.98772851463744],[8.778072561998297,-15.57702135301082,44.24624106719052],[-1,2,-1],[-0.6287250589690485,-5.44553091164931,17.7290547311161],[10.55586362893439,3.068300747931496,45.26413595082987],[-9.136241990380057,-16.10183484473503,-2.260448084343758],[-14.226146892532,-21.38638315820998,-2.260448084343758],[138.0507866054465,133.1292194395112,256.0319341267086],["2024-07-01","2025-11-18","2026-12-28"],["USD","EUR","JPY"],["2022-11-21","2022-11-21","2022-11-21"]],"container":"<table class=\"display\">\n  <thead>\n    <tr>\n      <th>Index<\/th>\n      <th>Region<\/th>\n      <th>Close<\/th>\n      <th>Last year<\/th>\n      <th>Date<\/th>\n      <th>Day<\/th>\n      <th>Year to date<\/th>\n      <th>1 year<\/th>\n      <th>Streak<\/th>\n      <th>From 200-day average<\/th>\n      <th>From 52-week low<\/th>\n      <th>From 52-week high<\/th>\n      <th>From high<\/th>\n      <th>High<\/th>\n      <th>High on<\/th>\n      <th>Currency<\/th>\n      <th>Since<\/th>\n    <\/tr>\n  <\/thead>\n<\/table>","options":{"dom":"t","pageLength":3,"order":[],"columnDefs":[{"targets":9,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 1, 3, \",\", \".\", false, null);\n  }"},{"targets":10,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 1, 3, \",\", \".\", false, null);\n  }"},{"targets":11,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 1, 3, \",\", \".\", false, null);\n  }"},{"targets":12,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 1, 3, \",\", \".\", false, null);\n  }"},{"targets":5,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 2, 3, \",\", \".\", false, null);\n  }"},{"targets":6,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 2, 3, \",\", \".\", false, null);\n  }"},{"targets":7,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 2, 3, \",\", \".\", false, null);\n  }"},{"targets":2,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatRound(data, 2, 3, \",\", \".\", null);\n  }"},{"targets":13,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatRound(data, 2, 3, \",\", \".\", null);\n  }"},{"targets":15,"render":"function(data, type) { return type === 'display' && data === null ? '–' : data; }"},{"targets":8,"render":"function(data, type) { if (type !== 'display' || data === null) return data;\nreturn data > 0 ? data + ' up' : data < 0 ? -data + ' down' : 'flat'; }"},{"targets":[2,8,5,6,7,9,10,11,12,13],"className":"dt-right"},{"targets":3,"orderable":false},{"name":"Index","targets":0},{"name":"Region","targets":1},{"name":"Close","targets":2},{"name":"Last year","targets":3},{"name":"Date","targets":4},{"name":"Day","targets":5},{"name":"Year to date","targets":6},{"name":"1 year","targets":7},{"name":"Streak","targets":8},{"name":"From 200-day average","targets":9},{"name":"From 52-week low","targets":10},{"name":"From 52-week high","targets":11},{"name":"From high","targets":12},{"name":"High","targets":13},{"name":"High on","targets":14},{"name":"Currency","targets":15},{"name":"Since","targets":16}],"autoWidth":false,"orderClasses":false,"lengthMenu":[3,10,25,50,100],"rowCallback":"function(row, data, displayNum, displayIndex, dataIndex) {\nvar value=data[5]; $(this.api().cell(row, 5).node()).css({'background-color':isNaN(parseFloat(value)) ? '' : value <= -2.0344 ? \"rgba(220,53,69,0.750)\" : value <= -1.5823 ? \"rgba(220,53,69,0.600)\" : value <= -1.1302 ? \"rgba(220,53,69,0.450)\" : value <= -0.6781 ? \"rgba(220,53,69,0.300)\" : value <= -0.226 ? \"rgba(220,53,69,0.150)\" : value <= 0.226 ? \"rgba(25,135,84,0.000)\" : value <= 0.6781 ? \"rgba(25,135,84,0.150)\" : value <= 1.1302 ? \"rgba(25,135,84,0.300)\" : value <= 1.5823 ? \"rgba(25,135,84,0.450)\" : value <= 2.0344 ? \"rgba(25,135,84,0.600)\" : \"rgba(25,135,84,0.750)\"});\nvar value=data[6]; $(this.api().cell(row, 6).node()).css({'background-color':isNaN(parseFloat(value)) ? '' : value <= -38.689 ? \"rgba(220,53,69,0.750)\" : value <= -30.0914 ? \"rgba(220,53,69,0.600)\" : value <= -21.4939 ? \"rgba(220,53,69,0.450)\" : value <= -12.8963 ? \"rgba(220,53,69,0.300)\" : value <= -4.2988 ? \"rgba(220,53,69,0.150)\" : value <= 4.2988 ? \"rgba(25,135,84,0.000)\" : value <= 12.8963 ? \"rgba(25,135,84,0.150)\" : value <= 21.4939 ? \"rgba(25,135,84,0.300)\" : value <= 30.0914 ? \"rgba(25,135,84,0.450)\" : value <= 38.689 ? \"rgba(25,135,84,0.600)\" : \"rgba(25,135,84,0.750)\"});\nvar value=data[7]; $(this.api().cell(row, 7).node()).css({'background-color':isNaN(parseFloat(value)) ? '' : value <= -39.8216 ? \"rgba(220,53,69,0.750)\" : value <= -30.9724 ? \"rgba(220,53,69,0.600)\" : value <= -22.1231 ? \"rgba(220,53,69,0.450)\" : value <= -13.2739 ? \"rgba(220,53,69,0.300)\" : value <= -4.4246 ? \"rgba(220,53,69,0.150)\" : value <= 4.4246 ? \"rgba(25,135,84,0.000)\" : value <= 13.2739 ? \"rgba(25,135,84,0.150)\" : value <= 22.1231 ? \"rgba(25,135,84,0.300)\" : value <= 30.9724 ? \"rgba(25,135,84,0.450)\" : value <= 39.8216 ? \"rgba(25,135,84,0.600)\" : \"rgba(25,135,84,0.750)\"});\nvar value=data[9]; $(this.api().cell(row, 9).node()).css({'background-color':isNaN(parseFloat(value)) ? '' : value <= -15.9561 ? \"rgba(220,53,69,0.750)\" : value <= -12.4103 ? \"rgba(220,53,69,0.600)\" : value <= -8.8645 ? \"rgba(220,53,69,0.450)\" : value <= -5.3187 ? \"rgba(220,53,69,0.300)\" : value <= -1.7729 ? \"rgba(220,53,69,0.150)\" : value <= 1.7729 ? \"rgba(25,135,84,0.000)\" : value <= 5.3187 ? \"rgba(25,135,84,0.150)\" : value <= 8.8645 ? \"rgba(25,135,84,0.300)\" : value <= 12.4103 ? \"rgba(25,135,84,0.450)\" : value <= 15.9561 ? \"rgba(25,135,84,0.600)\" : \"rgba(25,135,84,0.750)\"});\nvar value=data[10]; $(this.api().cell(row, 10).node()).css({'background-color':isNaN(parseFloat(value)) ? '' : value <= -40.7377 ? \"rgba(220,53,69,0.750)\" : value <= -31.6849 ? \"rgba(220,53,69,0.600)\" : value <= -22.6321 ? \"rgba(220,53,69,0.450)\" : value <= -13.5792 ? \"rgba(220,53,69,0.300)\" : value <= -4.5264 ? \"rgba(220,53,69,0.150)\" : value <= 4.5264 ? \"rgba(25,135,84,0.000)\" : value <= 13.5792 ? \"rgba(25,135,84,0.150)\" : value <= 22.6321 ? \"rgba(25,135,84,0.300)\" : value <= 31.6849 ? \"rgba(25,135,84,0.450)\" : value <= 40.7377 ? \"rgba(25,135,84,0.600)\" : \"rgba(25,135,84,0.750)\"});\nvar value=data[11]; $(this.api().cell(row, 11).node()).css({'background-color':isNaN(parseFloat(value)) ? '' : value <= -14.4917 ? \"rgba(220,53,69,0.750)\" : value <= -11.2713 ? \"rgba(220,53,69,0.600)\" : value <= -8.0509 ? \"rgba(220,53,69,0.450)\" : value <= -4.8306 ? \"rgba(220,53,69,0.300)\" : value <= -1.6102 ? \"rgba(220,53,69,0.150)\" : value <= 1.6102 ? \"rgba(25,135,84,0.000)\" : value <= 4.8306 ? \"rgba(25,135,84,0.150)\" : value <= 8.0509 ? \"rgba(25,135,84,0.300)\" : value <= 11.2713 ? \"rgba(25,135,84,0.450)\" : value <= 14.4917 ? \"rgba(25,135,84,0.600)\" : \"rgba(25,135,84,0.750)\"});\nvar value=data[12]; $(this.api().cell(row, 12).node()).css({'background-color':isNaN(parseFloat(value)) ? '' : value <= -19.2477 ? \"rgba(220,53,69,0.750)\" : value <= -14.9705 ? \"rgba(220,53,69,0.600)\" : value <= -10.6932 ? \"rgba(220,53,69,0.450)\" : value <= -6.4159 ? \"rgba(220,53,69,0.300)\" : value <= -2.1386 ? \"rgba(220,53,69,0.150)\" : value <= 2.1386 ? \"rgba(25,135,84,0.000)\" : value <= 6.4159 ? \"rgba(25,135,84,0.150)\" : value <= 10.6932 ? \"rgba(25,135,84,0.300)\" : value <= 14.9705 ? \"rgba(25,135,84,0.450)\" : value <= 19.2477 ? \"rgba(25,135,84,0.600)\" : \"rgba(25,135,84,0.750)\"});\nvar value=data[8]; $(this.api().cell(row, 8).node()).css({'background-color':isNaN(parseFloat(value)) ? '' : value <= -1.8 ? \"rgba(220,53,69,0.750)\" : value <= -1.4 ? \"rgba(220,53,69,0.600)\" : value <= -1 ? \"rgba(220,53,69,0.450)\" : value <= -0.6 ? \"rgba(220,53,69,0.300)\" : value <= -0.2 ? \"rgba(220,53,69,0.150)\" : value <= 0.2 ? \"rgba(25,135,84,0.000)\" : value <= 0.6 ? \"rgba(25,135,84,0.150)\" : value <= 1 ? \"rgba(25,135,84,0.300)\" : value <= 1.4 ? \"rgba(25,135,84,0.450)\" : value <= 1.8 ? \"rgba(25,135,84,0.600)\" : \"rgba(25,135,84,0.750)\"});\n}"},"selection":{"mode":"none","selected":null,"target":"row","selectable":null}},"evals":["options.columnDefs.0.render","options.columnDefs.1.render","options.columnDefs.2.render","options.columnDefs.3.render","options.columnDefs.4.render","options.columnDefs.5.render","options.columnDefs.6.render","options.columnDefs.7.render","options.columnDefs.8.render","options.columnDefs.9.render","options.columnDefs.10.render","options.rowCallback"],"jsHooks":[]}
```
