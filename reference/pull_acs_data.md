# Use the county data frame to get needed acs tables

Downloads the fixed set of ACS 5-year variables the TRiP model relies
on, at the census tract level, for every county the routes pass through.
One API call is made per year so that each year can be matched to the
tract vintage of the same year. Each year that downloads is kept in the
Census cache, so a later call for the same counties and year does not
use the API.

## Usage

``` r
pull_acs_data(county_sf, years = 2024, key = NULL)
```

## Arguments

- county_sf:

  the county sf object that was output by
  [`find_overlapping_counties()`](https://kamrynmansfield.github.io/TRiP/reference/find_overlapping_counties.md)

- years:

  the years that you want the tables for. Defaults to 2024.

- key:

  Census API key passed to
  [`tidycensus::get_acs()`](https://walker-data.com/tidycensus/reference/get_acs.html).
  `NULL` (the default) uses the `CENSUS_API_KEY` environment variable.

## Value

A named list with one element per year holding a long-format
`tidycensus` data frame (with geometry), plus a final `errors` element
listing any years that failed to download. The `error_messages`
attribute gives the cause for each failed year, and each cause is also
written to the server log. Check for an `errors` element before you use
the list.

## Details

Requires a Census API key: either pass one as `key`, or leave `key` as
`NULL` to use the `CENSUS_API_KEY` environment variable (tidycensus
default).

The variables pulled come from five tables:

- B08006:

  Means of transportation to work (total workers, WFH, taxi, car,
  transit, bike, walk)

- B08201:

  Household size by vehicles available (total households, households
  with no vehicle)

- DP05:

  Demographic profile (total population)

- S0802:

  Commuting characteristics (poverty ratios, median earnings, share
  female, share renter-occupied)

- S2301:

  Employment status (labor force participation, employment/population
  ratio, unemployment)

## Examples

``` r
if (FALSE) { # \dontrun{
acs_data_list <- pull_acs_data(county_sf, 2020:2024)
} # }
```
