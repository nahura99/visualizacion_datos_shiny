library(shiny)
library(colourpicker)

ui <- fluidPage(
  colourInput("color", "Color de las barras:", "#2C7FB8"),
  verbatimTextOutput("valor")
)

server <- function(input, output, session) {
  output$valor <- renderPrint({
    input$color
  })
}

shinyApp(ui, server)
