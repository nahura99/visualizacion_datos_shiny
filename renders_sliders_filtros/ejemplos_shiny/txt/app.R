library(shiny)

ui <- fluidPage(
  textInput("txt", "Buscar auto:", value = "Merc",
            placeholder = "Ej.: Toyota"),
  verbatimTextOutput("valor")
)

server <- function(input, output, session) {
  output$valor <- renderPrint({
    input$txt
  })
}

shinyApp(ui, server)
