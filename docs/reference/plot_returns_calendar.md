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
plot_returns_calendar(
  calendar = compute_monthly_returns(history = history),
  label = "S&P 500"
)

{"x":{"visdat":{"10edc5924be6":["function () ","plotlyVisDat"]},"cur_data":"10edc5924be6","attrs":{"10edc5924be6":{"x":["Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"],"y":["2022","2023","2024","2025","2026"],"z":[[null,null,null,null,null,null,null,null,null,null,null,2.9100000000000001],[2,7.0300000000000002,3.8500000000000001,-0.39000000000000001,-3.8100000000000001,-6.7999999999999998,10.06,-1.25,2.8500000000000001,-4.8799999999999999,1.96,2.29],[8.0500000000000007,1.3500000000000001,5.46,-7.29,5.2999999999999998,3.98,-3.0099999999999998,-7.3200000000000003,5.1900000000000004,-0.40000000000000002,-5.2000000000000002,3.1600000000000001],[-0.17000000000000001,2.04,1.6599999999999999,-3.48,-7.04,-6.0199999999999996,-2.3399999999999999,2.1899999999999999,-2.7200000000000002,2.96,1.8,-4.5499999999999998],[4.6600000000000001,-0.38,0.85999999999999999,2.3999999999999999,1.3799999999999999,2.8399999999999999,1.1399999999999999,-0.44,-3.48,-3.46,6.4699999999999998,-1.3200000000000001]],"zmin":-7.3079999999999998,"zmax":7.3079999999999998,"colorscale":[["0","rgba(220,53,69,0.750)"],["0.5","rgba(220,53,69,0.000)"],["0.5","rgba(25,135,84,0.000)"],["1","rgba(25,135,84,0.750)"]],"hovertemplate":"%{x} %{y}<br>%{z:.2f}%<extra><\/extra>","alpha_stroke":1,"sizes":[10,100],"spans":[1,20],"type":"heatmap"}},"layout":{"margin":{"b":40,"l":60,"t":25,"r":10},"title":"Monthly returns: S&P 500","xaxis":{"domain":[0,1],"automargin":true,"title":"","showgrid":false,"gridcolor":"rgba(0,0,0,0.1)"},"yaxis":{"domain":[0,1],"automargin":true,"title":"","type":"category","showgrid":false,"gridcolor":"rgba(0,0,0,0.1)"},"paper_bgcolor":"rgba(255,255,255,0)","plot_bgcolor":"rgba(255,255,255,0)","font":{"color":"#212529"},"scene":{"zaxis":{"title":[]}},"hovermode":"closest","showlegend":false,"legend":{"yanchor":"top","y":0.5}},"source":"A","config":{"modeBarButtonsToAdd":["hoverclosest","hovercompare"],"showSendToCloud":false},"data":[{"colorbar":{"title":"","ticklen":2,"len":0.5,"lenmode":"fraction","y":1,"yanchor":"top"},"colorscale":[["0","rgba(220,53,69,0.750)"],["0.5","rgba(220,53,69,0.000)"],["0.5","rgba(25,135,84,0.000)"],["1","rgba(25,135,84,0.750)"]],"showscale":true,"x":["Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"],"y":["2022","2023","2024","2025","2026"],"z":[[null,null,null,null,null,null,null,null,null,null,null,2.9100000000000001],[2,7.0300000000000002,3.8500000000000001,-0.39000000000000001,-3.8100000000000001,-6.7999999999999998,10.06,-1.25,2.8500000000000001,-4.8799999999999999,1.96,2.29],[8.0500000000000007,1.3500000000000001,5.46,-7.29,5.2999999999999998,3.98,-3.0099999999999998,-7.3200000000000003,5.1900000000000004,-0.40000000000000002,-5.2000000000000002,3.1600000000000001],[-0.17000000000000001,2.04,1.6599999999999999,-3.48,-7.04,-6.0199999999999996,-2.3399999999999999,2.1899999999999999,-2.7200000000000002,2.96,1.8,-4.5499999999999998],[4.6600000000000001,-0.38,0.85999999999999999,2.3999999999999999,1.3799999999999999,2.8399999999999999,1.1399999999999999,-0.44,-3.48,-3.46,6.4699999999999998,-1.3200000000000001]],"zmin":-7.3079999999999998,"zmax":7.3079999999999998,"hovertemplate":"%{x} %{y}<br>%{z:.2f}%<extra><\/extra>","type":"heatmap","xaxis":"x","yaxis":"y","frame":null}],"highlight":{"on":"plotly_click","persistent":false,"dynamic":false,"selectize":false,"opacityDim":0.20000000000000001,"selected":{"opacity":1},"debounce":0},"shinyEvents":["plotly_hover","plotly_click","plotly_selected","plotly_relayout","plotly_brushed","plotly_brushing","plotly_clickannotation","plotly_doubleclick","plotly_deselect","plotly_afterplot","plotly_sunburstclick"],"base_url":"https://plot.ly"},"evals":[],"jsHooks":[]}
```
