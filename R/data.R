#' Preposition frequencies in historical English texts (pvd)
#'
#' A dataset containing relative frequencies of prepositions per 1,000 words
#' across texts from the Penn Parsed Corpora of Historical English (PPCME,
#' PPCEME, PPCMBE). Used in the LADAL Data Visualisation tutorials as the
#' main running example.
#'
#' @format A data frame with one row per text and the following columns:
#' \describe{
#'   \item{Date}{Integer. Year the text was written.}
#'   \item{Genre}{Character. Text genre (Fiction, Legal, Religious, etc.).}
#'   \item{Text}{Character. Source text identifier.}
#'   \item{Prepositions}{Numeric. Relative frequency of prepositions per
#'     1,000 words.}
#'   \item{Region}{Character. Geographic origin of the text (North/South).}
#'   \item{GenreRedux}{Character. Simplified genre categories (5 levels).}
#'   \item{DateRedux}{Character. Time period categories
#'     (e.g. 1150--1499, 1500--1599).}
#' }
#'
#' @source Penn Parsed Corpora of Historical English
#'   \url{https://www.ling.upenn.edu/hist-corpora/}
"pvd"


#' Alice's Adventures in Wonderland (alice)
#'
#' The full text of Lewis Carroll's \emph{Alice's Adventures in Wonderland}
#' (1865), sourced from Project Gutenberg (text #11). Stored as a single
#' character string with the Project Gutenberg header and footer removed.
#' Used in the LADAL Concordancing and Word Embeddings tutorials.
#'
#' @format A character vector of length 1 containing the full cleaned text.
#'
#' @source Project Gutenberg \url{https://www.gutenberg.org/ebooks/11}.
#'   Text is in the public domain.
"alice"


#' ICE Ireland spoken corpus sample (ice_ireland)
#'
#' A sample of 100 spoken language transcripts from the International Corpus
#' of English — Ireland (ICE-Ireland), component S1A (private dialogue).
#' Stored as a named list where each element is a character vector containing
#' the lines of one transcript file, and the name of each element is the
#' original filename (e.g. \code{"S1A-001.txt"}).
#'
#' Used in the LADAL Concordancing and Corpus Linguistics tutorials to
#' demonstrate real-world corpus workflows involving multiple text files.
#'
#' @format A named list of length 100. Each element is a character vector
#'   (one element per line of the transcript). Names follow the pattern
#'   \code{"S1A-NNN.txt"} or \code{"S1A-NNN Description.txt"}.
#'
#' @source ICE-Ireland \url{https://ice-corpora.net/ice/ire.html}.
#'   Used with permission for educational purposes.
"ice_ireland"


#' Darwin's Origin of Species (darwin)
#'
#' The full text of Charles Darwin's \emph{On the Origin of Species}
#' (1st edition, 1859), sourced from Project Gutenberg. Stored as a single
#' character string. Used in the LADAL Word Embeddings tutorial.
#'
#' @format A character vector of length 1 containing the full cleaned text.
#'
#' @source Project Gutenberg \url{https://www.gutenberg.org/ebooks/1228}.
#'   Text is in the public domain.
"darwin"


#' Moby Dick by Herman Melville (melville)
#'
#' The full text of Herman Melville's \emph{Moby Dick; or, The Whale}
#' (1851), sourced from Project Gutenberg. Stored as a single character
#' string. Used in the LADAL Word Embeddings tutorial.
#'
#' @format A character vector of length 1 containing the full cleaned text.
#'
#' @source Project Gutenberg \url{https://www.gutenberg.org/ebooks/2701}.
#'   Text is in the public domain.
"melville"


#' Survey and Likert scale data (sdd)
#'
#' A dataset containing Likert scale survey responses used in the LADAL
#' Data Visualisation and Surveys tutorials.
#'
#' @format A data frame. See the Data Visualisation tutorial for full
#'   variable descriptions.
#'
#' @source Simulated data created for LADAL tutorial illustration.
"sdd"


#' Survey data — wide format (sud)
#'
#' A dataset containing survey responses in wide format, used in the LADAL
#' Dimension Reduction and Surveys tutorials.
#'
#' @format A data frame. See the Surveys tutorial for full variable
#'   descriptions.
#'
#' @source Simulated data created for LADAL tutorial illustration.
"sud"


