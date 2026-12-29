##########################################################################################
# DRAWDOWNS TAB: UI
##########################################################################################
#' @title Build the Drawdowns tab
#' @description Builds cards that say how far the index selected in the
#' Timeseries tab is below its all-time high, a choice of the smallest fall to
#' list, a download button, the drawdown chart and the table of the falls.
#' @details The two cards say in words how far the index is below its
#' all-time high and how that compares with its earlier falls. The download
#' button saves the falls as CSV.
#' @param id module namespace id
#' @return `tagList` of Shiny UI elements
#' @import shiny
#' @importFrom plotly plotlyOutput
#' @importFrom shinycssloaders withSpinner
#' @importFrom DT DTOutput
#' @keywords internal
#' @examples
#' shiny::fluidPage(golemstockindices:::mod_drawdowns_ui(id = "drawdowns"))
mod_drawdowns_ui <- function(id) {
  ns <- NS(id)
  page <- tagList(
    # the cards and the chart fill the window, as in the Volatility tab, and the table follows
    div(
      class = "fill-page two-panels",
      div(
        class = "d-flex flex-wrap align-items-center gap-3 inline-controls",
        helpText("Index selected in the Timeseries tab"),
        div(
          class = "d-flex align-items-center gap-2",
          tags$label(`for` = ns("min_depth"), class = "form-label mb-0", "Falls of"),
          selectInput(ns("min_depth"), NULL,
            choices = c("10% or more" = 10, "20% or more" = 20, "30% or more" = 30, "40% or more" = 40, "50% or more" = 50),
            selected = 20, selectize = FALSE, width = "9rem"
          )
        ),
        downloadButton(ns("csv"), "CSV", class = "btn-sm")
      ),
      # uiOutput(ns("summary")),
      shinycssloaders::withSpinner(
        plotly::plotlyOutput(ns("plot"), width = "100%", height = "100%")
      )
    ),
    div(class = "mt-3 mb-4", DT::DTOutput(ns("table"))),
    div(class = "mt-3 mb-4", uiOutput(ns("summary")))
  )
  return(page)
}
##########################################################################################
# RUN THE DRAWDOWNS TAB SERVER
##########################################################################################
#' @title Run the Drawdowns tab server
#' @description Analyzes the falls of the index selected in the Timeseries
#' tab from its all-time high with [compute_drawdown_analysis()], and shows them in
#' words, as a chart and as a table.
#' @details The CSV file is named like `s-p-500-drawdowns-2026-11-06.csv` and
#' holds [compute_drawdown_falls()]: a row per fall of the chosen size.
#' @param id module namespace id, must match the id used in
#'   [mod_drawdowns_ui()]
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
#'     golemstockindices:::mod_drawdowns_ui(id = "drawdowns")
#'   ),
#'   server = function(input, output, session) {
#'     golemstockindices:::mod_drawdowns_server(
#'       id = "drawdowns", history = shiny::reactive(history),
#'       dark_mode = shiny::reactive("light")
#'     )
#'   }
#' ))
mod_drawdowns_server <- function(id, history, dark_mode) {
  result <- moduleServer(id, function(input, output, session) {
    min_depth <- reactive(if (is.null(input$min_depth)) 20 else as.numeric(input$min_depth))

    analysis <- reactive({
      validate(need(history(), "Data not available for this index"))
      drawdowns <- compute_drawdown_analysis(history = history(), min_depth = min_depth())
      validate(need(drawdowns, "Not enough history: the falls need at least two days of prices"))
      drawdowns
    })

    output$summary <- renderUI({
      analysis_text <- generate_drawdown_text(analysis = analysis())
      bslib::layout_columns(
        col_widths = bslib::breakpoints(sm = 12, lg = 6),
        class = "mt-2",
        summary_card(part = analysis_text$now),
        summary_card(part = analysis_text$history)
      )
    })

    output$plot <- plotly::renderPlotly(plot_drawdowns(analysis = analysis(), mode = dark_mode()))

    output$table <- DT::renderDT(generate_drawdown_table(analysis = analysis()))

    output$csv <- generate_csv_download(
      data = reactive(compute_drawdown_falls(analysis = analysis())),
      stem = reactive(paste0(generate_file_stem(label = analysis()$index), "-drawdowns"))
    )
  })
  return(result)
}
