library(shiny)

ui <- fluidPage(
  selectizeInput("selz", "Hasta 3 autos:",
    choices = rownames(mtcars), multiple = TRUE,
    options = list(maxItems = 3,
                   placeholder = "Escribí para buscar...")),
  br(), br(), br(), br(), br(),
  verbatimTextOutput("valor")
)

server <- function(input, output, session) {
  output$valor <- renderPrint({
    input$selz
  })
}

shinyApp(ui, server)
