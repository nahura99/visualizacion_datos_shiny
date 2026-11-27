library(shiny)

ui <- fluidPage(
  radioButtons("radio", "Tipo de gráfico:",
    choices = c("Barras" = "bar", "Líneas" = "line",
                "Puntos" = "point")),
  verbatimTextOutput("valor")
)

server <- function(input, output, session) {
  output$valor <- renderPrint({
    input$radio
  })
}

shinyApp(ui, server)
