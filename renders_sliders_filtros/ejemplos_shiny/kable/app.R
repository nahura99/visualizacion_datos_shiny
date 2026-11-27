library(shiny)
library(kableExtra)

ui <- fluidPage(
  sliderInput("filas", "Filas:", 3, 10, 4),
  htmlOutput("tab")
)

server <- function(input, output, session) {
  output$tab <- renderText({
    kbl(head(mtcars[, 1:5], input$filas), format = "html") |>
      kable_styling(bootstrap_options = c("striped", "hover"),
                    full_width = FALSE) |>
      row_spec(0, background = "#08519C", color = "white")
  })
}

shinyApp(ui, server)
