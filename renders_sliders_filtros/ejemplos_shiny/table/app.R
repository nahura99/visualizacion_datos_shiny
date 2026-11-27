library(shiny)

ui <- fluidPage(
  radioButtons("fun", "Estadístico:", c("Media" = "mean",
               "Mediana" = "median"), inline = TRUE),
  tableOutput("tab")
)

server <- function(input, output, session) {
  output$tab <- renderTable({
    aggregate(. ~ Species, data = iris, FUN = match.fun(input$fun))
  }, striped = TRUE, hover = TRUE, bordered = TRUE, digits = 2)
}

shinyApp(ui, server)
