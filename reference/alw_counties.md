# Load California ALW county aggregates

Loads county-level facility counts and licensed capacity together with
the statewide enrollment and waitlist context published by DHCS.

## Usage

``` r
alw_counties()
```

## Value

A data frame with one row for each of the 15 ALW counties. Statewide
enrollment and waitlist values repeat on every row and must not be
summed.

## Examples

``` r
counties <- alw_counties()
counties[, c("county", "participating_facilities", "licensed_capacity_peu")]
#>            county participating_facilities licensed_capacity_peu
#> 1     Los Angeles                      404                 17688
#> 2          Orange                      215                  5155
#> 3       Riverside                      132                  3571
#> 4       San Diego                       89                  2624
#> 5  San Bernardino                       69                  2359
#> 6      Sacramento                       81                  2032
#> 7          Fresno                       96                  1695
#> 8         Alameda                       22                  1132
#> 9            Kern                       47                   672
#> 10    San Joaquin                       13                   633
#> 11   Contra Costa                       35                   596
#> 12    Santa Clara                        5                   270
#> 13      San Mateo                        6                   248
#> 14         Sonoma                        7                   210
#> 15  San Francisco                        3                   180
```
