library(shiny)
library(highcharter)

ui <- fluidPage(highchartOutput("g"))

server <- function(input, output, session) {
  output$g <- renderHighchart({
    d <- as.data.frame(table(cyl = mtcars$cyl))
    hchart(d, "column", hcaes(x = cyl, y = Freq))
  })
}

shinyApp(ui, server)
