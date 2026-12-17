# Plot monthly returns by year

Plots a heatmap with a month in each cell, colored from red to green by
its return.

## Usage

``` r
plot_returns_calendar(calendar, label = NULL, mode = "light")
```

## Arguments

- calendar:

  matrix from
  [`compute_monthly_returns()`](https://sedzinfo.github.io/golemstockindices/reference/compute_monthly_returns.md)

- label:

  label of the index for the title, or `NULL` for none

- mode:

  `"light"` (the default) or `"dark"`, to suit a light or dark page

## Value

plotly object

## Details

The color limit is the 95th percentile of the absolute returns, so a few
extreme months do not wash out the rest. With \\r\_{y,m}\\ the return of
month \\m\\ of year \\y\\, the color scale runs from \\-c\\ to \\c\\,
where \$\$c = Q\_{0.95}(\|r\_{y,m}\|)\$\$ and \\Q\_{0.95}\\ is the 95th
percentile of the months that have a return.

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
plot_returns_calendar(calendar = compute_monthly_returns(history = history), label = "S&P 500")

{"x":{"visdat":{"21407e353ee1d2":["function () ","plotlyVisDat"]},"cur_data":"21407e353ee1d2","attrs":{"21407e353ee1d2":{"x":["Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"],"y":["2022","2023","2024","2025","2026"],"z":[[null,null,null,null,null,null,null,null,null,null,null,2.1499999999999999],[6.8200000000000003,-0.33000000000000002,2.3500000000000001,4.7599999999999998,-6.5199999999999996,-2.8300000000000001,6.79,4.4400000000000004,-6.46,3.3900000000000001,0.68999999999999995,3.4300000000000002],[7.6799999999999997,-0.35999999999999999,-1.1899999999999999,2.0499999999999998,2.27,-0.39000000000000001,-5.8099999999999996,-0.88,6.6100000000000003,-6.5099999999999998,3.1699999999999999,-4],[4.8099999999999996,1.6200000000000001,0.44,-6.1900000000000004,-7.5599999999999996,-2.9700000000000002,0.40999999999999998,-2.3700000000000001,-3.23,6.2199999999999998,-1.3899999999999999,-1.49],[7.6299999999999999,-5.2300000000000004,5.3700000000000001,-1.9199999999999999,3.8999999999999999,7.1600000000000001,-4.3200000000000003,2.2000000000000002,-8.3599999999999994,1.96,8.2300000000000004,-6.0999999999999996]],"zmin":-7.6599999999999993,"zmax":7.6599999999999993,"colorscale":[["0","rgba(220,53,69,0.750)"],["0.5","rgba(220,53,69,0.000)"],["0.5","rgba(25,135,84,0.000)"],["1","rgba(25,135,84,0.750)"]],"hovertemplate":"%{x} %{y}<br>%{z:.2f}%<extra><\/extra>","alpha_stroke":1,"sizes":[10,100],"spans":[1,20],"type":"heatmap"}},"layout":{"margin":{"b":40,"l":60,"t":25,"r":10},"title":"Monthly returns: S&P 500","xaxis":{"domain":[0,1],"automargin":true,"title":"","showgrid":false,"gridcolor":"rgba(0,0,0,0.1)"},"yaxis":{"domain":[0,1],"automargin":true,"title":"","type":"category","showgrid":false,"gridcolor":"rgba(0,0,0,0.1)"},"paper_bgcolor":"rgba(0,0,0,0)","plot_bgcolor":"rgba(0,0,0,0)","font":{"color":"#212529"},"scene":{"zaxis":{"title":[]}},"hovermode":"closest","showlegend":false,"legend":{"yanchor":"top","y":0.5}},"source":"A","config":{"modeBarButtonsToAdd":["hoverclosest","hovercompare"],"showSendToCloud":false},"data":[{"colorbar":{"title":"","ticklen":2,"len":0.5,"lenmode":"fraction","y":1,"yanchor":"top"},"colorscale":[["0","rgba(220,53,69,0.750)"],["0.5","rgba(220,53,69,0.000)"],["0.5","rgba(25,135,84,0.000)"],["1","rgba(25,135,84,0.750)"]],"showscale":true,"x":["Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"],"y":["2022","2023","2024","2025","2026"],"z":[[null,null,null,null,null,null,null,null,null,null,null,2.1499999999999999],[6.8200000000000003,-0.33000000000000002,2.3500000000000001,4.7599999999999998,-6.5199999999999996,-2.8300000000000001,6.79,4.4400000000000004,-6.46,3.3900000000000001,0.68999999999999995,3.4300000000000002],[7.6799999999999997,-0.35999999999999999,-1.1899999999999999,2.0499999999999998,2.27,-0.39000000000000001,-5.8099999999999996,-0.88,6.6100000000000003,-6.5099999999999998,3.1699999999999999,-4],[4.8099999999999996,1.6200000000000001,0.44,-6.1900000000000004,-7.5599999999999996,-2.9700000000000002,0.40999999999999998,-2.3700000000000001,-3.23,6.2199999999999998,-1.3899999999999999,-1.49],[7.6299999999999999,-5.2300000000000004,5.3700000000000001,-1.9199999999999999,3.8999999999999999,7.1600000000000001,-4.3200000000000003,2.2000000000000002,-8.3599999999999994,1.96,8.2300000000000004,-6.0999999999999996]],"zmin":-7.6599999999999993,"zmax":7.6599999999999993,"hovertemplate":"%{x} %{y}<br>%{z:.2f}%<extra><\/extra>","type":"heatmap","xaxis":"x","yaxis":"y","frame":null}],"highlight":{"on":"plotly_click","persistent":false,"dynamic":false,"selectize":false,"opacityDim":0.20000000000000001,"selected":{"opacity":1},"debounce":0},"shinyEvents":["plotly_hover","plotly_click","plotly_selected","plotly_relayout","plotly_brushed","plotly_brushing","plotly_clickannotation","plotly_doubleclick","plotly_deselect","plotly_afterplot","plotly_sunburstclick"],"base_url":"https://plot.ly"},"evals":[],"jsHooks":[]}
```
