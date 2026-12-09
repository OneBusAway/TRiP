# Run the Shiny Application

Launches the TRiP forecasting application in the user's default browser.
The app walks a transit agency through eight tabs: screening, ridership
data upload, GTFS upload, model creation, model review, forecasting
inputs, visualization, and export.

## Usage

``` r
run_app(...)
```

## Arguments

- ...:

  Arguments passed to
  [`shiny::shinyApp()`](https://rdrr.io/pkg/shiny/man/shinyApp.html),
  such as `options` (for example
  `options = list(launch.browser = TRUE, port = 8080)`).

## Value

A Shiny app object. Called for its side effect of launching the app.

## Details

Shiny caps uploads at 5 MB by default, which rejects most real GTFS
feeds, so the cap is raised to 100 MB unless `shiny.maxRequestSize` is
already set. The `TRIP_MAX_UPLOAD_MB` environment variable sets a
different cap. 100 MB is the largest request that Cloudflare lets
through on its Free and Pro plans.
[`get_gtfs_routes()`](https://kamrynmansfield.github.io/TRiP/reference/get_gtfs_routes.md)
streams the feed, so large uploads don't need a matching amount of
memory.

The slow steps (the Census pull, the gas price pull, model fitting and
forecasting) run in worker processes, so that one user does not block
the other users of the same R process. The `TRIP_WORKERS` environment
variable sets the number of worker processes. The default is 2, and 0
runs the slow steps in the server process.

The app answers `ok` at the path `/healthz`. Use this path for the
health check of the hosting platform and for an uptime monitor.

## See also

[`app_ui()`](https://kamrynmansfield.github.io/TRiP/reference/app_ui.md)
and
[`app_server()`](https://kamrynmansfield.github.io/TRiP/reference/app_server.md)
for the UI and server definitions, and
[`check_dependencies()`](https://kamrynmansfield.github.io/TRiP/reference/check_dependencies.md)
to check the servers the app gets data from.

## Examples

``` r
if (FALSE) { # \dontrun{
run_app()
} # }
```
