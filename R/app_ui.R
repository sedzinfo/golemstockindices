##########################################################################################
# USER INTERFACE
##########################################################################################
#' @title Build the application user interface
#' @description Builds a navbar page with one tab per module and a light/dark
#' mode toggle.
#' @details With `keep_alive`, the page also holds a hidden output that
#' answers the keep-alive pings.
#' @param indices data frame of indices from [get_indices()], for the index
#'   pickers.
#' @param analytics `TRUE` to add Google Analytics and its cookie banner,
#'   see `analytics_resources()`.
#' @param keep_alive `TRUE` to ping the server every 15 seconds while the
#'   page is open, so that proxies do not close idle connections.
#' @return `tagList` with the whole page
#' @import shiny
#' @importFrom bslib page_navbar bs_theme nav_spacer nav_item input_dark_mode
#' @noRd
#' @examplesIf interactive()
#' indices <- get_indices()
#' shiny::runApp(shiny::shinyApp(
#'   ui = golemstockindices:::app_ui(indices = indices),
#'   server = golemstockindices:::app_server(indices = indices)
#' ))
app_ui <- function(indices, analytics = FALSE, keep_alive = TRUE) {
  app_name <- "Stock Market Indices"
  page <- tagList(
    add_external_resources(analytics = analytics, keep_alive = keep_alive),
    bslib::page_navbar(
      title = app_name,
      window_title = app_name,
      theme = bslib::bs_theme(version = 5, primary = "#0E7490"),
      # keep the fixed plot heights instead of squeezing the plots to the window
      fillable = FALSE,
      footer = if (analytics) analytics_footer(),
      tabPanel("Overview", mod_overview_ui(id = "overview")),
      tabPanel("Performance", mod_performance_ui(id = "performance")),
      tabPanel("Timeseries", mod_timeseries_ui(id = "timeseries", indices = indices)),
      tabPanel("Compare", mod_compare_ui(id = "compare", indices = indices)),
      tabPanel("Returns calendar", mod_returns_calendar_ui(id = "returns_calendar")),
      tabPanel("Seasonality", mod_seasonality_ui(id = "seasonality")),
      tabPanel("Volatility", mod_volatility_ui(id = "volatility")),
      tabPanel("Drawdowns", mod_drawdowns_ui(id = "drawdowns")),
      tabPanel("About", mod_about_ui(id = "about")),
      bslib::nav_spacer(),
      bslib::nav_item(bslib::input_dark_mode(id = "dark_mode"))
    ),
    # rendering this output makes the server answer the keep-alive pings
    if (keep_alive) div(style = "display:none", textOutput("keep_alive"))
  )
  return(page)
}
##########################################################################################
# Page description
##########################################################################################
#' @title Set the address of the live app
#' @description Sets the address of the live app, for the Open Graph tags of
#' the page.
#' @return character string with the address
#' @noRd
#' @examples
#' golemstockindices:::app_url
app_url <- "https://sedzinfo-golemstockindices.share.connect.posit.cloud/"
#' @title Set the description of the page for search engines
#' @description Sets a sentence of at most 160 characters for the description
#' and Open Graph tags of the page.
#' @return character string with the sentence
#' @noRd
#' @examples
#' nchar(golemstockindices:::app_description)
app_description <- paste(
  "Follow the major stock market indices of the Americas, Europe, Africa and Asia-Pacific:",
  "where each stands, its history, seasonality, volatility and falls."
)
#' @title Set the preview image of the page
#' @description Sets the address of the screenshot of the Overview tab on
#' GitHub, for the preview image of links.
#' @return character string with the address
#' @noRd
#' @examples
#' golemstockindices:::app_image
app_image <- "https://raw.githubusercontent.com/sedzinfo/golemstockindices/main/man/figures/stock1.png"
##########################################################################################
# ADD EXTERNAL RESOURCES TO THE APPLICATION
##########################################################################################
#' @title Add external resources to the application
#' @description Adds the description and Open Graph tags, the favicon, the
#' stylesheets and two short scripts to the head of the page.
#' @details Serves `inst/app/www` under the `www/` path. One script closes the
#' menu of a phone when a tab is picked, and the other fits the charts of a tab
#' to the page when the tab opens. Adds the keep-alive script and Google
#' Analytics when asked for.
#' @param analytics `TRUE` to add Google Analytics and its cookie banner
#' @param keep_alive `TRUE` to add the script that pings the server every 15
#'   seconds
#' @return `tags$head()` tag
#' @import shiny
#' @noRd
#' @examples
#' # what the app adds to the head of the page
#' head <- golemstockindices:::add_external_resources(
#'   analytics = FALSE,
#'   keep_alive = FALSE
#' )
#' cat(htmltools::renderTags(head)$head)
add_external_resources <- function(analytics = FALSE, keep_alive = TRUE) {
  addResourcePath(prefix = "www", directoryPath = app_sys("app/www"))
  head <- tags$head(
    tags$meta(name = "description", content = app_description),
    tags$meta(property = "og:type", content = "website"),
    tags$meta(property = "og:site_name", content = "sedzinfo"),
    tags$meta(property = "og:title", content = "Stock Market Indices"),
    tags$meta(property = "og:description", content = app_description),
    tags$meta(property = "og:url", content = app_url),
    tags$meta(property = "og:image", content = app_image),
    tags$meta(name = "twitter:card", content = "summary_large_image"),
    tags$link(rel = "icon", type = "image/svg+xml", href = "www/favicon.svg"),
    shared_css(),
    tags$link(rel = "stylesheet", href = "www/styles.css"),
    # on a phone the tabs are in a menu behind the navbar toggle, which Bootstrap leaves open after
    # a tab is picked, covering the tab: close it when a tab link in it is clicked
    # (on wider screens the tabs are not in an opened menu, and nothing happens)
    tags$script(HTML(
      "document.addEventListener('click', function (e) {
        var menu = document.querySelector('.navbar-collapse.show');
        if (menu && e.target.closest('.navbar-collapse a[data-bs-toggle=\"tab\"]'))
          bootstrap.Collapse.getOrCreateInstance(menu).hide();
      });"
    )),
    # a chart drawn while its tab is hidden, because the visitor left the tab before it had loaded
    # or right after a switch of the color mode, is 700 px wide, plotly's default, and stays so:
    # fit the charts of a tab to the page when the tab opens
    tags$script(HTML(
      "document.addEventListener('shown.bs.tab', function () {
        document.querySelectorAll('.tab-pane.active .js-plotly-plot').forEach(function (chart) {
          Plotly.Plots.resize(chart);
        });
      });"
    )),
    if (keep_alive) tags$script(src = paste0(shared_url, "keep_alive.js")),
    if (analytics) analytics_resources()
  )
  return(head)
}
