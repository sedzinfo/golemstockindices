##########################################################################################
# FILE NAMES
##########################################################################################
#' @title Generate a file name stem from a label
#' @description Generates a stem from a label in lower case, with every run of characters other than letters
#' and digits replaced by a hyphen.
#' @details For example "S&P 500" becomes "s-p-500".
#' @param label character string, such as an index label
#' @return character string that can be used in a file name
#' @keywords internal
#' @examples
#' golemstockindices:::generate_file_stem(label = "S&P 500")
generate_file_stem <- function(label) {
  result <- gsub("^-+|-+$", "", gsub("[^a-z0-9]+", "-", tolower(label)))
  return(result)
}
##########################################################################################
# BUILD A DOWNLOAD HANDLER THAT SAVES A DATA FRAME AS CSV
##########################################################################################
#' @title Build a download handler that saves a data frame as CSV
#' @description Builds the `downloadHandler()` behind the CSV buttons of the app.
#' @details The file is named after `stem` and today's date, such as `overview-2026-11-07.csv`,
#' and written with [utils::write.csv()] without row names. When `data` or `stem` stop with
#' [shiny::req()] or [shiny::validate()], the download fails and the app keeps running.
#' @param data function or reactive returning the data frame to save
#' @param stem start of the file name: a character string, or a function or reactive returning
#'   one
#' @return [shiny::downloadHandler()], to assign to an output
#' @importFrom utils write.csv
#' @keywords internal
#' @examples
#' # in a module server, assign it to an output, with
#' # downloadButton(ns("csv"), "CSV") in its UI
#' handler <- golemstockindices:::generate_csv_download(
#'   data = function() head(mtcars),
#'   stem = "cars"
#' )
#' class(handler)
generate_csv_download <- function(data, stem) {
  result <- downloadHandler(
    filename = function() {
      return(paste0(if (is.function(stem)) stem() else stem, "-", format(Sys.Date()), ".csv"))
    },
    content = function(file) {
      utils::write.csv(data(), file, row.names = FALSE)
    }
  )
  return(result)
}
