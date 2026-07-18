\name{alw_facilities}
\alias{alw_facilities}
\title{Load California ALW facility records}
\usage{
alw_facilities()
}
\value{
A data frame with one row per record in the source DHCS feature service.
Provider numbers are character values and are not necessarily unique to a row.
}
\description{
Loads prepared public administrative records for facilities participating in
California's Medicaid Assisted Living Waiver.
}
\examples{
facilities <- alw_facilities()
nrow(facilities)
}

