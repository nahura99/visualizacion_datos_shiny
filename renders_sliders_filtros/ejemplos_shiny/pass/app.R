library(shiny)

ui <- fluidPage(
  passwordInput("pass", "Clave de ejemplo:", value = "abc123"),
  verbatimTextOutput("valor")
)

server <- function(input, output, session) {
  output$valor <- renderPrint({
    input$pass
  })
}

shinyApp(ui, server)
