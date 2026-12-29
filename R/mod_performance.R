##########################################################################################
# PERFORMANCE TAB: UI
##########################################################################################
#' @title Build the Performance tab
#' @description Builds a choice of the period and of the currency, a download
#' button and the chart of the performance of the indices from
#' [plot_performance()], the best at the top.
#' @details The download button saves the changes as CSV. A line above the
#' chart names the indices without exchange rates, when there are any.
#' @param id module namespace id
#' @return `tagList` of Shiny UI elements
#' @import shiny
#' @importFrom plotly plotlyOutput
#' @importFrom shinycssloaders withSpinner
#' @keywords internal
#' @examples
#' shiny::fluidPage(golemstockindices:::mod_performance_ui(id = "performance"))
mod_performance_ui <- function(id) {
  ns <- NS(id)
  page <- tagList(
    div(
      class = "d-flex flex-wrap align-items-center gap-3 inline-controls",
      tags$label(`for` = ns("period"), class = "form-label mb-0", "Performance over"),
      radioButtons(ns("period"), NULL,
        choices = c(
          "day" = "day", "week" = "week", "month" = "month", "3 months" = "month3",
          "6 months" = "month6", "9 months" = "month9", "this year" = "ytd", "a year" = "year"
        ),
        selected = "ytd", inline = TRUE
      ),
      div(
        class = "d-flex align-items-center gap-2",
        tags$label(`for` = ns("currency"), class = "form-label mb-0", "in"),
        selectInput(ns("currency"), NULL, choices = currency_choices, selected = "local", selectize = FALSE, width = "11rem")
      ),
      downloadButton(ns("csv"), "CSV", class = "btn-sm")
    ),
    uiOutput(ns("note")),
    shinycssloaders::withSpinner(
      # the rest of the window below the controls, with a minimum in styles.css for a bar per index
      plotly::plotlyOutput(ns("plot"), width = "100%", height = "calc(100vh - 130px)")
    )
  )
  return(page)
}
##########################################################################################
# RUN THE PERFORMANCE TAB SERVER
##########################################################################################
#' @title Run the Performance tab server
#' @description Shows the change of every index over the period picked, in
#' the money of each index or in US dollars or euros.
#' @details The money of each index comes from the summary of the Overview
#' tab. US dollars and euros come from its price histories, converted with
#' [convert_prices()], so the histories are downloaded once for both tabs.
#' The CSV file is named like `performance-ytd-2026-11-07.csv`, or
#' `performance-ytd-usd-2026-11-07.csv` in US dollars, and holds the changes
#' of the chart from [compute_performance()], unrounded.
#' @param id module namespace id, must match the id used in
#'   [mod_performance_ui()]
#' @param summary reactive returning the [compute_index_summary()] of every index,
#'   as [mod_overview_server()] returns it
#' @param history reactive returning the whole price history of every index,
#'   as [mod_overview_server()] returns it, to convert
#' @param indices data frame of indices from [get_indices()]
#' @param dark_mode reactive returning `"light"` or `"dark"`, the mode of the
#'   app
#' @return nothing, called for registering the module server
#' @import shiny
#' @importFrom plotly renderPlotly
#' @importFrom stats ave
#' @keywords internal
#' @examplesIf interactive()
#' indices <- get_indices()
#' shiny::runApp(shiny::shinyApp(
#'   ui = bslib::page_fluid(
#'     golemstockindices:::mod_overview_ui(id = "overview"),
#'     golemstockindices:::mod_performance_ui(id = "performance")
#'   ),
#'   server = function(input, output, session) {
#'     dark_mode <- shiny::reactive("light")
#'     overview <- golemstockindices:::mod_overview_server(
#'       id = "overview", indices = indices, dark_mode = dark_mode
#'     )
#'     golemstockindices:::mod_performance_server(
#'       id = "performance",
#'       summary = overview$summary,
#'       history = overview$history,
#'       indices = indices,
#'       dark_mode = dark_mode
#'     )
#'   }
#' ))
mod_performance_server <- function(id, summary, history, indices, dark_mode) {
  result <- moduleServer(id, function(input, output, session) {
    period <- reactive(if (is.null(input$period)) "ytd" else input$period)
    currency <- reactive(if (is.null(input$currency)) "local" else input$currency)

    # the summary in the currency picked: that of the Overview tab in the money of each index, or
    # one of the last 400 days of each history converted, enough for the longest period, a year
    converted <- reactive({
      if (currency() == "local") {
        return(summary())
      }
      all_history <- history()
      last_date <- stats::ave(as.numeric(all_history$timestamp), all_history$label, FUN = max)
      converted_prices <- convert_prices(
        history = all_history[as.numeric(all_history$timestamp) >= last_date - 400, ],
        to = currency(), indices = indices
      )
      validate(need(nrow(converted_prices) > 0, "The exchange rates cannot be downloaded right now"))
      compute_index_summary(history = converted_prices)
    })

    output$note <- renderUI({
      req(currency() != "local")
      missing_text <- generate_missing_rates_text(labels = summary()$label, converted = converted()$label)
      if (!is.null(missing_text)) helpText(missing_text)
    })

    output$plot <- plotly::renderPlotly(
      plot_performance(summary = converted(), indices = indices, period = period(), mode = dark_mode(), currency = currency())
    )

    output$csv <- generate_csv_download(
      data = reactive(compute_performance(summary = converted(), indices = indices, period = period(), currency = currency())),
      stem = function() paste0("performance-", period(), if (currency() != "local") paste0("-", tolower(currency())))
    )
  })
  return(result)
}
