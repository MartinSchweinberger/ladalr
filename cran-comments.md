## R CMD check results

0 errors | 1 warning | 2 notes

### Warning: package was built under R version 4.4.3

This warning appears because the developer's local R installation is 4.4.2
while the dependency packages were compiled under 4.4.3. This is a local
environment issue only and will not appear on CRAN's servers, which run the
current R release.

### Note 1: Depends includes non-default packages

    Depends: includes the non-default packages:
      'dplyr', 'ggplot2', 'flextable', 'tidyr', 'stringr', 'checkdown',
      'purrr', 'tibble', 'readr'
    Adding so many packages to the search path is excessive and importing
    selectively is preferable.

This is intentional. The explicit purpose of ladalr is to serve as a loader
package for the LADAL tutorial series (https://ladal.edu.au), a collection of
60+ free open-access tutorials for researchers in linguistics and digital
humanities. Attaching the core set of packages used across tutorials on load
is the package's primary function, reducing lengthy library() blocks in every
tutorial source file. This pattern is deliberate, not incidental.

### Note 2: unable to verify current time

This note appears only on Windows in restricted network environments. It is
not reproducible on CRAN's Linux servers and is outside the package author's
control.

## Test environments

* Windows 11 x64, R 4.4.2 (local)

## Downstream dependencies

None. This is a new submission.
