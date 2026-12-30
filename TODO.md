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

- [ ] **generate_volatility_level() and generate_volume_verdict()** (R/fct_volatility.R:241, 468): the code includes the upper end of each band, so the 60th percentile is still "normal". The help now says what the code does (the old help said "below the 60th"). Check that this is what is meant.
- [ ] **Help pages of the helpers**: 66 helpers use `@keywords internal`, so each has a man page, while AGENTS.md says an internal helper gets `@noRd`. Keep `@keywords internal` where an exported page links to the helper (compute_t_quantile, compute_effect_days, generate_market_strip, generate_market_table, generate_sparkline_svg, compute_performance, get_disk_cache, fetch_all, parse_chart, download_histories, get_index_histories, get_about_text, `compute_drawdown_falls`, `compute_seasonality_groups`, `compute_volatility_daily`); use `@noRd` for the rest. Needs your OK (man/ pages and the examples that check runs).
- [ ] **run_app()** (R/run_app.R:9): the `\describe{}` list could become Markdown bullets, as in `compute_volatility_analysis()`. Both styles are in the package now.

## Names (proposals, each needs your OK)

A rename touches R/, the roxygen links, `_pkgdown.yml`, tests, the three vignettes, README and the same functions in golemcrypto and golemmarkets (`dev/equivalence.R` compares them by name), so do it in the three packages at once.

- [ ] **Arguments**: `p` of `compact_traces()` and `plot_theme()` could be `chart`, and `data` of `generate_csv_download()` something that says what it holds. Arguments are API, so not changed.
- [ ] **context_days**: 21 in `plot_volatility()` (R/fct_plots.R:518) and 30 in `plot_forecast()`. The help pages and analyses.Rmd now say so. Making them the same changes a default; golemcrypto uses the same value in both.
- [ ] The plot functions repeat `plot_theme(mode = mode)`; they could take a list of styling options. A change of the API, a suggestion only.

## README and site

- [ ] **Rebuild** the site (`docs/`) with `r_prepare_all golemstockindices -Only install,pkgdown`: its charts are from before the titles went to the middle.
- [ ] **Live app**: on 2026-12-30 Connect Cloud shows "Content Unavailable" (error 402) in place of all five apps there, probably because the usage credits of the month are used up ([limits](https://docs.posit.co/connect-cloud/user/usage.html)). When the app runs again, check that its chart titles are in the middle; if not, publish it again.
- [ ] **Pages of old function names** in `docs/reference/`, such as `volatility_text.html`, which a build leaves there (21, each as `.html` and `.md`): delete those that have no page in `man/` any more. `compute_rolling_sd.html` is a redirect that each build makes: it stays.
- [ ] **Pictures of the README** (`man/figures/`: stock2 to stock5 and stock7 to stock9): the chart titles are still at the left. Take them again.
- [ ] **README.md**: keep or drop `## Dependencies` and `## Contributing`? Both are kept, and both are now before `## Development`, as AGENTS.md has it. If you drop one, remove its section.
- [ ] **Yahoo Finance terms**: is showing the data on a public site acceptable? If yes, add a sentence on the terms to the About tab (`inst/app/about.md`, Data and updates) and to README Acknowledgments. The README sentence "for personal use" in `## Data Source` is unchanged until then.
- [ ] **_pkgdown.yml:15**: the comment on the preview card names LinkedIn; reword it if you want.
- [ ] **About tab formulas** (`inst/app/about.md`): the formulas are plain text in code blocks, as the app has no math renderer. `$...$` needs MathJax or KaTeX (a new dependency and a change to `manifest.json`).

## Code to decide on

- [ ] **R/fct_data.R:141**: the commented-out first version of `get_indices()` (22 indices) stays after `get_indices()`. Delete it if it is no longer needed.
- [ ] **R/mod_drawdowns.R:39**: the commented-out `# uiOutput(ns("summary")),` is dead code in the UI. Delete it?
- [ ] The `panel()` closure in `plot_scales()` and other short inner closures (`price_fall()`) do not end in `return()`; left as they are.

## Charts

- [ ] **Phones narrower than 352 px**, such as the outer screen of a folding phone: in `plot_performance()`, `plot_volatility()`, `plot_drawdowns()` and `plot_seasonality()` the last button of plotly's toolbar goes to a second row, where a long title runs under it. Without the box and lasso tools, which `plot_timeseries()` already leaves out, the toolbar fits one row.
- [ ] **market.Rmd on phones**: `plot_performance()` loses 7 px at each end of the line under its title, and the ends of the labels of the longest rises. In the app they fit: the site does not load Open Sans, so plotly writes in Verdana, which is wider. Smaller titles on narrow phones in `sedzinfo.github.io/pkgdown/sites.css`, as in the app's `styles.css`, would make the line fit on every site.
- [ ] **plot_compare()** with 9 or 10 indices, which the app allows, warns "n too large, allowed maximum for palette Set2 is 8". The colors are fine.