#' Likert item data (lid)
#'
#' A dataset containing individual Likert item scores used in the LADAL
#' Data Visualisation and Surveys tutorials.
#'
#' @format A data frame. See the Surveys tutorial for full variable
#'   descriptions.
#'
#' @source Simulated data created for LADAL tutorial illustration.
"lid"


#' Collocation co-occurrence data (cdo)
#'
#' A co-occurrence matrix used in the LADAL Collocations tutorial to
#' demonstrate association measure calculations.
#'
#' @format An object as saved by the Collocations tutorial. See that tutorial
#'   for a full description of the structure.
#'
#' @source Derived from Darwin's \emph{Origin of Species} for LADAL
#'   tutorial illustration.
"cdo"


#' Cluster analysis data (vsd)
#'
#' A dataset used in the LADAL Cluster Analysis tutorial.
#'
#' @format A data frame. See the Cluster Analysis tutorial for full variable
#'   descriptions.
#'
#' @source Simulated data created for LADAL tutorial illustration.
"vsd"


#' Binary logistic regression data (bld)
#'
#' A linguistic dataset used in the LADAL Regression Analysis and
#' Mixed-Effects Models tutorials to demonstrate binary logistic regression.
#'
#' @format A data frame. See the Regression Analysis tutorial for full
#'   variable descriptions.
#'
#' @source Corpus-derived data prepared for LADAL tutorial illustration.
"bld"


#' Linear mixed-effects model data (lmd)
#'
#' A linguistic dataset used in the LADAL Regression Analysis and
#' Mixed-Effects Models tutorials to demonstrate linear mixed-effects models.
#'
#' @format A data frame. See the Mixed-Effects Models tutorial for full
#'   variable descriptions.
#'
#' @source Corpus-derived data prepared for LADAL tutorial illustration.
"lmd"


#' Mixed binomial logistic regression data (mbd)
#'
#' A linguistic dataset used in the LADAL Mixed-Effects Models tutorial
#' to demonstrate mixed-effects binomial logistic regression.
#'
#' @format A data frame. See the Mixed-Effects Models tutorial for full
#'   variable descriptions.
#'
#' @source Corpus-derived data prepared for LADAL tutorial illustration.
"mbd"


#' Ordinal regression data (ord)
#'
#' A dataset used in the LADAL Regression Analysis tutorial to demonstrate
#' ordinal regression models.
#'
#' @format A data frame. See the Regression Analysis tutorial for full
#'   variable descriptions.
#'
#' @source Corpus-derived data prepared for LADAL tutorial illustration.
"ord"


#' Poisson regression data (prd)
#'
#' A dataset used in the LADAL Regression Analysis tutorial to demonstrate
#' Poisson regression models.
#'
#' @format A data frame. See the Regression Analysis tutorial for full
#'   variable descriptions.
#'
#' @source Corpus-derived data prepared for LADAL tutorial illustration.
"prd"


#' Simple linear regression data (sld)
#'
#' A dataset used in the LADAL Regression Analysis tutorial to demonstrate
#' simple linear regression.
#'
#' @format A data frame. See the Regression Analysis tutorial for full
#'   variable descriptions.
#'
#' @source Corpus-derived data prepared for LADAL tutorial illustration.
"sld"


#' Picture description response data (pict)
#'
#' A dataset used in the LADAL Mixed-Effects Models tutorial to demonstrate
#' mixed-effects multinomial regression, containing participant responses
#' from a picture description task.
#'
#' @format A data frame with columns including \code{Response},
#'   \code{Participant}, \code{Item}, \code{Gender}, and \code{Group}.
#'   See the Mixed-Effects Models tutorial for full descriptions.
#'
#' @source Experimental data prepared for LADAL tutorial illustration.
"pict"


#' Rate of speech data (ratex)
#'
#' A dataset used in the LADAL Mixed-Effects Models tutorial.
#'
#' @format A data frame. See the Mixed-Effects Models tutorial for full
#'   variable descriptions.
#'
#' @source Corpus-derived data prepared for LADAL tutorial illustration.
"ratex"


#' Dimension reduction survey data (d01)
#'
#' A dataset used in the LADAL Corpus Linguistics tutorial.
#'
#' @format A data frame. See the Corpus Linguistics tutorial for full
#'   variable descriptions.
#'
#' @source Corpus-derived data prepared for LADAL tutorial illustration.
"d01"
