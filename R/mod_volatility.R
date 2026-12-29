##########################################################################################
# VOLATILITY TAB: UI
##########################################################################################
#' @title Build the Volatility tab
#' @description Builds a choice of the days of the volatility window and of
#' the recent move, a download button, the volatility chart and three cards
#' for the index selected in the Timeseries tab.
#' @details The download button saves the daily data behind the chart as CSV.
#' The cards under the chart say in words whether the volatility of the
#' window and the recent move are normal, and what the next days may bring.
#' @param id module namespace id
#' @return `tagList` of Shiny UI elements
#' @import shiny
#' @importFrom plotly plotlyOutput
#' @importFrom shinycssloaders withSpinner
#' @keywords internal
#' @examples
#' shiny::fluidPage(golemstockindices:::mod_volatility_ui(id = "volatility"))
mod_volatility_ui <- function(id) {
  ns <- NS(id)
  # a column that fills the window: the controls take the height of their text and the chart
  # the rest, see styles.css; the cards follow below it
  page <- tagList(
    div(
      class = "fill-page",
      div(
        class = "d-flex flex-wrap align-items-center gap-3 inline-controls",
        helpText("Index selected in the Timeseries tab"),
        div(
          class = "d-flex align-items-center gap-2",
          tags$label(`for` = ns("month_days"), class = "form-label mb-0", "Volatility over"),
          selectInput(ns("month_days"), NULL,
            choices = c("1 week" = 5, "2 weeks" = 10, "1 month" = 21, "2 months" = 42, "3 months" = 63),
            selected = 21, selectize = FALSE, width = "8rem"
          )
        ),
        div(
          class = "d-flex align-items-center gap-2",
          tags$label(`for` = ns("recent_days"), class = "form-label mb-0", "Recent move"),
          selectInput(ns("recent_days"), NULL,
            choices = c("1 day" = 1, "2 days" = 2, "3 days" = 3, "1 week" = 5),
            selected = 2, selectize = FALSE, width = "8rem"
          )
        ),
        downloadButton(ns("csv"), "CSV", class = "btn-sm")
      ),
      shinycssloaders::withSpinner(
        plotly::plotlyOutput(ns("plot"), width = "100%", height = "100%")
      )
    ),
    div(class = "mt-3 mb-4", uiOutput(ns("summary")))
  )
  return(page)
}
##########################################################################################
# RUN THE VOLATILITY TAB SERVER
##########################################################################################
#' @title Run the Volatility tab server
#' @description Analyzes the price history of the index selected in the
#' Timeseries tab with [compute_volatility_analysis()], and shows it in words and as a
#' chart.
#' @details The days of the volatility window and of the recent move are
#' chosen above the cards. The CSV file is named like
#' `s-p-500-volatility-2026-11-06.csv` and holds [compute_volatility_daily()]: a row per
#' day, the days of the forecast included.
#' @param id module namespace id, must match the id used in
#'   [mod_volatility_ui()]
#' @param history reactive returning the price history of the selected index,
#'   from [mod_timeseries_server()]
#' @param dark_mode reactive returning `"light"` or `"dark"`, the mode of the
#'   app
#' @return nothing, called for registering the module server
#' @import shiny
#' @importFrom plotly renderPlotly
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
#'     golemstockindices:::mod_volatility_ui(id = "volatility")
#'   ),
#'   server = function(input, output, session) {
#'     golemstockindices:::mod_volatility_server(
#'       id = "volatility", history = shiny::reactive(history),
#'       dark_mode = shiny::reactive("light")
#'     )
#'   }
#' ))
mod_volatility_server <- function(id, history, dark_mode) {
  result <- moduleServer(id, function(input, output, session) {
    month_days <- reactive(if (is.null(input$month_days)) 21 else as.numeric(input$month_days))
    recent_days <- reactive(if (is.null(input$recent_days)) 2 else as.numeric(input$recent_days))

    analysis <- reactive({
      validate(need(history(), "Data not available for this index"))
      volatility <- compute_volatility_analysis(history = history(), month_days = month_days(), recent_days = recent_days())
      validate(need(volatility, "Not enough history for the volatility analysis: it needs more than a year of prices that move"))
      volatility
    })

    output$summary <- renderUI({
      analysis_text <- generate_volatility_text(analysis = analysis())
      bslib::layout_columns(
        col_widths = bslib::breakpoints(sm = 12, lg = 6, xl = 4),
        class = "mt-2",
        summary_card(part = analysis_text$month),
        summary_card(part = analysis_text$recent),
        summary_card(part = analysis_text$forecast)
      )
    })

    output$plot <- plotly::renderPlotly(plot_volatility(analysis = analysis(), mode = dark_mode()))

    output$csv <- generate_csv_download(
      data = reactive(compute_volatility_daily(analysis = analysis())),
      stem = reactive(paste0(generate_file_stem(label = analysis()$index), "-volatility"))
    )
  })
  return(result)
}
