#' Read Supported Data Files
#'
#' Imports a 'SAS' (`.sas7bdat`), 'Excel' (`.xls`, `.xlsx`, `.xlsm`)
#' or delimited text (`.csv`, `.txt`, `.tsv`) file. For text files the
#' delimiter (comma, semicolon or tab) is detected from the first line.
#' Binary `.xlsb` workbooks are not supported; save them as `.xlsx` first.
#'
#' @param path File path.
#' @param original_name Original file name. Its extension decides how the
#'   file is read and its base name is used to name the result.
#' @param read_all_sheets Logical.
#' If TRUE, all worksheets in an Excel workbook are imported.
#' If FALSE, only the first worksheet is imported.
#' 
#' @import ggplot2
#' @importFrom bslib page_sidebar
#' @importFrom DT datatable renderDT DTOutput
#' @importFrom readr read_csv
#' @importFrom rlang .data :=
#'
#' @return A named list of tibbles, one per dataset or worksheet.
#'   Worksheets are named `<file>__<sheet>`.
#'
#' @examples
#' tmp <- tempfile(fileext = ".csv")
#' utils::write.csv(data.frame(ID = 1:3, AGE = c(34, 51, 47)), tmp,
#'                  row.names = FALSE)
#' read_one_file(tmp, original_name = "demo.csv")
#' unlink(tmp)
#'
#' @export
read_one_file <- function(path, original_name, read_all_sheets = TRUE) {
  ext <- tolower(tools::file_ext(original_name))
  base <- safe_name(tools::file_path_sans_ext(basename(original_name)))
  
  if (ext == "sas7bdat") {
    return(stats::setNames(
      list(
        tibble::as_tibble(
          haven::read_sas(path),
          .name_repair = "unique"
        )
      ),
      base
    ))
  }
  
  if (ext %in% c("xls", "xlsx", "xlsm")) {
    sheets <- readxl::excel_sheets(path)
    if (!isTRUE(read_all_sheets)) sheets <- sheets[1]
    out <- lapply(sheets, function(sh) tibble::as_tibble(readxl::read_excel(path, sheet = sh, .name_repair = "unique")))
    names(out) <- paste0(base, "__", safe_name(sheets))
    return(out)
  }
  
  if (ext == "xlsb") {
    # readxl cannot read binary workbooks and no CRAN package currently can
    stop("Binary 'Excel' workbooks (.xlsb) are not supported. ",
         "Please save the file as .xlsx and upload it again.")
  }


  if (ext %in% c("csv", "txt", "tsv")) {
    first_line <- readLines(path, n = 1, warn = FALSE)
    
    comma_count <- stringr::str_count(first_line, ",")
    semi_count  <- stringr::str_count(first_line, ";")
    tab_count   <- stringr::str_count(first_line, "\t")
    
    delim <- if (semi_count > comma_count) {
      ";"
    } else if (tab_count > comma_count) {
      "\t"
    } else {
      ","
    }
    
    df <- utils::read.table(
      path,
      sep = delim,
      header = TRUE,
      quote = "\"",
      stringsAsFactors = FALSE,
      check.names = FALSE,
      fill = TRUE,
      comment.char = ""
    )
    
    return(stats::setNames(
      list(
        tibble::as_tibble(
          df,
          .name_repair = "unique"
        )
      ),
      base
    ))
  }
  
  stop("Unsupported file type: ", ext, ". Supported: sas7bdat, xls, xlsx, xlsm, csv, txt, tsv.")
}

