# Get monthly U.S. retail gasoline prices from the EIA API

See [EIA Open Data](https://www.eia.gov/opendata/) page for more info.

## Usage

``` r
get_gas_data(
  start_month,
  start_year,
  end_month,
  end_year,
  api_key,
  region = "NUS",
  product = "EPM0",
  timeout_sec = 30
)
```

## Arguments

- start_month:

  integer, 1-12

- start_year:

  integer, e.g. 2020

- end_month:

  integer, 1-12

- end_year:

  integer, e.g. 2024

- api_key:

  character, your EIA API key

- region:

  EIA duoarea code, e.g. "NUS" (U.S. avg) or "R10"-"R50" (PADDs),
  Defaults to U.S. average.

- product:

  EIA product code: "EPMR" = regular grade, "EPMM" = midgrade, "EPMP" =
  premium, "EPM0" = all grades. Defaults to all_grades.

- timeout_sec:

  The number of seconds to wait for the EIA API.

## Value

tibble with columns: gas_price, month, year. The function stops with an
error if the EIA API cannot be reached, refuses the request, or returns
no data. The caller logs the error.
