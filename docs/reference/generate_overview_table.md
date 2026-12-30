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

{"x":{"filter":"none","vertical":false,"data":[["S&amp;P 500","Euro Stoxx 50","Nikkei 225"],["US","Europe","Asia-Pacific"],[118.3006943610553,104.2682985287465,247.1808359879029],["<svg width=\"110\" height=\"26\" viewBox=\"0 0 110 26\" role=\"img\" aria-label=\"S&amp;P 500 over the last year: +7.9%\"><polyline fill=\"none\" stroke=\"#198754\" stroke-width=\"1.5\" stroke-linejoin=\"round\" points=\"1.0,21.9 2.1,24.0 3.2,20.9 4.3,24.0 5.4,22.7 6.5,22.3 7.5,20.9 8.6,22.4 9.7,19.8 10.8,18.8 11.9,15.8 13.0,15.7 14.1,14.8 15.2,15.1 16.3,15.8 17.4,14.0 18.5,17.9 19.5,20.0 20.6,21.5 21.7,19.7 22.8,20.5 23.9,18.9 25.0,20.6 26.1,18.8 27.2,19.8 28.3,18.3 29.4,19.3 30.5,18.5 31.5,15.0 32.6,14.1 33.7,14.4 34.8,13.8 35.9,13.0 37.0,15.0 38.1,17.0 39.2,17.9 40.3,17.5 41.4,17.4 42.5,17.7 43.5,17.1 44.6,18.0 45.7,14.9 46.8,10.7 47.9,11.5 49.0,13.9 50.1,11.3 51.2,10.4 52.3,9.6 53.4,11.5 54.5,12.5 55.5,10.3 56.6,10.4 57.7,6.5 58.8,4.4 59.9,3.4 61.0,2.0 62.1,4.8 63.2,5.8 64.3,7.9 65.4,10.1 66.5,9.5 67.5,9.0 68.6,13.3 69.7,13.3 70.8,10.2 71.9,10.6 73.0,8.8 74.1,8.8 75.2,8.5 76.3,7.3 77.4,8.5 78.5,10.7 79.5,8.8 80.6,9.5 81.7,10.3 82.8,12.8 83.9,13.6 85.0,16.7 86.1,18.9 87.2,17.8 88.3,16.3 89.4,16.4 90.5,16.7 91.5,18.1 92.6,19.3 93.7,18.0 94.8,15.3 95.9,14.6 97.0,16.4 98.1,12.2 99.2,11.4 100.3,10.7 101.4,8.0 102.5,6.7 103.5,5.7 104.6,6.9 105.7,8.0 106.8,12.7 107.9,13.4 109.0,13.4\"/><\/svg>","<svg width=\"110\" height=\"26\" viewBox=\"0 0 110 26\" role=\"img\" aria-label=\"Euro Stoxx 50 over the last year: −14.5%\"><polyline fill=\"none\" stroke=\"#dc3545\" stroke-width=\"1.5\" stroke-linejoin=\"round\" points=\"1.0,4.9 2.1,3.1 3.2,2.0 4.3,3.3 5.4,3.4 6.5,2.4 7.5,5.2 8.6,3.3 9.7,6.1 10.8,8.3 11.9,8.0 13.0,11.0 14.1,13.8 15.2,15.0 16.3,14.1 17.4,12.1 18.5,14.0 19.5,16.1 20.6,14.9 21.7,17.4 22.8,13.3 23.9,11.0 25.0,11.7 26.1,12.9 27.2,14.5 28.3,14.5 29.4,16.7 30.5,18.6 31.5,14.2 32.6,13.0 33.7,13.5 34.8,15.3 35.9,14.5 37.0,13.5 38.1,13.6 39.2,11.8 40.3,12.4 41.4,16.7 42.5,19.8 43.5,17.0 44.6,14.4 45.7,12.2 46.8,11.5 47.9,11.2 49.0,11.3 50.1,11.0 51.2,10.2 52.3,13.9 53.4,15.6 54.5,15.4 55.5,13.6 56.6,14.4 57.7,15.6 58.8,13.2 59.9,14.1 61.0,16.2 62.1,17.9 63.2,16.1 64.3,14.4 65.4,14.0 66.5,14.3 67.5,15.5 68.6,13.8 69.7,10.0 70.8,12.8 71.9,14.1 73.0,17.2 74.1,15.7 75.2,16.6 76.3,18.5 77.4,17.2 78.5,16.3 79.5,17.4 80.6,15.6 81.7,12.5 82.8,15.0 83.9,15.5 85.0,17.2 86.1,19.2 87.2,20.2 88.3,21.4 89.4,21.4 90.5,24.0 91.5,20.2 92.6,20.6 93.7,19.5 94.8,19.7 95.9,17.9 97.0,18.7 98.1,19.6 99.2,20.7 100.3,16.0 101.4,15.7 102.5,15.6 103.5,20.0 104.6,18.2 105.7,20.1 106.8,23.3 107.9,22.4 109.0,22.6\"/><\/svg>","<svg width=\"110\" height=\"26\" viewBox=\"0 0 110 26\" role=\"img\" aria-label=\"Nikkei 225 over the last year: +40.0%\"><polyline fill=\"none\" stroke=\"#198754\" stroke-width=\"1.5\" stroke-linejoin=\"round\" points=\"1.0,23.1 2.1,22.3 3.2,21.6 4.3,23.3 5.4,23.7 6.5,22.6 7.5,21.8 8.6,21.6 9.7,22.0 10.8,21.4 11.9,20.6 13.0,21.4 14.1,22.1 15.2,21.8 16.3,22.4 17.4,21.8 18.5,23.3 19.5,22.1 20.6,23.2 21.7,21.9 22.8,19.9 23.9,20.3 25.0,19.0 26.1,20.9 27.2,21.4 28.3,21.0 29.4,22.2 30.5,23.4 31.5,24.0 32.6,23.8 33.7,24.0 34.8,22.5 35.9,22.5 37.0,22.5 38.1,22.2 39.2,21.5 40.3,20.5 41.4,20.9 42.5,21.4 43.5,20.9 44.6,20.5 45.7,20.4 46.8,18.2 47.9,17.0 49.0,16.7 50.1,16.4 51.2,14.1 52.3,14.8 53.4,14.8 54.5,14.4 55.5,13.4 56.6,14.2 57.7,12.5 58.8,13.7 59.9,14.6 61.0,13.7 62.1,13.2 63.2,13.8 64.3,13.4 65.4,12.0 66.5,11.4 67.5,11.9 68.6,11.5 69.7,11.6 70.8,12.1 71.9,11.4 73.0,9.4 74.1,8.1 75.2,7.9 76.3,9.0 77.4,8.5 78.5,8.9 79.5,7.2 80.6,7.2 81.7,8.0 82.8,9.5 83.9,10.8 85.0,10.1 86.1,10.9 87.2,11.9 88.3,10.3 89.4,9.6 90.5,9.4 91.5,10.3 92.6,11.1 93.7,10.7 94.8,8.9 95.9,7.5 97.0,7.5 98.1,7.3 99.2,7.8 100.3,6.5 101.4,5.7 102.5,5.2 103.5,3.2 104.6,3.0 105.7,2.6 106.8,2.0 107.9,3.3 109.0,4.4\"/><\/svg>"],["2026-12-30","2026-12-30","2026-12-30"],[-0.09355896625741211,-1.115167887477997,-1.54413903109506],[7.106428729673975,-15.07417008275524,40.51063684864087],[7.856928297730148,-14.48230835664446,39.98886906014449],[-2,-1,-2],[-0.744384242862528,-5.806660535891595,15.22840738621518],[10.45242870578622,2.58874754487215,42.81812693167814],[-9.221253183076495,-16.49219379641123,-3.906221309432611],[-14.3063960228185,-21.75215431662617,-3.906221309432611],[138.0507866054465,133.2538904018689,257.228760650419],["2024-07-01","2025-11-17","2026-12-24"],["USD","EUR","JPY"],["2022-11-21","2022-11-21","2022-11-21"]],"container":"<table class=\"display\">\n  <thead>\n    <tr>\n      <th>Index<\/th>\n      <th>Region<\/th>\n      <th>Close<\/th>\n      <th>Last year<\/th>\n      <th>Date<\/th>\n      <th>Day<\/th>\n      <th>Year to date<\/th>\n      <th>1 year<\/th>\n      <th>Streak<\/th>\n      <th>From 200-day average<\/th>\n      <th>From 52-week low<\/th>\n      <th>From 52-week high<\/th>\n      <th>From high<\/th>\n      <th>High<\/th>\n      <th>High on<\/th>\n      <th>Currency<\/th>\n      <th>Since<\/th>\n    <\/tr>\n  <\/thead>\n<\/table>","options":{"dom":"t","pageLength":3,"order":[],"columnDefs":[{"targets":9,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 1, 3, \",\", \".\", false, null);\n  }"},{"targets":10,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 1, 3, \",\", \".\", false, null);\n  }"},{"targets":11,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 1, 3, \",\", \".\", false, null);\n  }"},{"targets":12,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 1, 3, \",\", \".\", false, null);\n  }"},{"targets":5,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 2, 3, \",\", \".\", false, null);\n  }"},{"targets":6,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 2, 3, \",\", \".\", false, null);\n  }"},{"targets":7,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 2, 3, \",\", \".\", false, null);\n  }"},{"targets":2,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatRound(data, 2, 3, \",\", \".\", null);\n  }"},{"targets":13,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatRound(data, 2, 3, \",\", \".\", null);\n  }"},{"targets":15,"render":"function(data, type) { return type === 'display' && data === null ? '–' : data; }"},{"targets":8,"render":"function(data, type) { if (type !== 'display' || data === null) return data;\nreturn data > 0 ? data + ' up' : data < 0 ? -data + ' down' : 'flat'; }"},{"targets":[2,8,5,6,7,9,10,11,12,13],"className":"dt-right"},{"targets":3,"orderable":false},{"name":"Index","targets":0},{"name":"Region","targets":1},{"name":"Close","targets":2},{"name":"Last year","targets":3},{"name":"Date","targets":4},{"name":"Day","targets":5},{"name":"Year to date","targets":6},{"name":"1 year","targets":7},{"name":"Streak","targets":8},{"name":"From 200-day average","targets":9},{"name":"From 52-week low","targets":10},{"name":"From 52-week high","targets":11},{"name":"From high","targets":12},{"name":"High","targets":13},{"name":"High on","targets":14},{"name":"Currency","targets":15},{"name":"Since","targets":16}],"autoWidth":false,"orderClasses":false,"lengthMenu":[3,10,25,50,100],"rowCallback":"function(row, data, displayNum, displayIndex, dataIndex) {\nvar value=data[5]; $(this.api().cell(row, 5).node()).css({'background-color':isNaN(parseFloat(value)) ? '' : value <= -1.3897 ? \"rgba(220,53,69,0.750)\" : value <= -1.0809 ? \"rgba(220,53,69,0.600)\" : value <= -0.7721 ? \"rgba(220,53,69,0.450)\" : value <= -0.4632 ? \"rgba(220,53,69,0.300)\" : value <= -0.1544 ? \"rgba(220,53,69,0.150)\" : value <= 0.1544 ? \"rgba(25,135,84,0.000)\" : value <= 0.4632 ? \"rgba(25,135,84,0.150)\" : value <= 0.7721 ? \"rgba(25,135,84,0.300)\" : value <= 1.0809 ? \"rgba(25,135,84,0.450)\" : value <= 1.3897 ? \"rgba(25,135,84,0.600)\" : \"rgba(25,135,84,0.750)\"});\nvar value=data[6]; $(this.api().cell(row, 6).node()).css({'background-color':isNaN(parseFloat(value)) ? '' : value <= -36.4596 ? \"rgba(220,53,69,0.750)\" : value <= -28.3574 ? \"rgba(220,53,69,0.600)\" : value <= -20.2553 ? \"rgba(220,53,69,0.450)\" : value <= -12.1532 ? \"rgba(220,53,69,0.300)\" : value <= -4.0511 ? \"rgba(220,53,69,0.150)\" : value <= 4.0511 ? \"rgba(25,135,84,0.000)\" : value <= 12.1532 ? \"rgba(25,135,84,0.150)\" : value <= 20.2553 ? \"rgba(25,135,84,0.300)\" : value <= 28.3574 ? \"rgba(25,135,84,0.450)\" : value <= 36.4596 ? \"rgba(25,135,84,0.600)\" : \"rgba(25,135,84,0.750)\"});\nvar value=data[7]; $(this.api().cell(row, 7).node()).css({'background-color':isNaN(parseFloat(value)) ? '' : value <= -35.99 ? \"rgba(220,53,69,0.750)\" : value <= -27.9922 ? \"rgba(220,53,69,0.600)\" : value <= -19.9944 ? \"rgba(220,53,69,0.450)\" : value <= -11.9967 ? \"rgba(220,53,69,0.300)\" : value <= -3.9989 ? \"rgba(220,53,69,0.150)\" : value <= 3.9989 ? \"rgba(25,135,84,0.000)\" : value <= 11.9967 ? \"rgba(25,135,84,0.150)\" : value <= 19.9944 ? \"rgba(25,135,84,0.300)\" : value <= 27.9922 ? \"rgba(25,135,84,0.450)\" : value <= 35.99 ? \"rgba(25,135,84,0.600)\" : \"rgba(25,135,84,0.750)\"});\nvar value=data[9]; $(this.api().cell(row, 9).node()).css({'background-color':isNaN(parseFloat(value)) ? '' : value <= -13.7056 ? \"rgba(220,53,69,0.750)\" : value <= -10.6599 ? \"rgba(220,53,69,0.600)\" : value <= -7.6142 ? \"rgba(220,53,69,0.450)\" : value <= -4.5685 ? \"rgba(220,53,69,0.300)\" : value <= -1.5228 ? \"rgba(220,53,69,0.150)\" : value <= 1.5228 ? \"rgba(25,135,84,0.000)\" : value <= 4.5685 ? \"rgba(25,135,84,0.150)\" : value <= 7.6142 ? \"rgba(25,135,84,0.300)\" : value <= 10.6599 ? \"rgba(25,135,84,0.450)\" : value <= 13.7056 ? \"rgba(25,135,84,0.600)\" : \"rgba(25,135,84,0.750)\"});\nvar value=data[10]; $(this.api().cell(row, 10).node()).css({'background-color':isNaN(parseFloat(value)) ? '' : value <= -38.5363 ? \"rgba(220,53,69,0.750)\" : value <= -29.9727 ? \"rgba(220,53,69,0.600)\" : value <= -21.4091 ? \"rgba(220,53,69,0.450)\" : value <= -12.8454 ? \"rgba(220,53,69,0.300)\" : value <= -4.2818 ? \"rgba(220,53,69,0.150)\" : value <= 4.2818 ? \"rgba(25,135,84,0.000)\" : value <= 12.8454 ? \"rgba(25,135,84,0.150)\" : value <= 21.4091 ? \"rgba(25,135,84,0.300)\" : value <= 29.9727 ? \"rgba(25,135,84,0.450)\" : value <= 38.5363 ? \"rgba(25,135,84,0.600)\" : \"rgba(25,135,84,0.750)\"});\nvar value=data[11]; $(this.api().cell(row, 11).node()).css({'background-color':isNaN(parseFloat(value)) ? '' : value <= -14.843 ? \"rgba(220,53,69,0.750)\" : value <= -11.5445 ? \"rgba(220,53,69,0.600)\" : value <= -8.2461 ? \"rgba(220,53,69,0.450)\" : value <= -4.9477 ? \"rgba(220,53,69,0.300)\" : value <= -1.6492 ? \"rgba(220,53,69,0.150)\" : value <= 1.6492 ? \"rgba(25,135,84,0.000)\" : value <= 4.9477 ? \"rgba(25,135,84,0.150)\" : value <= 8.2461 ? \"rgba(25,135,84,0.300)\" : value <= 11.5445 ? \"rgba(25,135,84,0.450)\" : value <= 14.843 ? \"rgba(25,135,84,0.600)\" : \"rgba(25,135,84,0.750)\"});\nvar value=data[12]; $(this.api().cell(row, 12).node()).css({'background-color':isNaN(parseFloat(value)) ? '' : value <= -19.5769 ? \"rgba(220,53,69,0.750)\" : value <= -15.2265 ? \"rgba(220,53,69,0.600)\" : value <= -10.8761 ? \"rgba(220,53,69,0.450)\" : value <= -6.5256 ? \"rgba(220,53,69,0.300)\" : value <= -2.1752 ? \"rgba(220,53,69,0.150)\" : value <= 2.1752 ? \"rgba(25,135,84,0.000)\" : value <= 6.5256 ? \"rgba(25,135,84,0.150)\" : value <= 10.8761 ? \"rgba(25,135,84,0.300)\" : value <= 15.2265 ? \"rgba(25,135,84,0.450)\" : value <= 19.5769 ? \"rgba(25,135,84,0.600)\" : \"rgba(25,135,84,0.750)\"});\nvar value=data[8]; $(this.api().cell(row, 8).node()).css({'background-color':isNaN(parseFloat(value)) ? '' : value <= -1.8 ? \"rgba(220,53,69,0.750)\" : value <= -1.4 ? \"rgba(220,53,69,0.600)\" : value <= -1 ? \"rgba(220,53,69,0.450)\" : value <= -0.6 ? \"rgba(220,53,69,0.300)\" : value <= -0.2 ? \"rgba(220,53,69,0.150)\" : value <= 0.2 ? \"rgba(25,135,84,0.000)\" : value <= 0.6 ? \"rgba(25,135,84,0.150)\" : value <= 1 ? \"rgba(25,135,84,0.300)\" : value <= 1.4 ? \"rgba(25,135,84,0.450)\" : value <= 1.8 ? \"rgba(25,135,84,0.600)\" : \"rgba(25,135,84,0.750)\"});\n}"},"selection":{"mode":"none","selected":null,"target":"row","selectable":null}},"evals":["options.columnDefs.0.render","options.columnDefs.1.render","options.columnDefs.2.render","options.columnDefs.3.render","options.columnDefs.4.render","options.columnDefs.5.render","options.columnDefs.6.render","options.columnDefs.7.render","options.columnDefs.8.render","options.columnDefs.9.render","options.columnDefs.10.render","options.rowCallback"],"jsHooks":[]}
```
