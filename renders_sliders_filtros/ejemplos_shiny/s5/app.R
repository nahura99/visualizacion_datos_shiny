library(shiny)

ui <- fluidPage(
  sliderInput("s5", "Período:",
              min = as.Date("2026-01-01"),
              max = as.Date("2026-12-31"),
              value = as.Date(c("2026-03-01", "2026-09-30")),
              timeFormat = "%d/%m/%Y"),
  verbatimTextOutput("valor")
)

server <- function(input, output, session) {
  output$valor <- renderPrint({
    input$s5
  })
}

shinyApp(ui, server)
