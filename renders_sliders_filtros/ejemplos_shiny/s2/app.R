library(shiny)

ui <- fluidPage(
  sliderInput("s2", "Rango de años:",
              min = 1990, max = 2026,
              value = c(2000, 2015), sep = ""),
  verbatimTextOutput("valor")
)

server <- function(input, output, session) {
  output$valor <- renderPrint({
    input$s2
  })
}

shinyApp(ui, server)
