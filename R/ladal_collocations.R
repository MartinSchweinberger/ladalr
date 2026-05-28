#' Compute collocation association measures from co-occurrence counts
#'
#' Given a 2x2 contingency table of co-occurrence counts for a word pair
#' (\eqn{w_1}, \eqn{w_2}), computes all major association measures used in
#' corpus linguistics: PMI, PPMI, G\eqn{^2} (log-likelihood), \eqn{\chi^2},
#' t-score, Dice coefficient, Minimum Sensitivity, \eqn{\Delta P} (both
#' directions), and Gries' AM. Also returns Fisher's exact test p-value and
#' a Bonferroni-corrected significance flag.
#'
#' This function consolidates the long calculation block from the LADAL
#' Collocations tutorial into a single reusable function.
#'
#' @param o11 Integer. Observed frequency of \eqn{w_1} AND \eqn{w_2}
#'   co-occurring (cell a in the contingency table).
#' @param o12 Integer. Observed frequency of \eqn{w_1} WITHOUT \eqn{w_2}
#'   (cell b).
#' @param o21 Integer. Observed frequency of \eqn{w_2} WITHOUT \eqn{w_1}
#'   (cell c).
#' @param o22 Integer. Observed frequency of NEITHER \eqn{w_1} NOR \eqn{w_2}
#'   (cell d).
#' @param n_comparisons Integer. Total number of word pairs being tested,
#'   used for Bonferroni correction. Default is \code{1L} (no correction).
#'   Pass the total number of pairs in your analysis when testing multiple
#'   collocates simultaneously.
#'
#' @return A tibble with one row per association measure and the following
#'   columns:
#'   \describe{
#'     \item{measure}{Name of the association measure.}
#'     \item{value}{Numeric value of the measure.}
#'   }
#'   Additional columns returned at the top of the tibble:
#'   \describe{
#'     \item{O11, O12, O21, O22}{Observed frequencies.}
#'     \item{E11, E12, E21, E22}{Expected frequencies under independence.}
#'     \item{R1, R2, C1, C2, N}{Marginal totals and corpus size.}
#'     \item{fisher_p}{P-value from Fisher's exact test.}
#'     \item{bonferroni_sig}{Logical. \code{TRUE} if significant after
#'       Bonferroni correction at \eqn{\alpha = 0.05}.}
#'   }
#'
#' @examples
#' # "Merry Christmas" in a hypothetical corpus of 1,000,000 word pairs:
#' # merry + christmas:   15 times
#' # merry without christmas: 20 times
#' # christmas without merry: 25 times
#' # neither: 999,940 times
#' ladal_collocations(o11 = 15, o12 = 20, o21 = 25, o22 = 999940)
#'
#' @export
ladal_collocations <- function(o11,
                                o12,
                                o21,
                                o22,
                                n_comparisons = 1L) {

  # Input validation
  counts <- c(o11 = o11, o12 = o12, o21 = o21, o22 = o22)
  if (any(!is.numeric(counts)) || any(counts < 0)) {
    stop("o11, o12, o21, o22 must all be non-negative numbers.", call. = FALSE)
  }

  # ── Contingency table components ──────────────────────────────────────────
  R1 <- o11 + o12   # row 1 total (w1 present)
  R2 <- o21 + o22   # row 2 total (w1 absent)
  C1 <- o11 + o21   # col 1 total (w2 present)
  C2 <- o12 + o22   # col 2 total (w2 absent)
  N  <- R1 + R2     # corpus size

  # Expected frequencies under independence
  e11 <- (R1 * C1) / N
  e12 <- (R1 * C2) / N
  e21 <- (R2 * C1) / N
  e22 <- (R2 * C2) / N

  # ── Helper: safe log (returns 0 when x == 0 to avoid NaN in G2) ──────────
  safe_log <- function(x) ifelse(x == 0, 0, log(x))

  # ── Association measures ──────────────────────────────────────────────────

  # PMI — Pointwise Mutual Information
  pmi  <- log2((o11 / N) / ((R1 / N) * (C1 / N)))

  # PPMI — Positive PMI (floor at 0)
  ppmi <- max(0, pmi)

  # G² — Log-Likelihood Ratio
  g2 <- 2 * (
    o11 * safe_log(o11 / e11) +
    o12 * safe_log(o12 / e12) +
    o21 * safe_log(o21 / e21) +
    o22 * safe_log(o22 / e22)
  )

  # Chi-square
  chi2 <- sum((c(o11, o12, o21, o22) - c(e11, e12, e21, e22))^2 /
                c(e11, e12, e21, e22))

  # t-score
  tscore <- (o11 - e11) / sqrt(o11)

  # Dice coefficient
  dice <- (2 * o11) / (R1 + C1)

  # Minimum Sensitivity
  ms <- min(o11 / C1, o11 / R1)

  # Phi coefficient (effect size for chi-square)
  phi <- sqrt(chi2 / N)

  # Delta P — directional conditional probability differences
  dp1 <- (o11 / C1) - (o12 / C2)   # P(w1|w2) - P(w1|not-w2)
  dp2 <- (o11 / R1) - (o21 / R2)   # P(w2|w1) - P(w2|not-w1)

  # Gries' AM — frequency-independent, asymmetry-aware
  # AM = mean(dp1, dp2) normalised to [0,1]
  gries_am <- (abs(dp1) + abs(dp2)) / 2

  # ── Fisher's exact test ───────────────────────────────────────────────────
  contingency_matrix <- matrix(
    c(o11, o12, o21, o22),
    nrow = 2, byrow = TRUE
  )
  fisher_result <- stats::fisher.test(contingency_matrix, alternative = "greater")
  fisher_p      <- fisher_result$p.value

  # Bonferroni correction
  alpha_corrected <- 0.05 / max(1L, as.integer(n_comparisons))
  bonferroni_sig  <- fisher_p < alpha_corrected

  # ── Assemble output tibble ────────────────────────────────────────────────
  tibble::tibble(
    # Raw counts
    O11 = o11, O12 = o12, O21 = o21, O22 = o22,
    # Marginals
    R1 = R1, R2 = R2, C1 = C1, C2 = C2, N = N,
    # Expected
    E11 = round(e11, 4), E12 = round(e12, 4),
    E21 = round(e21, 4), E22 = round(e22, 4),
    # Significance
    fisher_p       = round(fisher_p, 6),
    bonferroni_sig = bonferroni_sig,
    # Association measures
    PMI       = round(pmi,      4),
    PPMI      = round(ppmi,     4),
    G2        = round(g2,       4),
    Chi2      = round(chi2,     4),
    t_score   = round(tscore,   4),
    Dice      = round(dice,     4),
    MS        = round(ms,       4),
    Phi       = round(phi,      4),
    DeltaP_12 = round(dp1,      4),
    DeltaP_21 = round(dp2,      4),
    Gries_AM  = round(gries_am, 4)
  )
}


