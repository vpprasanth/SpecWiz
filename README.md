# SpecWiz

<img src="man/figures/logo.png" align="right" height="180"/>

<!-- badges: start -->
![Lifecycle](https://img.shields.io/badge/lifecycle-experimental-orange.svg)
![License](https://img.shields.io/badge/license-MIT-green.svg)
<!-- badges: end -->

## Automated Dataset Specification and Data Quality Review Framework for R

SpecWiz is an R package and Shiny-based toolkit designed to automate dataset specification development, metadata exploration, and data quality review.

The package helps clinical data reviewers, statisticians, statistical programmers, and data managers rapidly profile datasets, identify potential quality issues, generate structured specification workbooks, and standardize review workflows across studies.

By integrating metadata-driven assessments with interactive review capabilities, SpecWiz reduces manual effort while improving consistency, reproducibility, and transparency.

---

## Why SpecWiz?

Dataset reviews are often performed using a combination of spreadsheets, ad hoc programs, and manual checks. These processes can be time-consuming, inconsistent, and difficult to reproduce.

SpecWiz consolidates specification development and data quality review into a single workflow by providing:

- Automated metadata profiling
- Quality review checks
- Interactive exploration tools
- Structured specification workbook generation
- Review-ready Excel outputs

---

## Key Features

### Metadata and Specification Review

- Dataset inventory and metadata profiling
- Specification workbook generation
- Variable-level attribute summaries
- Dataset structure assessment

### Data Quality Assessment

- Missingness review
- Duplicate ID and duplicate record checks
- Cardinality review
- Sentinel value detection
- Sentinel date detection
- Numeric outlier review

### Interactive Review Environment

- Interactive Shiny dashboard
- Dataset-level exploration
- Review finding navigation
- Cross-dataset assessment workflow

### Reporting and Export

- Formatted Excel workbook export
- Hyperlinked index navigation
- Review-ready workbook outputs
- Standardized review documentation

---

## Supported Input Files

SpecWiz supports a variety of commonly used data sources:

- SAS7BDAT
- XLS
- XLSX
- XLSM
- XLSB
- CSV
- Delimited text files (comma, semicolon, and tab separated)

The package automatically detects common delimiter formats when importing text files.

---

## Installation

Install the development version directly from GitHub.

```r
if (!requireNamespace("remotes", quietly = TRUE))
    install.packages("remotes")

remotes::install_github("vpprasanth/SpecWiz")
```

---

## Launch the Application

```r
library(SpecWiz)

spec_wiz()

# aliases
data_review()
dsr()
```

---

## Typical Workflow

1. Import datasets from one or more sources.
2. Profile metadata and dataset structure.
3. Review data quality indicators.
4. Identify missingness, duplicates, cardinality issues, and anomalies.
5. Generate specification workbooks.
6. Export review outputs to Excel for collaboration and quality control.

---

## Intended Use Cases

SpecWiz can be used for:

- Dataset specification development
- Clinical data quality reviews
- Vendor data transfer assessments
- Study startup assessments
- Metadata exploration
- Data integration projects
- Review-ready workbook generation
- Internal quality control workflows

---

## Acknowledgements

The concepts behind portions of the dataset review workflow were inspired by the SAS macro framework originally developed by Jeffrey Meyers.

### Author

**Prasanth V.P.**

Associate Director – Biostatistics

Kochi, India

Email: prasanth.stat@gmail.com

---

## License

This project is licensed under the MIT License.

The suite validates the ingestion matrix against active file mocks, executing boundary checks for error protection without cluttering your workspace environments.

## License

This package is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
