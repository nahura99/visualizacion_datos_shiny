library(shiny)
library(echarts4r)

ui <- fluidPage(echarts4rOutput("g"))

server <- function(input, output, session) {
  output$g <- renderEcharts4r({
    d <- as.data.frame(table(cyl = mtcars$cyl))
    d |> e_charts(cyl) |>
      e_bar(Freq, name = "Autos") |>
      e_tooltip()
  })
}

shinyApp(ui, server)
