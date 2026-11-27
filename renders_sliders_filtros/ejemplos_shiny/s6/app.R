library(shiny)

ui <- fluidPage(
  sliderInput("s6", "Nivel de confianza:",
              min = 0.80, max = 0.99, value = 0.95,
              step = 0.01, ticks = FALSE, width = "300px"),
  verbatimTextOutput("valor")
)

server <- function(input, output, session) {
  output$valor <- renderPrint({
    input$s6
  })
}

shinyApp(ui, server)
