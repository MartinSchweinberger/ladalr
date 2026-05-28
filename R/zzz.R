# zzz.R
# Package startup: attach core packages and print a welcome message.
# Named zzz.R so it is sourced last during package loading.
#
# CRAN policy: .onAttach must not call library() or require().
# We use requireNamespace() + attachNamespace(), the approved pattern
# for packages that intentionally attach other packages on load.

# @importFrom tags below tell roxygen2 to populate NAMESPACE, which
# satisfies CRAN's "Packages in Depends not imported from" check.

#' @importFrom dplyr mutate
#' @importFrom ggplot2 ggplot
#' @importFrom flextable flextable
#' @importFrom tidyr pivot_longer
#' @importFrom stringr str_detect
#' @importFrom checkdown check_question
#' @importFrom purrr map
#' @importFrom tibble tibble
#' @importFrom readr read_csv
#' @importFrom stats fisher.test
NULL

.onAttach <- function(libname, pkgname) {

  core_pkgs <- c(
    "dplyr", "ggplot2", "flextable", "tidyr", "stringr",
    "checkdown", "purrr", "tibble", "readr"
  )

  loaded <- character(0)
  failed <- character(0)

  for (pkg in core_pkgs) {
    if (paste0("package:", pkg) %in% search()) {
      loaded <- c(loaded, pkg)
    } else if (requireNamespace(pkg, quietly = TRUE)) {
      tryCatch(
        { attachNamespace(pkg); loaded <- c(loaded, pkg) },
        error = function(e) { failed <<- c(failed, pkg) }
      )
    } else {
      failed <- c(failed, pkg)
    }
  }

  version_str <- tryCatch(
    as.character(utils::packageVersion(pkgname)),
    error = function(e) "?"
  )

  msg <- paste0(
    "\n-- ladalr (", version_str, ") https://ladal.edu.au\n",
    "  Attached: ", paste(loaded, collapse = ", ")
  )

  if (length(failed) > 0) {
    msg <- paste0(msg, "\n  Not found: ", paste(failed, collapse = ", "))
  }

  packageStartupMessage(msg)
}
