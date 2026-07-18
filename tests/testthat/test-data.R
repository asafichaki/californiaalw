test_that("facility data preserves verified invariants", {
  facilities <- alw_facilities()

  expect_equal(nrow(facilities), 1224L)
  expect_equal(ncol(facilities), 13L)
  expect_equal(length(unique(facilities$county)), 15L)
  expect_equal(sum(facilities$capacity_per_peu), 39065L)
  expect_true(is.character(facilities$provider_number))
  expect_true(is.numeric(facilities$latitude))
  expect_true(is.numeric(facilities$longitude))
})

test_that("county data matches the facility aggregation", {
  facilities <- alw_facilities()
  counties <- alw_counties()
  counts <- table(facilities$county)
  capacities <- tapply(
    facilities$capacity_per_peu,
    facilities$county,
    sum
  )

  expect_equal(nrow(counties), 15L)
  expect_equal(
    as.vector(counts[counties$county]),
    counties$participating_facilities
  )
  expect_equal(
    as.vector(capacities[counties$county]),
    counties$licensed_capacity_peu
  )
  expect_equal(unique(counties$statewide_enrolled), 14847L)
  expect_equal(unique(counties$statewide_waitlist), 18365L)
})

test_that("metadata points to the source and prepared dataset", {
  metadata <- alw_metadata()

  expect_match(metadata$source, "dhcs.ca.gov", fixed = TRUE)
  expect_match(
    metadata$prepared_dataset,
    "californiacarecompass.com",
    fixed = TRUE
  )
  expect_equal(metadata$license, "CC BY 4.0")
})
