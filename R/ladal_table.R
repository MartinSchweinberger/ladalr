#' Display a data frame as a formatted LADAL table
#'
#' Produces a consistently styled flextable table that matches the
#' standard display format used across all LADAL tutorials: zebra striping,
#' centred text, 12pt font, outer border, and automatic column width fitting.
#' Replaces the eight-line flextable chain that was previously
#' copy-pasted into every tutorial.
#'
#' @param data A data frame or tibble to display. Will be coerced to a plain
#'   data frame before passing to \code{\link[flextable]{flextable}}.
#' @param caption A character string used as the table caption. Defaults to
#'   \code{""} (no caption). Pass a descriptive string for publication output,
#'   e.g. \code{caption = "Top 20 most frequent words."}.
#' @param width Numeric between 0 and 1. Proportion of the available page width
#'   the table should occupy. Default is \code{0.95} (95 percent of page width).
#' @param fontsize Integer. Font size for both the body and the header row.
#'   Default is \code{12}.
#' @param ... Additional arguments passed to
#'   \code{\link[flextable]{set_table_properties}}. Rarely needed.
#'
#' @return A \code{flextable} object, printed automatically when called at the
#'   top level of a code chunk.
#'
#' @examples
#' \dontrun{
#' ladal_table(head(iris, 10), caption = "First 10 rows of the iris dataset.")
#' ladal_table(mtcars[1:5, 1:4], width = 0.6, caption = "Selected mtcars rows.")
#' }
#'
#' @export
ladal_table <- function(data,
                        caption  = "",
                        width    = 0.95,
                        fontsize = 12L,
                        ...) {

  if (!requireNamespace("flextable", quietly = TRUE)) {
    stop(
      "The 'flextable' package is required but is not installed.\n",
      "Install it with: install.packages(\"flextable\")",
      call. = FALSE
    )
  }

  # Coerce to plain data frame
  data <- as.data.frame(data)

  data |>
    flextable::flextable() |>
    flextable::set_table_properties(width = width, layout = "autofit", ...) |>
    flextable::theme_zebra() |>
    flextable::fontsize(size = fontsize) |>
    flextable::fontsize(size = fontsize, part = "header") |>
    flextable::align_text_col(align = "center") |>
    flextable::set_caption(caption = caption) |>
    flextable::border_outer()
}
