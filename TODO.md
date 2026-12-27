# TODO

Ideas for golemstockindices. Unless noted, each uses only the daily prices the app already downloads.

## New tabs

- [ ] **Correlations**: heatmap of the correlations of the daily returns of the indices over a chosen period, and the rolling 1-year correlation of two indices (do markets move together more in crises?)
- [ ] **Holding periods**: for every start day, the return of holding for 1, 5, 10 or 20 years: how often it lost money, and the best, worst and median yearly return
- [ ] **Risk vs return**: scatter of the yearly return against the volatility of every index, with the return per unit of risk, in the chosen currency
- [ ] **Return distribution**: histogram of the daily returns against the normal curve, with the skew, the fat tails and the biggest up and down days
- [ ] **What happened next**: the returns 1, 3 and 12 months after the index fell X% from its high, or after the VIX rose above 30 (builds on `compute_drawdown_episodes()`)

## New data

- [ ] **Dividends included**: total-return indices from Yahoo Finance, such as `^SP500TR`, to show the price return against the total return
- [ ] **After inflation**: monthly CPI from FRED (CSV download, no API key) for real returns
- [ ] **VIX term structure**: `^VIX9D`, `^VIX3M` and `^VIX6M`
- [ ] **Market context**: the 10-year Treasury yield (`^TNX`), gold and the dollar index as reference lines

## Help pages

- [ ] **volatility_level() and volume_verdict()** (R/fct_volatility.R:241, 466): the code includes the upper end of each band, so the 60th percentile is still "normal". The help now says what the code does (the old help said "below the 60th"). Check that this is what is meant.
- [ ] **Help pages of the helpers**: about 85 helpers use `@keywords internal`, so each has a man page, while AGENTS.md says an internal helper gets `@noRd`. Keep `@keywords internal` where an exported page links to the helper (compute_months_back, compute_streak, get_currency_rates, compute_bad_rates, compute_garch_*, compute_kupiec_test, compute_volume_ratio, compute_effect_days, market_strip, market_table, sparkline_svg, compute_performance, get_disk_cache, fetch_all, parse_chart, download_histories, get_index_histories, about_text, `compute_drawdown_falls`, `compute_seasonality_groups`, `compute_volatility_daily`); use `@noRd` for the rest. Needs your OK (man/ pages and the examples that check runs).
- [ ] **run_app()** (R/run_app.R:9): the `\describe{}` list could become Markdown bullets, as in `compute_volatility_analysis()`. Both styles are in the package now.

## Names (proposals, each needs your OK)

The names on the rename sheet of 2026-12-17 were decided, and the renamed ones changed (NEWS.md lists the exported ones). A rename touches R/, the roxygen links, `_pkgdown.yml`, tests, the three vignettes, README and the same functions in golemcrypto and golemmarkets (`dev/equivalence.R` compares them by name), so do it in the three packages at once.

- [ ] **Export the helpers that are useful on their own** (the garch functions, `compute_kupiec_test`, `compute_volume_ratio`, `compute_streak`, `compute_months_back`, `get_currency_rates`, `compute_bad_rates`): `@keywords internal` becomes `@export`, and `_pkgdown.yml` must list them.
- [ ] **Names without a verb, for you to decide**: they were not on the rename sheet of 2026-12-17. Tables: `drawdown_table()`, `seasonality_table()`, `overview_table()`, `market_table()`. Page text: `drawdown_text()`, `drawdown_now_text()`, `drawdown_history_text()`, `seasonality_text()`, `seasonality_groups_text()`, `seasonality_chance_text()`, `volatility_text()`, `forecast_text()`, `closes_text()`, `about_text()`, `missing_rates_text()` and the smaller helpers (`days_text()`, `spread_text()`, `falls_text()`, `price_text()`, `volume_text()`, `p_text()`, `how_often()`, `move_verdict()`, `volume_verdict()`, `volatility_level()`, `group_label()`, `group_line()`). AGENTS.md may count them as page pieces named for what they return, and also `market_strip()` (Shiny UI) and `sparkline_svg()` (an SVG string). `csv_download()` returns a download handler. `long_date()` and `short_date()`: `format_long_date()` and `format_short_date()` would match `format_number()`. `get_indices()` builds the list itself, so it could become `generate_indices()` or stay as it is. Kept on purpose: `fetch_all()`, `download_histories()`, `download_history()` and `compact_traces()` start with a verb that says what they do, and `with_seed()` follows the idiom of withr.
- [ ] **Arguments**: `p` of `compact_traces()` and `plot_theme()` could be `chart`, and `data` of `csv_download()` something that says what it holds. Arguments are API, so not changed.
- [ ] **context_days**: 21 in `plot_volatility()` (R/fct_plots.R:521) and 30 in `plot_forecast()`. The help pages and analyses.Rmd now say so. Making them the same changes a default; golemcrypto uses the same value in both.
- [ ] The plot functions repeat `plot_theme(mode = mode)`; they could take a list of styling options. A change of the API, a suggestion only.

## README and site

- [ ] **README.md**: keep or drop `## Dependencies` and `## Contributing`? Both are kept, and both are now before `## Development`, as AGENTS.md has it. If you drop one, remove its section.
- [ ] **Yahoo Finance terms**: is showing the data on a public site acceptable? If yes, add a sentence on the terms to the About tab (`inst/app/about.md`, Data and updates) and to README Acknowledgments. The README sentence "for personal use" in `## Data Source` is unchanged until then.
- [ ] **_pkgdown.yml:15**: the comment on the preview card names LinkedIn; reword it if you want.
- [ ] **About tab formulas** (`inst/app/about.md`): the formulas are plain text in code blocks, as the app has no math renderer. `$...$` needs MathJax or KaTeX (a new dependency and a change to `manifest.json`).
- [ ] **manifest.json** is older than the code in `R/` and `inst/app/about.md`: make it again before the next deploy.

## Code to decide on

- [ ] **R/fct_data.R:141**: the commented-out first version of `get_indices()` (22 indices) stays after `get_indices()`. Delete it if it is no longer needed.
- [ ] **R/mod_drawdowns.R:39**: the commented-out `# uiOutput(ns("summary")),` is dead code in the UI. Delete it?
- [ ] The `panel()` closure in `plot_scales()` and other short inner closures (`price_fall()`) do not end in `return()`; left as they are.

## Charts

- [ ] **Titles under plotly's toolbar**: phones and tablets always show the toolbar, and it covers the titles of `plot_performance()`, `plot_returns_calendar()`, `plot_seasonality()`, `plot_volatility()` and `plot_drawdowns()`; only `plot_timeseries()` and `plot_compare()` keep a row free for it. golemenviro moves it above the chart on touch screens (`pkgdown/extra.css`, and `inst/app/www/custom.css` for its app): the same rules here, or one rule for every app in `sedzinfo.github.io/shiny/apps.css`?
- [ ] **market.Rmd on phones**: `plot_performance()` cuts the end of the line under its title and the labels of the longest rises. In the app they fit.
- [ ] **analyses.Rmd on phones**: the legend at the right of `plot_forecast()` takes almost half of the width. golemcrypto has it under the chart.
- [ ] **Hover text of plot_timeseries()**: with years in view it gives the month only ("Aug 2026"). golemcrypto sets `hoverformat = "%Y-%m-%d"` on its date axes.
- [ ] **plot_compare()** with 9 or 10 indices, which the app allows, warns "n too large, allowed maximum for palette Set2 is 8". The colors are fine.
