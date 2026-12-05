#' Shortcuts to Launch the Data Review Application
#'
#' Aliases for [data_review()].
#'
#' @param ... Further arguments passed to [data_review()].
#'
#' @return No return value, called for the side effect of running the
#'   'shiny' application.
#'
#' @examples
#' if (interactive()) {
#'   spec_wiz()
#' }
#'
#' @export
dsr <- function(...) {
  data_review(...)
}

#' @rdname dsr
#' @export
DSR <- function(...) {
  data_review(...)
}

#' @rdname dsr
#' @export
spec_wiz <- function(...) {
  data_review(...)
}
