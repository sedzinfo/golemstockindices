##########################################################################################
# OVERVIEW TAB: UI
##########################################################################################
#' @title Build the Overview tab
#' @description Builds the strip of the exchanges that are open, the table of
#' all the indices from [generate_overview_table()] and the table of the exchanges from
#' [generate_market_table()].
#' @details Above the table are a line with the date of the last closes and a
#' button that downloads the table as CSV. The table of the exchanges and
#' their trading hours is at the bottom. The chart of the performance of the
#' indices is in the Performance tab.
#' @param id module namespace id
#' @return `tagList` of Shiny UI elements
#' @import shiny
#' @importFrom shinycssloaders withSpinner
#' @importFrom DT DTOutput
#' @keywords internal
#' @examples
#' shiny::fluidPage(golemstockindices:::mod_overview_ui(id = "overview"))
mod_overview_ui <- function(id) {
  ns <- NS(id)
  page <- tagList(
    uiOutput(ns("markets")),
    div(
      class = "d-flex align-items-center gap-3",
      helpText(textOutput(ns("updated"), inline = TRUE)),
      downloadButton(ns("csv"), "CSV", class = "btn-sm")
    ),
    shinycssloaders::withSpinner(DT::DTOutput(ns("table"))),
    div(
      id = ns("exchanges"),
      class = "mt-4 mb-4",
      tags$h2(class = "h5", "Exchanges"),
      helpText("Local times. Only the regular weekday sessions are known: on a holiday an exchange shows as open."),
      uiOutput(ns("exchange_table"))
    )
  )
  return(page)
}
##########################################################################################
# RUN THE OVERVIEW TAB SERVER
##########################################################################################
#' @title Run the Overview tab server
#' @description Gets the whole history of every index, sums it up with
#' [compute_index_summary()] and shows it as a table, with a small line of each
#' index's last year.
#' @details The histories are brought up to date when they are more than an
#' hour old, and the table follows while the page stays open. The strip and
#' the table of the exchanges follow the clock every minute. The CSV file is
#' named like `overview-2026-11-07.csv` and holds the summary unrounded.
#' @param id module namespace id, must match the id used in
#'   [mod_overview_ui()]
#' @param indices data frame of indices from [get_indices()]
#' @param dark_mode reactive returning `"light"` or `"dark"`, the mode of the
#'   app
#' @return list of two reactives, for [mod_performance_server()]: `summary`,
#'   the [compute_index_summary()] of every index, and `history`, their whole price
#'   histories
#' @import shiny
#' @importFrom DT renderDT
#' @keywords internal
#' @examplesIf interactive()
#' indices <- get_indices()
#' shiny::runApp(shiny::shinyApp(
#'   ui = bslib::page_fluid(
#'     golemstockindices:::mod_overview_ui(id = "overview")
#'   ),
#'   server = function(input, output, session) {
#'     golemstockindices:::mod_overview_server(
#'       id = "overview",
#'       indices = indices,
#'       dark_mode = shiny::reactive("light")
#'     )
#'   }
#' ))
mod_overview_server <- function(id, indices, dark_mode) {
  result <- moduleServer(id, function(input, output, session) {
    history <- reactive({
      invalidateLater(history_minutes * 60 * 1000)
      index_history <- get_history(labels = indices$label, start_date = as.Date("1900-01-01"), indices = indices)
      validate(need(index_history, "The prices cannot be downloaded right now"))
      index_history
    })
    overview_summary <- reactive(compute_index_summary(history = history()))

    status <- reactive({
      invalidateLater(60 * 1000)
      compute_market_status()
    })

    output$markets <- renderUI(generate_market_strip(status = status(), table_id = session$ns("exchanges")))
    output$exchange_table <- renderUI(generate_market_table(status = status()))
    output$updated <- renderText(generate_closes_text(summary = overview_summary(), indices = indices))
    output$table <- DT::renderDT(generate_overview_table(summary = overview_summary(), indices = indices, history = history()))
    output$csv <- generate_csv_download(data = overview_summary, stem = "overview")
    return(list(summary = overview_summary, history = history))
  })
  return(result)
}
