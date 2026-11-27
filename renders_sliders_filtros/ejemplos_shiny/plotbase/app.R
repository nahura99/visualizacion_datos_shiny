library(shiny)

ui <- fluidPage(
  sliderInput("bins", "Número de intervalos:", 5, 40, 20),
  plotOutput("histo", height = "300px")
)

server <- function(input, output, session) {
  output$histo <- renderPlot({
    x <- faithful$waiting
    hist(x, breaks = seq(min(x), max(x), length.out = input$bins + 1),
         col = "#2C7FB8", border = "white",
         main = "Espera entre erupciones", xlab = "Minutos",
         ylab = "Frecuencia")
  }, res = 96)
}

shinyApp(ui, server)
