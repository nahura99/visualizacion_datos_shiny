library(shiny)

ui <- fluidPage(
  sliderInput("s3", "Ingreso mensual:",
              min = 0, max = 200000, value = 55000,
              step = 5000, pre = "$ ", sep = "."),
  verbatimTextOutput("valor")
)

server <- function(input, output, session) {
  output$valor <- renderPrint({
    input$s3
  })
}

shinyApp(ui, server)
