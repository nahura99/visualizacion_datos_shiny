library(shiny)
library(shinyWidgets)

ui <- fluidPage(
  radioGroupButtons("vista", "Vista:",
    choices = c("Tabla", "Gráfico", "Mapa"),
    selected = "Gráfico", status = "primary"),
  verbatimTextOutput("valor")
)

server <- function(input, output, session) {
  output$valor <- renderPrint(input$vista)
}

shinyApp(ui, server)
