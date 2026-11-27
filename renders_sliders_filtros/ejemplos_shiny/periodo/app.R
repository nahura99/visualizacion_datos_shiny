library(shiny)

ui <- fluidPage(
  dateRangeInput("periodo", "Período del curso:",
    start = "2026-10-23", end = "2026-12-04",
    format = "dd/mm/yyyy", language = "es",
    separator = " a "),
  verbatimTextOutput("valor")
)

server <- function(input, output, session) {
  output$valor <- renderPrint({
    input$periodo
  })
}

shinyApp(ui, server)
