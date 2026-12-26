context("wm_records_names")

test_that("wm_records_names", {
  vcr::use_cassette("wm_records_names", {
    aa <- wm_records_names(name = 'Coryphaena immaculata')

    expect_is(aa, "list")
    expect_is(aa[[1]], "tbl_df")
    expect_is(aa[[1]], "data.frame")
    expect_true(all(grepl("Coryphaena immaculata", aa[[1]]$scientificname)))
    expect_equal(NROW(aa[[1]]), 1)
    expect_equal(aa[[1]]$status, "unaccepted")
    expect_equal(aa[[1]]$valid_name, "Coryphaena hippurus")
    expect_false(aa[[1]]$AphiaID == aa[[1]]$valid_AphiaID)
  })
})

test_that("wm_records_names - extant_only option works", {
  vcr::use_cassette("wm_records_names_extinct", {
    aa <- wm_records_names(name = 'Acropora alvarezi', extant_only = FALSE)

    expect_is(aa, "list")
    expect_is(aa[[1]], "tbl_df")
    expect_equal(aa[[1]]$AphiaID, 863506L)
    expect_equal(aa[[1]]$isExtinct, 1L)
    expect_error(wm_records_names(name = 'Acropora alvarezi'), "204")
  })
})

test_that("wm_records_names fails well", {
  skip_on_cran()

  expect_error(wm_records_names(), "argument \"name\" is missing")
  expect_error(wm_records_names(55555), "name must be of class character")
  expect_error(wm_records_names("asdfs", marine_only = 5), "marine_only must be of class logical")
  expect_error(wm_records_names("asdfs", extant_only = 5), "extant_only must be of class logical")
  expect_error(wm_records_names("asdfs", extant_only = c(TRUE, FALSE)), "extant_only must be of length 1")
})

test_that("wm_records_names result length matches input", {
  skip_on_cran()

  suppressWarnings(expect_equal(length(wm_records_names("asdfs", on_error = warning)), 1))
  suppressWarnings(expect_equal(length(wm_records_names(c("asdfs", "qwerq"), on_error = warning)), 2))
})
