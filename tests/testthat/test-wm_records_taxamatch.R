context("wm_records_taxamatch")

test_that("wm_records_taxamatch basic usage works", {
  vcr::use_cassette("wm_records_taxamatch", {
    aa <- wm_records_taxamatch(name = 'Coryphaena immaculata')

    expect_is(aa, "list")
    expect_equal(length(aa), 1)
    expect_is(aa[[1]], "tbl_df")
    expect_is(aa[[1]], "data.frame")
    expect_equal(NROW(aa[[1]]), 1)
  })
})

test_that("wm_records_taxamatch - extant_only option works", {
  vcr::use_cassette("wm_records_taxamatch_extinct", {
    aa <- wm_records_taxamatch(name = 'Acropora alvarezi', extant_only = FALSE)

    expect_is(aa, "list")
    expect_is(aa[[1]], "tbl_df")
    expect_equal(aa[[1]]$AphiaID, 863506L)
    expect_equal(aa[[1]]$isExtinct, 1L)
    expect_error(wm_records_taxamatch(name = 'Acropora alvarezi'), "204")
  })
})

test_that("wm_records_taxamatch fails well", {
  skip_on_cran()

  expect_error(wm_records_taxamatch(), "argument \"name\" is missing")
  expect_error(wm_records_taxamatch("asdfafasdfs"), "No Content")
  expect_error(wm_records_taxamatch(5),
               "name must be of class character")
  expect_error(wm_records_taxamatch('Platanista gangetica', marine_only = 5),
               "marine_only must be of class logical")
  expect_error(wm_records_taxamatch('Platanista gangetica', extant_only = 5),
               "extant_only must be of class logical")
  expect_error(wm_records_taxamatch('Platanista gangetica', extant_only = c(TRUE, FALSE)),
               "extant_only must be of length 1")
})

test_that("wm_records_taxamatch result length matches input", {
  skip_on_cran()

  suppressWarnings(expect_equal(length(wm_records_taxamatch("asdfs", on_error = warning)), 1))
  suppressWarnings(expect_equal(length(wm_records_taxamatch(c("asdfs", "qwerq"), on_error = warning)), 2))
})
