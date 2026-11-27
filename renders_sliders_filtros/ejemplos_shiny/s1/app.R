library(shiny)

ui <- fluidPage(
  sliderInput("s1", "Edad mínima:",
              min = 18, max = 90, value = 35),
  verbatimTextOutput("valor")
)

server <- function(input, output, session) {
  output$valor <- renderPrint({
    input$s1
  })
}

shinyApp(ui, server)
