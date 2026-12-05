test_that("read_one_file successfully imports CSV files", {
  # Create a temporary CSV file
  tmp_csv <- tempfile(fileext = ".csv")
  df <- data.frame(ID = 1:3, Value = c("A", "B", "C"), stringsAsFactors = FALSE)
  utils::write.csv(df, tmp_csv, row.names = FALSE)
  
  # Execute testing target logic
  res <- read_one_file(path = tmp_csv, original_name = "mock_data.csv", read_all_sheets = FALSE)
  
  # Assertions
  expect_type(res, "list")
  expect_named(res, "mock_data")
  expect_s3_class(res[[1]], "tbl_df")
  expect_equal(nrow(res[[1]]), 3)
  expect_equal(ncol(res[[1]]), 2)
  
  # Cleanup
  unlink(tmp_csv)
})

test_that("read_one_file successfully imports Excel sheets", {
  # Skip if openxlsx isn't installed to build the mock file
  skip_if_not_installed("openxlsx")
  
  tmp_xlsx <- tempfile(fileext = ".xlsx")
  wb <- openxlsx::createWorkbook()
  openxlsx::addWorksheet(wb, "Sheet1")
  openxlsx::writeData(wb, "Sheet1", data.frame(X = 1:5))
  openxlsx::addWorksheet(wb, "Sheet2")
  openxlsx::writeData(wb, "Sheet2", data.frame(Y = 6:10))
  openxlsx::saveWorkbook(wb, tmp_xlsx, overwrite = TRUE)
  
  # Test reading single sheet choice
  res_single <- read_one_file(path = tmp_xlsx, original_name = "mock.xlsx", read_all_sheets = FALSE)
  expect_length(res_single, 1)
  expect_named(res_single, "mock__Sheet1")
  
  # Test reading multi sheet loop selection
  res_all <- read_one_file(path = tmp_xlsx, original_name = "mock.xlsx", read_all_sheets = TRUE)
  expect_length(res_all, 2)
  expect_named(res_all, c("mock__Sheet1", "mock__Sheet2"))
  
  unlink(tmp_xlsx)
})

test_that("read_one_file throws a clean error on completely unsupported formats", {
  tmp_txt <- tempfile(fileext = ".xyz")
  writeLines("random data line", tmp_txt)
  
  expect_error(
    read_one_file(path = tmp_txt, original_name = "invalid.xyz"),
    "Unsupported file type"
  )
  
  unlink(tmp_txt)
})


test_that("read_one_file successfully imports SAS7BDAT files", {
  skip_if_not_installed("haven")
  
  # Create a dummy blank file just to pass the file existence checks
  tmp_sas <- tempfile(fileext = ".sas7bdat")
  writeLines("", tmp_sas)
  
  # Mock data frame that we expect haven to return
  mock_df <- tibble::tibble(USUBJID = c("001", "002"), AGE = c(45, 62))
  
  # Corrected: Note the dot before package (.package)
  testthat::with_mocked_bindings(
    read_sas = function(...) mock_df,
    .package = "haven",
    {
      res <- read_one_file(path = tmp_sas, original_name = "adsl.sas7bdat", read_all_sheets = FALSE)
      
      expect_type(res, "list")
      expect_named(res, "adsl")
      expect_s3_class(res[["adsl"]], "tbl_df")
      expect_equal(nrow(res[["adsl"]]), 2)
    }
  )
  
  unlink(tmp_sas)
})

test_that("read_one_file detects the delimiter in .txt files", {
  tmp_txt <- tempfile(fileext = ".txt")
  writeLines(c("ID\tVALUE", "1\tA", "2\tB"), tmp_txt)

  res <- read_one_file(path = tmp_txt, original_name = "tabbed.txt")
  expect_named(res, "tabbed")
  expect_equal(names(res[[1]]), c("ID", "VALUE"))
  expect_equal(nrow(res[[1]]), 2)

  unlink(tmp_txt)
})
