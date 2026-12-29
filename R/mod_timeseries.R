##########################################################################################
# TIMESERIES TAB
##########################################################################################
#' @title Generate the index choices by region
#' @description Generates the labels of the indices grouped by region for a picker.
#' @param indices data frame of indices from [get_indices()]
#' @return named list of index labels, one element per region, for the
#'   `choices` of [shiny::selectInput()].
#' @keywords internal
#' @examples
#' golemstockindices:::generate_index_choices(indices = get_indices())
generate_index_choices <- function(indices) {
  choices <- split(indices$label, factor(indices$region, levels = unique(indices$region)))
  return(choices)
}
##########################################################################################
# TIMESERIES TAB: UI
##########################################################################################
#' @title Build the Timeseries tab
#' @description Builds an index picker, boxes that add the Bollinger bands and
#' the RSI, a download button and a candlestick chart of the daily prices of
#' the index.
#' @details The download button saves the daily prices of the index as CSV.
#' The trading volume is under the candlesticks.
#' @param id module namespace id
#' @param indices data frame of indices from [get_indices()], whose labels
#'   fill the picker.
#' @return `tagList` of Shiny UI elements
#' @import shiny
#' @importFrom plotly plotlyOutput
#' @importFrom shinycssloaders withSpinner
#' @keywords internal
#' @examples
#' shiny::fluidPage(golemstockindices:::mod_timeseries_ui(
#'   id = "timeseries",
#'   indices = get_indices()
#' ))
mod_timeseries_ui <- function(id, indices) {
  ns <- NS(id)
  page <- tagList(
    div(
      class = "d-flex flex-wrap align-items-end gap-3",
      selectInput(ns("index"), label = "Index", choices = generate_index_choices(indices = indices), selectize = FALSE, width = "14rem"),
      checkboxGroupInput(ns("indicators"),
        label = "Indicators", inline = TRUE,
        choices = c("Bollinger bands" = "bollinger", "RSI" = "rsi")
      ),
      div(class = "mb-3 csv-beside-inputs", downloadButton(ns("csv"), "CSV", class = "btn-sm"))
    ),
    shinycssloaders::withSpinner(
      # the rest of the window below the controls, with a minimum in styles.css
      plotly::plotlyOutput(ns("plot"), width = "100%", height = "calc(100vh - 170px)")
    )
  )
  return(page)
}
##########################################################################################
# RUN THE TIMESERIES TAB SERVER
##########################################################################################
#' @title Run the Timeseries tab server
#' @description Gets the whole price history of the selected index and renders
#' its candlestick chart, with the Bollinger bands and the RSI when their
#' boxes are ticked.
#' @details The CSV file is named like `s-p-500-history-2026-11-07.csv` and
#' has the columns `date`, `label`, `open`, `high`, `low`, `close` and
#' `volume`.
#' @param id module namespace id, must match the id used in
#'   [mod_timeseries_ui()]
#' @param indices data frame of indices from [get_indices()]
#' @param dark_mode reactive returning `"light"` or `"dark"`, the mode of the
#'   app
#' @return reactive returning the price history of the selected index, from
#'   [get_history()], which the Returns calendar, Seasonality, Volatility and
#'   Drawdowns tabs reuse
#' @import shiny
#' @importFrom plotly renderPlotly
#' @keywords internal
#' @examplesIf interactive()
#' indices <- get_indices()
#' shiny::runApp(shiny::shinyApp(
#'   ui = bslib::page_fluid(golemstockindices:::mod_timeseries_ui(
#'     id = "timeseries",
#'     indices = indices
#'   )),
#'   server = function(input, output, session) {
#'     history <- golemstockindices:::mod_timeseries_server(
#'       id = "timeseries",
#'       indices = indices,
#'       dark_mode = shiny::reactive("light")
#'     )
#'   }
#' ))
mod_timeseries_server <- function(id, indices, dark_mode) {
  result <- moduleServer(id, function(input, output, session) {
    # downloads live in reactives, so toggling dark mode re-draws without re-downloading;
    # the whole history, which starts in 1927 for the S&P 500
    history <- reactive(get_history(labels = input$index, start_date = as.Date("1900-01-01"), indices = indices))

    output$plot <- plotly::renderPlotly({
      validate(need(history(), "Data not available for this index"))
      plot_timeseries(
        history = history(), mode = dark_mode(),
        bollinger = "bollinger" %in% input$indicators, show_rsi = "rsi" %in% input$indicators
      )
    })

    output$csv <- generate_csv_download(
      data = reactive({
        req(history())
        data.frame(date = history()$timestamp, history()[c("label", "open", "high", "low", "close", "volume")])
      }),
      stem = reactive({
        req(history())
        paste0(generate_file_stem(label = unique(history()$label)), "-history")
      })
    )

    return(history)
  })
  return(result)
}
