# TODO

Ideas for golemstockindices. Unless noted, each uses only the daily
prices the app already downloads.

## New tabs

- **Correlations**: heatmap of the correlations of the daily returns of
  the indices over a chosen period, and the rolling 1-year correlation
  of two indices (do markets move together more in crises?)
- **Holding periods**: for every start day, the return of holding for 1,
  5, 10 or 20 years: how often it lost money, and the best, worst and
  median yearly return
- **Risk vs return**: scatter of the yearly return against the
  volatility of every index, with the return per unit of risk, in the
  chosen currency
- **Return distribution**: histogram of the daily returns against the
  normal curve, with the skew, the fat tails and the biggest up and down
  days
- **What happened next**: the returns 1, 3 and 12 months after the index
  fell X% from its high, or after the VIX rose above 30 (builds on
  [`compute_drawdown_episodes()`](https://sedzinfo.github.io/golemstockindices/reference/compute_drawdown_episodes.md))

## New data

- **Dividends included**: total-return indices from Yahoo Finance, such
  as `^SP500TR`, to show the price return against the total return
- **After inflation**: monthly CPI from FRED (CSV download, no API key)
  for real returns
- **VIX term structure**: `^VIX9D`, `^VIX3M` and `^VIX6M`
- **Market context**: the 10-year Treasury yield (`^TNX`), gold and the
  dollar index as reference lines

## Help pages

- **drawdown_text()** (R/fct_drawdown.R:361, in
  [`drawdown_history_text()`](https://sedzinfo.github.io/golemstockindices/reference/drawdown_history_text.md)):
  “has not got back” is British. American: “has not gotten back”. The
  text is the same in golemcrypto and golemmarkets (`dev/equivalence.R`
  compares it), so change it in all three at once.
- **volatility_level() and volume_verdict()** (R/fct_volatility.R:233,
  446): the code includes the upper end of each band, so the 60th
  percentile is still “normal”. The help now says what the code does
  (the old help said “below the 60th”). Check that this is what is
  meant.
- **Help pages of the helpers**: about 85 helpers use
  `@keywords internal`, so each has a man page, while AGENTS.md says an
  internal helper gets `@noRd`. Keep `@keywords internal` where an
  exported page links to the helper (compute_months_back,
  compute_streak, get_currency_rates, compute_bad_rates,
  compute_garch\_\*, compute_kupiec_test, compute_volume_ratio,
  compute_effect_days, market_strip, market_table, sparkline_svg,
  compute_performance, get_disk_cache, fetch_all, parse_chart,
  download_histories, get_index_histories, about_text,
  `compute_drawdown_falls`, `compute_seasonality_groups`,
  `compute_volatility_daily`); use `@noRd` for the rest. Needs your OK
  (man/ pages and the examples that check runs).
- **run_app()** (R/run_app.R:9): the `\describe{}` list could become
  Markdown bullets, as in
  [`compute_volatility_analysis()`](https://sedzinfo.github.io/golemstockindices/reference/compute_volatility_analysis.md).
  Both styles are in the package now.

## Names (proposals, each needs your OK)

The names on the rename sheet of 2026-12-17 were decided, and the
renamed ones changed (NEWS.md lists the exported ones). A rename touches
R/, the roxygen links, `_pkgdown.yml`, tests, the three vignettes,
README and the same functions in golemcrypto and golemmarkets
(`dev/equivalence.R` compares them by name), so do it in the three
packages at once.

- **Export the helpers that are useful on their own** (the garch
  functions, `compute_kupiec_test`, `compute_volume_ratio`,
  `compute_streak`, `compute_months_back`, `get_currency_rates`,
  `compute_bad_rates`): `@keywords internal` becomes `@export`, and
  `_pkgdown.yml` must list them.
- **Names without a verb, for you to decide**: they were not on the
  rename sheet of 2026-12-17. Tables:
  [`drawdown_table()`](https://sedzinfo.github.io/golemstockindices/reference/drawdown_table.md),
  [`seasonality_table()`](https://sedzinfo.github.io/golemstockindices/reference/seasonality_table.md),
  [`overview_table()`](https://sedzinfo.github.io/golemstockindices/reference/overview_table.md),
  [`market_table()`](https://sedzinfo.github.io/golemstockindices/reference/market_table.md).
  Page text:
  [`drawdown_text()`](https://sedzinfo.github.io/golemstockindices/reference/drawdown_text.md),
  [`drawdown_now_text()`](https://sedzinfo.github.io/golemstockindices/reference/drawdown_now_text.md),
  [`drawdown_history_text()`](https://sedzinfo.github.io/golemstockindices/reference/drawdown_history_text.md),
  [`seasonality_text()`](https://sedzinfo.github.io/golemstockindices/reference/seasonality_text.md),
  [`seasonality_groups_text()`](https://sedzinfo.github.io/golemstockindices/reference/seasonality_groups_text.md),
  [`seasonality_chance_text()`](https://sedzinfo.github.io/golemstockindices/reference/seasonality_chance_text.md),
  [`volatility_text()`](https://sedzinfo.github.io/golemstockindices/reference/volatility_text.md),
  [`forecast_text()`](https://sedzinfo.github.io/golemstockindices/reference/forecast_text.md),
  `closes_text()`,
  [`about_text()`](https://sedzinfo.github.io/golemstockindices/reference/about_text.md),
  `missing_rates_text()` and the smaller helpers (`days_text()`,
  `spread_text()`, `falls_text()`, `price_text()`, `volume_text()`,
  `p_text()`,
  [`how_often()`](https://sedzinfo.github.io/golemstockindices/reference/how_often.md),
  [`move_verdict()`](https://sedzinfo.github.io/golemstockindices/reference/move_verdict.md),
  [`volume_verdict()`](https://sedzinfo.github.io/golemstockindices/reference/volume_verdict.md),
  [`volatility_level()`](https://sedzinfo.github.io/golemstockindices/reference/volatility_level.md),
  `group_label()`, `group_line()`). AGENTS.md may count them as page
  pieces named for what they return, and also
  [`market_strip()`](https://sedzinfo.github.io/golemstockindices/reference/market_strip.md)
  (Shiny UI) and
  [`sparkline_svg()`](https://sedzinfo.github.io/golemstockindices/reference/sparkline_svg.md)
  (an SVG string).
  [`csv_download()`](https://sedzinfo.github.io/golemstockindices/reference/csv_download.md)
  returns a download handler. `long_date()` and `short_date()`:
  `format_long_date()` and `format_short_date()` would match
  `format_number()`.
  [`get_indices()`](https://sedzinfo.github.io/golemstockindices/reference/get_indices.md)
  builds the list itself, so it could become `generate_indices()` or
  stay as it is. Kept on purpose:
  [`fetch_all()`](https://sedzinfo.github.io/golemstockindices/reference/fetch_all.md),
  [`download_histories()`](https://sedzinfo.github.io/golemstockindices/reference/download_histories.md),
  [`download_history()`](https://sedzinfo.github.io/golemstockindices/reference/download_history.md)
  and
  [`compact_traces()`](https://sedzinfo.github.io/golemstockindices/reference/compact_traces.md)
  start with a verb that says what they do, and
  [`with_seed()`](https://sedzinfo.github.io/golemstockindices/reference/with_seed.md)
  follows the idiom of withr.
- **Arguments**: `p` of
  [`compact_traces()`](https://sedzinfo.github.io/golemstockindices/reference/compact_traces.md)
  and
  [`plot_theme()`](https://sedzinfo.github.io/golemstockindices/reference/plot_theme.md)
  could be `chart`, and `data` of
  [`csv_download()`](https://sedzinfo.github.io/golemstockindices/reference/csv_download.md)
  something that says what it holds. Arguments are API, so not changed.
- **context_days**: 21 in
  [`plot_volatility()`](https://sedzinfo.github.io/golemstockindices/reference/plot_volatility.md)
  (R/fct_plots.R:473) and 30 in
  [`plot_forecast()`](https://sedzinfo.github.io/golemstockindices/reference/plot_forecast.md).
  The help pages and analyses.Rmd now say so. Making them the same
  changes a default; golemcrypto uses the same value in both.
- The plot functions repeat `plot_theme(mode = mode)`; they could take a
  list of styling options. A change of the API, a suggestion only.

## README and site

- **README.md**: keep or drop `## Dependencies` and `## Contributing`?
  Both are kept, and both are now before `## Development`, as AGENTS.md
  has it. If you drop one, remove its section.
- **Yahoo Finance terms**: is showing the data on a public site
  acceptable? If yes, add a sentence on the terms to the About tab
  (`inst/app/about.md`, Data and updates) and to README Acknowledgments.
  The README sentence “for personal use” in `## Data Source` is
  unchanged until then.
- \*\*\_pkgdown.yml:15\*\*: the comment on the preview card names
  LinkedIn; reword it if you want.
- **About tab formulas** (`inst/app/about.md`): the formulas are plain
  text in code blocks, as the app has no math renderer. `$...$` needs
  MathJax or KaTeX (a new dependency and a change to `manifest.json`).
- **inst/app/www/styles.css:91**: `rgba(25, 135, 84, 0.25)` is
  Bootstrap’s success green and is the only color code in the file.
  apps.css has no name for it; add one (for example
  `--sedz-success-rgb`) or use `rgba(var(--bs-success-rgb), 0.25)`.

## Code to decide on

- **R/fct_data.R:141**: the commented-out first version of
  [`get_indices()`](https://sedzinfo.github.io/golemstockindices/reference/get_indices.md)
  (22 indices) stays after
  [`get_indices()`](https://sedzinfo.github.io/golemstockindices/reference/get_indices.md).
  Delete it if it is no longer needed.
- **R/mod_drawdowns.R:39**: the commented-out
  `# uiOutput(ns("summary")),` is dead code in the UI. Delete it?
- The `panel()` closure in
  [`plot_scales()`](https://sedzinfo.github.io/golemstockindices/reference/plot_scales.md)
  and other short inner closures (`price_fall()`) do not end in
  [`return()`](https://rdrr.io/r/base/function.html); left as they are.

## Articles

- **Formulas**: the help pages and analyses.Rmd, golemstockindices.Rmd
  and market.Rmd now have formulas; the About tab does not (see above).
  The vignettes were not knitted (they download from Yahoo Finance), so
  check the new `$...$` and `$$...$$` in a render.
- **docs/TODO.html**: this TODO.md is a page of the live site
  (<https://sedzinfo.github.io/golemstockindices/TODO.html>), in
  docs/sitemap.xml and search.json, with no link to it. pkgdown 2.2.1
  renders every Markdown file at the root except README, LICENSE and
  NEWS (`pkgdown:::package_mds()`), whatever `.Rbuildignore` says, so
  each build makes it again.
- **golemstockindices.Rmd:83, 126, 134, 145**: on phones, the Linear and
  Log buttons of
  [`plot_compare()`](https://sedzinfo.github.io/golemstockindices/reference/plot_compare.md)
  cover the start of its title (“tive to S&P 500”), and the range
  buttons of
  [`plot_timeseries()`](https://sedzinfo.github.io/golemstockindices/reference/plot_timeseries.md)
  run under them, so “1 month”, “7 days” and “all” are cut or hidden.
