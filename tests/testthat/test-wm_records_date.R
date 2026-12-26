context("wm_records_date")

test_that("wm_records_date - works", {
  skip_on_cran()
  skip_if_net_down()

  a_date <- format(Sys.Date() - 1, "%Y-%m-%dT%H:%M:%S+00:00")
  aa <- wm_records_date(a_date)

  expect_is(aa, "tbl_df")
  expect_is(aa, "data.frame")
  expect_true(all(grepl(format(Sys.Date(), "%Y"), aa$modified)))
})

test_that("wm_records_date - extant_only option works", {
  vcr::use_cassette("wm_records_date_extinct", {
    extant <- wm_records_date(
      start_date = "2015-11-22T17:30:26Z",
      end_date = "2015-11-22T17:30:28Z",
      extant_only = TRUE
    )
    all_taxa <- wm_records_date(
      start_date = "2015-11-22T17:30:26Z",
      end_date = "2015-11-22T17:30:28Z",
      extant_only = FALSE
    )

    expect_is(extant, "tbl_df")
    expect_is(all_taxa, "tbl_df")
    expect_gt(NROW(all_taxa), NROW(extant))
    expect_false("Acropora alvarezi" %in% extant$scientificname)
    expect_true("Acropora alvarezi" %in% all_taxa$scientificname)
  })
})

test_that("wm_records_date fails well", {
  skip_on_cran()

  expect_error(wm_records_date(), 
    "argument \"start_date\" is missing")
  expect_error(wm_records_date(55555), 
    "start_date must be of class character")
  expect_error(wm_records_date("2015-11-22T17:30:26Z", extant_only = 5),
    "extant_only must be of class logical")
  expect_error(wm_records_date("2015-11-22T17:30:26Z", extant_only = c(TRUE, FALSE)),
    "extant_only must be of length 1")
})
