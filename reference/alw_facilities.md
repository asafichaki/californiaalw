# Load California ALW facility records

Loads prepared public administrative records for facilities
participating in California's Medicaid Assisted Living Waiver.

## Usage

``` r
alw_facilities()
```

## Value

A data frame with one row per record in the source DHCS feature service.
Provider numbers are character values and are not necessarily unique to
a row.

## Examples

``` r
facilities <- alw_facilities()
nrow(facilities)
#> [1] 1224
```
