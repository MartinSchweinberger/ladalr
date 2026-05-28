#' Extract keyword-in-context (KWIC) concordances
#'
#' A convenience wrapper around \code{\link[quanteda]{kwic}} that accepts a
#' plain character vector of texts, handles tokenisation internally, and
#' returns a clean tibble ready for display or further analysis. Reduces the
#' repeated three-step pattern (tokenise \eqn{\to} kwic \eqn{\to}
#' as.data.frame) found across LADAL concordancing and text analysis tutorials.
#'
#' Requires \pkg{quanteda} to be installed.
#'
#' @param texts A character vector. Each element is treated as one document.
#'   Pass a single string for single-document concordancing; pass a named
#'   character vector to preserve document names in the output.
#' @param pattern A character string giving the search pattern. By default
#'   treated as a fixed (literal) string. Set \code{valuetype = "regex"} for
#'   regular expression search or \code{valuetype = "glob"} for wildcard
#'   search (e.g. \code{"walk*"}).
#' @param window Integer. Number of context tokens to show on each side of the
#'   keyword. Default is \code{5}.
#' @param valuetype Character. One of \code{"fixed"} (default), \code{"regex"},
#'   or \code{"glob"}. Controls how \code{pattern} is interpreted.
#' @param case_insensitive Logical. If \code{TRUE} (default), the search is
#'   case-insensitive.
#' @param what Character. Tokenisation unit. Either \code{"word"} (default) or
#'   \code{"sentence"}.
#'
#' @return A tibble with the following columns (matching quanteda's kwic output):
#'   \describe{
#'     \item{docname}{Document name.}
#'     \item{from}{Start token position of the keyword.}
#'     \item{to}{End token position of the keyword.}
#'     \item{pre}{Left context (up to \code{window} tokens).}
#'     \item{keyword}{The matched keyword string.}
#'     \item{post}{Right context (up to \code{window} tokens).}
#'     \item{pattern}{The search pattern that produced this match.}
#'   }
#'   Returns an empty tibble with the same columns if no matches are found.
#'
#' @examples
#' \dontrun{
#' # Load the Alice in Wonderland text bundled with ladal
#' data(alice, package = "ladalr")
#'
#' # Simple keyword search
#' ladal_kwic(alice, "rabbit", window = 6)
#'
#' # Regex search for all forms of "walk"
#' ladal_kwic(alice, "walk", valuetype = "glob", pattern = "walk*")
#'
#' # Named corpus (preserves document names in output)
#' corp <- c(doc1 = "The cat sat on the mat.",
#'           doc2 = "The cat chased the rat.")
#' ladal_kwic(corp, "cat")
#' }
#'
#' @export
ladal_kwic <- function(texts,
                        pattern,
                        window           = 5L,
                        valuetype        = c("fixed", "regex", "glob"),
                        case_insensitive = TRUE,
                        what             = c("word", "sentence")) {

  if (!requireNamespace("quanteda", quietly = TRUE)) {
    stop(
      "ladal_kwic() requires the 'quanteda' package.\n",
      "Install it with: install.packages(\"quanteda\")",
      call. = FALSE
    )
  }

  valuetype <- match.arg(valuetype)
  what      <- match.arg(what)

  if (!is.character(texts)) {
    stop("'texts' must be a character vector.", call. = FALSE)
  }

  # Build a quanteda corpus, preserving names as docnames if present
  corp   <- quanteda::corpus(texts)
  toks   <- quanteda::tokens(corp, what = what)

  result <- quanteda::kwic(
    toks,
    pattern          = pattern,
    window           = as.integer(window),
    valuetype        = valuetype,
    case_insensitive = case_insensitive
  )

  # Convert to tibble; return empty tibble with correct columns if no matches
  if (nrow(result) == 0) {
    return(tibble::tibble(
      docname = character(0), from = integer(0), to = integer(0),
      pre     = character(0), keyword = character(0),
      post    = character(0), pattern = character(0)
    ))
  }

  tibble::as_tibble(as.data.frame(result))
}
