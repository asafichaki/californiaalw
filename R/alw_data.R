#' Load California ALW facility records
#'
#' Loads prepared public administrative records for facilities participating
#' in California's Medicaid Assisted Living Waiver.
#'
#' @return A data frame with one row per record in the source DHCS feature
#'   service. Provider numbers are character values and are not necessarily
#'   unique to a row.
#' @export
#' @examples
#' facilities <- alw_facilities()
#' nrow(facilities)
alw_facilities <- function() {
  path <- system.file(
    "extdata",
    "california-alw-facilities-2026.csv",
    package = "californiaalw"
  )
  if (!nzchar(path)) {
    stop("Bundled ALW facility data could not be found.", call. = FALSE)
  }

  result <- utils::read.csv(
    path,
    colClasses = "character",
    na.strings = "",
    check.names = FALSE,
    stringsAsFactors = FALSE
  )
  result$capacity_per_peu <- as.integer(result$capacity_per_peu)
  result$latitude <- as.numeric(result$latitude)
  result$longitude <- as.numeric(result$longitude)
  result
}

#' Load California ALW county aggregates
#'
#' Loads county-level facility counts and licensed capacity together with the
#' statewide enrollment and waitlist context published by DHCS.
#'
#' @return A data frame with one row for each of the 15 ALW counties. Statewide
#'   enrollment and waitlist values repeat on every row and must not be summed.
#' @export
#' @examples
#' counties <- alw_counties()
#' counties[, c("county", "participating_facilities", "licensed_capacity_peu")]
alw_counties <- function() {
  path <- system.file(
    "extdata",
    "california-alw-county-tracker-2026.csv",
    package = "californiaalw"
  )
  if (!nzchar(path)) {
    stop("Bundled ALW county data could not be found.", call. = FALSE)
  }

  result <- utils::read.csv(
    path,
    colClasses = "character",
    na.strings = "",
    check.names = FALSE,
    stringsAsFactors = FALSE
  )
  result$alw_available <- result$alw_available == "yes"
  integer_fields <- c(
    "participating_facilities",
    "licensed_capacity_peu",
    "statewide_enrolled",
    "statewide_waitlist"
  )
  result[integer_fields] <- lapply(result[integer_fields], as.integer)
  result
}

#' Return provenance and citation metadata
#'
#' @return A named list containing source, prepared dataset, repository,
#'   license, version and recommended citation values.
#' @export
#' @examples
#' alw_metadata()
alw_metadata <- function() {
  list(
    source = paste0(
      "https://gis.dhcs.ca.gov/datasets/",
      "CADHCS::alw-assisted-living-facilities/about"
    ),
    prepared_dataset = paste0(
      "https://californiacarecompass.com/data/",
      "california-alw-county-tracker-2026"
    ),
    repository = "https://github.com/asafichaki/california-alw-open-data",
    license = "CC BY 4.0",
    version = "2026.1",
    citation = paste(
      "California Care Compass (2026).",
      "California ALW Waitlist and County Availability Tracker 2026.",
      "Version 2026.1."
    )
  )
}

