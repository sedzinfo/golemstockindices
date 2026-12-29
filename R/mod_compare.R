##########################################################################################
# COMPARE TAB: UI
##########################################################################################
#' @title Build the Compare tab
#' @description Builds a picker for up to 10 indices, a start date, a
#' currency, an index to show the others relative to, a download button and
#' the chart of the closes normalized to 100.
#' @details The download button saves the normalized closes as CSV. A line
#' above the chart says what the conversion to another currency changed, when
#' it changed something.
#' @param id module namespace id
#' @param indices data frame of indices from [get_indices()], whose labels
#'   fill the picker.
#' @param selected indices selected at start: the S&P 500, the Euro
#'   Stoxx 50 and the Nikkei 225, one for each region.
#' @return `tagList` of Shiny UI elements
#' @import shiny
#' @importFrom plotly plotlyOutput
#' @importFrom shinycssloaders withSpinner
#' @keywords internal
#' @examples
#' shiny::fluidPage(
#'   golemstockindices:::mod_compare_ui(id = "compare", indices = get_indices())
#' )
mod_compare_ui <- function(id, indices, selected = c("S&P 500", "Euro Stoxx 50", "Nikkei 225")) {
  ns <- NS(id)
  page <- tagList(
    div(
      class = "d-flex flex-wrap align-items-end gap-3",
      selectizeInput(ns("indices"),
        label = "Indices",
        choices = generate_index_choices(indices = indices),
        selected = intersect(selected, indices$label),
        multiple = TRUE,
        width = "28rem",
        options = list(maxItems = 10, plugins = list("remove_button"))
      ),
      dateInput(ns("start"), label = "Start date", value = Sys.Date() - 365, max = Sys.Date() - 1),
      selectInput(ns("currency"), label = "Currency", choices = currency_choices, selected = "local", selectize = FALSE, width = "11rem"),
      # filled with the selected indices by the server
      selectInput(ns("base"), label = "Relative to", choices = c("None" = ""), selectize = FALSE, width = "14rem"),
      div(class = "mb-3 csv-beside-inputs", downloadButton(ns("csv"), "CSV", class = "btn-sm"))
    ),
    uiOutput(ns("note")),
    shinycssloaders::withSpinner(
      # the rest of the window below the controls, with a minimum in styles.css
      plotly::plotlyOutput(ns("plot"), width = "100%", height = "calc(100vh - 170px)")
    )
  )
  return(page)
}
##########################################################################################
# RUN THE COMPARE TAB SERVER
##########################################################################################
#' @title Run the Compare tab server
#' @description Gets the price history of the selected indices from the start
#' date, converts it to the currency picked with [convert_prices()] and
#' renders the closes normalized to 100.
#' @details The CSV file is named like `compare-2026-11-07.csv`, or
#' `compare-usd-2026-11-07.csv` in US dollars, with the columns `date`,
#' `label`, `currency`, `close` and `index`. With an index picked under
#' "Relative to", the chart shows the others relative to it with
#' [compute_relative_prices()], and the CSV file, named like
#' `compare-vs-s-p-500-2026-11-07.csv`, adds `base` and `relative`. The
#' download waits until the selection has not changed for 1.5 seconds,
#' instead of starting on every click in the picker. In another currency, a
#' line above the chart says which indices have no exchange rates, and when
#' the rates, which start between 1996 and 2006, make the comparison start
#' later than the prices would.
#' @param id module namespace id, must match the id used in
#'   [mod_compare_ui()]
#' @param indices data frame of indices from [get_indices()]
#' @param dark_mode reactive returning `"light"` or `"dark"`, the mode of the
#'   app
#' @return nothing, called for registering the module server
#' @import shiny
#' @importFrom plotly renderPlotly
#' @keywords internal
#' @examplesIf interactive()
#' indices <- get_indices()
#' shiny::runApp(shiny::shinyApp(
#'   ui = bslib::page_fluid(
#'     golemstockindices:::mod_compare_ui(id = "compare", indices = indices)
#'   ),
#'   server = function(input, output, session) {
#'     golemstockindices:::mod_compare_server(
#'       id = "compare", indices = indices, dark_mode = shiny::reactive("light")
#'     )
#'   }
#' ))
mod_compare_server <- function(id, indices, dark_mode) {
  result <- moduleServer(id, function(input, output, session) {
    selected <- debounce(reactive(input$indices), 1500)
    currency <- reactive(if (is.null(input$currency)) "local" else input$currency)
    history <- reactive({
      req(selected(), input$start)
      get_history(labels = selected(), start_date = input$start, indices = indices)
    })
    converted <- reactive({
      validate(need(history(), "Data not available for the selected indices"))
      converted_prices <- convert_prices(history = history(), to = currency(), indices = indices)
      validate(need(nrow(converted_prices) > 0, "The exchange rates cannot be downloaded right now"))
      converted_prices
    })
    prices <- reactive(compute_normalized_prices(history = converted()))

    # the base can be any selected index; it stays picked while it is selected
    observeEvent(selected(), ignoreNULL = FALSE, {
      kept_base <- if (isTRUE(input$base %in% selected())) input$base else ""
      updateSelectInput(session, "base", choices = c("None" = "", selected()), selected = kept_base)
    })
    base <- reactive({
      picked_base <- input$base
      if (is.null(picked_base) || !nzchar(picked_base) || !picked_base %in% selected()) NULL else picked_base
    })
    relative <- reactive({
      req(base())
      validate(need(base() %in% prices()$label, paste("No prices of", base(), "to compare with")))
      validate(need(length(unique(prices()$label)) >= 2, "Select another index to compare with the base"))
      compute_relative_prices(prices = prices(), base = base())
    })

    output$note <- renderUI({
      req(currency() != "local")
      # the first day every index has a price, before the conversion
      start_prices <- max(tapply(as.numeric(history()$timestamp), history()$label, min))
      comparison_start <- min(prices()$timestamp)
      note_lines <- c(
        generate_missing_rates_text(labels = history()$label, converted = converted()$label),
        if (as.numeric(comparison_start) > start_prices) {
          sprintf("The exchange rates start later than the prices, so the comparison starts on %s.", format_long_date(date = comparison_start))
        }
      )
      if (length(note_lines) > 0) helpText(paste(note_lines, collapse = " "))
    })

    output$plot <- plotly::renderPlotly({
      if (is.null(base())) {
        plot_compare(prices = prices(), mode = dark_mode(), indices = indices, currency = currency())
      } else {
        plot_compare(prices = relative(), mode = dark_mode(), indices = indices, currency = currency(), base = base())
      }
    })

    output$csv <- generate_csv_download(
      data = reactive({
        plot_data <- if (is.null(base())) prices() else relative()
        local_currency <- indices$currency[match(plot_data$label, indices$label)]
        csv_data <- data.frame(
          date = plot_data$timestamp,
          label = plot_data$label,
          # the VIX keeps no currency
          currency = if (currency() == "local") local_currency else ifelse(is.na(local_currency), NA, currency()),
          close = plot_data$close,
          index = if (is.null(base())) plot_data$index else plot_data$index * plot_data$base_index / 100
        )
        if (!is.null(base())) {
          csv_data$base <- plot_data$base
          csv_data$relative <- plot_data$index
        }
        csv_data
      }),
      stem = function() {
        paste0(
          "compare",
          if (currency() != "local") paste0("-", tolower(currency())),
          if (!is.null(base())) paste0("-vs-", generate_file_stem(label = base()))
        )
      }
    )
  })
  return(result)
}
