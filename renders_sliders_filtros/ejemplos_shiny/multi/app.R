library(shiny)

ui <- fluidPage(
  selectInput("multi", "Especies:", levels(iris$Species),
              selected = c("setosa", "virginica"),
              multiple = TRUE),
  br(), br(),
  verbatimTextOutput("valor")
)

server <- function(input, output, session) {
  output$valor <- renderPrint({
    input$multi
  })
}

shinyApp(ui, server)
