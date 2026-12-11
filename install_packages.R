# Installs the CRAN packages used in this repository.
pkgs <- c("MASS", "dplyr", "ggplot2", "lpSolve", "readr", "wooldridge")
missing <- setdiff(pkgs, rownames(installed.packages()))
if (length(missing)) install.packages(missing)
