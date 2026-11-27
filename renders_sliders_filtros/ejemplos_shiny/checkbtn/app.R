library(shiny)
library(shinyWidgets)

ui <- fluidPage(
  checkboxGroupButtons("cil", "Cilindros:",
    choices = c(4, 6, 8), selected = c(4, 8),
    status = "primary"),
  verbatimTextOutput("valor")
)

server <- function(input, output, session) {
  output$valor <- renderPrint(input$cil)
}

shinyApp(ui, server)
