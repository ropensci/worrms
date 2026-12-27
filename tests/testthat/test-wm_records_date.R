context("wm_records_date")

test_that("wm_records_date - works", {
  skip_on_cran()

  vcr::use_cassette("wm_records_date", {
    aa <- wm_records_date("2025-03-17T13:23:35+00:00", "2025-03-17T13:23:37+00:00")
    expect_is(aa, "tbl_df")
    expect_is(aa, "data.frame")
    expect_setequal(aa$AphiaID, c(1390806, 1794555))
    expect_true(all(startsWith(aa$modified, "2025-03-17T13:23:36")))
  })
})

test_that("wm_records_date fails well", {
  skip_on_cran()

  expect_error(wm_records_date(), 
    "argument \"start_date\" is missing")
  expect_error(wm_records_date(55555), 
    "start_date must be of class character")
})
