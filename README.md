# SpecWiz <img src="man/figures/logo.png" align="right" height="139" alt="SpecWiz logo" />

<!-- badges: start -->
[![R-CMD-check](https://github.com)](https://github.com)
[![Lifecycle: experimental](https://shields.io)](https://r-lib.org)
[![License: MIT](https://shields.io)](https://opensource.org)
<!-- badges: end -->

**SpecWiz** is a powerful R package and Shiny-powered toolkit designed to streamline dataset specification workflows and automate data quality reviews. Built specifically with multi-format environments in mind, it provides robust ingestion and profiling features for datasets coming from SAS, Excel, XLSB, and CSV pipelines.

## Key Features

*   **Universal File Ingestion:** Smooth, dependency-light importing for `.sas7bdat`, `.xlsx`, `.xlsb`, and delimited `.csv` structures.
*   **Automatic Delimiter Sniffing:** Intelligent CSV parsing that automatically detects and resolves comma, semicolon, or tab structures.
*   **Interactive Review Dashboard:** A feature-rich `bslib` and `DT` graphical interface to audit dataset anomalies on the fly.
*   **Production Tested:** Fully optimized with structured `testthat` workflows ensuring zero internal file compilation or namespace drops.

## Installation

You can install the development version of SpecWiz directly from GitHub using the `remotes` or `pak` managers:

```r
# Using remotes
if (!requireNamespace("remotes", quietly = TRUE)) install.packages("remotes")
remotes::install_github("vpprasanth/SpecWiz")

# Alternatively, using pak
# install.packages("pak")
# pak::local_install_github("vpprasanth/SpecWiz")
```

### System Requirements
*   **R Version:** `R (>= 4.1.0)`
*   *Note for Windows users:* The core engine natively processes `.xlsb` files using `readxl (>= 1.4.0)` without requiring compiled system architectures.

## Quick Start

### 1. Programmatic File Ingestion
Read a single tracking file safely into a structured tibble environment list:

```r
library(SpecWiz)

# Ingest an Excel workbook or individual tracking sheets
datasets <- read_one_file(
  path = "path/to/your/dataset.xlsx", 
  original_name = "clinical_trial.xlsx", 
  read_all_sheets = TRUE
)

# Inspect the target structure
names(datasets)
```

### 2. Launch the Quality Review UI App
Boot up the integrated interactive data review workbench layout configuration locally:

```r
library(SpecWiz)

# Launch the core toolkit app dashboard
spec_wiz() # or
data_review() # or
dsr()
```

## Running Unit Tests Locally

To run the internal verification checks on your machine, clone the repository and run:

```r
devtools::test()
```

The suite validates the ingestion matrix against active file mocks, executing boundary checks for error protection without cluttering your workspace environments.

## License

This package is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
