# Return provenance and citation metadata

Returns the authoritative DHCS source, the prepared California Care
Compass dataset page, repository, license, version and citation
information.

## Usage

``` r
alw_metadata()
```

## Value

A named list containing source, prepared dataset, repository, license,
version and recommended citation values.

## Examples

``` r
alw_metadata()
#> $source
#> [1] "https://gis.dhcs.ca.gov/datasets/CADHCS::alw-assisted-living-facilities/about"
#> 
#> $prepared_dataset
#> [1] "https://californiacarecompass.com/data/california-alw-county-tracker-2026"
#> 
#> $repository
#> [1] "https://github.com/asafichaki/california-alw-open-data"
#> 
#> $license
#> [1] "CC BY 4.0"
#> 
#> $version
#> [1] "2026.1"
#> 
#> $citation
#> [1] "California Care Compass (2026). California ALW Waitlist and County Availability Tracker 2026. Version 2026.1."
#> 
```
