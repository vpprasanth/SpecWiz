#' Launch the Data Review Application
#'
#' Starts the interactive 'shiny' application for dataset specification
#' and data quality review. The upload size limit is raised to 1 GB while
#' the application runs and restored when it stops.
#'
#' @param ... Further arguments passed to [shiny::runApp()], such as
#'   `port` or `launch.browser`.
#'
#' @return No return value, called for the side effect of running the
#'   'shiny' application.
#'
#' @examples
#' if (interactive()) {
#'   data_review()
#' }
#'
#' @export
data_review <- function(...) {
  old <- options(
    shiny.maxRequestSize = 1024 * 1024^2,
    shiny.autoreload = FALSE
  )
  on.exit(options(old), add = TRUE)

  app_dir <- system.file("app", package = "SpecWiz")
  if (app_dir == "") {
    stop("Could not find the application directory. Try reinstalling 'SpecWiz'.")
  }

  shiny::runApp(app_dir, display.mode = "normal", ...)
  invisible(NULL)
}
