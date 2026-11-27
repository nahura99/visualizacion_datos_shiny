library(shiny)
library(shinyWidgets)

ui <- fluidPage(
  sliderTextInput("niv", "Nivel educativo:",
    choices = c("Primaria", "Secundaria", "Terciaria"),
    selected = "Secundaria", grid = TRUE),
  verbatimTextOutput("valor")
)

server <- function(input, output, session) {
  output$valor <- renderPrint(input$niv)
}

shinyApp(ui, server)
