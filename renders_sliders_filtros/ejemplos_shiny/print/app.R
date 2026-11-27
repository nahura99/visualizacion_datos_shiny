library(shiny)

ui <- fluidPage(
  selectInput("var", "Predictor:", c("wt", "hp", "qsec")),
  verbatimTextOutput("modelo")
)

server <- function(input, output, session) {
  output$modelo <- renderPrint({
    m <- lm(reformulate(input$var, "mpg"), data = mtcars)
    round(coef(summary(m)), 4)
  })
}

shinyApp(ui, server)
