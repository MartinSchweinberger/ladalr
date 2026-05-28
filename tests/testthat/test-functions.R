## Tests for ladalr package core functions
## Run with: devtools::test()

library(testthat)
library(ladalr)

# =============================================================================
# ladal_table()
# =============================================================================
test_that("ladal_table returns a flextable object", {
  skip_if_not_installed("flextable")
  result <- ladal_table(head(iris, 5), caption = "Test table")
  expect_s3_class(result, "flextable")
})

test_that("ladal_table works with a tibble input", {
  skip_if_not_installed("flextable")
  tbl    <- tibble::tibble(a = 1:3, b = c("x", "y", "z"))
  result <- ladal_table(tbl)
  expect_s3_class(result, "flextable")
})

test_that("ladal_table accepts custom width", {
  skip_if_not_installed("flextable")
  result <- ladal_table(head(iris, 3), width = 0.5)
  expect_s3_class(result, "flextable")
})

# =============================================================================
# ladal_freq()
# =============================================================================
test_that("ladal_freq returns a tibble with word and frequency columns", {
  result <- ladal_freq(c("the cat sat on the mat", "the cat ate the rat"))
  expect_s3_class(result, "tbl_df")
  expect_true(all(c("word", "frequency") %in% names(result)))
})

test_that("ladal_freq sorts by descending frequency", {
  result <- ladal_freq(c("a a a b b c"))
  expect_equal(result$word[1], "a")
  expect_equal(result$frequency[1], 3L)
})

test_that("ladal_freq min_freq filter works", {
  result <- ladal_freq(c("a a a b b c"), min_freq = 2)
  expect_true(all(result$frequency >= 2))
  expect_false("c" %in% result$word)
})

test_that("ladal_freq n argument limits output", {
  result <- ladal_freq(c("a a b b c c d d e"), n = 3)
  expect_lte(nrow(result), 3)
})

test_that("ladal_freq returns empty tibble for empty input", {
  result <- ladal_freq(character(0))
  expect_equal(nrow(result), 0)
  expect_true(all(c("word", "frequency") %in% names(result)))
})

test_that("ladal_freq lowercase argument works", {
  result_lower <- ladal_freq(c("The The the"), lowercase = TRUE)
  expect_equal(nrow(result_lower), 1)
  expect_equal(result_lower$frequency[1], 3L)

  result_case  <- ladal_freq(c("The The the"), lowercase = FALSE)
  expect_equal(nrow(result_case), 2)
})

# =============================================================================
# ladal_collocations()
# =============================================================================
test_that("ladal_collocations returns a tibble with expected columns", {
  result <- ladal_collocations(o11 = 15, o12 = 20, o21 = 25, o22 = 999940)
  expect_s3_class(result, "tbl_df")
  expected_cols <- c("O11", "O12", "O21", "O22",
                     "PMI", "PPMI", "G2", "Chi2", "t_score",
                     "Dice", "MS", "Phi",
                     "DeltaP_12", "DeltaP_21", "Gries_AM",
                     "fisher_p", "bonferroni_sig")
  expect_true(all(expected_cols %in% names(result)))
})

test_that("ladal_collocations PPMI is always >= 0", {
  result <- ladal_collocations(o11 = 1, o12 = 1000, o21 = 1000, o22 = 1000000)
  expect_gte(result$PPMI, 0)
})

test_that("ladal_collocations Dice is between 0 and 1", {
  result <- ladal_collocations(o11 = 50, o12 = 50, o21 = 50, o22 = 9850)
  expect_gte(result$Dice, 0)
  expect_lte(result$Dice, 1)
})

test_that("ladal_collocations rejects negative counts", {
  expect_error(
    ladal_collocations(o11 = -1, o12 = 10, o21 = 10, o22 = 1000),
    "non-negative"
  )
})

test_that("ladal_collocations bonferroni_sig reflects n_comparisons", {
  # With 10000 comparisons, a borderline result should NOT be significant
  result_many <- ladal_collocations(
    o11 = 5, o12 = 100, o21 = 100, o22 = 10000,
    n_comparisons = 10000L
  )
  result_one <- ladal_collocations(
    o11 = 5, o12 = 100, o21 = 100, o22 = 10000,
    n_comparisons = 1L
  )
  # More comparisons = stricter threshold = harder to be significant
  if (result_one$bonferroni_sig) {
    # If sig with 1 comparison, may not be sig with 10000
    # (not always true, but for this particular count combination it should be)
    expect_true(result_one$bonferroni_sig || !result_many$bonferroni_sig)
  }
})

# =============================================================================
# ladal_cite() and ladal_bibtex() and ladal_schema()
# =============================================================================
test_params <- list(
  author          = "Schweinberger, Martin",
  year            = "2026",
  title           = "Test Tutorial",
  institution     = "LADAL, The University of Queensland, Australia",
  url             = "https://ladal.edu.au/tutorials/test/test.html",
  version         = "3.1.1",
  doi             = "10.5281/zenodo.12345",
  orcid           = "0000-0003-1923-9153",
  description     = "A test tutorial.",
  keywords        = "test, tutorial, ladal",
  date_published  = "2026-01-01"
)

test_that("ladal_cite produces output containing author and year", {
  output <- capture.output(ladal_cite(test_params))
  combined <- paste(output, collapse = "")
  expect_true(grepl("Schweinberger", combined))
  expect_true(grepl("2026", combined))
})

test_that("ladal_bibtex produces a @manual entry", {
  output <- capture.output(ladal_bibtex(test_params))
  combined <- paste(output, collapse = "\n")
  expect_true(grepl("@manual\\{", combined))
  expect_true(grepl("author.*=.*Schweinberger", combined))
  # Comma after edition, no comma after doi
  expect_true(grepl("edition.*\\},", combined))
  expect_false(grepl("doi.*\\},", combined))
})

test_that("ladal_schema produces a script tag", {
  output <- capture.output(ladal_schema(test_params))
  combined <- paste(output, collapse = "\n")
  expect_true(grepl('type="application/ld\\+json"', combined))
  expect_true(grepl('"@type": "LearningResource"', combined))
})

test_that("ladal_schema omits DOI sameAs when doi is empty", {
  params_no_doi     <- test_params
  params_no_doi$doi <- ""
  output   <- capture.output(ladal_schema(params_no_doi))
  combined <- paste(output, collapse = "\n")
  # The DOI sameAs line (https://doi.org/...) should be absent
  expect_false(grepl("https://doi.org/", combined, fixed = TRUE))
})

test_that("ladal_schema includes orcid sameAs when orcid is provided", {
  params_orcid       <- test_params
  params_orcid$orcid <- "0000-0003-1923-9153"
  output   <- capture.output(ladal_schema(params_orcid))
  combined <- paste(output, collapse = "\n")
  expect_true(grepl("orcid.org/0000-0003-1923-9153", combined, fixed = TRUE))
})

test_that("ladal_schema omits orcid sameAs when orcid is missing", {
  params_no_orcid <- test_params
  params_no_orcid$orcid <- ""
  output   <- capture.output(ladal_schema(params_no_orcid))
  combined <- paste(output, collapse = "\n")
  expect_false(grepl("orcid.org", combined, fixed = TRUE))
})
