# Check the servers that the app depends on

Sends one small request to each of these servers:

- census_api:

  The Census data API, which gives the ACS tables.

- tiger_downloads:

  The Census TIGER/Line download server, which gives the tract
  boundaries.

- eia_api:

  The EIA API, which gives the gas prices. The request uses the
  `EIA_API_KEY` environment variable. If the variable is not set, the
  check makes sure only that the server answers.

## Usage

``` r
check_dependencies(timeout_sec = 5)
```

## Arguments

- timeout_sec:

  The number of seconds to wait for each server.

## Value

A data frame with one row for each server and these columns: `name`,
`ok` (`TRUE` if the server gave a good answer), `status` (the HTTP
status, or `NA` if there was no answer) and `detail` (the cause of a
failure, without API keys).

## Details

Use this when a step of the app fails, to learn if one of these servers
is the cause. The function does not stop on a failure: each failure is a
row in the result.

## Examples

``` r
if (FALSE) { # \dontrun{
check_dependencies()
} # }
```
