##########################################################################################
# RETURNS CALENDAR TAB: UI
##########################################################################################
#' @title Build the Returns calendar tab
#' @description Builds a download button and a heatmap of the monthly returns
#' of the index selected in the Timeseries tab.
#' @details The download button saves the monthly returns as CSV.
#' @param id module namespace id
#' @return `tagList` of Shiny UI elements
#' @import shiny
#' @importFrom plotly plotlyOutput
#' @importFrom shinycssloaders withSpinner
#' @keywords internal
#' @examples
#' shiny::fluidPage(
#'   golemstockindices:::mod_returns_calendar_ui(id = "returns_calendar")
#' )
mod_returns_calendar_ui <- function(id) {
  ns <- NS(id)
  page <- tagList(
    div(
      class = "d-flex align-items-center gap-3",
      helpText("Index selected in the Timeseries tab"),
      downloadButton(ns("csv"), "CSV", class = "btn-sm")
    ),
    shinycssloaders::withSpinner(
      # the rest of the window below the controls, with a minimum in styles.css
      plotly::plotlyOutput(ns("plot"), width = "100%", height = "calc(100vh - 130px)")
    )
  )
  return(page)
}
##########################################################################################
# RUN THE RETURNS CALENDAR TAB SERVER
##########################################################################################
#' @title Run the Returns calendar tab server
#' @description Renders the monthly returns of the index selected in the
#' Timeseries tab, reusing its price history instead of downloading it again.
#' @details The CSV file is named like `s-p-500-monthly-returns-2026-10-24.csv`
#' and has a `year` column and one column per month.
#' @param id module namespace id, must match the id used in
#'   [mod_returns_calendar_ui()]
#' @param history reactive returning the price history of the selected index,
#'   from [mod_timeseries_server()]
#' @param dark_mode reactive returning `"light"` or `"dark"`, the mode of the
#'   app
#' @return nothing, called for registering the module server
#' @import shiny
#' @importFrom plotly renderPlotly
#' @keywords internal
#' @examplesIf interactive()
#' days <- seq(Sys.Date() - 800, Sys.Date(), by = "day")
#' days <- days[as.integer(format(days, "%u")) < 6]
#' close <- 100 * cumprod(1 + 0.01 * sin(seq_along(days) * 1.7))
#' history <- data.frame(
#'   timestamp = days, label = "S&P 500", open = close, high = close * 1.01,
#'   low = close * 0.99, close = close, volume = 1e6
#' )
#' shiny::runApp(shiny::shinyApp(
#'   ui = bslib::page_fluid(
#'     golemstockindices:::mod_returns_calendar_ui(id = "returns_calendar")
#'   ),
#'   server = function(input, output, session) {
#'     golemstockindices:::mod_returns_calendar_server(
#'       id = "returns_calendar", history = shiny::reactive(history),
#'       dark_mode = shiny::reactive("light")
#'     )
#'   }
#' ))
mod_returns_calendar_server <- function(id, history, dark_mode) {
  result <- moduleServer(id, function(input, output, session) {
    calendar <- reactive({
      validate(need(history(), "Data not available for this index"))
      compute_monthly_returns(history = history())
    })

    output$plot <- plotly::renderPlotly({
      validate(need(any(!is.na(calendar())), "Not enough history for monthly returns (needs at least two months)"))
      plot_returns_calendar(calendar = calendar(), label = unique(history()$label), mode = dark_mode())
    })

    output$csv <- generate_csv_download(
      data = reactive(data.frame(year = as.integer(rownames(calendar())), calendar(), check.names = FALSE, row.names = NULL)),
      stem = reactive(paste0(generate_file_stem(label = unique(history()$label)), "-monthly-returns"))
    )
  })
  return(result)
}
