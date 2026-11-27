library(shiny)

ui <- fluidPage(
  numericInput("num", "Tamaño de muestra:",
               value = 500, min = 100, max = 5000, step = 100),
  verbatimTextOutput("valor")
)

server <- function(input, output, session) {
  output$valor <- renderPrint({
    input$num
  })
}

shinyApp(ui, server)
