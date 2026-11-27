library(shiny)

ui <- fluidPage(
  sliderInput("s4", "Año:", min = 2000, max = 2026,
              value = 2008, step = 1, sep = "",
              animate = animationOptions(interval = 700,
                                         loop = TRUE)),
  verbatimTextOutput("valor")
)

server <- function(input, output, session) {
  output$valor <- renderPrint({
    input$s4
  })
}

shinyApp(ui, server)
