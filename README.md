# ladalr <img src="man/figures/logo.png" align="right" height="139" alt="" />

<!-- badges: start -->
[![R-CMD-check](https://github.com/LADAL/ladalr/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/LADAL/ladalr/actions/workflows/R-CMD-check.yaml)
[![CRAN status](https://www.r-pkg.org/badges/version/ladalr)](https://CRAN.R-project.org/package=ladalr)
[![License: CC BY 4.0](https://img.shields.io/badge/License-CC_BY_4.0-lightgrey.svg)](https://creativecommons.org/licenses/by/4.0/)
<!-- badges: end -->

Tools, datasets, and utilities for [LADAL tutorials](https://ladal.edu.au) —
the Language Technology and Data Analysis Laboratory at the University of
Queensland.

## What this package does

Loading `ladalr` does three things:

1. **Attaches core packages** used across LADAL tutorials so tutorials do not
   need long `library()` blocks:
   `dplyr`, `ggplot2`, `flextable`, `tidyr`, `stringr`, `checkdown`,
   `purrr`, `tibble`, `readr`

2. **Makes tutorial datasets available by name**, including the ICE Ireland
   spoken corpus sample, the preposition frequency dataset, Alice in
   Wonderland, Darwin's Origin of Species, and the statistics tutorial
   datasets.

3. **Provides helper functions** that replace long boilerplate code chunks
   in tutorial source files.

## Installation

Install the released version from CRAN:

```r
install.packages("ladalr")
```

Install the development version from GitHub:

```r
# install.packages("pak")
pak::pak("LADAL/ladalr")
```

## Usage

```r
library(ladalr)
#> -- ladalr (0.1.0) https://ladal.edu.au
#> ✔ Attached packages: dplyr, ggplot2, flextable, tidyr, stringr,
#>                       checkdown, purrr, tibble, readr
```

### Display a table

```r
# Replaces the 8-line flextable chain used in every tutorial
ladal_table(head(pvd, 10), caption = "First 10 rows of the preposition data.")
```

### Word frequency table

```r
ladal_freq(alice, n = 20, remove_stopwords = TRUE)
```

### KWIC concordance

```r
ladal_kwic(alice, "rabbit", window = 6)
```

### Collocation analysis

```r
# Single word pair
ladal_collocations(o11 = 15, o12 = 20, o21 = 25, o22 = 999940)

# All collocates of a node word from a co-occurrence matrix
ladal_collocates(cdo, node = "natural", min_freq = 3, n_top = 20)
```

### Tutorial metadata functions

```r
# In a Quarto code chunk with echo=FALSE, results='asis':
ladal_schema(params)   # Schema.org JSON-LD block
ladal_cite(params)     # Inline citation
ladal_bibtex(params)   # BibTeX @manual entry
```

## Datasets

| Dataset | Description | Size |
|---|---|---|
| `pvd` | Preposition frequencies in historical English | small |
| `alice` | Alice's Adventures in Wonderland (full text) | ~57 KB |
| `ice_ireland` | ICE Ireland spoken corpus sample (100 transcripts) | ~1.4 MB |
| `darwin` | Darwin's Origin of Species (full text) | ~420 KB |
| `melville` | Moby Dick (full text) | ~500 KB |
| `sdd` | Survey / Likert scale data | small |
| `sud` | Survey data, wide format | small |
| `lid` | Likert item data | small |
| `cdo` | Collocation co-occurrence matrix | ~420 KB |
| `vsd` | Cluster analysis data | small |
| `bld`, `lmd`, `mbd`, `ord`, `prd`, `sld` | Regression / statistics datasets | small |
| `pict`, `ratex` | Mixed-effects model datasets | small |
| `d01` | Corpus linguistics case study data | small |

## Functions

| Function | Purpose |
|---|---|
| `ladal_table()` | Standard LADAL flextable display |
| `ladal_freq()` | Word frequency table |
| `ladal_kwic()` | KWIC concordance (requires quanteda) |
| `ladal_collocations()` | Association measures for a word pair |
| `ladal_collocates()` | Association measures for all collocates of a node word |
| `ladal_schema()` | Schema.org JSON-LD output for Quarto |
| `ladal_cite()` | Inline citation output for Quarto |
| `ladal_bibtex()` | BibTeX entry output for Quarto |

## Project structure

`ladalr` lives as a sibling project to the LADAL website:

```
projects/
├── ladal/       # LADAL website and tutorials (existing Rproj)
└── ladalr/      # This R package (separate Rproj)
```

The `data-raw/prepare_data.R` script reads tutorial datasets from
`../ladal/tutorials/` and saves them into `ladalr/data/`.

## For tutorial authors

To update a tutorial to use `ladalr`, replace the setup chunk with:

````
```{r setup, echo=FALSE, message=FALSE, warning=FALSE}
library(ladalr)
options(stringsAsFactors = FALSE)
options(scipen = 999)
```
````

Then replace:
- The 40-line `schema-org` chunk with `ladal_schema(params)`
- The citation chunk with `ladal_cite(params)`
- The BibTeX chunk with `ladal_bibtex(params)`
- Every flextable chain with `ladal_table(data, caption = "...")`

## Contributing

Tutorials, bug reports, and suggested datasets welcome at
<https://github.com/LADAL/ladalr/issues>.

## License

CC BY 4.0 — see [LICENSE](LICENSE) for details.
