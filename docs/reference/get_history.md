# Get the daily price history of indices

Gets the daily prices of one or more stock market indices from Yahoo
Finance, in index points.

## Usage

``` r
get_history(labels, start_date = Sys.Date() - 365, indices = get_indices())
```

## Arguments

- labels:

  character vector of index labels, such as "S&P 500", from the `label`
  column of
  [`get_indices()`](https://sedzinfo.github.io/golemstockindices/reference/get_indices.md)

- start_date:

  first day to get, a Date, a year ago by default

- indices:

  data frame of indices from
  [`get_indices()`](https://sedzinfo.github.io/golemstockindices/reference/get_indices.md),
  to look the labels up

## Value

data frame with one row per index and day, sorted by index and date,
with the `open`, `high`, `low`, `close` and `volume` columns,
`timestamp` as a Date and the `label`; labels that match no index are
left out with a message, and `NULL` is returned when no label matches or
nothing could be downloaded

## Details

Each index's history is kept on disk between R sessions, and once it is
more than an hour old only its last two weeks are downloaded again, so
calls are fast. The downloads of several indices run at the same time.
An index is priced on the days its exchange trades, so weekends and
holidays have no prices.

## Examples

``` r
# the history is kept in a temporary folder; offline the result is NULL
old <- options(stockindices.cache_dir = tempfile())
history <- get_history(labels = "S&P 500", start_date = Sys.Date() - 30)
if (!is.null(history)) {
  print(head(history))
  plot_timeseries(history = history)
}
#>     label  timestamp    open    high     low   close     volume
#> 1 S&P 500 2026-11-27 7262.61 7304.10 7211.46 7297.49 2936150000
#> 2 S&P 500 2026-11-30 7328.27 7372.70 7304.94 7344.73 6776830000
#> 3 S&P 500 2026-12-01 7368.47 7417.36 7350.23 7404.20 5674420000
#> 4 S&P 500 2026-12-02 7390.68 7427.36 7381.75 7401.26 5130180000
#> 5 S&P 500 2026-12-03 7356.76 7421.78 7345.47 7405.98 5473540000
#> 6 S&P 500 2026-12-04 7351.69 7372.14 7269.20 7297.07 4973020000

{"x":{"data":[{"x":["2026-11-27","2026-11-30","2026-12-01","2026-12-02","2026-12-03","2026-12-04","2026-12-07","2026-12-08","2026-12-09","2026-12-10","2026-12-11","2026-12-14","2026-12-15","2026-12-16","2026-12-17","2026-12-18","2026-12-21","2026-12-22","2026-12-23","2026-12-24"],"open":[7262.6099999999997,7328.2700000000004,7368.4700000000003,7390.6800000000003,7356.7600000000002,7351.6899999999996,7259.1000000000004,7235.29,7239.3900000000003,7206.0799999999999,7035.7299999999996,7081.46,7019.0799999999999,6929.5100000000002,7055.4700000000003,7199.2600000000002,7345.25,7313.6800000000003,7316.9300000000003,7396.3500000000004],"high":[7304.1000000000004,7372.6999999999998,7417.3599999999997,7427.3599999999997,7421.7799999999997,7372.1400000000003,7265.6300000000001,7270.1000000000004,7287.5100000000002,7266.1300000000001,7124.7399999999998,7126.6000000000004,7025.1400000000003,6993.7700000000004,7198.5,7317.1300000000001,7366.6700000000001,7322.54,7380.3100000000004,7436.5900000000001],"low":[7211.46,7304.9399999999996,7350.2299999999996,7381.75,7345.4700000000003,7269.1999999999998,7200.6700000000001,7204.8900000000003,7157.3100000000004,7038.6700000000001,7029.1300000000001,6983.6899999999996,6893.3199999999997,6885.9099999999999,7055.4700000000003,7181.0600000000004,7316.6199999999999,7277.3599999999997,7301.8199999999997,7393.8699999999999],"close":[7297.4899999999998,7344.7299999999996,7404.1999999999998,7401.2600000000002,7405.9799999999996,7297.0699999999997,7222.54,7257.0799999999999,7258.0699999999997,7046.5699999999997,7066.1700000000001,6984.5799999999999,6893.46,6974.0799999999999,7196.6000000000004,7301.3299999999999,7349.1599999999999,7318.0699999999997,7378.4399999999996,7430.9300000000003],"yaxis":"y","name":"Range","type":"candlestick","line":{"color":"rgba(31,119,180,1)"},"xaxis":"x","frame":null},{"x":["2026-11-27","2026-11-30","2026-12-01","2026-12-02","2026-12-03","2026-12-04","2026-12-07","2026-12-08","2026-12-09","2026-12-10","2026-12-11","2026-12-14","2026-12-15","2026-12-16","2026-12-17","2026-12-18","2026-12-21","2026-12-22","2026-12-23","2026-12-24"],"y":[7297.4899999999998,7344.7299999999996,7404.1999999999998,7401.2600000000002,7405.9799999999996,7297.0699999999997,7222.54,7257.0799999999999,7258.0699999999997,7046.5699999999997,7066.1700000000001,6984.5799999999999,6893.46,6974.0799999999999,7196.6000000000004,7301.3299999999999,7349.1599999999999,7318.0699999999997,7378.4399999999996,7430.9300000000003],"type":"scatter","mode":"lines","line":{"color":"#ff7f0e","width":1},"name":"close","hovertemplate":"%{x}<br>Close: %{y:,.2f}<extra><\/extra>","marker":{"color":"rgba(255,127,14,1)","line":{"color":"rgba(255,127,14,1)"}},"error_y":{"color":"rgba(255,127,14,1)"},"error_x":{"color":"rgba(255,127,14,1)"},"xaxis":"x","yaxis":"y","frame":null},{"type":"scatter","mode":"lines","line":{"color":"#3b82f6","width":1.5},"marker":{"color":"rgba(44,160,44,1)","line":{"color":"rgba(44,160,44,1)"}},"error_y":{"color":"rgba(44,160,44,1)"},"error_x":{"color":"rgba(44,160,44,1)"},"xaxis":"x","yaxis":"y","frame":null},{"type":"scatter","mode":"lines","line":{"color":"#a855f7","width":1.5},"marker":{"color":"rgba(214,39,40,1)","line":{"color":"rgba(214,39,40,1)"}},"error_y":{"color":"rgba(214,39,40,1)"},"error_x":{"color":"rgba(214,39,40,1)"},"xaxis":"x","yaxis":"y","frame":null},{"x":["2026-11-27","2026-11-30","2026-12-01","2026-12-02","2026-12-03","2026-12-04","2026-12-07","2026-12-08","2026-12-09","2026-12-10","2026-12-11","2026-12-14","2026-12-15","2026-12-16","2026-12-17","2026-12-18","2026-12-21","2026-12-22","2026-12-23","2026-12-24"],"y":[2936150000,6776830000,5674420000,5130180000,5473540000,4973020000,5126310000,4994790000,5412050000,5421020000,6409710000,5560250000,5800150000,6076920000,5906370000,8882850000,5255780000,5006810000,4013590000,2065920000],"mode":"lines","line":{"color":"#2ca02c"},"name":"Volume","type":"scatter","marker":{"color":"rgba(148,103,189,1)","line":{"color":"rgba(148,103,189,1)"}},"error_y":{"color":"rgba(148,103,189,1)"},"error_x":{"color":"rgba(148,103,189,1)"},"xaxis":"x","yaxis":"y2","frame":null},{"fillcolor":"rgba(220,53,69,0.150)","x":["2026-11-27","2026-11-30","2026-12-01","2026-12-02","2026-12-03","2026-12-04","2026-12-07","2026-12-08","2026-12-09","2026-12-10","2026-12-11","2026-12-14","2026-12-15","2026-12-16","2026-12-17","2026-12-18","2026-12-21","2026-12-22","2026-12-23","2026-12-24"],"y":[0,0,0,-0.040000000000000001,0,-1.47,-2.48,-2.0099999999999998,-2,-4.8499999999999996,-4.5899999999999999,-5.6900000000000004,-6.9199999999999999,-5.8300000000000001,-2.8300000000000001,-1.4099999999999999,-0.77000000000000002,-1.1899999999999999,-0.37,0],"mode":"lines","fill":"tozeroy","line":{"color":"rgba(220,53,69,0.750)","width":1},"hovertemplate":"%{x}<br>From high: %{y:.1f}%<extra><\/extra>","name":"From high","type":"scatter","marker":{"color":"rgba(140,86,75,1)","line":{"color":"rgba(140,86,75,1)"}},"error_y":{"color":"rgba(140,86,75,1)"},"error_x":{"color":"rgba(140,86,75,1)"},"xaxis":"x","yaxis":"y3","frame":null}],"layout":{"xaxis":{"domain":[0,1],"automargin":true,"title":[],"rangeslider":{"type":"date","visible":true},"rangeselector":{"bgcolor":"#eeeeee","activecolor":"#d4d4d4","buttons":[{"count":1,"label":"1y","step":"year","stepmode":"backward"},{"count":1,"label":"YTD","step":"year","stepmode":"todate"},{"count":6,"label":"6m","step":"month","stepmode":"backward"},{"count":3,"label":"3m","step":"month","stepmode":"backward"},{"count":1,"label":"1m","step":"month","stepmode":"backward"},{"count":7,"label":"7d","step":"day","stepmode":"backward"},{"step":"all"}],"y":1.01,"yanchor":"bottom"},"anchor":"y3","gridcolor":"rgba(0,0,0,0.1)"},"yaxis3":{"domain":[0,0.17999999999999997],"automargin":true,"title":"","ticksuffix":"%","anchor":"x","gridcolor":"rgba(0,0,0,0.1)"},"yaxis2":{"domain":[0.21999999999999995,0.32999999999999996],"automargin":true,"title":"","anchor":"x","gridcolor":"rgba(0,0,0,0.1)"},"yaxis":{"domain":[0.37,1],"automargin":true,"title":"Points","anchor":"x","gridcolor":"rgba(0,0,0,0.1)"},"annotations":[],"shapes":[],"images":[],"margin":{"b":0,"l":60,"t":94,"r":10},"hovermode":"closest","showlegend":true,"title":{"text":"S&P 500","x":0.01,"xanchor":"left","y":1,"yanchor":"top","yref":"container","pad":{"t":45}},"legend":{"orientation":"h","x":0.5,"xanchor":"center","y":0,"yanchor":"bottom","yref":"container"},"updatemenus":[{"type":"buttons","direction":"right","x":1,"xanchor":"right","y":1,"yanchor":"bottom","pad":{"b":28},"bgcolor":"#eeeeee","buttons":[{"label":"Linear","method":"relayout","args":["yaxis.type","linear"]},{"label":"Log","method":"relayout","args":["yaxis.type","log"]}]}],"paper_bgcolor":"rgba(255,255,255,0)","plot_bgcolor":"rgba(255,255,255,0)","font":{"color":"#212529"}},"source":"A","config":{"modeBarButtonsToAdd":["hoverclosest","hovercompare"],"showSendToCloud":false,"modeBarButtonsToRemove":["select2d","lasso2d"]},"highlight":{"on":"plotly_click","persistent":false,"dynamic":false,"selectize":false,"opacityDim":0.20000000000000001,"selected":{"opacity":1},"debounce":0},"subplot":true,"shinyEvents":["plotly_hover","plotly_click","plotly_selected","plotly_relayout","plotly_brushed","plotly_brushing","plotly_clickannotation","plotly_doubleclick","plotly_deselect","plotly_afterplot","plotly_sunburstclick"],"base_url":"https://plot.ly","attrs":[]},"evals":[],"jsHooks":{"render":[{"code":"// Fits the vertical axes of the timeseries chart to the days in view. plotly sizes each axis to\n// all the data, so in a week of a 98-year history the candles would be flat lines at the top of\n// an axis from 0 to the all-time high. After every change of the days in view (the range buttons,\n// the range slider, zooming, a double click back to all) and of the Linear/Log switch, each axis\n// runs from the lowest to the highest value in view, with 5% to spare; the panels under the price\n// keep 0 in view, and an axis of a fixed range, such as that of the RSI, keeps its range. Run by\n// htmlwidgets::onRender() with the chart's element.\nfunction(el) {\n  // dates as milliseconds, in UTC, from \"2026-11-06\" or \"2026-11-06 12:00:00\"\n  function toTime(value) {\n    var text = String(value).replace(' ', 'T');\n    if (text.length <= 10) text += 'T00:00';\n    return new Date(text + 'Z').getTime();\n  }\n  // the dates of each trace, worked out again only when the chart gets new data\n  function times() {\n    if (el._fitData !== el.data) {\n      el._fitTimes = el.data.map(function(trace) { return (trace.x || []).map(toTime); });\n      el._fitData = el.data;\n    }\n    return el._fitTimes;\n  }\n  function fit(event) {\n    var keys = Object.keys(event || {});\n    var moved = keys.some(function(key) { return key.indexOf('xaxis') === 0 || /^yaxis[0-9]*\\.type$/.test(key); });\n    if (!moved) return;\n    // an axis of a fixed range, such as that of the RSI, from 0 to 100, keeps it\n    var axes = Object.keys(el.layout).filter(function(key) {\n      return /^yaxis[0-9]*$/.test(key) && !el.layout[key].fixedrange;\n    });\n    var update = {};\n    if (el.layout.xaxis.autorange) {\n      axes.forEach(function(axis) { update[axis + '.autorange'] = true; });\n      Plotly.relayout(el, update);\n      return;\n    }\n    var from = toTime(el.layout.xaxis.range[0]), to = toTime(el.layout.xaxis.range[1]);\n    var all = times();\n    axes.forEach(function(axis) {\n      var id = 'y' + axis.slice(5);\n      var low = Infinity, high = -Infinity;\n      el.data.forEach(function(trace, i) {\n        if ((trace.yaxis || 'y') !== id || trace.visible === 'legendonly') return;\n        var lows = trace.type === 'candlestick' ? trace.low : trace.y;\n        var highs = trace.type === 'candlestick' ? trace.high : trace.y;\n        if (!lows) return;\n        all[i].forEach(function(t, j) {\n          if (t < from || t > to) return;\n          if (lows[j] !== null && isFinite(lows[j])) low = Math.min(low, lows[j]);\n          if (highs[j] !== null && isFinite(highs[j])) high = Math.max(high, highs[j]);\n        });\n      });\n      if (!isFinite(low)) return;\n      // the volume and the drawdown are measured from 0\n      if (id !== 'y') { low = Math.min(low, 0); high = Math.max(high, 0); }\n      if (el.layout[axis].type === 'log') {\n        if (low <= 0) return;\n        low = Math.log10(low); high = Math.log10(high);\n      }\n      var spare = (high - low) * 0.05 || Math.abs(high) * 0.01 || 1;\n      update[axis + '.range'] = [low - spare, high + spare];\n    });\n    if (Object.keys(update).length > 0) Plotly.relayout(el, update);\n  }\n  // on every drawing: Shiny draws a new index into the same element, which can drop the\n  // listeners, so the one of the drawing before is replaced rather than added to\n  if (el._fit) el.removeListener('plotly_relayout', el._fit);\n  el._fit = fit;\n  el.on('plotly_relayout', fit);\n}","data":null}]}}options(old)
```
