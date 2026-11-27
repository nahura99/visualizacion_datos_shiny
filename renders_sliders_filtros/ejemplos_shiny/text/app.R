library(shiny)

ui <- fluidPage(
  sliderInput("n", "Cantidad de autos:", 1, 32, 10),
  h4(textOutput("resumen"))
)

server <- function(input, output, session) {
  output$resumen <- renderText({
    paste("Media de mpg en los primeros", input$n, "autos:",
          round(mean(head(mtcars$mpg, input$n)), 2))
  })
}

shinyApp(ui, server)
