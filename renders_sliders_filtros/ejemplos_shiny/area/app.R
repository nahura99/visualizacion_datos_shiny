library(shiny)

ui <- fluidPage(
  textAreaInput("area", "Comentarios:", rows = 3,
                value = "Primera línea\nSegunda línea"),
  verbatimTextOutput("valor")
)

server <- function(input, output, session) {
  output$valor <- renderPrint({
    input$area
  })
}

shinyApp(ui, server)
