# TODO

Ideas for golemstockindices. Unless noted, each uses only the daily prices the app already downloads.

## New tabs

- [ ] **Correlations**: heatmap of the correlations of the daily returns of the indices over a chosen period, and the rolling 1-year correlation of two indices (do markets move together more in crises?)
- [ ] **Holding periods**: for every start day, the return of holding for 1, 5, 10 or 20 years: how often it lost money, and the best, worst and median yearly return
- [ ] **Risk vs return**: scatter of the yearly return against the volatility of every index, with the return per unit of risk, in the chosen currency
- [ ] **Return distribution**: histogram of the daily returns against the normal curve, with the skew, the fat tails and the biggest up and down days
- [ ] **What happened next**: the returns 1, 3 and 12 months after the index fell X% from its high, or after the VIX rose above 30 (builds on `drawdown_episodes()`)

## New data

- [ ] **Dividends included**: total-return indices from Yahoo Finance, such as `^SP500TR`, to show the price return against the total return
- [ ] **After inflation**: monthly CPI from FRED (CSV download, no API key) for real returns
- [ ] **VIX term structure**: `^VIX9D`, `^VIX3M` and `^VIX6M`
- [ ] **Market context**: the 10-year Treasury yield (`^TNX`), gold and the dollar index as reference lines

## Help pages

- [ ] **index_summary()** (R/fct_calc.R:269-272): the paragraph "It also gives the trend of the last year" sits under `@param history`, so the help page shows it as part of that argument. Move it above the `@param` lines.
- [ ] **R/fct_data.R:255**: the help of `get_history()` says "49 indices"; there are 55.
- [ ] British spellings in text users see: "labelled" in the `get_history()` message (R/fct_data.R:436), and "has not got back" in `drawdown_text()` (R/fct_drawdown.R:268) and in the help of `drawdown_table()` (R/fct_plots.R:635). American: "labeled" and "has not gotten back".

## Articles

- [ ] **analyses.Rmd:65**: says `plot_forecast()` "draws the lower panel on its own: the last 30 closes", but line 59 says that panel of `plot_volatility()` shows the last 21. The defaults differ: `context_days = 21` in `plot_volatility()` (R/fct_plots.R:401) and 30 in `plot_forecast()` (R/fct_plots.R:484), whose help page also calls it the lower panel on its own. golemcrypto uses the same value in both.
- [ ] **analyses.Rmd:99**: "has not got back to its high" is British. American: "has not gotten back to its high", or "has not recovered yet".
- [ ] **docs/TODO.html**: this TODO.md is a page of the live site (https://sedzinfo.github.io/golemstockindices/TODO.html), in docs/sitemap.xml:119 and search.json, with no link to it. pkgdown 2.2.1 renders every Markdown file at the root except README, LICENSE and NEWS (`pkgdown:::package_mds()`), whatever `.Rbuildignore` says, so each build makes it again.
- [ ] **golemstockindices.Rmd:83, 120, 128, 139**: on phones, the Linear and Log buttons of `plot_compare()` cover the start of its title ("tive to S&P 500"), and the range buttons of `plot_timeseries()` run under them, so "1 month", "7 days" and "all" are cut or hidden.
