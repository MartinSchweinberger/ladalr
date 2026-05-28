#' Compute a word frequency table from a character vector
#'
#' Takes a character vector of texts (one element per document or per line),
#' tokenises it into individual words, counts frequencies, and returns a tidy
#' data frame sorted from most to least frequent. Optionally removes stopwords
#' and applies a minimum frequency filter.
#'
#' This function wraps the pattern used repeatedly across LADAL text analytics
#' tutorials for producing quick frequency overviews of corpus data.
#'
#' @param texts A character vector. Each element is treated as one unit of text
#'   (e.g. one document, one paragraph, or one line). Multiple elements are
#'   concatenated before tokenisation.
#' @param remove_stopwords Logical. If \code{TRUE}, English stopwords from
#'   \code{quanteda::stopwords("en")} are removed before counting. Requires
#'   \pkg{quanteda} to be installed. Default is \code{FALSE}.
#' @param min_freq Integer. Minimum frequency threshold. Words appearing fewer
#'   than \code{min_freq} times are dropped from the output. Default is
#'   \code{1L} (keep everything).
#' @param lowercase Logical. If \code{TRUE} (default), all tokens are
#'   lowercased before counting so that "The" and "the" are counted together.
#' @param n Integer or \code{NULL}. If not \code{NULL}, returns only the top
#'   \code{n} most frequent words. Default is \code{NULL} (return all).
#'
#' @return A tibble with two columns:
#'   \describe{
#'     \item{word}{Character. The token (word form).}
#'     \item{frequency}{Integer. Number of times the token appears.}
#'   }
#'   Sorted in descending order of frequency.
#'
#' @examples
#' texts <- c(
#'   "The cat sat on the mat.",
#'   "The cat ate the rat.",
#'   "A rat sat on a mat."
#' )
#'
#' # Basic frequency table
#' ladal_freq(texts)
#'
#' # Top 5 words, lowercased
#' ladal_freq(texts, n = 5)
#'
#' # Remove common English stopwords
#' \dontrun{
#' ladal_freq(texts, remove_stopwords = TRUE)
#' }
#'
#' @export
ladal_freq <- function(texts,
                        remove_stopwords = FALSE,
                        min_freq         = 1L,
                        lowercase        = TRUE,
                        n                = NULL) {

  if (!is.character(texts)) {
    stop("'texts' must be a character vector.", call. = FALSE)
  }
  if (length(texts) == 0 || all(is.na(texts))) {
    return(tibble::tibble(word = character(0), frequency = integer(0)))
  }

  # Collapse all text elements, then tokenise on non-word characters
  combined <- paste(texts[!is.na(texts)], collapse = " ")
  if (lowercase) combined <- tolower(combined)

  tokens <- unlist(strsplit(combined, "[^a-zA-Z']+"))
  tokens <- tokens[nchar(tokens) > 0]

  # Optionally remove stopwords
  if (remove_stopwords) {
    if (!requireNamespace("quanteda", quietly = TRUE)) {
      stop(
        "remove_stopwords = TRUE requires the 'quanteda' package.\n",
        "Install it with: install.packages(\"quanteda\")",
        call. = FALSE
      )
    }
    sw     <- quanteda::stopwords("en")
    tokens <- tokens[!tokens %in% sw]
  }

  # Count and sort
  freq_table <- sort(table(tokens), decreasing = TRUE)
  result <- tibble::tibble(
    word      = names(freq_table),
    frequency = as.integer(freq_table)
  )

  # Apply minimum frequency filter
  result <- result[result$frequency >= min_freq, ]

  # Apply top-n filter
  if (!is.null(n)) {
    n      <- as.integer(n)
    result <- utils::head(result, n)
  }

  result
}
