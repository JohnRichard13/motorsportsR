#' Classify engines by cylinder count
#'
#' @param data Dataset to classify (default: raceCars)
#' @return A vector of engine classes
#' @export
#' @examples
#' classify_engine()
#'
classify_engine <- function(data = raceCars) {
  if (!"cyl" %in% colnames(data)) {
    stop("Dataset must have a 'cyl' column")
  }

  sapply(data$cyl, function(x) {
    if (x == 4) {
      "Small"
    } else if (x == 6) {
      "Medium"
    } else {
      "Large"
    }
  })
}

