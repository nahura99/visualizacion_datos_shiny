library(shiny)

ui <- fluidPage(
  dateInput("fecha", "Fecha:", value = "2026-11-27",
            format = "dd/mm/yyyy", language = "es",
            weekstart = 1),
  div(style = "height: 230px"),
  verbatimTextOutput("valor")
)

server <- function(input, output, session) {
  output$valor <- renderPrint({
    input$fecha
  })
}

shinyApp(ui, server)
