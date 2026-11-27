library(shiny)
library(shinyWidgets)

ui <- fluidPage(
  switchInput("sw", "Etiquetas", value = TRUE),
  materialSwitch("ms", "Modo detallado", status = "primary"),
  verbatimTextOutput("valor")
)

server <- function(input, output, session) {
  output$valor <- renderPrint(c(sw = input$sw, ms = input$ms))
}

shinyApp(ui, server)
