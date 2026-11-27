library(shiny)
library(shinyWidgets)

ui <- fluidPage(
  numericRangeInput("rango", "Rango de edad:",
                    value = c(18, 65)),
  verbatimTextOutput("valor")
)

server <- function(input, output, session) {
  output$valor <- renderPrint(input$rango)
}

shinyApp(ui, server)
