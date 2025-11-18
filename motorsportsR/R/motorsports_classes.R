#' Create a raceCar object
#'
#' @description Makes a simple S3 object representing a race car
#' @param name Name of the car
#' @param hp Horsepower
#' @param wt Weight
#' @param qsec Acceleration (quarter mile time)
#' @return A raceCar object
#' @export
#' @examples
#' mycar <- motorsports_classes("Ferrari F8", 710, 3.0, 10.2)
#' print(mycar)
motorsports_classes <- function(name, hp, wt, qsec) {
  if (!is.character(name)) stop("Name must be a character string")
  if (!is.numeric(c(hp, wt, qsec))) stop("hp, wt, and qsec must be numeric")

  structure(
    list(
      name = name,
      hp = hp,
      wt = wt,
      qsec = qsec
    ),
    class = "raceCar"
  )
}

#' Print method for raceCar objects
#'
#' @param x A raceCar object
#' @param ... Additional arguments
#' @exportS3Method print raceCar
print.raceCar <- function(x, ...) {
  cat("RaceCar object:\n")
  cat("Name:", x$name, "\n")
  cat("Horsepower:", x$hp, "\n")
  cat("Weight:", x$wt, "\n")
  cat("Quarter mile:", x$qsec, "\n")
}
