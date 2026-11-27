library(shiny)
library(ggplot2)

ui <- fluidPage(
  checkboxInput("suave", "Agregar recta de ajuste", TRUE),
  plotOutput("disp", height = "320px")
)

server <- function(input, output, session) {
  output$disp <- renderPlot({
    p <- ggplot(mtcars, aes(wt, mpg, colour = factor(cyl))) +
      geom_point(size = 3) +
      labs(x = "Peso", y = "Millas por galón", colour = "Cilindros") +
      theme_minimal(base_size = 13)
    if (input$suave)
      p <- p + geom_smooth(aes(group = 1), method = "lm",
                           formula = y ~ x, colour = "grey30")
    p
  }, res = 96)
}

shinyApp(ui, server)
