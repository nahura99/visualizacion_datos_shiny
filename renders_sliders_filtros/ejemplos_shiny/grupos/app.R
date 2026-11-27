library(shiny)

ui <- fluidPage(
  selectInput("grupos", "País:", choices = list(
    "Cono Sur" = c("Argentina", "Chile", "Uruguay"),
    "Andinos"  = c("Bolivia", "Perú")
  )),
  br(), br(), br(), br(), br(), br(), br(),
  verbatimTextOutput("valor")
)

server <- function(input, output, session) {
  output$valor <- renderPrint({
    input$grupos
  })
}

shinyApp(ui, server)
