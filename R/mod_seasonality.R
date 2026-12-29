##########################################################################################
# SEASONALITY TAB: UI
##########################################################################################
#' @title Build the Seasonality tab
#' @description Builds a choice of the returns to compare, a download button,
#' the seasonality chart and the table of the groups for the index selected in
#' the Timeseries tab.
#' @details The choice is days by day of the week, weeks by week of the year,
#' months by month or years by year of the US presidential cycle, or a
#' calendar effect against the rest: the turn of the month, the days before a
#' holiday, the Santa rally or Sell in May. The download button saves the
#' numbers as CSV. Under the table, two cards name the best and the worst
#' group and say whether the differences could be chance.
#' @param id module namespace id
#' @return `tagList` of Shiny UI elements
#' @import shiny
#' @importFrom plotly plotlyOutput
#' @importFrom shinycssloaders withSpinner
#' @importFrom DT DTOutput
#' @keywords internal
#' @examples
#' shiny::fluidPage(golemstockindices:::mod_seasonality_ui(id = "seasonality"))
mod_seasonality_ui <- function(id) {
  ns <- NS(id)
  page <- tagList(
    # the chart fills the window, as in the Volatility tab, and the table and the cards follow
    div(
      class = "fill-page two-panels",
      div(
        class = "d-flex flex-wrap align-items-center gap-3 inline-controls",
        helpText("Index selected in the Timeseries tab"),
        div(
          class = "d-flex align-items-center gap-2",
          tags$label(`for` = ns("period"), class = "form-label mb-0", "Returns of"),
          selectInput(ns("period"), NULL,
            choices = list(
              "Grouped" = c(
                "days, by day of the week" = "day",
                "weeks, by week of the year" = "week",
                "months, by month" = "month",
                "years, by presidential cycle" = "year"
              ),
              "Calendar effects" = c(
                "days, turn of the month" = "turn",
                "days, before a holiday" = "holiday",
                "days, Santa rally" = "santa",
                "half-years, Sell in May" = "half"
              )
            ),
            selected = "month", selectize = FALSE, width = "17rem"
          )
        ),
        downloadButton(ns("csv"), "CSV", class = "btn-sm")
      ),
      shinycssloaders::withSpinner(
        plotly::plotlyOutput(ns("plot"), width = "100%", height = "100%")
      )
    ),
    div(class = "mt-3", DT::DTOutput(ns("table"))),
    div(class = "mt-3 mb-4", uiOutput(ns("summary")))
  )
  return(page)
}
##########################################################################################
# RUN THE SEASONALITY TAB SERVER
##########################################################################################
#' @title Run the Seasonality tab server
#' @description Analyzes the returns of the index selected in the Timeseries
#' tab with [compute_seasonality_analysis()], and shows them in words, as a chart and
#' as a table.
#' @details The returns are grouped by day of the week, week of the year,
#' month or year of the US presidential cycle, or by a calendar effect. The CSV
#' file is named like `s-p-500-seasonality-month-2026-11-07.csv` and holds
#' [compute_seasonality_groups()]: a row per group.
#' @param id module namespace id, must match the id used in
#'   [mod_seasonality_ui()]
#' @param history reactive returning the price history of the selected index,
#'   from [mod_timeseries_server()]
#' @param dark_mode reactive returning `"light"` or `"dark"`, the mode of the
#'   app
#' @return nothing, called for registering the module server
#' @import shiny
#' @importFrom plotly renderPlotly
#' @importFrom DT renderDT
#' @importFrom bslib layout_columns breakpoints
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
#'     golemstockindices:::mod_seasonality_ui(id = "seasonality")
#'   ),
#'   server = function(input, output, session) {
#'     golemstockindices:::mod_seasonality_server(
#'       id = "seasonality", history = shiny::reactive(history),
#'       dark_mode = shiny::reactive("light")
#'     )
#'   }
#' ))
mod_seasonality_server <- function(id, history, dark_mode) {
  result <- moduleServer(id, function(input, output, session) {
    period <- reactive(if (is.null(input$period)) "month" else input$period)

    analysis <- reactive({
      validate(need(history(), "Data not available for this index"))
      seasonality <- compute_seasonality_analysis(history = history(), period = period())
      units <- seasonality_periods[[period()]]$units
      validate(need(seasonality, paste0("Not enough history: the returns need at least two complete ", units, " in a row")))
      seasonality
    })

    output$summary <- renderUI({
      analysis_text <- generate_seasonality_text(analysis = analysis())
      bslib::layout_columns(
        col_widths = bslib::breakpoints(sm = 12, lg = 6),
        class = "mt-2",
        summary_card(part = analysis_text$groups),
        summary_card(part = analysis_text$chance)
      )
    })

    output$plot <- plotly::renderPlotly(plot_seasonality(analysis = analysis(), mode = dark_mode()))

    output$table <- DT::renderDT(generate_seasonality_table(analysis = analysis()))

    output$csv <- generate_csv_download(
      data = reactive(compute_seasonality_groups(analysis = analysis())),
      stem = reactive(paste0(generate_file_stem(label = analysis()$index), "-seasonality-", analysis()$period))
    )
  })
  return(result)
}
