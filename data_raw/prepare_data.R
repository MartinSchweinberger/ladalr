# =============================================================================
# data-raw/prepare_data.R
#
# Run this script ONCE to build all package datasets from the original
# tutorial source files and save them to data/.
#
# Usage (from the package root):
#   source("data-raw/prepare_data.R")
#
# Or with devtools:
#   devtools::run_script("data-raw/prepare_data.R")
#
# After running, call devtools::document() then devtools::install() to
# make the datasets available via data(package = "ladalr").
#
# Requirements:
#   - The tutorials/ folder must be present at the path set in TUTORIALS_ROOT.
#   - Run from the package root directory.
# =============================================================================

library(usethis)

# ── Configuration ─────────────────────────────────────────────────────────────
# Path to the tutorials folder inside the ladal website project.
# Both ladalr/ and ladal/ sit inside the same parent folder (projects/),
# so the relative path from ladalr/ to ladal/tutorials/ is ../ladal/tutorials.
TUTORIALS_ROOT <- "../ladal/tutorials"   # projects/ladal/tutorials

# ── Helper: check a source file exists before reading ─────────────────────────
check_source <- function(path) {
  if (!file.exists(path)) {
    stop("Source file not found: ", path,
         "\nCheck TUTORIALS_ROOT is set correctly.", call. = FALSE)
  }
  invisible(path)
}

# =============================================================================
# 1. pvd — Preposition frequency data (data_viz_advanced / data_viz_intro)
# =============================================================================
pvd_path <- file.path("C:/Users/Martin/Documents/projects/ladal/tutorials/", "data_viz_advanced/data/pvd.rda")
check_source(pvd_path)
pvd <- base::readRDS(pvd_path)
usethis::use_data(pvd, overwrite = TRUE, compress = "xz")
message("Saved: pvd")

# =============================================================================
# 2. alice — Alice's Adventures in Wonderland (concordancing / embeddings)
# =============================================================================
alice_path <- file.path(TUTORIALS_ROOT, "concordancing/data/alice.rda")
check_source(alice_path)
alice <- base::readRDS(alice_path)
# Ensure it is a single character string
if (is.character(alice) && length(alice) > 1) {
  alice <- paste(alice, collapse = " ")
}
usethis::use_data(alice, overwrite = TRUE, compress = "xz")
message("Saved: alice")

# =============================================================================
# 3. ice_ireland — ICE Ireland spoken corpus sample (concordancing /
#                  corpus_linguistics)
#    Combines the 100 .txt files into a single named list.
#    Each list element is a character vector (one element per line).
#    Element names are the original file names.
# =============================================================================
ice_dir <- file.path(TUTORIALS_ROOT, "concordancing/data/ICEIrelandSample")
if (!dir.exists(ice_dir)) {
  stop("ICEIreland directory not found: ", ice_dir, call. = FALSE)
}
ice_files <- list.files(ice_dir, pattern = "\\.txt$",
                         full.names = TRUE, recursive = FALSE)
if (length(ice_files) == 0) {
  stop("No .txt files found in: ", ice_dir, call. = FALSE)
}

ice_ireland <- lapply(ice_files, function(f) {
  readLines(f, warn = FALSE, encoding = "UTF-8")
})
names(ice_ireland) <- basename(ice_files)
message("Loaded ", length(ice_ireland), " ICE Ireland files.")
usethis::use_data(ice_ireland, overwrite = TRUE, compress = "xz")
message("Saved: ice_ireland")

# =============================================================================
# 4. darwin — Origin of Species (embeddings)
# =============================================================================
darwin_path <- file.path(TUTORIALS_ROOT, "embeddings/data/darwin.rda")
check_source(darwin_path)
darwin <- base::readRDS(darwin_path)
if (is.character(darwin) && length(darwin) > 1) {
  darwin <- paste(darwin, collapse = " ")
}
usethis::use_data(darwin, overwrite = TRUE, compress = "xz")
message("Saved: darwin")

