library(shiny)

ui <- fluidPage(
  varSelectInput("varsel", "Columna:", mtcars),
  br(), br(), br(), br(),
  verbatimTextOutput("valor")
)

server <- function(input, output, session) {
  output$valor <- renderPrint({
    input$varsel
  })
}

shinyApp(ui, server)
