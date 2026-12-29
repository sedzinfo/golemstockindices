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

{"x":{"visdat":{"19a9c13652ffb":["function () ","plotlyVisDat"]},"cur_data":"19a9c13652ffb","attrs":{"19a9c13652ffb":{"x":["Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"],"y":["2022","2023","2024","2025","2026"],"z":[[null,null,null,null,null,null,null,null,null,null,null,2.1000000000000001],[3.04,6.7400000000000002,3.9100000000000001,0.56000000000000005,-3.5600000000000001,-7.7999999999999998,9.4399999999999995,2.0299999999999998,-1.27,-2.8999999999999999,2.6600000000000001,1.73],[8.3399999999999999,1.03,4.4900000000000002,-6.5999999999999996,4.0300000000000002,3.6099999999999999,-2.4500000000000002,-6.79,5.6600000000000001,0.55000000000000004,-5.1200000000000001,3.0800000000000001],[-2.25,2.2599999999999998,2.75,-2.8300000000000001,-8.2400000000000002,-4.5700000000000003,-2.4100000000000001,0.96999999999999997,-1.8500000000000001,2.48,1.54,-2.2999999999999998],[0.96999999999999997,1.74,-1,3.8900000000000001,0.11,2.7000000000000002,3.21,-0.78000000000000003,-3.0600000000000001,-4.1399999999999997,5.6699999999999999,-1.8500000000000001]],"zmin":-8.0639999999999965,"zmax":8.0639999999999965,"colorscale":[["0","rgba(220,53,69,0.750)"],["0.5","rgba(220,53,69,0.000)"],["0.5","rgba(25,135,84,0.000)"],["1","rgba(25,135,84,0.750)"]],"hovertemplate":"%{x} %{y}<br>%{z:.2f}%<extra><\/extra>","alpha_stroke":1,"sizes":[10,100],"spans":[1,20],"type":"heatmap"}},"layout":{"margin":{"b":40,"l":60,"t":25,"r":10},"title":"Monthly returns: S&P 500","xaxis":{"domain":[0,1],"automargin":true,"title":"","showgrid":false,"gridcolor":"rgba(0,0,0,0.1)"},"yaxis":{"domain":[0,1],"automargin":true,"title":"","type":"category","showgrid":false,"gridcolor":"rgba(0,0,0,0.1)"},"paper_bgcolor":"rgba(255,255,255,0)","plot_bgcolor":"rgba(255,255,255,0)","font":{"color":"#212529"},"scene":{"zaxis":{"title":[]}},"hovermode":"closest","showlegend":false,"legend":{"yanchor":"top","y":0.5}},"source":"A","config":{"modeBarButtonsToAdd":["hoverclosest","hovercompare"],"showSendToCloud":false},"data":[{"colorbar":{"title":"","ticklen":2,"len":0.5,"lenmode":"fraction","y":1,"yanchor":"top"},"colorscale":[["0","rgba(220,53,69,0.750)"],["0.5","rgba(220,53,69,0.000)"],["0.5","rgba(25,135,84,0.000)"],["1","rgba(25,135,84,0.750)"]],"showscale":true,"x":["Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"],"y":["2022","2023","2024","2025","2026"],"z":[[null,null,null,null,null,null,null,null,null,null,null,2.1000000000000001],[3.04,6.7400000000000002,3.9100000000000001,0.56000000000000005,-3.5600000000000001,-7.7999999999999998,9.4399999999999995,2.0299999999999998,-1.27,-2.8999999999999999,2.6600000000000001,1.73],[8.3399999999999999,1.03,4.4900000000000002,-6.5999999999999996,4.0300000000000002,3.6099999999999999,-2.4500000000000002,-6.79,5.6600000000000001,0.55000000000000004,-5.1200000000000001,3.0800000000000001],[-2.25,2.2599999999999998,2.75,-2.8300000000000001,-8.2400000000000002,-4.5700000000000003,-2.4100000000000001,0.96999999999999997,-1.8500000000000001,2.48,1.54,-2.2999999999999998],[0.96999999999999997,1.74,-1,3.8900000000000001,0.11,2.7000000000000002,3.21,-0.78000000000000003,-3.0600000000000001,-4.1399999999999997,5.6699999999999999,-1.8500000000000001]],"zmin":-8.0639999999999965,"zmax":8.0639999999999965,"hovertemplate":"%{x} %{y}<br>%{z:.2f}%<extra><\/extra>","type":"heatmap","xaxis":"x","yaxis":"y","frame":null}],"highlight":{"on":"plotly_click","persistent":false,"dynamic":false,"selectize":false,"opacityDim":0.20000000000000001,"selected":{"opacity":1},"debounce":0},"shinyEvents":["plotly_hover","plotly_click","plotly_selected","plotly_relayout","plotly_brushed","plotly_brushing","plotly_clickannotation","plotly_doubleclick","plotly_deselect","plotly_afterplot","plotly_sunburstclick"],"base_url":"https://plot.ly"},"evals":[],"jsHooks":[]}
```
