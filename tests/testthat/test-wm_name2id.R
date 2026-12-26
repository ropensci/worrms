context("wm_name2id")

test_that("wm_name2id - default usage works", {
  vcr::use_cassette("wm_name2id", {
    aa <- wm_name2id(name = "Rhincodon")

    expect_type(aa, "integer")
    expect_equal(aa, 105749)
  })
})

test_that("wm_name2id fails well", {
  skip_on_cran()

  expect_error(wm_name2id(), "argument \"name\" is missing")
  expect_error(wm_name2id(44444), "name must be of class")
  expect_error(wm_name2id("asdfafasdfs"), "\\(204\\) No Content")
})



context("wm_name2id_ - plural")

test_that("wm_name2id_ - default usage works", {
  vcr::use_cassette("wm_name2id_", {
    aa <- wm_name2id_(name = "Rhincodon")
    expect_type(aa, "list")
    expect_named(aa, "Rhincodon")
  })

  vcr::use_cassette("wm_name2id_many", {
    bb <- wm_name2id_(name = c("Rhincodon", "Gadus morhua"))
    expect_type(bb, "list")
    expect_type(bb[[1]], "integer")
    expect_named(bb, c("Rhincodon", "Gadus morhua"))
  })
})

test_that("wm_name2id_ fails well", {
  skip_on_cran()

  expect_error(wm_name2id_(), "argument \"name\" is missing")
  expect_error(wm_name2id_(44444), "name must be of class")
  expect_warning(wm_name2id_("asdfafasdfs"), "\\(204\\) No Content")
})

test_that("wm_name2id can look up non-marine names", {
  vcr::use_cassette("wm_name2id_non_marine", {
    expect_equal(wm_name2id("Crex crex"), 416690L)
    expect_equal(wm_name2id_("Crex crex", marine_only = FALSE),
                 list("Crex crex" = 416690L))
    expect_error(wm_name2id("Crex crex", marine_only = TRUE), "204")
    expect_warning(ids <- wm_name2id_("Crex crex", marine_only = TRUE), "204")
    expect_length(ids, 0)
  })
  expect_error(wm_name2id("Crex crex", marine_only = 1), "must be of class")
  expect_error(wm_name2id("Crex crex", marine_only = c(TRUE, FALSE)), "length 1")
})

test_that("ambiguous names never return -999 as an AphiaID", {
  vcr::use_cassette("wm_name2id_ambiguous", {
    expect_error(wm_name2id("Leucophaeus"), "Multiple matches.*Leucophaeus")
    expect_warning(ids <- wm_name2id_(c("Leucophaeus", "Gadus morhua")),
                   "Multiple matches.*Leucophaeus")
    expect_equal(ids, list("Gadus morhua" = 126436L))
  })
})

test_that("wm_name2id can look up extinct names when extant_only = FALSE", {
  vcr::use_cassette("wm_name2id_extinct", {
    expect_equal(wm_name2id("Acropora alvarezi", extant_only = FALSE), 863506L)
    expect_equal(wm_name2id_("Acropora alvarezi", extant_only = FALSE),
                 list("Acropora alvarezi" = 863506L))
    expect_error(wm_name2id("Acropora alvarezi"), "204")
    expect_warning(ids <- wm_name2id_("Acropora alvarezi", extant_only = TRUE), "204")
    expect_length(ids, 0)
  })
  expect_error(wm_name2id("Acropora alvarezi", extant_only = 1), "must be of class")
  expect_error(wm_name2id("Acropora alvarezi", extant_only = c(TRUE, FALSE)), "length 1")
})
