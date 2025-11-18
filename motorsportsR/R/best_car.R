#' Calculates the best car
#'
#'
#' @description Calculates a simple performance metric and returns the car with the highest score.
#' @param data A data frame of cars (default: raceCars)
#' @return Name of the car with the highest performance score
#' @export
#' @examples
#' best_car()
#'
best_car <- function(data = raceCars) {
  if (!"hp" %in% colnames(data) || !"wt" %in% colnames(data)) {
    stop("Data must have 'hp' and 'wt' columns.")
  }


  score <- data$hp / data$wt
  best_index <- which.max(score)
  rownames(data)[best_index]
}
