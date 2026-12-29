# Match a plotly chart to the light or dark mode of the app

Makes the backgrounds of a plotly chart transparent and switches the
colors of its text, grid and toolbar to suit the mode.

## Usage

``` r
plot_theme(p, mode)
```

## Arguments

- p:

  plotly object

- mode:

  `"light"` or `"dark"`, the value of the dark mode toggle

## Value

the plotly object `p`, with its layout changed

## Details

plotly ignores the Bootstrap theme. The colors are set on every axis of
a chart with several panels.

## Examples

``` r
chart <- plotly::plot_ly(
  x = 1:3,
  y = c(2, 1, 3),
  type = "scatter",
  mode = "lines"
)
golemstockindices:::plot_theme(p = chart, mode = "dark")

{"x":{"visdat":{"19a9c54ae43e5":["function () ","plotlyVisDat"]},"cur_data":"19a9c54ae43e5","attrs":{"19a9c54ae43e5":{"x":[1,2,3],"y":[2,1,3],"mode":"lines","alpha_stroke":1,"sizes":[10,100],"spans":[1,20],"type":"scatter"}},"layout":{"margin":{"b":40,"l":60,"t":25,"r":10},"paper_bgcolor":"rgba(30,30,30,0)","plot_bgcolor":"rgba(30,30,30,0)","font":{"color":"#dee2e6"},"xaxis":{"domain":[0,1],"automargin":true,"gridcolor":"rgba(255,255,255,0.1)","title":[]},"yaxis":{"domain":[0,1],"automargin":true,"gridcolor":"rgba(255,255,255,0.1)","title":[]},"hovermode":"closest","showlegend":false},"source":"A","config":{"modeBarButtonsToAdd":["hoverclosest","hovercompare"],"showSendToCloud":false},"data":[{"x":[1,2,3],"y":[2,1,3],"mode":"lines","type":"scatter","marker":{"color":"rgba(31,119,180,1)","line":{"color":"rgba(31,119,180,1)"}},"error_y":{"color":"rgba(31,119,180,1)"},"error_x":{"color":"rgba(31,119,180,1)"},"line":{"color":"rgba(31,119,180,1)"},"xaxis":"x","yaxis":"y","frame":null}],"highlight":{"on":"plotly_click","persistent":false,"dynamic":false,"selectize":false,"opacityDim":0.20000000000000001,"selected":{"opacity":1},"debounce":0},"shinyEvents":["plotly_hover","plotly_click","plotly_selected","plotly_relayout","plotly_brushed","plotly_brushing","plotly_clickannotation","plotly_doubleclick","plotly_deselect","plotly_afterplot","plotly_sunburstclick"],"base_url":"https://plot.ly"},"evals":[],"jsHooks":[]}
```