#' Compute association measures for all collocates of a node word
#'
#' Applies \code{\link{ladal_collocations}} across an entire co-occurrence
#' matrix, computing all association measures for every collocate of a given
#' node word. Returns a tidy data frame sorted by a chosen measure, ready for
#' display or further filtering.
#'
#' @param cooc_matrix A symmetric numeric matrix of raw co-occurrence counts,
#'   with word types as row and column names. Typically produced by
#'   \code{quanteda::fcm()} converted to a base matrix via \code{as.matrix()}.
#' @param node Character. The node word whose collocates are to be analysed.
#'   Must be a row/column name in \code{cooc_matrix}.
#' @param min_freq Integer. Minimum co-occurrence count (O11) for a collocate
#'   to be included in the output. Default is \code{5L}.
#' @param sort_by Character. Name of the association measure column to sort by.
#'   Default is \code{"Gries_AM"}. Must be one of: \code{"PMI"},
#'   \code{"PPMI"}, \code{"G2"}, \code{"Chi2"}, \code{"t_score"},
#'   \code{"Dice"}, \code{"MS"}, \code{"Phi"}, \code{"DeltaP_12"},
#'   \code{"DeltaP_21"}, \code{"Gries_AM"}.
#' @param n_top Integer or \code{NULL}. If not \code{NULL}, returns only the
#'   top \code{n_top} collocates after sorting. Default is \code{NULL}.
#'
#' @return A tibble with one row per collocate, containing all association
#'   measure columns from \code{\link{ladal_collocations}} plus a \code{word}
#'   column giving the collocate form.
#'
#' @examples
#' \dontrun{
#' library(quanteda)
#' data(alice, package = "ladalr")
#' toks <- tokens(corpus(alice), remove_punct = TRUE) |>
#'           tokens_tolower()
#' fcm_mat <- as.matrix(fcm(toks, context = "window", window = 5))
#'
#' # Top 20 collocates of "alice" by Gries' AM
#' ladal_collocates(fcm_mat, node = "alice", min_freq = 3, n_top = 20)
#' }
#'
#' @export
ladal_collocates <- function(cooc_matrix,
                              node,
                              min_freq = 5L,
                              sort_by  = "Gries_AM",
                              n_top    = NULL) {

  valid_measures <- c("PMI", "PPMI", "G2", "Chi2", "t_score",
                      "Dice", "MS", "Phi", "DeltaP_12", "DeltaP_21",
                      "Gries_AM")

  if (!node %in% rownames(cooc_matrix)) {
    stop("'", node, "' not found in cooc_matrix row names.", call. = FALSE)
  }
  if (!sort_by %in% valid_measures) {
    stop("'sort_by' must be one of: ",
         paste(valid_measures, collapse = ", "), call. = FALSE)
  }

  N      <- sum(cooc_matrix)
  node_freq <- sum(cooc_matrix[node, ])

  collocates <- colnames(cooc_matrix)
  collocates <- collocates[collocates != node]

  results <- purrr::map_dfr(collocates, function(w) {
    o11 <- cooc_matrix[node, w]
    if (o11 < min_freq) return(NULL)

    o12 <- node_freq   - o11
    o21 <- sum(cooc_matrix[w, ]) - o11
    o22 <- N - o11 - o12 - o21

    if (o22 < 0) return(NULL)

    row <- ladal_collocations(
      o11 = o11, o12 = o12, o21 = o21, o22 = o22,
      n_comparisons = length(collocates)
    )
    tibble::add_column(row, word = w, .before = 1)
  })

  if (is.null(results) || nrow(results) == 0) {
    message("No collocates found for '", node,
            "' with min_freq >= ", min_freq)
    return(tibble::tibble())
  }

  # Sort
  results <- results[order(results[[sort_by]], decreasing = TRUE), ]

  # Top n
  if (!is.null(n_top)) results <- utils::head(results, as.integer(n_top))

  results
}
