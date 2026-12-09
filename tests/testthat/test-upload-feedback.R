# The server reads the GTFS file in the same step in which it shows the
# "Plotting routes" message, and Shiny sends a message to the browser only at
# the end of a step. The user then sees nothing for some seconds after the
# upload. The page therefore shows the message itself, at the moment the
# upload is complete.

test_that("the page shows the 'Plotting routes' message when the GTFS upload is complete", {
  html <- htmltools::renderTags(app_ui())
  page <- paste(html$head, html$html)

  # the browser event that Shiny raises at the end of a file upload
  expect_match(page, "shiny:inputchanged", fixed = TRUE)
  expect_match(page, "event.name === 'upload_routes'", fixed = TRUE)
  expect_match(page, "Shiny.notifications.show", fixed = TRUE)
  expect_match(page, "Plotting routes. Please wait a moment.", fixed = TRUE)
})

test_that("the message of the page and the message of the server are one notification", {
  html <- htmltools::renderTags(app_ui())
  page <- paste(html$head, html$html)
  server <- paste(deparse(app_server), collapse = "\n")

  # the same id: the second message replaces the first, with no duplicate
  expect_match(page, "id: 'plotting_routes'", fixed = TRUE)
  expect_match(server, 'id = "plotting_routes"', fixed = TRUE)
})
