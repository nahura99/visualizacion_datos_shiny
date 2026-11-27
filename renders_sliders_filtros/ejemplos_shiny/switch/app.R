library(shiny)

ui <- fluidPage(
  theme = bslib::bs_theme(version = 5),
  bslib::input_switch("switch", "Mostrar etiquetas", TRUE),
  verbatimTextOutput("valor")
)

server <- function(input, output, session) {
  output$valor <- renderPrint({
    input$switch
  })
}

shinyApp(ui, server)
