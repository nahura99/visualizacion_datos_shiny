library(shiny)
library(shinyWidgets)

ui <- fluidPage(
  pickerInput("pais", "Países:",
    choices = c("Argentina", "Chile", "Uruguay"),
    selected = c("Chile", "Uruguay"), multiple = TRUE,
    options = pickerOptions(actionsBox = TRUE,
                            liveSearch = TRUE)),
  verbatimTextOutput("valor")
)

server <- function(input, output, session) {
  output$valor <- renderPrint(input$pais)
}

shinyApp(ui, server)
