# Package index

## App

- [`run_app()`](https://sedzinfo.github.io/golemstockindices/reference/run_app.md)
  : Launch the Stock Market Indices app

## Data

- [`get_currency_rates()`](https://sedzinfo.github.io/golemstockindices/reference/get_currency_rates.md)
  : Get daily exchange rates against the US dollar
- [`get_history()`](https://sedzinfo.github.io/golemstockindices/reference/get_history.md)
  : Get the daily price history of indices
- [`get_indices()`](https://sedzinfo.github.io/golemstockindices/reference/get_indices.md)
  : Get the stock market indices of the app

## Calculations

- [`compute_bad_rates()`](https://sedzinfo.github.io/golemstockindices/reference/compute_bad_rates.md)
  : Compute which exchange rates are far from the rates around them
- [`compute_bollinger_bands()`](https://sedzinfo.github.io/golemstockindices/reference/compute_bollinger_bands.md)
  : Compute the Bollinger bands of prices
- [`convert_prices()`](https://sedzinfo.github.io/golemstockindices/reference/convert_prices.md)
  : Convert the prices of indices to one currency
- [`compute_drawdown()`](https://sedzinfo.github.io/golemstockindices/reference/compute_drawdown.md)
  : Compute the drawdown of prices
- [`compute_drawdown_analysis()`](https://sedzinfo.github.io/golemstockindices/reference/compute_drawdown_analysis.md)
  : Analyze the drawdowns of an index
- [`compute_drawdown_episodes()`](https://sedzinfo.github.io/golemstockindices/reference/compute_drawdown_episodes.md)
  : Find the falls of the price from its all-time high
- [`generate_drawdown_text()`](https://sedzinfo.github.io/golemstockindices/reference/generate_drawdown_text.md)
  : Write the drawdown analysis in words
- [`compute_garch_fit()`](https://sedzinfo.github.io/golemstockindices/reference/compute_garch_fit.md)
  : Fit a GARCH(1,1) model with Student-t errors
- [`compute_garch_forecast()`](https://sedzinfo.github.io/golemstockindices/reference/compute_garch_forecast.md)
  : Forecast the variance and returns of a GARCH model
- [`compute_garch_risk()`](https://sedzinfo.github.io/golemstockindices/reference/compute_garch_risk.md)
  : Compute the value at risk and expected shortfall of a day
- [`compute_garch_variance()`](https://sedzinfo.github.io/golemstockindices/reference/compute_garch_variance.md)
  : Compute the conditional variance of a GARCH(1,1) model
- [`compute_index_summary()`](https://sedzinfo.github.io/golemstockindices/reference/compute_index_summary.md)
  : Compute where each index stands
- [`compute_kupiec_test()`](https://sedzinfo.github.io/golemstockindices/reference/compute_kupiec_test.md)
  : Test a value at risk with the Kupiec test
- [`compute_market_status()`](https://sedzinfo.github.io/golemstockindices/reference/compute_market_status.md)
  : Compute which exchanges are open
- [`compute_monthly_returns()`](https://sedzinfo.github.io/golemstockindices/reference/compute_monthly_returns.md)
  : Compute monthly returns of an index
- [`compute_months_back()`](https://sedzinfo.github.io/golemstockindices/reference/compute_months_back.md)
  : Compute dates moved back by months
- [`compute_moving_average()`](https://sedzinfo.github.io/golemstockindices/reference/compute_moving_average.md)
  : Compute the moving average of prices
- [`compute_normalized_prices()`](https://sedzinfo.github.io/golemstockindices/reference/compute_normalized_prices.md)
  : Normalize close prices to 100
- [`compute_relative_prices()`](https://sedzinfo.github.io/golemstockindices/reference/compute_relative_prices.md)
  : Compute prices relative to one index
- [`compute_rsi()`](https://sedzinfo.github.io/golemstockindices/reference/compute_rsi.md)
  : Compute the relative strength index of prices
- [`compute_seasonal_returns()`](https://sedzinfo.github.io/golemstockindices/reference/compute_seasonal_returns.md)
  : Compute the returns of the complete periods of an index
- [`compute_seasonality_analysis()`](https://sedzinfo.github.io/golemstockindices/reference/compute_seasonality_analysis.md)
  : Analyze the seasonality of an index
- [`generate_seasonality_text()`](https://sedzinfo.github.io/golemstockindices/reference/generate_seasonality_text.md)
  : Write the seasonality analysis in words
- [`compute_streak()`](https://sedzinfo.github.io/golemstockindices/reference/compute_streak.md)
  : Compute the current run of rises or falls
- [`compute_volatility_analysis()`](https://sedzinfo.github.io/golemstockindices/reference/compute_volatility_analysis.md)
  : Analyze the volatility of an index
- [`generate_volatility_text()`](https://sedzinfo.github.io/golemstockindices/reference/generate_volatility_text.md)
  : Describe the volatility analysis in words
- [`compute_volume_ratio()`](https://sedzinfo.github.io/golemstockindices/reference/compute_volume_ratio.md)
  : Compute the volume of each day against the days before it

## Charts and tables

- [`generate_drawdown_table()`](https://sedzinfo.github.io/golemstockindices/reference/generate_drawdown_table.md)
  : Tabulate the falls of an index
- [`generate_overview_table()`](https://sedzinfo.github.io/golemstockindices/reference/generate_overview_table.md)
  : Tabulate where the indices stand
- [`plot_compare()`](https://sedzinfo.github.io/golemstockindices/reference/plot_compare.md)
  : Plot normalized close prices
- [`plot_drawdowns()`](https://sedzinfo.github.io/golemstockindices/reference/plot_drawdowns.md)
  : Plot the falls of an index
- [`plot_performance()`](https://sedzinfo.github.io/golemstockindices/reference/plot_performance.md)
  : Plot the performance of the indices over a period
- [`plot_returns_calendar()`](https://sedzinfo.github.io/golemstockindices/reference/plot_returns_calendar.md)
  : Plot monthly returns by year
- [`plot_seasonality()`](https://sedzinfo.github.io/golemstockindices/reference/plot_seasonality.md)
  : Plot the seasonality of an index
- [`plot_timeseries()`](https://sedzinfo.github.io/golemstockindices/reference/plot_timeseries.md)
  : Plot an index as candlesticks
- [`plot_forecast()`](https://sedzinfo.github.io/golemstockindices/reference/plot_forecast.md)
  : Plot the forecast of an index
- [`plot_volatility()`](https://sedzinfo.github.io/golemstockindices/reference/plot_volatility.md)
  : Plot the volatility of an index
- [`generate_seasonality_table()`](https://sedzinfo.github.io/golemstockindices/reference/generate_seasonality_table.md)
  : Tabulate the seasonality of an index
