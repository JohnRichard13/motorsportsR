#' Plotting the visual vs hp
#'
#'
#' @description Visualizes horsepower vs acceleration using ggplot2
#' @param data Dataset to plot (default: raceCars)
#' @return ggplot object
#' @export
#' @examples
#' plot_performance()
plot_performance <- function(data = raceCars) {
  if (!requireNamespace("ggplot2", quietly = TRUE)) {
    stop("You need ggplot2 to use this function.")
  }


  ggplot2::ggplot(data, ggplot2::aes(x = hp, y = qsec)) +
    ggplot2::geom_point() +
    ggplot2::labs(
      title = "Race Car Performance: Horsepower vs Acceleration",
      x = "Horsepower",
      y = "Acceleration (qsec)"
      )
}
