# Plot the performance of the indices over a period

Plots one horizontal bar per index, its change over the period in
percent, from
[`compute_performance()`](https://sedzinfo.github.io/golemstockindices/reference/compute_performance.md).

## Usage

``` r
plot_performance(
  summary,
  indices = get_indices(),
  period = performance_periods,
  mode = "light",
  currency = "local"
)
```

## Arguments

- summary:

  result of
  [`compute_index_summary()`](https://sedzinfo.github.io/golemstockindices/reference/compute_index_summary.md)

- indices:

  data frame of indices from
  [`get_indices()`](https://sedzinfo.github.io/golemstockindices/reference/get_indices.md);
  the indices without a currency, the VIX, are left out

- period:

  `"day"`, `"week"`, `"month"`, `"month3"`, `"month6"`, `"month9"` (3, 6
  and 9 months), `"ytd"` (year to date) or `"year"`

- mode:

  `"light"` (the default) or `"dark"`, to suit a light or dark page

- currency:

  `"local"` for a summary of the prices in the money of each index, or
  the currency they were converted to with
  [`convert_prices()`](https://sedzinfo.github.io/golemstockindices/reference/convert_prices.md),
  `"USD"` or `"EUR"`, for the title

## Value

plotly object

## Details

The bars are green for rises and red for falls, the best at the top. The
VIX is left out: it measures the fear in the market rather than the
value of shares, and its swings of tens of percent would squeeze the
others. The performance indices, whose changes include the dividends
that the others leave out, are marked (TR), for total return.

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
plot_performance(
  summary = compute_index_summary(history = history),
  period = "ytd"
)

{"x":{"visdat":{"19a9c711c60df":["function () ","plotlyVisDat"]},"cur_data":"19a9c711c60df","attrs":{"19a9c711c60df":{"x":[-14.082554154285432,7.206730238243253,42.987728514637439],"y":["Euro Stoxx 50","S&P 500","Nikkei 225"],"orientation":"h","marker":{"color":["rgba(220,53,69,0.750)","rgba(25,135,84,0.750)","rgba(25,135,84,0.750)"]},"text":["-14.08%","+7.21%","+42.99%"],"textposition":"outside","cliponaxis":false,"textfont":{"color":"#212529"},"hovertemplate":"%{y}: %{x:+.2f}%<extra><\/extra>","alpha_stroke":1,"sizes":[10,100],"spans":[1,20],"type":"bar"}},"layout":{"margin":{"b":40,"l":60,"t":50,"r":10},"title":{"text":"Change this year","x":0.01,"xanchor":"left"},"xaxis":{"domain":[0,1],"automargin":true,"title":"","ticksuffix":"%","zeroline":true,"range":[-39.764181355300721,62.962327448760448],"gridcolor":"rgba(0,0,0,0.1)"},"yaxis":{"domain":[0,1],"automargin":true,"title":"","type":"category","categoryorder":"array","categoryarray":["Euro Stoxx 50","S&P 500","Nikkei 225"],"gridcolor":"rgba(0,0,0,0.1)"},"paper_bgcolor":"rgba(255,255,255,0)","plot_bgcolor":"rgba(255,255,255,0)","font":{"color":"#212529"},"hovermode":"closest","showlegend":false},"source":"A","config":{"modeBarButtonsToAdd":["hoverclosest","hovercompare"],"showSendToCloud":false},"data":[{"x":[-14.082554154285432,7.206730238243253,42.987728514637439],"y":["Euro Stoxx 50","S&P 500","Nikkei 225"],"orientation":"h","marker":{"color":["rgba(220,53,69,0.750)","rgba(25,135,84,0.750)","rgba(25,135,84,0.750)"],"line":{"color":"rgba(31,119,180,1)"}},"text":["-14.08%","+7.21%","+42.99%"],"textposition":["outside","outside","outside"],"cliponaxis":false,"textfont":{"color":"#212529"},"hovertemplate":["%{y}: %{x:+.2f}%<extra><\/extra>","%{y}: %{x:+.2f}%<extra><\/extra>","%{y}: %{x:+.2f}%<extra><\/extra>"],"type":"bar","error_y":{"color":"rgba(31,119,180,1)"},"error_x":{"color":"rgba(31,119,180,1)"},"xaxis":"x","yaxis":"y","frame":null}],"highlight":{"on":"plotly_click","persistent":false,"dynamic":false,"selectize":false,"opacityDim":0.20000000000000001,"selected":{"opacity":1},"debounce":0},"shinyEvents":["plotly_hover","plotly_click","plotly_selected","plotly_relayout","plotly_brushed","plotly_brushing","plotly_clickannotation","plotly_doubleclick","plotly_deselect","plotly_afterplot","plotly_sunburstclick"],"base_url":"https://plot.ly"},"evals":[],"jsHooks":[]}# in US dollars
dollars <- convert_prices(history = history, to = "USD", rates = rates)
plot_performance(
  summary = compute_index_summary(history = dollars),
  period = "ytd", currency = "USD"
)

{"x":{"visdat":{"19a9c1a651355":["function () ","plotlyVisDat"]},"cur_data":"19a9c1a651355","attrs":{"19a9c1a651355":{"x":[-14.082554154285432,7.206730238243253,42.987728514637439],"y":["Euro Stoxx 50","S&P 500","Nikkei 225"],"orientation":"h","marker":{"color":["rgba(220,53,69,0.750)","rgba(25,135,84,0.750)","rgba(25,135,84,0.750)"]},"text":["-14.08%","+7.21%","+42.99%"],"textposition":"outside","cliponaxis":false,"textfont":{"color":"#212529"},"hovertemplate":"%{y}: %{x:+.2f}%<extra><\/extra>","alpha_stroke":1,"sizes":[10,100],"spans":[1,20],"type":"bar"}},"layout":{"margin":{"b":40,"l":60,"t":50,"r":10},"title":{"text":"Change this year in US dollars","x":0.01,"xanchor":"left"},"xaxis":{"domain":[0,1],"automargin":true,"title":"","ticksuffix":"%","zeroline":true,"range":[-39.764181355300721,62.962327448760448],"gridcolor":"rgba(0,0,0,0.1)"},"yaxis":{"domain":[0,1],"automargin":true,"title":"","type":"category","categoryorder":"array","categoryarray":["Euro Stoxx 50","S&P 500","Nikkei 225"],"gridcolor":"rgba(0,0,0,0.1)"},"paper_bgcolor":"rgba(255,255,255,0)","plot_bgcolor":"rgba(255,255,255,0)","font":{"color":"#212529"},"hovermode":"closest","showlegend":false},"source":"A","config":{"modeBarButtonsToAdd":["hoverclosest","hovercompare"],"showSendToCloud":false},"data":[{"x":[-14.082554154285432,7.206730238243253,42.987728514637439],"y":["Euro Stoxx 50","S&P 500","Nikkei 225"],"orientation":"h","marker":{"color":["rgba(220,53,69,0.750)","rgba(25,135,84,0.750)","rgba(25,135,84,0.750)"],"line":{"color":"rgba(31,119,180,1)"}},"text":["-14.08%","+7.21%","+42.99%"],"textposition":["outside","outside","outside"],"cliponaxis":false,"textfont":{"color":"#212529"},"hovertemplate":["%{y}: %{x:+.2f}%<extra><\/extra>","%{y}: %{x:+.2f}%<extra><\/extra>","%{y}: %{x:+.2f}%<extra><\/extra>"],"type":"bar","error_y":{"color":"rgba(31,119,180,1)"},"error_x":{"color":"rgba(31,119,180,1)"},"xaxis":"x","yaxis":"y","frame":null}],"highlight":{"on":"plotly_click","persistent":false,"dynamic":false,"selectize":false,"opacityDim":0.20000000000000001,"selected":{"opacity":1},"debounce":0},"shinyEvents":["plotly_hover","plotly_click","plotly_selected","plotly_relayout","plotly_brushed","plotly_brushing","plotly_clickannotation","plotly_doubleclick","plotly_deselect","plotly_afterplot","plotly_sunburstclick"],"base_url":"https://plot.ly"},"evals":[],"jsHooks":[]}
```
