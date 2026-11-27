library(shiny)
library(gt)

ui <- fluidPage(
  sliderInput("dec", "Decimales de wt:", 0, 3, 2),
  gt_output("tab")
)

server <- function(input, output, session) {
  output$tab <- render_gt({
    head(mtcars[, c("mpg", "hp", "wt")], 5) |>
      gt(rownames_to_stub = TRUE) |>
      tab_header(title = "Autos", subtitle = "Fuente: mtcars") |>
      fmt_number(columns = wt, decimals = input$dec)
  })
}

shinyApp(ui, server)
