\name{alw_counties}
\alias{alw_counties}
\title{Load California ALW county aggregates}
\usage{
alw_counties()
}
\value{
A data frame with one row for each of the 15 ALW counties. Statewide enrollment
and waitlist values repeat on every row and must not be summed.
}
\description{
Loads county-level facility counts and licensed capacity together with the
statewide enrollment and waitlist context published by DHCS.
}
\examples{
counties <- alw_counties()
counties[, c("county", "participating_facilities", "licensed_capacity_peu")]
}