# =============================================================================
# 5. melville — Moby Dick (embeddings)
# =============================================================================
melville_path <- file.path(TUTORIALS_ROOT, "embeddings/data/melville.rda")
check_source(melville_path)
melville <- base::readRDS(melville_path)
if (is.character(melville) && length(melville) > 1) {
  melville <- paste(melville, collapse = " ")
}
usethis::use_data(melville, overwrite = TRUE, compress = "xz")
message("Saved: melville")

# =============================================================================
# 6. sdd — Survey / Likert scale data (data_viz_advanced / surveys)
# =============================================================================
sdd_path <- file.path(TUTORIALS_ROOT, "data_viz_advanced/data/sdd.rda")
check_source(sdd_path)
sdd <- base::readRDS(sdd_path)
usethis::use_data(sdd, overwrite = TRUE, compress = "xz")
message("Saved: sdd")

# =============================================================================
# 7. sud — Survey data wide format (dimension_reduction / surveys)
# =============================================================================
sud_path <- file.path(TUTORIALS_ROOT, "dimension_reduction/data/sud.rda")
check_source(sud_path)
sud <- base::readRDS(sud_path)
usethis::use_data(sud, overwrite = TRUE, compress = "xz")
message("Saved: sud")

# =============================================================================
# 8. lid — Likert item data (data_viz_advanced / surveys)
# =============================================================================
lid_path <- file.path(TUTORIALS_ROOT, "data_viz_advanced/data/lid.rda")
check_source(lid_path)
lid <- base::readRDS(lid_path)
usethis::use_data(lid, overwrite = TRUE, compress = "xz")
message("Saved: lid")

# =============================================================================
# 9. cdo — Collocation co-occurrence data (collocations)
# =============================================================================
cdo_path <- file.path(TUTORIALS_ROOT, "collocations/data/cdo.rda")
check_source(cdo_path)
cdo <- base::readRDS(cdo_path)
usethis::use_data(cdo, overwrite = TRUE, compress = "xz")
message("Saved: cdo")

# =============================================================================
# 10. vsd — Cluster analysis data (cluster_analysis)
# =============================================================================
vsd_path <- file.path(TUTORIALS_ROOT, "cluster_analysis/data/vsd.rda")
check_source(vsd_path)
vsd <- base::readRDS(vsd_path)
usethis::use_data(vsd, overwrite = TRUE, compress = "xz")
message("Saved: vsd")

# =============================================================================
# 11–17. Statistics / regression datasets
#         Source of truth: tutorials/regression/data/
#         (mixedmodel loads copies from the same regression folder)
# =============================================================================
stats_datasets <- list(
  bld   = "regression/data/bld.rda",
  lmd   = "regression/data/lmd.rda",
  mbd   = "regression/data/mbd.rda",
  ord   = "regression/data/ord.rda",
  prd   = "regression/data/prd.rda",
  sld   = "regression/data/sld.rda",
  pict  = "regression/data/pict.rda",
  ratex = "regression/data/ratex.rda"
)

for (nm in names(stats_datasets)) {
  src_path <- file.path(TUTORIALS_ROOT, stats_datasets[[nm]])
  check_source(src_path)
  obj <- base::readRDS(src_path)
  # Use assign + usethis::use_data programmatically
  assign(nm, obj)
  do.call(usethis::use_data,
          list(as.name(nm), overwrite = TRUE, compress = "xz"))
  message("Saved: ", nm)
}

# =============================================================================
# 18. d01 — Corpus linguistics data (corpus_linguistics)
# =============================================================================
d01_path <- file.path(TUTORIALS_ROOT, "corpus_linguistics/data/d01.rda")
check_source(d01_path)
d01 <- base::readRDS(d01_path)
usethis::use_data(d01, overwrite = TRUE, compress = "xz")
message("Saved: d01")

# =============================================================================
# Done
# =============================================================================
message("\nAll datasets saved to data/")
message("Next steps:")
message("  1. Run devtools::document() to update documentation")
message("  2. Run devtools::check() to verify the package")
message("  3. Check total package size: check that data/ folder is under ~4MB")
message("     (leave headroom for the source tarball compression overhead)")
