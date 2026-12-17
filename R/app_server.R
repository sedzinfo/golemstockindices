##########################################################################################
# SERVER
##########################################################################################
#' @title Build the application server logic
#' @description Wires up the module of each tab.
#' @details The summary and the price histories of every index of the Overview
#' tab are shared with the Performance tab, and the price history of the index
#' picked in the Timeseries tab with the Returns calendar, Seasonality,
#' Volatility and Drawdowns tabs.
#' @param indices data frame of indices from [get_indices()]
#' @return shiny server function, with the usual `input`, `output` and
#'   `session` arguments.
#' @import shiny
#' @noRd
#' @examplesIf interactive()
#' indices <- get_indices()
#' shiny::runApp(shiny::shinyApp(
#'   ui = golemstockindices:::app_ui(indices = indices),
#'   server = golemstockindices:::app_server(indices = indices)
#' ))
app_server <- function(indices) {
  server <- function(input, output, session) {
    dark_mode <- reactive(input$dark_mode)

    overview <- mod_overview_server(id = "overview", indices = indices, dark_mode = dark_mode)
    mod_performance_server(
      id = "performance", summary = overview$summary, history = overview$history,
      indices = indices, dark_mode = dark_mode
    )
    history <- mod_timeseries_server(id = "timeseries", indices = indices, dark_mode = dark_mode)
    mod_compare_server(id = "compare", indices = indices, dark_mode = dark_mode)
    mod_returns_calendar_server(id = "returns_calendar", history = history, dark_mode = dark_mode)
    mod_seasonality_server(id = "seasonality", history = history, dark_mode = dark_mode)
    mod_volatility_server(id = "volatility", history = history, dark_mode = dark_mode)
    mod_drawdowns_server(id = "drawdowns", history = history, dark_mode = dark_mode)
    mod_about_server(id = "about", dark_mode = dark_mode)

    output$keep_alive <- renderText({
      req(input$count)
      paste("keep alive", input$count)
    })
  }
  return(server)
}
