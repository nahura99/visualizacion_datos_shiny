library(shiny)
library(flextable)

ui <- fluidPage(
  sliderInput("filas", "Filas:", 3, 10, 4),
  uiOutput("tab")
)

server <- function(input, output, session) {
  output$tab <- renderUI({
    flextable(head(airquality, input$filas)) |>
      theme_booktabs() |>
      set_caption("Calidad del aire, Nueva York") |>
      autofit() |>
      htmltools_value()
  })
}

shinyApp(ui, server)
