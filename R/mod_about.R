##########################################################################################
# READ THE TEXT OF THE ABOUT TAB
##########################################################################################
#' @title Read the text of the About tab
#' @description Reads `inst/app/about.md` and fills in how often the data are
#' downloaded again.
#' @details The text follows `history_minutes`.
#' @return the Markdown text, as one string
#' @keywords internal
#' @examples
#' cat(substr(golemstockindices:::get_about_text(), 1, 300))
get_about_text <- function() {
  text <- paste(readLines(app_sys("app/about.md"), encoding = "UTF-8"), collapse = "\n")
  values <- c(history_minutes = history_minutes)
  for (name in names(values)) {
    text <- gsub(paste0("{{", name, "}}"), values[[name]], text, fixed = TRUE)
  }
  return(text)
}
##########################################################################################
# BUILD THE ABOUT TAB
##########################################################################################
#' @title Build the About tab
#' @description Builds what each tab shows and how its numbers are
#' calculated, from [get_about_text()].
#' @details The text holds an example of the linear and log axes of the
#' Compare tab where it marks its place.
#' @param id module namespace id
#' @return `div` of Shiny UI elements
#' @import shiny
#' @importFrom plotly plotlyOutput
#' @keywords internal
#' @examples
#' shiny::fluidPage(golemstockindices:::mod_about_ui(id = "about"))
mod_about_ui <- function(id) {
  ns <- NS(id)
  text <- strsplit(get_about_text(), "<!-- scales example -->", fixed = TRUE)[[1]]
  page <- div(
    class = "about",
    markdown(text[1]),
    plotly::plotlyOutput(ns("example"), width = "100%", height = "340px"),
    if (length(text) > 1) markdown(text[2])
  )
  return(page)
}
##########################################################################################
# ABOUT TAB: SERVER
##########################################################################################
#' @title Run the About tab server
#' @description Draws the example of the linear and log axes in the light or
#' dark mode of the app.
#' @param id module namespace id, must match the id used in
#'   [mod_about_ui()].
#' @param dark_mode reactive returning `"light"` or `"dark"`, the mode of the
#'   app.
#' @return nothing, called for registering the module server
#' @import shiny
#' @importFrom plotly renderPlotly
#' @keywords internal
#' @examples
#' shiny::testServer(
#'   golemstockindices:::mod_about_server,
#'   args = list(dark_mode = shiny::reactiveVal("light")),
#'   session$flushReact()
#' )
mod_about_server <- function(id, dark_mode) {
  moduleServer(id, function(input, output, session) {
    output$example <- plotly::renderPlotly(plot_scales(mode = dark_mode()))
  })
}
