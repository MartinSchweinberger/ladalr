#' Output Schema.org structured data for a LADAL tutorial
#'
#' Writes a \code{<script type="application/ld+json">} block to the HTML
#' output of a Quarto tutorial. Replaces the 40-line copy-pasted chunk that
#' previously appeared at the top of every tutorial.
#'
#' Must be called inside a code chunk with \code{echo=FALSE, results='asis'}.
#'
#' @param params A named list of tutorial parameters, typically the
#'   \code{params} object from the Quarto YAML header. Must contain:
#'   \code{title}, \code{description}, \code{url}, \code{version},
#'   \code{keywords}, \code{author}. Optional fields: \code{doi} (may be
#'   empty string), \code{date_published}, \code{orcid} (author ORCID;
#'   omitted from output if missing or empty).
#'
#' @return Called for its side effect: writes a JSON-LD script block via
#'   \code{cat()}. Returns \code{invisible(NULL)}.
#'
#' @examples
#' \dontrun{
#' ladal_schema(params)
#' }
#'
#' @export
ladal_schema <- function(params) {

  required <- c("title", "description", "url", "version", "keywords", "author")
  missing_fields <- setdiff(required, names(params))
  if (length(missing_fields) > 0) {
    warning(
      "ladal_schema(): the following params fields are missing and will be ",
      "left blank: ", paste(missing_fields, collapse = ", "),
      call. = FALSE
    )
    for (f in missing_fields) params[[f]] <- ""
  }

  # Fill optional fields with empty string if absent
  if (is.null(params$doi))            params$doi            <- ""
  if (is.null(params$date_published)) params$date_published <- ""
  if (is.null(params$orcid))          params$orcid          <- ""

  # Format keywords as a JSON array
  kw_vec  <- trimws(strsplit(params$keywords, ",")[[1]])
  kw_json <- paste0('"', kw_vec, '"', collapse = ", ")

  # DOI sameAs field: only emit when doi is non-empty
  doi_line <- if (nchar(trimws(params$doi)) > 0) {
    paste0('  "sameAs": "https://doi.org/', trimws(params$doi), '",\n')
  } else {
    ""
  }

  # ORCID field: only emit when orcid is non-empty
  orcid_line <- if (nchar(trimws(params$orcid)) > 0) {
    paste0(',\n    "sameAs": "https://orcid.org/', trimws(params$orcid), '"')
  } else {
    ""
  }

  # Escape double quotes inside description
  desc_escaped <- gsub('"', '\\\\"', params$description)

  cat(paste0(
    '<script type="application/ld+json">\n',
    '{\n',
    '  "@context": "https://schema.org",\n',
    '  "@type": "LearningResource",\n',
    '  "name": "',          params$title,          '",\n',
    '  "description": "',   desc_escaped,          '",\n',
    '  "url": "',           params$url,             '",\n',
    doi_line,
    '  "datePublished": "', params$date_published,  '",\n',
    '  "version": "',       params$version,         '",\n',
    '  "inLanguage": "en",\n',
    '  "educationalLevel": "Graduate",\n',
    '  "learningResourceType": "Tutorial",\n',
    '  "keywords": [',      kw_json,                '],\n',
    '  "license": "https://creativecommons.org/licenses/by/4.0/",\n',
    '  "author": {\n',
    '    "@type": "Person",\n',
    '    "name": "',         params$author,          '"',
    orcid_line,
    '\n  },\n',
    '  "publisher": {\n',
    '    "@type": "EducationalOrganization",\n',
    '    "name": "Language Technology and Data Analysis Laboratory (LADAL)",\n',
    '    "url": "https://ladal.edu.au",\n',
    '    "parentOrganization": {\n',
    '      "@type": "CollegeOrUniversity",\n',
    '      "name": "The University of Queensland"\n',
    '    }\n',
    '  },\n',
    '  "isPartOf": {\n',
    '    "@type": "WebSite",\n',
    '    "name": "LADAL",\n',
    '    "url": "https://ladal.edu.au"\n',
    '  }\n',
    '}\n',
    '</script>\n'
  ))

  invisible(NULL)
}


#' Output a formatted citation for a LADAL tutorial
#'
#' Writes an inline citation string to the HTML output of a Quarto tutorial.
#' Intended for use inside a \code{::: \{.callout-note\}} callout with
#' \code{## Citation} as the heading. Replaces the 15-line citation chunk
#' previously copy-pasted into every tutorial.
#'
#' Must be called inside a code chunk with \code{echo=FALSE, results='asis'}.
#'
#' @param params A named list of tutorial parameters (the Quarto \code{params}
#'   object). Must contain: \code{author}, \code{year}, \code{title},
#'   \code{institution}, \code{url}, \code{version}. Optional: \code{doi}
#'   (rendered as a hyperlink if non-empty).
#'
#' @return Called for its side effect: writes the citation string via
#'   \code{cat()}. Returns \code{invisible(NULL)}.
#'
#' @examples
#' \dontrun{
#' ladal_cite(params)
#' }
#'
#' @export
ladal_cite <- function(params) {

  if (is.null(params$doi)) params$doi <- ""

  doi_link <- if (nchar(trimws(params$doi)) > 0) {
    paste0(
      ' doi: <a href="https://doi.org/', trimws(params$doi),
      '" target="_blank">', trimws(params$doi), '</a>.'
    )
  } else {
    ""
  }

  cat(
    params$author,      ". ",
    params$year,        ". *",
    params$title,       "*. ",
    params$institution, ". ",
    "url: ",            params$url, " ",
    "(Version ",        params$version, ").",
    doi_link,
    sep = ""
  )

  invisible(NULL)
}


#' Output a BibTeX entry for a LADAL tutorial
#'
#' Writes a formatted BibTeX \code{@manual} entry to the HTML output of a
#' Quarto tutorial, wrapped in a fenced code block. Replaces the 15-line
#' BibTeX chunk previously copy-pasted into every tutorial.
#'
#' Must be called inside a code chunk with \code{echo=FALSE, results='asis'}.
#'
#' @param params A named list of tutorial parameters (the Quarto \code{params}
#'   object). Must contain: \code{author}, \code{year}, \code{title},
#'   \code{url}, \code{institution}, \code{version}. Optional: \code{doi}.
#'
#' @return Called for its side effect: writes the BibTeX entry via
#'   \code{cat()}. Returns \code{invisible(NULL)}.
#'
#' @examples
#' \dontrun{
#' ladal_bibtex(params)
#' }
#'
#' @export
ladal_bibtex <- function(params) {

  if (is.null(params$doi)) params$doi <- ""

  # Derive citation key: lowercasefamilyname + year + firstword
  family_name <- tolower(gsub(" ", "", gsub(",.*", "", params$author)))
  first_word  <- tolower(
    gsub("[^a-zA-Z]", "", strsplit(params$title, " ")[[1]][1])
  )
  key <- paste0(family_name, params$year, first_word)

  cat("```\n")
  cat("@manual{", key,              ",\n",  sep = "")
  cat("  author       = {", params$author,      "},\n", sep = "")
  cat("  title        = {", params$title,       "},\n", sep = "")
  cat("  year         = {", params$year,        "},\n", sep = "")
  cat("  note         = {", params$url,         "},\n", sep = "")
  cat("  organization = {", params$institution, "},\n", sep = "")
  cat("  edition      = {", params$version,     "},\n", sep = "")
  cat("  doi          = {", params$doi,         "}\n",  sep = "")
  cat("}\n```\n")

  invisible(NULL)
}
