#' Calculates efficiency of every car
#'
#'
#' @description Computes a simple performance efficiency score for each car, combining horsepower, weight, and acceleration time.
#'
#' @param data A data frame of car(default: raceCars)
#' @return A numeric vector of efficiency scores, one per car
#' @export
#'
#'
#' @examples
#'  race_efficiency()
race_efficiency <- function(data = raceCars) {

  required_cols <- c("hp", "wt", "qsec")
  if (!all(required_cols %in% colnames(data))) {
    stop("Data must include 'hp', 'wt', and 'qsec' columns.")
  }


  efficiency <- (data$hp / data$wt) / data$qsec


  return(efficiency)
}
