# californiaalw

[Package documentation](https://asafichaki.github.io/californiaalw/) ·
[California ALW county
tracker](https://californiacarecompass.com/data/california-alw-county-tracker-2026)

`californiaalw` provides R access to prepared public records for
facilities participating in California’s Medicaid Assisted Living Waiver
(ALW).

The package contains:

- 1,224 facility records across 15 counties;
- public provider names, addresses, telephone numbers and coordinates;
- licensed capacity reported by the California Department of Health Care
  Services (DHCS);
- county facility and capacity aggregates; and
- statewide enrollment and waitlist context.

The data describe participating supply. Licensed capacity is not the
same as current vacancy or the number of funded waiver slots.

## Installation

Install the development release from GitHub:

``` r

install.packages("pak")
pak::pak("asafichaki/californiaalw")
```

After registry acceptance, install from R-multiverse:

``` r

install.packages(
  "californiaalw",
  repos = c("https://community.r-multiverse.org", getOption("repos"))
)
```

## Usage

``` r

library(californiaalw)

facilities <- alw_facilities()
counties <- alw_counties()

aggregate(capacity_per_peu ~ county, facilities, sum)
```

## Sources and citation

The original source is the [DHCS Assisted Living Waiver facilities
ArcGIS
service](https://gis.dhcs.ca.gov/datasets/CADHCS::alw-assisted-living-facilities/about).
Preparation methods, direct CSV/JSON downloads, caveats, and a
browser-friendly county table are available in the [California ALW
county
tracker](https://californiacarecompass.com/data/california-alw-county-tracker-2026)
and [companion open-data
repository](https://github.com/asafichaki/california-alw-open-data).

The package code is MIT licensed. The prepared data are available under
CC BY 4.0; cite both DHCS as the original source and California Care
Compass as the prepared version.
