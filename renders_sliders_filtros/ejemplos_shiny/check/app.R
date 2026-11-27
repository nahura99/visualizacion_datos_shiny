library(shiny)

ui <- fluidPage(
  checkboxInput("check", "Mostrar porcentajes", value = TRUE),
  verbatimTextOutput("valor")
)

server <- function(input, output, session) {
  output$valor <- renderPrint({
    input$check
  })
}

shinyApp(ui, server)
