# Describe the volatility analysis in words

Builds sentences from the numbers of
[`compute_volatility_analysis()`](https://sedzinfo.github.io/golemstockindices/reference/compute_volatility_analysis.md),
for the Volatility tab.

## Usage

``` r
generate_volatility_text(analysis)
```

## Arguments

- analysis:

  result of
  [`compute_volatility_analysis()`](https://sedzinfo.github.io/golemstockindices/reference/compute_volatility_analysis.md)

## Value

list with `month`, `recent` and `forecast`, each with a `headline` and
`points`, a character vector of sentences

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
generate_volatility_text(
  analysis = compute_volatility_analysis(history = history)
)
#> $month
#> $month$headline
#> [1] "Volatility of the last 21 trading days: high"
#> 
#> $month$points
#> [1] "20.1% a year, against 16.6% in the year before and a median of 16.2% for all 21-day periods since 2022: the 93rd percentile."            
#> [2] "No significant difference from the year before (variance ratio 1.47, p = 0.091 and 0.2)."                                                
#> [3] "The largest day, 3 Dec (+2.46%), was 2.3 standard deviations of the year before: common, as days that large come about 4.9 times a year."
#> [4] "The return of the 21 trading days, −1.8%, is in the 31st percentile of all 21-day periods: an ordinary month."                           
#> 
#> 
#> $recent
#> $recent$headline
#> [1] "Last 2 trading days: +0.1% together, a normal rise"
#> 
#> $recent$points
#> [1] "Day by day: 28 Dec +0.89%, 29 Dec −0.79%."                                                                                                                                                                             
#> [2] "Since 2022, 2-day moves this large came about 122 times a year (the 52nd percentile)."                                                                                                                                 
#> [3] "Against the volatility of the year before, the move is +0.1 standard deviations, which came about 123 times a year."                                                                                                   
#> [4] "A GARCH model fitted to the 4 years before saw +0.8 and −0.8 standard deviations (+0.1 together), given the volatility it expected: about 1 in 2 trading days. The days went opposite ways, so they partly cancel out."
#> [5] "The most extreme single day, 28 Dec (+0.89%), was +0.8 standard deviations: a normal rise, about 1 in 5 trading days (about 51 times a year)."                                                                         
#> [6] "Volume: 28 Dec 1.0m shares and 29 Dec 1.0m shares, 1.0 and 1.0 times the median of the 21 trading days before; 28 Dec is normal for the index, as volume that far above its month came about 252 times a year."        
#> 
#> 
#> $forecast
#> $forecast$headline
#> [1] "Expected move on 30 Dec (95% range): −2.1% to +2.1%"
#> 
#> $forecast$points
#> [1] "Over the next 5 trading days, to 5 Jan (95% range): −4.5% to +4.8%, a close between 113.10 and 124.09."                                         
#> [2] "The model expects the volatility on 30 Dec to be close to its long-run level of the last 4 years."                                              
#> [3] "Value at risk: on 1 day in 20, the loss on 30 Dec would exceed 1.7%, and average 2.2% on those days (the 95% VaR and expected shortfall)."      
#> [4] "In the last year, the worst 5% of trading days lost at least 1.7%, and 2.2% on average."                                                        
#> [5] "Check: losses beyond the model's daily VaR came on 13 of the last 252 trading days (5.2%), in line with the 5% expected (Kupiec test p = 0.91)."
#> 
#> 
```
