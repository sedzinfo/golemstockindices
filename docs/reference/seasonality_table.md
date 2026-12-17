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

{"x":{"filter":"none","vertical":false,"data":[["Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"],[4,4,4,4,4,4,4,4,4,4,4,4],[6.734530779597647,-1.076911338160819,1.742144577407864,-0.3250370848039779,-1.979038170271791,0.2417991561106253,-0.7349469529140813,0.8479477188845563,-2.860261172577666,1.264627220795947,2.674749043625662,0.02089910988278265],[7.226307682893895,-0.3491911306506446,1.393475490530927,0.06527499723358865,-2.125905154364927,-1.611759893556874,-1.958843141364425,0.6618102350136268,-4.843450024739432,2.675380784302761,1.933542184326831,0.3273536955733736],[100,25,75,50,50,25,50,50,25,75,75,50],[7.680044830032307,1.623166401747311,5.367081559051234,4.760498170589167,3.899750390344159,7.16002651647023,6.790974313182607,4.436840753933691,6.610263252175108,6.217741145529665,8.226001669867355,3.425953355117195],[4.805462922570491,-5.232429493089297,-1.185454230481631,-6.191196504272256,-7.564092762701469,-2.96931010491398,-5.813075842110083,-2.368670348422719,-8.364407893006909,-6.5099938309514,-1.394089864018366,-3.997064306732812]],"container":"<table class=\"display\">\n  <thead>\n    <tr>\n      <th>Month<\/th>\n      <th>Returns<\/th>\n      <th>Mean<\/th>\n      <th>Median<\/th>\n      <th>Up<\/th>\n      <th>Best<\/th>\n      <th>Worst<\/th>\n    <\/tr>\n  <\/thead>\n<\/table>","options":{"dom":"t","pageLength":12,"order":[],"columnDefs":[{"targets":4,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 0, 3, \",\", \".\", false, null);\n  }"},{"targets":2,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 1, 3, \",\", \".\", false, null);\n  }"},{"targets":3,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 1, 3, \",\", \".\", false, null);\n  }"},{"targets":5,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 1, 3, \",\", \".\", false, null);\n  }"},{"targets":6,"render":"function(data, type, row, meta) {\n    return type !== 'display' ? data : DTWidget.formatCurrency(data, \"%\", 1, 3, \",\", \".\", false, null);\n  }"},{"targets":[1,2,3,4,5,6],"className":"dt-right"},{"name":"Month","targets":0},{"name":"Returns","targets":1},{"name":"Mean","targets":2},{"name":"Median","targets":3},{"name":"Up","targets":4},{"name":"Best","targets":5},{"name":"Worst","targets":6}],"autoWidth":false,"orderClasses":false,"lengthMenu":[10,12,25,50,100],"rowCallback":"function(row, data, displayNum, displayIndex, dataIndex) {\nvar value=data[2]; $(this.api().cell(row, 2).node()).css({'background-color':isNaN(parseFloat(value)) ? '' : value <= -6.5037 ? \"rgba(220,53,69,0.750)\" : value <= -5.0584 ? \"rgba(220,53,69,0.600)\" : value <= -3.6132 ? \"rgba(220,53,69,0.450)\" : value <= -2.1679 ? \"rgba(220,53,69,0.300)\" : value <= -0.7226 ? \"rgba(220,53,69,0.150)\" : value <= 0.7226 ? \"rgba(25,135,84,0.000)\" : value <= 2.1679 ? \"rgba(25,135,84,0.150)\" : value <= 3.6132 ? \"rgba(25,135,84,0.300)\" : value <= 5.0584 ? \"rgba(25,135,84,0.450)\" : value <= 6.5037 ? \"rgba(25,135,84,0.600)\" : \"rgba(25,135,84,0.750)\"});\nvar value=data[3]; $(this.api().cell(row, 3).node()).css({'background-color':isNaN(parseFloat(value)) ? '' : value <= -6.5037 ? \"rgba(220,53,69,0.750)\" : value <= -5.0584 ? \"rgba(220,53,69,0.600)\" : value <= -3.6132 ? \"rgba(220,53,69,0.450)\" : value <= -2.1679 ? \"rgba(220,53,69,0.300)\" : value <= -0.7226 ? \"rgba(220,53,69,0.150)\" : value <= 0.7226 ? \"rgba(25,135,84,0.000)\" : value <= 2.1679 ? \"rgba(25,135,84,0.150)\" : value <= 3.6132 ? \"rgba(25,135,84,0.300)\" : value <= 5.0584 ? \"rgba(25,135,84,0.450)\" : value <= 6.5037 ? \"rgba(25,135,84,0.600)\" : \"rgba(25,135,84,0.750)\"});\nvar value=data[4]; $(this.api().cell(row, 4).node()).css({'background-color':isNaN(parseFloat(value)) ? '' : value <= 5 ? \"rgba(220,53,69,0.750)\" : value <= 15 ? \"rgba(220,53,69,0.600)\" : value <= 25 ? \"rgba(220,53,69,0.450)\" : value <= 35 ? \"rgba(220,53,69,0.300)\" : value <= 45 ? \"rgba(220,53,69,0.150)\" : value <= 55 ? \"rgba(25,135,84,0.000)\" : value <= 65 ? \"rgba(25,135,84,0.150)\" : value <= 75 ? \"rgba(25,135,84,0.300)\" : value <= 85 ? \"rgba(25,135,84,0.450)\" : value <= 95 ? \"rgba(25,135,84,0.600)\" : \"rgba(25,135,84,0.750)\"});\n}"},"selection":{"mode":"none","selected":null,"target":"row","selectable":null}},"evals":["options.columnDefs.0.render","options.columnDefs.1.render","options.columnDefs.2.render","options.columnDefs.3.render","options.columnDefs.4.render","options.rowCallback"],"jsHooks":[]}
```
