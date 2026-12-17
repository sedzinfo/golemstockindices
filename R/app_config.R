##########################################################################################
# Application settings
##########################################################################################
#' @title Get the path to a file installed with the package
#' @description Gets the path of a file or folder installed with the package.
#' @param ... character vectors with the subdirectories and file name, as in
#'   [system.file()].
#' @return character string: the full path, or `""` when the file does not
#'   exist.
#' @noRd
#' @examples
#' golemstockindices:::app_sys("app/www")
app_sys <- function(...) {
  return(system.file(..., package = "golemstockindices"))
}
