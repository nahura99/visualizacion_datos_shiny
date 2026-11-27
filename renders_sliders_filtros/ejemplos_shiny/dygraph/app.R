library(shiny)
library(dygraphs)

ui <- fluidPage(
  dygraphOutput("serie", height = "320px")
)

server <- function(input, output, session) {
  output$serie <- renderDygraph({
    dygraph(cbind(Hombres = mdeaths, Mujeres = fdeaths),
            main = "Muertes por enfermedad pulmonar (Reino Unido)") |>
      dyRangeSelector()
  })
}

shinyApp(ui, server)
