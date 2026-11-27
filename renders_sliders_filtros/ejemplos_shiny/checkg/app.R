library(shiny)

ui <- fluidPage(
  checkboxGroupInput("checkg", "Meses:",
    choices = c("Mayo" = 5, "Junio" = 6, "Julio" = 7),
    selected = c(5, 6), inline = TRUE),
  verbatimTextOutput("valor")
)

server <- function(input, output, session) {
  output$valor <- renderPrint({
    input$checkg
  })
}

shinyApp(ui, server)
