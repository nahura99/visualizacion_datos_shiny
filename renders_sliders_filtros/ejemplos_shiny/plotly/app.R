library(shiny)
library(ggplot2)
library(plotly)

ui <- fluidPage(
  plotlyOutput("g", height = "340px")
)

server <- function(input, output, session) {
  output$g <- renderPlotly({
    p <- ggplot(iris, aes(Sepal.Length, Petal.Length,
                          colour = Species)) +
      geom_point() + theme_minimal()
    ggplotly(p)
  })
}

shinyApp(ui, server)
