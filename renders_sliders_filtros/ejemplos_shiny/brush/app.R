library(shiny)
library(ggplot2)

ui <- fluidPage(
  plotOutput("g", height = "270px", brush = "zona"),
  tableOutput("elegidos")
)

server <- function(input, output, session) {
  output$g <- renderPlot({
    ggplot(mtcars, aes(wt, mpg)) + geom_point(size = 3) +
      theme_minimal()
  }, res = 96)

  output$elegidos <- renderTable({
    d <- brushedPoints(mtcars, input$zona)
    req(nrow(d) > 0)
    head(d[, c("mpg", "wt", "hp")], 5)
  }, rownames = TRUE)
}

shinyApp(ui, server)
